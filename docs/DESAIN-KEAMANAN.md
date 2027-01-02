# Desain keamanan & model izin — login_system_php

Status: desain mengikat **sebelum** kode login ditulis (audit #7).
Repo masih placeholder; dokumen ini bukan klaim fitur sudah ada.
Aturan ringkasnya juga ada di `AGENTS.md`; bila bertentangan, dokumen
ini yang dirinci dan `AGENTS.md` diperbarui pada commit yang sama.

## Aktor & peran

| Aktor | Keterangan |
|---|---|
| Tamu (belum login) | Hanya halaman login/daftar/reset; tanpa data pengguna lain |
| Pengguna | Mengelola profil dan data miliknya sendiri |
| Admin | Mengelola pengguna/peran; setiap aksi tercatat di audit log |

Peran disimpan di server (database), tidak pernah dipercaya dari
cookie/form tersembunyi yang bisa diubah klien.

## Matriks izin (minimum)

| Aksi | Tamu | Pengguna | Admin |
|---|---|---|---|
| Login/daftar/reset password sendiri | ya | ya | ya |
| Lihat/ubah profil sendiri | tidak | ya | ya |
| Lihat/ubah data pengguna lain | tidak | **tidak** | ya (tercatat) |
| Ubah peran pengguna | tidak | tidak | ya (tercatat) |
| Hapus akun sendiri | tidak | ya (konfirmasi password) | ya (tercatat) |

Otorisasi diperiksa di server pada **setiap** endpoint berdasarkan
kepemilikan data (ID pemilik dari sesi, bukan ID dari request);
menyembunyikan tombol di UI bukan kontrol keamanan.

## Autentikasi & sesi

- Password: `password_hash()`/`password_verify()` Argon2id (fallback
  bcrypt); dilarang MD5/SHA-1/SHA-256 langsung. Hash di-upgrade saat
  login bila `password_needs_rehash()`.
- Session ID diregenerasi sesudah login dan perubahan hak akses;
  cookie `HttpOnly`, `Secure`, `SameSite=Lax` (atau `Strict` bila
  alurnya memungkinkan); timeout idle dan absolut ditetapkan sebelum
  rilis pertama.
- Token CSRF untuk login, logout, ganti password, dan semua aksi
  pengubah data.
- Rate limiting per akun + per IP pada login/reset, pesan kesalahan
  generik (tidak membocorkan apakah akun terdaftar), tanpa mengunci
  akun secara permanen hanya dari percobaan pihak lain.
- Token reset: acak kriptografis, berumur pendek, sekali pakai,
  disimpan sebagai hash; token lama gugur sesudah reset/ganti password.
- Audit log peristiwa keamanan (login gagal/berhasil, reset, ubah
  peran) **tanpa** password, token, atau secret apa pun.

## Test negatif wajib sebelum rilis pertama

1. Tanpa login, endpoint terproteksi menolak (bukan hanya redirect UI).
2. Peran salah (pengguna biasa ke endpoint admin) ditolak 403.
3. Mengganti ID data milik pengguna lain ditolak (IDOR).
4. Token CSRF hilang/salah ditolak; token reset kedaluwarsa/dipakai
   ulang ditolak.
5. Pesan login gagal sama untuk akun tidak ada vs password salah.
6. Cookie sesi membawa `HttpOnly`/`Secure`/`SameSite`; session ID
   berubah sesudah login.
