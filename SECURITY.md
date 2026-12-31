# Kebijakan keamanan

Repo ini placeholder sistem login PHP dan per 2026-12-28 belum berisi kode
aplikasi, jadi belum ada versi yang didukung untuk pemakaian produksi.

## Melaporkan kerentanan

Jangan membuka issue publik berisi detail eksploitasi, password, token, atau
data pengguna asli. Laporkan secara privat lewat GitHub Private
Vulnerability Reporting:
https://github.com/ikimukti/login_system_php/security/advisories/new
dengan:

- deskripsi masalah dan dampaknya,
- file/baris atau commit terkait,
- langkah reproduksi tanpa data pengguna asli.

## Aturan dasar

- Secret tidak pernah di-commit; secret yang pernah tercommit harus
  dirotasi, bukan cukup dihapus dari commit terbaru.
- Standar keamanan autentikasi yang mengikat ada di `AGENTS.md`.
