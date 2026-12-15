# Whyred headless server: first boot

## USB Ethernet and SSH

Connect the phone to a Linux PC with a data-capable USB cable. The expected USB network is:

- Phone: \`172.16.42.1\`
- PC: \`172.16.42.2\`

Connect over SSH:

\`\`\`sh
ssh giebux@172.16.42.1
\`\`\`

The SSH server is configured to start at boot. Password login uses the temporary GitHub Actions secret \`WHYRED_BOOTSTRAP_PASSWORD\`. pmbootstrap warns that this value may be written in plaintext to its build log. Do not use an important password; change it with \`passwd\` after the first login.

If the PC does not create a USB network interface, the NCM gadget function or its initramfs setup did not activate. Do not assume SSH-over-USB works until tested on the phone.

## Wi-Fi configuration from CLI

NetworkManager is enabled at boot. The bundled home Wi-Fi profile is generated only when the GitHub Actions secrets \`WIFI_SSID\` and \`WIFI_PASSWORD\` are present.

To scan and connect manually:

\`\`\`sh
nmcli device wifi list
nmcli device wifi connect "SSID" password "PASSWORD" ifname wlan0
nmcli connection show
\`\`\`

The USB interface is excluded from NetworkManager management so it remains the recovery path.

## Temperature and battery

Run:

\`\`\`sh
whyred-status
\`\`\`

The command reads Linux thermal zones and power-supply sysfs. A missing reading means the running kernel did not expose that sensor; it is not replaced with an estimate.

## Experimental Qualcomm modem stack

The image includes ModemManager and Qualcomm userspace support packages. The modem services are deliberately not enabled automatically because IPA v2.6L support in the current mainline kernel is still experimental.

After USB SSH is confirmed, an explicit test can be started with:

\`\`\`sh
sudo whyred-modem-enable
whyred-modem-status
mmcli -L
\`\`\`

LTE data is not considered working until the modem registers on the operator network and a real data connection passes traffic. Telephony and SMS are outside this project's requirements.

The kernel IPA v2.6L patch series is still under upstream review and has unresolved review findings. Installing the userspace stack alone does not provide the missing kernel data path.
