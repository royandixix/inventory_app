# Inventory Management System

Aplikasi **Inventory Management System** berbasis **Laravel** sebagai REST API dan **Flutter** sebagai aplikasi mobile. Proyek ini dibuat untuk memudahkan pengelolaan data barang, mulai dari penambahan, perubahan, penghapusan, hingga pencarian data secara efisien.

---

## 📌 Fitur

* Login pengguna
* Menampilkan daftar barang
* Menambahkan data barang
* Mengubah data barang
* Menghapus data barang
* Pencarian barang
* REST API menggunakan Laravel
* Aplikasi mobile menggunakan Flutter

---

## 🛠️ Teknologi

### Backend

* Laravel
* PHP
* MySQL
* REST API

### Frontend

* Flutter
* Dart

---

## 📂 Struktur Project

```text
inventory-management/
│
├── backend/        # Laravel API
├── frontend/       # Flutter Mobile
└── README.md
```

---

## 🚀 Cara Menjalankan

### 1. Clone Repository

```bash
git clone https://github.com/USERNAME/NAMA-REPOSITORY.git
```

Masuk ke folder project.

```bash
cd NAMA-REPOSITORY
```

---

## Backend (Laravel)

Masuk ke folder backend.

```bash
cd backend
```

Install dependency.

```bash
composer install
```

Salin file konfigurasi.

```bash
cp .env.example .env
```

Generate application key.

```bash
php artisan key:generate
```

Atur konfigurasi database pada file `.env`.

Jalankan migrasi.

```bash
php artisan migrate
```

Jalankan server Laravel.

```bash
php artisan serve
```

Server akan berjalan di:

```
http://127.0.0.1:8000
```

---

## Frontend (Flutter)

Masuk ke folder frontend.

```bash
cd frontend
```

Install dependency.

```bash
flutter pub get
```

Jalankan aplikasi.

```bash
flutter run
```

Pastikan alamat API pada Flutter sudah mengarah ke server Laravel.

---

## 📷 Tampilan Aplikasi

Tambahkan screenshot aplikasi pada bagian ini.

Contoh:

```
docs/
├── login.png
├── dashboard.png
├── add-item.png
└── detail-item.png
```

Kemudian tampilkan di README:

```markdown
![Login](docs/login.png)

![Dashboard](docs/dashboard.png)
```

---

## 👨‍💻 Author

**Setiawan Rerung Allo**

Teknik Informatika

Universitas Dipa Makassar

---

## 📄 Lisensi

Proyek ini dibuat untuk keperluan pembelajaran dan tugas akademik.
