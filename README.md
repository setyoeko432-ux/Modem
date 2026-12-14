# Modem — UZ801 / MifiService Hardened Build

Hasil ekstraksi dari `uz801-modem-build (4).zip`, dipush ke GitHub
`setyoeko432-ux/Modem`.

## Struktur

| Path | Isi |
|---|---|
| `MifiService_hardened_signed.apk` | APK MifiService yang sudah di-hardening & di-sign (≈23 MB) |
| `decoded_hardened/` | Hasil decompile APK via apktool (smali, assets web UI Jetty, manifest) |
| `security-src/` | Source Java keamanan `com.mifiservice.security.*` (Auth, Session, Guard, Crypto, dll) |
| `security-tests/` | Unit/e2e test keamanan (Java + Python) |
| `system_mods/` | Modifikasi sistem Qualcomm: `init.qcom.post_boot.sh`, `build.prop`, `hosts`, `dnsmasq_wrapper.sh` |
| `WCNSS_qcom_cfg.ini` | Konfigurasi Wi-Fi Qualcomm |
| `run_gates.sh` | Script runner verifikasi/test |

## Catatan

- Folder `decoded_hardened/` adalah output apktool dan berukuran besar;
  bila hanya butuh source, fokus ke `security-src/` dan `system_mods/`.
- File `__pycache__/` diabaikan via `.gitignore`.
