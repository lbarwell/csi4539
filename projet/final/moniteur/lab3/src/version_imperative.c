typedef struct {
    int initialised;
    int req_count_sec;
    long long last_sec;
    int audit_count;
} c_monitor_ctx_t;

void c_monitor_init(c_monitor_ctx_t *ctx);
int  c_monitor_process(c_monitor_ctx_t *ctx, int code, long long sec, int role, int cmd, int opt);
