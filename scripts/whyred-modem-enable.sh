#!/bin/sh
set -u

if [ "$(id -u)" -ne 0 ]; then
    printf '%s\n' "Run as root: sudo whyred-modem-enable"
    exit 1
fi

printf '%s\n' "Enabling experimental Qualcomm modem services."
printf '%s\n' "This does not guarantee LTE data support. The IPA v2.6L kernel path is still experimental."

failed=0
found=0
for service in qrtr-ns rmtfs pd-mapper tqftpserv msm-modem-uim-selection modemmanager; do
    init_script="/etc/init.d/$service"

    if [ ! -x "$init_script" ]; then
        printf 'SKIP: %s init script is not installed\n' "$service"
        continue
    fi

    found=1
    if ! rc-update add "$service" default; then
        printf 'FAIL: could not enable %s\n' "$service"
        failed=1
        continue
    fi

    if rc-service "$service" start; then
        printf 'STARTED: %s\n' "$service"
    else
        printf 'FAIL: could not start %s\n' "$service"
        failed=1
    fi
done

printf '%s\n' "Run: whyred-modem-status"
if [ "$found" -eq 0 ]; then
    printf '%s\n' "No Qualcomm modem OpenRC services were found."
    exit 1
fi
if [ "$failed" -ne 0 ]; then
    printf '%s\n' "One or more modem services failed. USB SSH should remain the recovery path."
    exit 1
fi
