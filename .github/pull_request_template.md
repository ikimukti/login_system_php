## Ringkasan

<!-- Satu PR = satu tema. Tautkan issue terkait. -->

## Bukti pengujian

<!-- Perintah persis yang benar-benar dijalankan + hasilnya.
     Yang belum dijalankan tulis sebagai belum terverifikasi. -->

## Checklist keamanan autentikasi

- [ ] Password hanya hash kuat (`password_hash`/`password_verify`), bukan MD5/SHA langsung
- [ ] Session ID diregenerasi setelah login/ubah hak; cookie HttpOnly+Secure+SameSite
- [ ] Token CSRF untuk form pengubah data (login/logout/ganti password)
- [ ] Rate limiting login + pesan kesalahan generik
- [ ] Otorisasi diperiksa di server untuk setiap endpoint
- [ ] Tidak ada secret, `.env`, dump database, atau data pengguna asli di PR ini

<!-- Centang yang relevan; yang tidak relevan jelaskan alasannya. -->
