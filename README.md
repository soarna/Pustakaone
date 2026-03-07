## I Gusti Bagus Wiradharma Putra
## 230030055
## S1 Sistem Informasi

## Struktur File
pustakaone/
│
├── client/
│   ├── index.html                  # Halaman utama (SPA)
│   ├── assets/css/style.css        # Stylesheet
│   └── lib/
│       ├── services/
│       │   └── ApiService.js       # HTTP client, komunikasi ke API
│       └── ui/
│           ├── App.js              # Logika utama UI dan render halaman
│           └── ui.js               # Komponen auth (login, register, logout)
│
└── server/
    ├── index.js                    # Entry point, setup express
    ├── database.sql                # Skema dan data awal database
    ├── package.json                # Konfigurasi dependencies
    ├── base/
    │   └── BaseModel.js            # Base class untuk semua model (CRUD dasar)
    ├── config/
    │   └── db.js                   # Koneksi pool ke MySQL
    ├── middleware/
    │   ├── auth.js                 # Verifikasi token JWT, cek role
    │   └── upload.js               # Konfigurasi multer untuk upload file
    ├── models/
    │   ├── BookModel.js            # Model buku
    │   ├── UserModel.js            # Model pengguna
    │   └── WishlistModel.js        # Model wishlist
    └── routes/
        ├── auth.js                 # Endpoint login, register, profil
        ├── books.js                # Endpoint CRUD buku, upload cover
        └── users.js                # Endpoint pengguna dan wishlist
```
## Cara run dengan Local
    --> Aktifkan XAMPP Apache dan MySQL
    --> Import server/database.sql ke MySQL
    --> Masuk ke folder server, jalankan npm install
    --> Jalankan server dengan npm start
    --> Buka browser ke http://localhost:3000

Akun default: admin@pustakaone.com / password