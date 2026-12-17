# Clean installation and partition safety — Xiaomi Redmi Note 5 Pro (whyred)

## Target

This device is intended to run Nura v26.06 exclusively. The final installation may remove the Android/MIUI operating system, Android applications, user files, and old Android data partitions. Dual boot is not a requirement.

This does **not** authorize erasing the entire physical flash or every partition.

## Partitions that must be protected

Before any write or erase operation, identify and preserve the device-specific modem calibration and identity partitions, including (where present):

- `persist`
- `modemst1`
- `modemst2`
- `fsg`

Also preserve bootloader, secure-boot, device-unlock, and provisioning partitions unless an authoritative Whyred-specific installation procedure explicitly requires otherwise. Do not assume that a partition with an unfamiliar name is disposable.

A clean OS installation does not require deleting modem calibration. Losing these partitions can permanently damage radio calibration, device identity, or boot/recovery capability.

## Prohibited operations

Do not run any of the following:

- `fastboot erase all`
- raw whole-device writes to the eMMC/UFS/LUN
- scripts that iterate over and erase every partition
- repartitioning or changing the Android partition table
- flashing images from the reference fork onto this Nura installation

Do not use generic Redmi Note 5/Note 5 Pro instructions without verifying the exact codename `whyred`, bootloader mode, partition map, and image format.

## Required pre-flash evidence

Before producing a flash command or authorizing a flash:

1. Read the exact `deviceinfo` and `APKBUILD` from the same Nura `v26.06` pmaports revision used by the build.
2. Record the device's actual fastboot variables and partition names.
3. Match every intended image to the exact partition selected by Nura's Whyred device package.
4. Identify which partitions contain Android user data and which contain modem calibration, bootloader, or device provisioning data.
5. Back up the protected partitions and verify the backup files are non-empty and have recorded hashes.
6. Verify the boot image and rootfs artifacts against the build's SHA256 manifest.

If any partition mapping is ambiguous, stop. Do not substitute a guessed partition name or flash command.

## Clean-install policy

The eventual install should replace the Android operating system and user data only where the official Nura Whyred device package directs. The partition table must remain unchanged unless the official device-specific procedure explicitly says otherwise.

The install procedure must retain a recovery route through fastboot. The first boot must be tested with USB networking and SSH before relying on Wi-Fi.

## First-boot acceptance checks

- The phone boots Nura v26.06 to the console.
- USB NCM is enumerated. The standard postmarketOS USB-network defaults are device `172.16.42.1` and host `172.16.42.2`; confirm these addresses on the actual Nura boot because device-specific overrides can change them.
- If host DHCP does not configure the link, assign `172.16.42.2/16` to the host-side USB network interface, then test the device at `172.16.42.1`.
- SSH starts automatically and accepts the configured non-root account.
- Wi-Fi can be scanned, configured, connected, and repaired through `nmcli`.
- Temperature and power-supply values are readable through sysfs and the `whyred-health` utility.
- Reboot does not remove the network configuration or disable SSH.

These checks require physical device testing. Passing a build workflow only proves that expected files and metadata exist in the generated image; it does not prove that the hardware works.

## Out of scope

Internal 4G/LTE data support is intentionally excluded. Do not add modem packages, modem boot services, or modem-specific kernel changes to this build unless a separate, independently verified requirement is approved.
