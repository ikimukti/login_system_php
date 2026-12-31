# Berkontribusi ke login_system_php

Terima kasih sudah mau membantu. Repo ini placeholder/rencana sistem login
PHP dan per 2026-12-28 belum berisi kode aplikasi, jadi kontribusi paling
berharga saat ini adalah desain keamanan, kerangka awal, dan dokumentasi.

## Sebelum mulai

- Baca `README.md` (status proyek), `AGENTS.md` (aturan keamanan yang
  mengikat untuk sistem login), dan `SECURITY.md` (kanal pelaporan
  kerentanan privat).
- Cek issue terbuka agar tidak dobel; bila temuanmu sudah ada, tambahkan
  komentar pembaruan di issue itu.

## Menulis issue

Pakai template yang tersedia (laporan bug, usulan fitur, audit). Setiap
issue wajib menyertakan bukti yang bisa dicek ulang: path file dan nomor
baris, potongan output perintah, hash commit, atau tautan terkait. Klaim
yang mekanismenya belum terbukti labeli "kandidat" dan sebutkan bukti apa
yang masih kurang. Jangan pernah menempel password, token, atau data
pengguna asli ke issue.

Laporan kerentanan keamanan jangan dibuka sebagai issue publik dengan detail
eksploitasi; hubungi pemilik repo secara privat dulu.

## Mengirim perubahan

- Satu PR = satu tema; jelaskan dampak dan bukti pengujiannya.
- Perintah build/run/test yang kamu tulis harus benar-benar sudah kamu
  jalankan; yang belum, tulis sebagai belum terverifikasi.
- Jangan commit secret, `.env`, dump database, atau data pengguna.
- Lisensi repo ini MIT (lihat `LICENSE`); kontribusi dianggap berlisensi sama.
