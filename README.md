# login_system_php

Placeholder/rencana sistem login berbasis PHP.

## Status

**Belum ada kode aplikasi.** Per audit 2026-12-28 repo ini hanya berisi
`.gitignore` dan `.woodpecker.yaml` (CI smoke); belum ada kode PHP,
`composer.json`, test, skema database, maupun cara menjalankan yang terbukti.
Jangan memakai repo ini untuk autentikasi produksi.

Nama repo menyatakan tujuan akhirnya (sistem login PHP), tetapi statusnya
saat ini placeholder. Keputusan apakah repo ini akan diisi, diarsipkan, atau
diganti namanya ada di tangan pemilik.

## Tujuan yang direncanakan

Sistem login PHP yang aman. Fondasi keamanan yang harus ditetapkan sebelum
kode ditulis (password hashing, session, CSRF, rate limiting, reset password,
otorisasi) dilacak sebagai issue audit di repo ini.

## Cara menjalankan

Belum bisa dijalankan — belum ada aplikasi dan belum ada perintah
build/run/test yang terverifikasi. Bagian ini wajib diperbarui dengan perintah
yang benar-benar terbukti begitu kode pertama masuk.

## Struktur saat ini

- `.woodpecker.yaml` — CI smoke lokal (hanya `echo` dan `ls -la`; belum
  memeriksa kode PHP apa pun).
- `.gitignore` — pola abaikan stack PHP.
- `AGENTS.md`, `CONTRIBUTING.md`, `.github/ISSUE_TEMPLATE/` — tata kelola
  kontribusi dan pelaporan.

## Lisensi

MIT — lihat [LICENSE](LICENSE).
