# login_system_php

Placeholder/rencana sistem login berbasis PHP.

## Status

**Belum ada kode aplikasi.** Per audit 2026-12-31 repo ini berisi dokumen
tata kelola (README, AGENTS, CONTRIBUTING, SECURITY, LICENSE, template
issue/PR), `.gitignore`, dan CI Woodpecker pemeriksa invariant; belum ada
kode PHP, `composer.json`, test aplikasi, skema database, maupun cara
menjalankan yang terbukti. Jangan memakai repo ini untuk autentikasi
produksi.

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

- `.woodpecker.yaml` + `scripts/check.sh` — CI Woodpecker: pemeriksa
  invariant repo + step `php-lint` (php:8.2-alpine) yang me-lint setiap
  file PHP begitu kode pertama masuk; `composer.json` yang masuk tanpa
  gate composer/test membuat CI gagal keras (issue #6).
- `.gitignore` — pola abaikan stack PHP, secret, dan database lokal.
- `AGENTS.md` — aturan keamanan autentikasi yang mengikat.
- `CONTRIBUTING.md` — cara berkontribusi dan menulis issue berbukti.
- `SECURITY.md` — kebijakan + kanal pelaporan kerentanan privat.
- `.github/ISSUE_TEMPLATE/`, `.github/pull_request_template.md`,
  `.github/CODEOWNERS` — template dan kepemilikan review.

## Lisensi

MIT — lihat [LICENSE](LICENSE).

## Persiapan dependensi/test/deploy (interim)

Belum ada stack yang diputuskan, jadi belum ada `composer.json` yang
dikarang. Yang sudah disiapkan sebelum kode pertama: desain keamanan
mengikat di `docs/DESAIN-KEAMANAN.md`, `.env.example` (nama variabel
saja), CI pemeriksa invariant + php-lint, dan aturan bahwa
`composer.json` yang masuk wajib disertai `composer.lock`, test
login/logout/session/CSRF/rate-limit, dan perintah jalan/deploy yang
terbukti — CI gagal keras bila manifest masuk tanpa gate itu.
Versi PHP/ekstensi/database final menunggu keputusan pemilik bersama
status placeholder (issue #5/#8).
