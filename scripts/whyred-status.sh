#!/bin/sh
set -eu

printf '%s\n' "=== WHYRED HARDWARE STATUS ==="

found_thermal=0
for zone in /sys/class/thermal/thermal_zone*; do
    [ -r "$zone/temp" ] || continue
    raw=$(cat "$zone/temp" 2>/dev/null || true)
    case "$raw" in
        ""|*[!0-9-]*) continue ;;
    esac
    type=unknown
    [ ! -r "$zone/type" ] || type=$(cat "$zone/type" 2>/dev/null || printf unknown)
    awk -v name="$type" -v value="$raw" 'BEGIN { printf "Temperature %-24s %6.1f C\n", name, value / 1000 }'
    found_thermal=1
done
[ "$found_thermal" -eq 1 ] || printf '%s\n' "Temperature sensors: unavailable"

found_battery=0
for supply in /sys/class/power_supply/*; do
    [ -r "$supply/type" ] || continue
    [ "$(cat "$supply/type" 2>/dev/null || true)" = "Battery" ] || continue
    found_battery=1
    name=$(basename "$supply")
    printf '%s\n' "Battery: $name"
    for field in status capacity; do
        if [ -r "$supply/$field" ]; then
            printf '  %-12s %s\n' "$field" "$(cat "$supply/$field")"
        fi
    done
    if [ -r "$supply/voltage_now" ]; then
        awk -v value="$(cat "$supply/voltage_now")" 'BEGIN { printf "  Voltage      %.3f V\n", value / 1000000 }'
    fi
    if [ -r "$supply/current_now" ]; then
        awk -v value="$(cat "$supply/current_now")" 'BEGIN { printf "  Current      %.0f mA\n", value / 1000 }'
    fi
    if [ -r "$supply/temp" ]; then
        awk -v value="$(cat "$supply/temp")" 'BEGIN { printf "  Battery temp %.1f C\n", value / 10 }'
    fi
done
[ "$found_battery" -eq 1 ] || printf '%s\n' "Battery telemetry: unavailable"

printf '%s\n' "=== END STATUS ==="
