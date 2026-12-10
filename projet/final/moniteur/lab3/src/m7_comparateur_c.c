#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>

#define MAX_BUFFER_LEN 256
#define AUDIT_CAP      256
#define MAX_CLIENTS    64
#define MAX_REQ_PER_S  10

typedef enum {
    REFUS_ENTREE_INVALIDE = 1,
    REFUS_LIMITE_DEBIT    = 2,
    REFUS_POLITIQUE_RBAC  = 3,
    ACCEPTE               = 4
} statut_t;

typedef struct {
    bool      initialised;
    long long last_sec;
    int       req_in_sec;
} client_state_t;

typedef struct {
    int       seq;
    bool      allowed;
    statut_t  reason;
} audit_entry_t;

typedef struct {
    bool           initialised;
    audit_entry_t  entries[AUDIT_CAP];
    int            head;
    int            tail;
    int            size;
    bool           overflow_signaled;
    int            dropped_count;
    client_state_t clients[MAX_CLIENTS];
} c_monitor_t;

static void monitor_init(c_monitor_t *m) {
    memset(m, 0, sizeof(*m));
    m->initialised = true;
}

static bool valid_input_c(const unsigned char *buf, size_t len, int hw_code) {
    if (!buf || len == 0 || len > MAX_BUFFER_LEN || hw_code <= 0) {
        return false;
    }
    for (size_t i = 0; i < len; ++i) {
        if (buf[i] < 32 || buf[i] > 126) {
            return false;
        }
    }
    return true;
}

static bool rate_limit_c(c_monitor_t *m, int client_id, long long now_sec) {
    if (client_id < 0 || client_id >= MAX_CLIENTS) {
        return false;
    }
    client_state_t *c = &m->clients[client_id];
    if (!c->initialised || now_sec > c->last_sec) {
        c->initialised = true;
        c->last_sec    = now_sec;
        c->req_in_sec  = 1;
        return true;
    }
    if (c->req_in_sec < MAX_REQ_PER_S) {
        c->req_in_sec += 1;
        return true;
    }
    return false;
}

static bool policy_ok_c(int role, int cmd, int opt) {
    /* role: 1=invite, 2=auditeur, 3=operateur ; cmd: 1=lire_etat, 2=journaux, 3=redemarrer ; opt: 1=ro, 2=verbeux, 3=securise */
    if (role == 1) {
        return (cmd == 1 && opt == 1);
    } else if (role == 2) {
        return (cmd == 1 && (opt == 1 || opt == 2)) || (cmd == 2 && opt == 1);
    } else if (role == 3) {
        return ((cmd == 1 || cmd == 2) && (opt == 1 || opt == 2)) || (cmd == 3 && opt == 3);
    }
    return false;
}

static bool audit_push_c(c_monitor_t *m, bool allowed, statut_t reason) {
    if (m->size >= AUDIT_CAP) {
        m->overflow_signaled = true;
        m->dropped_count += 1;
        return false;
    }
    int seq = m->size + m->dropped_count + 1;
    m->entries[m->tail].seq     = seq;
    m->entries[m->tail].allowed = allowed;
    m->entries[m->tail].reason  = reason;
    m->tail = (m->tail + 1) % AUDIT_CAP;
    m->size += 1;
    return true;
}

static statut_t monitor_process_c(
    c_monitor_t *m,
    const unsigned char *buf,
    size_t len,
    int hw_code,
    int client_id,
    long long now_sec,
    int role,
    int cmd,
    int opt,
    bool *logged_out
) {
    statut_t st;
    bool allowed = false;

    if (!valid_input_c(buf, len, hw_code)) {
        st = REFUS_ENTREE_INVALIDE;
    } else if (!rate_limit_c(m, client_id, now_sec)) {
        st = REFUS_LIMITE_DEBIT;
    } else if (!policy_ok_c(role, cmd, opt)) {
        st = REFUS_POLITIQUE_RBAC;
    } else {
        st = ACCEPTE;
        allowed = true;
    }

    *logged_out = audit_push_c(m, allowed, st);
    return st;
}

int main(void) {
    c_monitor_t m;
    monitor_init(&m);

    /* Exemple : 12 requetes rapides sur le client 0 a t=50 */
    const unsigned char sample[] = "status --ro";
    int refused = 0, accepted = 0, rate_refused = 0;

    for (int i = 0; i < 12; ++i) {
        bool logged = false;
        statut_t r = monitor_process_c(&m, sample, sizeof(sample) - 1, 42, 0, 50, 3, 1, 1, &logged);
        if (r == ACCEPTE) accepted++;
        else {
            refused++;
            if (r == REFUS_LIMITE_DEBIT) rate_refused++;
        }
    }

    printf("C_SUMMARY accepted=%d refused=%d rate_refused=%d audit_size=%d overflow=%d dropped=%d\n",
           accepted, refused, rate_refused, m.size, m.overflow_signaled ? 1 : 0, m.dropped_count);
    return 0;
}
