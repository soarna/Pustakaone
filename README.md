# Pustakaone
I Gusti bagus Wiradharma Putra
Tugas Skema Programmer, NIM : 230030055, Aplikasi Perpustakaan Online

Aplikasi perpustakaan digital berbasis web. Pengguna dapat mencari, mengunduh, dan menyimpan buku ke wishlist. Pustakawan dapat mengelola koleksi buku dan pengguna.
**Demo live:** https://pustakaone-production.up.railway.app

## Fitur

- Login & Registrasi akun
- Jelajahi & cari koleksi buku
- Filter buku berdasarkan genre
- Download buku (jika tersedia)
- Wishlist buku favorit
- Dashboard pustakawan (tambah, edit, hapus buku)
- Manajemen pengguna (khusus pustakawan)

---

## 📁 Struktur Proyek

```
pustakaone/
├── client/
│   ├── index.html                  # Halaman utama (SPA)
│   ├── assets/css/style.css        # Stylesheet
│   └── lib/
│       ├── services/
│       │   └── ApiService.js       # HTTP client ke API
│       └── ui/
│           ├── App.js              # Logika utama UI
│           └── ui.js               # Komponen auth
│
└── server/
    ├── index.js                    # Entry point Express
    ├── database.sql                # Skema & data awal
    ├── package.json                # Dependencies
    ├── base/
    │   └── BaseModel.js            # Base class model
    ├── config/
    │   └── db.js                   # Koneksi MySQL
    ├── middleware/
    │   ├── auth.js                 # JWT & role check
    │   └── upload.js               # Upload file (multer)
    ├── models/
    │   ├── BookModel.js
    │   ├── UserModel.js
    │   └── WishlistModel.js
    └── routes/
        ├── auth.js                 # Login, register, profil
        ├── books.js                # CRUD buku
        └── users.js                # Pengguna & wishlist
```

---

## Menjalankan di Lokal

### Prasyarat

Pastikan software berikut sudah terinstall:

- [Node.js](https://nodejs.org) v16 atau lebih baru
- [XAMPP](https://www.apachefriends.org) (untuk MySQL & phpMyAdmin)
- Git

---

### Langkah 1 — Clone Repository

Buka terminal, lalu jalankan:

```bash
git clone https://github.com/soarna/Pustakaone.git
cd Pustakaone
```

---

### Langkah 2 — Setup Database

**1.** Buka **XAMPP Control Panel** → klik **Start** pada **Apache** dan **MySQL**

**2.** Buka browser → akses `http://localhost/phpmyadmin`

**3.** Klik tab **SQL** di bagian atas

**4.** Paste query berikut untuk membuat database:

```sql
CREATE DATABASE IF NOT EXISTS pustakaone_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

**5.** Klik **Go**

**6.** Klik database `pustakaone_db` di sidebar kiri → klik tab **Import**

**7.** Klik **Choose File** → pilih file `server/database.sql` → klik **Go**

---

### Langkah 3 — Install Dependencies

```bash
cd server
npm install
```

---

### Langkah 4 — Jalankan Server

```bash
npm start
```

Jika berhasil, akan muncul:

```
PustakaOne berjalan di http://localhost:3000
Database : Terhubung
```
---

### Langkah 6 — Buka Aplikasi

Buka browser dan akses:

```
http://localhost:3000
```

---

## Akun Default

| Role | Email | Password |
|------|-------|----------|
| Pustakawan (Admin) | admin@pustakaone.com | password |

> Kamu juga bisa mendaftar akun baru sebagai pengguna biasa melalui halaman Daftar.

---

## Cek Koneksi Database

Untuk memastikan server dan database berjalan dengan benar, akses:

```
http://localhost:3000/api/health
```

Jika berhasil akan muncul:

```json
{ "status": "ok", "db": "connected" }
```

---

##  Troubleshooting

**Database gagal terhubung**
- Pastikan XAMPP MySQL sudah dijalankan
- Cek username dan password MySQL di file `.env`
- Pastikan database `pustakaone_db` sudah dibuat dan `database.sql` sudah diimport

**Port 3000 sudah dipakai**
- Tambahkan `PORT=3001` di file `.env`, lalu akses `http://localhost:3001`

**`npm` tidak dikenali**
- Pastikan Node.js sudah terinstall: `node --version`

---

## Pembuat

**I Gusti Bagus Wiradharma Putra**  
230030055 — S1 Sistem Informasi
