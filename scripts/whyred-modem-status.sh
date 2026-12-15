#!/bin/sh
set -u

printf '%s\n' "=== WHYRED MODEM STATUS ==="

if command -v mmcli >/dev/null 2>&1; then
    mmcli -L || true
else
    printf '%s\n' "mmcli: not installed"
fi

if command -v qrtr-lookup >/dev/null 2>&1; then
    qrtr-lookup || true
else
    printf '%s\n' "qrtr-lookup: not installed"
fi

if command -v ip >/dev/null 2>&1; then
    ip -brief link || ip link || true
fi

if command -v dmesg >/dev/null 2>&1; then
    dmesg 2>/dev/null | grep -Ei 'ipa|bam|qrtr|qmi|modem|remoteproc|rmtfs|pd-mapper' | tail -n 80 || true
fi

printf '%s\n' "=== END MODEM STATUS ==="
