# Xiaomi Redmi Note 5 Pro (xiaomi-whyred) — fitur yang dipakai untuk server headless

Sumber status: screenshot wiki nura (fitur berstatus *Works*).
Sumber konfigurasi device: `deviceinfo` dan `APKBUILD` yang diberikan pemilik repo (pkgver=5, pkgrel=1).

Status verifikasi:
- **verified** = sudah dicek di file sumber yang tersedia
- **unverified** = belum dicek; akan divalidasi saat CI berjalan atau setelah flash

## Fitur yang dipakai

| Kategori | Fitur | Status (wiki nura) | Verifikasi |
|---|---|---|---|
| Features | Flashing | Works | unverified (fastboot, lihat `deviceinfo`) |
| Features | USB Networking | Works | unverified (tidak ada `deviceinfo_usb_*` di `deviceinfo`; default dari paket base) |
| Features | Internal storage | Works | unverified |
| Features | SD card | Works | unverified (`deviceinfo_external_storage="true"`) |
| Features | Battery | Works | unverified |
| Features | 3D Acceleration | Works | unverified |
| Features | Wi-Fi | Works | unverified; diatur manual setelah flash |
| Features | Bluetooth | Works | unverified |
| Features | FDE | Works | unverified |
| Features | Accelerometer | Works | unverified |
| Features | Haptics | Works | unverified |
| U-Boot | Secondary Bootloader | Works | unverified |
| U-Boot | Internal Storage | Works | unverified |
| U-Boot | SD card | Works | unverified |
| U-Boot | USB Peripheral | Works | unverified |
| U-Boot | Buttons | Works | unverified |

## Dikecualikan dari penggunaan

- **Layar dan touchscreen** (permintaan pemilik): Screen, Touchscreen, U-Boot Display.
  Catatan: driver `panel-tianma-td4310`, `rmi_core`, dan `rmi_i2c` tetap ada di `modules-initfs` karena dimuat saat initramfs. Menghapusnya tanpa pengujian bisa membuat boot gagal.
- **Status Partial** (tidak dipakai): Magnetometer, Ambient Light, Proximity, Mainline (U-Boot).
- **Status Broken** (tidak dipakai): Audio, Camera, Camera Flash, GPS, Calls, SMS, Mobile data, USB OTG, HDMI/DP, Primary Bootloader, USB Host.

## Akses

- SSH via USB (utama) dan Wi-Fi (sekunder, diatur manual setelah login pertama).
- User: `giebux`. Password diambil dari GitHub Secret `PMOS_PASSWORD` saat build, dan harus diganti setelah login pertama.

## Catatan

- Kernel yang dipakai: `linux-postmarketos-qcom-sdm660` (dari `APKBUILD`). Status Mainline *Partial* di wiki tidak berlaku untuk kernel ini.
- Di v26.06, kernel cmdline kustom sebaiknya diletakkan di `/etc/kernel-cmdline.d/`. Saat ini tidak ada cmdline kustom di repo ini.
