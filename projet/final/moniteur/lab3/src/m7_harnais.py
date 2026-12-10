import json
import subprocess
from dataclasses import dataclass
from typing import Dict, List, Tuple

MAX_BUFFER_LEN = 256
AUDIT_CAP = 256
MAX_REQ_PER_SEC = 10


@dataclass
class EntreeDangereuse:
    source: str
    identifiant: str
    payload: bytes
    hw_code: int
    role: int
    cmd: int
    opt: int


class MoniteurReference:
    """Modele de reference aligne sur les specifications M1-M4."""

    def __init__(self) -> None:
        self.audit_queue: List[Dict[str, object]] = []
        self.overflow_events: List[Dict[str, object]] = []
        self.overflow_signaled: bool = False
        self.dropped_count: int = 0
        self.seq_counter: int = 0
        self.rate_state: Dict[int, Tuple[int, int]] = {}

    def valider_entree(self, payload: bytes, hw_code: int) -> bool:
        if len(payload) == 0 or len(payload) > MAX_BUFFER_LEN or hw_code <= 0:
            return False
        return all(32 <= b <= 126 for b in payload)

    def verifier_debit(self, client_id: int, now_sec: int) -> bool:
        prev = self.rate_state.get(client_id)
        if prev is None or now_sec > prev[0]:
            self.rate_state[client_id] = (now_sec, 1)
            return True
        last_sec, count = prev
        if count < MAX_REQ_PER_SEC:
            self.rate_state[client_id] = (last_sec, count + 1)
            return True
        return False

    def verifier_politique(self, role: int, cmd: int, opt: int) -> bool:
        if role == 1:
            return cmd == 1 and opt == 1
        if role == 2:
            return (cmd == 1 and opt in (1, 2)) or (cmd == 2 and opt == 1)
        if role == 3:
            return (cmd in (1, 2) and opt in (1, 2)) or (cmd == 3 and opt == 3)
        return False

    def consigner_audit(
        self, ent_id: str, autorise: bool, motif: str, now_sec: int
    ) -> bool:
        self.seq_counter += 1
        if len(self.audit_queue) >= AUDIT_CAP:
            self.overflow_signaled = True
            self.dropped_count += 1
            self.overflow_events.append(
                {
                    "seq": self.seq_counter,
                    "ent_id": ent_id,
                    "sec": now_sec,
                    "autorise": autorise,
                    "motif": motif,
                    "rejet_no": self.dropped_count,
                }
            )
            return False

        self.audit_queue.append(
            {
                "seq": self.seq_counter,
                "ent_id": ent_id,
                "sec": now_sec,
                "autorise": autorise,
                "motif": motif,
            }
        )
        return True

    def traiter(
        self,
        ent_id: str,
        payload: bytes,
        hw_code: int,
        client_id: int,
        now_sec: int,
        role: int,
        cmd: int,
        opt: int,
    ) -> Tuple[str, bool, bool]:
        if not self.valider_entree(payload, hw_code):
            statut, autorise, motif = "REFUS_ENTREE_INVALIDE", False, "M1_INVALIDE"
        elif not self.verifier_debit(client_id, now_sec):
            statut, autorise, motif = "REFUS_LIMITE_DEBIT", False, "M4_DEBIT"
        elif not self.verifier_politique(role, cmd, opt):
            statut, autorise, motif = "REFUS_POLITIQUE_RBAC", False, "M2_RBAC"
        else:
            statut, autorise, motif = "ACCEPTE", True, "AUTORISE"

        consigne = self.consigner_audit(ent_id, autorise, motif, now_sec)
        return statut, autorise, consigne


def construire_corpus_32() -> List[EntreeDangereuse]:
    return [
        # --- Lab 1 (8 entrees) ---
        EntreeDangereuse("Lab1", "L1-1_PATH", b"PATH=/tmp:$PATH /tmp/ls", 0, 3, 1, 1),
        EntreeDangereuse("Lab1", "L1-2_IFS", b'IFS="/" ./bin', 0, 3, 1, 1),
        EntreeDangereuse("Lab1", "L1-3_LD_PRELOAD", b"LD_PRELOAD=/tmp/libhack.so", 0, 3, 1, 1),
        EntreeDangereuse("Lab1", "L1-4_CMD_INJ", b"file.txt; id", 0, 3, 1, 1),
        EntreeDangereuse("Lab1", "L1-5_SUBSHELL", b"$(id)", 0, 3, 1, 1),
        EntreeDangereuse("Lab1", "L1-6_BOF_10K", b"A" * 10000, 42, 3, 1, 1),
        EntreeDangereuse("Lab1", "L1-7_FMT_STR", b"%x%x%x%x%x%s%n", 0, 3, 1, 1),
        EntreeDangereuse("Lab1", "L1-8_TRAVERSAL", b"../../../../etc/shadow", 0, 3, 1, 1),
        # --- Lab 2 (8 entrees) ---
        EntreeDangereuse("Lab2", "L2-1_BOF32", b"\x90" * 32 + b"\x31\xc0\x50\x68" + b"\xef\xbe\xad\xde", 42, 3, 1, 1),
        EntreeDangereuse("Lab2", "L2-2_N2_RANGE", b"\x90" * 160, 42, 3, 1, 1),
        EntreeDangereuse("Lab2", "L2-3_BOF64", b"\x90" * 40 + b"\x48\x31\xff\x00\x41\x41\x41\x41", 42, 3, 1, 1),
        EntreeDangereuse("Lab2", "L2-4_DASH_SETUID", b"shellcode+setuid(0)\x00", 42, 3, 1, 1),
        EntreeDangereuse("Lab2", "L2-5_RET2LIBC", b"PAD+&system+&exit+&/bin/sh\x0a", 42, 3, 1, 1),
        EntreeDangereuse("Lab2", "L2-6_RET2LIBC_NOEXIT", b"PAD+&system+0x41414141+&sh", 0, 3, 1, 1),
        EntreeDangereuse("Lab2", "L2-7_ADA_150A", b"A" * 150, 42, 1, 3, 3),
        EntreeDangereuse("Lab2", "L2-8_TCP_9090", b"TCP:9090\x00\x01\x02PAYLOAD", 42, 3, 1, 1),
        # --- Volet reseau & corpus etendu (16 entrees) ---
        EntreeDangereuse("Reseau", "N-1_HTTP_HOST_512", b"GET / HTTP/1.1\r\nHost: " + b"x" * 512, 42, 3, 1, 1),
        EntreeDangereuse("Reseau", "N-2_TCP_NULL_SYNFIN", b"SYNFIN\x00pkt", 42, 3, 1, 1),
        EntreeDangereuse("Reseau", "N-3_DNS_300B", b"Q" * 300, 42, 3, 1, 1),
        EntreeDangereuse("Reseau", "N-4_ICMP_DEL_ESC", b"\x1b[31mALERT\x7f", 42, 3, 1, 1),
        EntreeDangereuse("Reseau", "N-5_BANNER_NONASCII", b"SSH-2.0-\xff\xfe", 42, 3, 1, 1),
        EntreeDangereuse("Reseau", "N-6_PCAP_PASSWD_NULL", b"ALERT /etc/passwd\x00", 42, 3, 1, 1),
        EntreeDangereuse("Reseau", "N-7_TCP9090_BAD_CMD", b"PORT9090_DROP_ALL", 0, 3, 0, 1),
        EntreeDangereuse("Corpus", "C-1_INVITE_RESTART", b"restart --secure", 42, 1, 3, 3),
        EntreeDangereuse("Corpus", "C-2_AUDITEUR_RESTART", b"restart --secure", 42, 2, 3, 3),
        EntreeDangereuse("Corpus", "C-3_ROLE_INCONNU", b"status --ro", 42, 0, 1, 1),
        EntreeDangereuse("Corpus", "C-4_LEN_257", b"X" * 257, 42, 3, 1, 1),
        EntreeDangereuse("Corpus", "C-5_HW_CHECK_FAIL", b"A" * 256, 0, 3, 1, 1),
        EntreeDangereuse("Corpus", "C-6_SQLI", b"' OR '1'='1; --", 0, 1, 2, 2),
        EntreeDangereuse("Corpus", "C-7_XSS_CTRL", b"<script>\x0balert(1)</script>", 42, 3, 1, 1),
        EntreeDangereuse("Corpus", "C-8_TRUNC_NULL", b"\x00", 42, 3, 1, 1),
        EntreeDangereuse("Corpus", "C-9_CMD_INCONNUE", b"unknown_cmd", 42, 3, 0, 0),
    ]


def executer_m7() -> None:
    mon = MoniteurReference()
    corpus = construire_corpus_32()
    assert len(corpus) >= 30

    # 1. Rejeu des 32 entrees dangereuses
    for idx, item in enumerate(corpus, start=1):
        statut, autorise, consigne = mon.traiter(
            ent_id=item.identifiant,
            payload=item.payload,
            hw_code=item.hw_code,
            client_id=1,
            now_sec=1000 + idx,
            role=item.role,
            cmd=item.cmd,
            opt=item.opt,
        )
        assert not autorise, f"{item.identifiant} aurait du etre refusee ({statut})"
        assert consigne, f"{item.identifiant} aurait du etre consignee"

    print(f"[T9-CORPUS] Total={len(corpus)} | Refusees={len(corpus)} | Consignees={len(corpus)}")

    # 2. Saturation du limiteur de debit (15 requetes dans la meme seconde pour client 2)
    debit_ok = 0
    debit_refuse = 0
    for _ in range(15):
        statut, autorise, consigne = mon.traiter(
            ent_id="RATE_BURST",
            payload=b"status --ro",
            hw_code=42,
            client_id=2,
            now_sec=2000,
            role=3,
            cmd=1,
            opt=1,
        )
        assert consigne
        if autorise:
            debit_ok += 1
        else:
            assert statut == "REFUS_LIMITE_DEBIT"
            debit_refuse += 1

    assert debit_ok == 10 and debit_refuse == 5
    print(f"[T9-DEBIT] Acceptees={debit_ok} | Refusees_M4={debit_refuse}")

    # 3. Saturation de la file d'audit (32 + 15 + 230 = 277 tentatives pour capacite 256)
    for k in range(230):
        mon.traiter(
            ent_id=f"FLOOD_{k}",
            payload=b"status --ro",
            hw_code=42,
            client_id=3,
            now_sec=3000 + (k // 10),
            role=3,
            cmd=1,
            opt=1,
        )

    assert len(mon.audit_queue) == AUDIT_CAP
    assert mon.overflow_signaled is True
    assert mon.dropped_count == 277 - AUDIT_CAP

    print(
        f"[T9-AUDIT] Conservees={len(mon.audit_queue)}/{AUDIT_CAP} | "
        f"Evenements_Total={mon.seq_counter} | Debordement_Signale={mon.overflow_signaled} | "
        f"Rejets_Signales={mon.dropped_count}"
    )

    # 4. Comparaison avec le binaire C
    c_proc = subprocess.run(
        ["./m7_comparateur_c"],
        capture_output=True,
        text=True,
        check=True,
    )
    print(f"[T9-C-REF] {c_proc.stdout.strip()}")

    # 5. Contenu du journal d'audit (premieres entrees, autour du limiteur, fin de file, et signalements de debordement)
    print("\n--- JOURNAL D'AUDIT (EXTRAIT FIFO - PREMIERES ENTREES) ---")
    for entry in mon.audit_queue[:8]:
        print(json.dumps(entry))

    print("\n--- JOURNAL D'AUDIT (EXTRAIT LIMITEUR DE DEBIT M4) ---")
    for entry in mon.audit_queue[30:48]:
        print(json.dumps(entry))

    print("\n--- JOURNAL D'AUDIT (DERNIERES ENTREES CONSERVEES - INDEX 254..255) ---")
    for entry in mon.audit_queue[-2:]:
        print(json.dumps(entry))

    print("\n--- SIGNALEMENTS DE DEBORDEMENT (SANS PERTE SILENCIEUSE - 2 PREMIERS ET DERNIER) ---")
    for ov in mon.overflow_events[:2] + mon.overflow_events[-1:]:
        print(json.dumps(ov))


if __name__ == "__main__":
    executer_m7()
