# AGENTS.md — login_system_php

Panduan untuk agen AI dan kontributor manusia di repo ini.

## Keadaan repo

- Placeholder/rencana sistem login PHP. Per 2026-12-28 belum ada kode PHP,
  `composer.json`, test, atau cara menjalankan yang terverifikasi.
- Jangan mengklaim fitur login sudah ada. Jangan mengarang perintah
  build/run/test; perintah yang belum dijalankan wajib ditulis sebagai
  "belum terverifikasi".
- File yang ada: `.woodpecker.yaml` + `scripts/check.sh` (CI pemeriksa
  invariant), `.gitignore` (stack PHP/secret/database), `README.md`,
  `LICENSE` (MIT), `CONTRIBUTING.md`, `SECURITY.md` (kanal pelaporan
  kerentanan privat), template issue/PR dan CODEOWNERS di `.github/`.

## Aturan keamanan (mengikat sebelum kode login ditulis)

- Password hanya disimpan sebagai hash kuat (`password_hash()` /
  `password_verify()`, Argon2id atau bcrypt). Dilarang MD5/SHA-1/SHA-256
  langsung untuk password.
- Regenerasi session ID setelah login dan perubahan hak akses; cookie
  `HttpOnly`, `Secure`, `SameSite`.
- Token CSRF untuk form login, logout, ganti password, dan aksi pengubah data.
- Rate limiting percobaan login dan pesan kesalahan generik (jangan
  membocorkan apakah akun terdaftar).
- Token reset password: acak, berumur pendek, sekali pakai, disimpan hashed.
- Otorisasi diperiksa di server untuk setiap endpoint, bukan hanya
  menyembunyikan tombol/menu.
- Secret tidak pernah di-commit: `.env` dan varian lokalnya sudah diabaikan
  `.gitignore`; sediakan `.env.example` hanya berisi nama variabel tanpa
  nilai rahasia. Secret yang pernah tercommit harus dirotasi, bukan cukup
  dihapus dari commit terbaru.

## Cara bekerja

- Satu perubahan = satu tema yang jelas; sertakan bukti (file/baris, output
  perintah, hasil test) di issue/PR.
- Begitu kode PHP masuk: tambahkan `composer.json` (+ `composer.lock` untuk
  aplikasi), lint `php -l`, test otomatis, dan perbarui CI serta README
  dengan perintah yang terbukti jalan.
- Jangan mengubah LICENSE yang sudah ada tanpa keputusan pemilik.
