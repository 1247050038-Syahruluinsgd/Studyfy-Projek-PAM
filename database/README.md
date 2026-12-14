# Database KRS — Studyfy

## Deskripsi

Database ini digunakan untuk mendukung sistem Kartu Rencana Studi (KRS) pada aplikasi Studyfy.

Database dirancang menggunakan PostgreSQL 16 untuk mengelola data pengguna, mahasiswa, dosen, mata kuliah, kelas, jadwal perkuliahan, dan pengisian KRS.

## Teknologi

- PostgreSQL 16
- SQL
- pgAdmin 4
- Docker

## Struktur Database

Database terdiri dari 10 tabel utama:

1. `users` — menyimpan akun pengguna dan hak akses.
2. `program_studi` — menyimpan data program studi.
3. `mahasiswa` — menyimpan data mahasiswa.
4. `dosen` — menyimpan data dosen.
5. `mata_kuliah` — menyimpan data mata kuliah.
6. `semester` — menyimpan informasi semester akademik.
7. `kelas_kuliah` — menyimpan kelas yang ditawarkan.
8. `jadwal_kuliah` — menyimpan jadwal perkuliahan.
9. `krs` — menyimpan data pengisian KRS mahasiswa.
10. `detail_krs` — menyimpan mata kuliah yang dipilih dalam KRS.

## Fitur Database

- Primary Key dan Foreign Key untuk mengatur relasi antar tabel.
- Constraint untuk membantu menjaga validitas data.
- Index untuk membantu performa pencarian.
- Function dan trigger untuk memperbarui kolom `updated_at`.
- View untuk menampilkan informasi jadwal, KRS mahasiswa, dan ringkasan KRS.

## Struktur Folder

```text
database/
├── docs/
│   └── ERD_KRS.md
├── sql/
│   ├── 01_create_tables.sql
│   └── 06_seed_data.sql
└── README.md
```

## Entity Relationship Diagram (ERD)

Dokumentasi ERD tersedia pada:

`docs/ERD_KRS.md`

## Cara Menjalankan Database

Pastikan PostgreSQL 16 sudah tersedia dan database tujuan sudah dibuat.

Jalankan file SQL secara berurutan:

1. `01_create_tables.sql` untuk membuat tabel, relasi, function, trigger, index, dan view.
2. `06_seed_data.sql` untuk memasukkan data contoh.

Contoh perintah menggunakan psql:

```bash
psql -v ON_ERROR_STOP=1 -U username -d nama_database -f database/sql/01_create_tables.sql

psql -v ON_ERROR_STOP=1 -U username -d nama_database -f database/sql/06_seed_data.sql
```

Ganti `username` dan `nama_database` sesuai konfigurasi PostgreSQL yang digunakan.

## Arsitektur Sistem

Aplikasi Android berkomunikasi dengan backend/API. Backend kemudian mengakses database PostgreSQL untuk mengelola data KRS.

**Catatan:** Aplikasi Android tidak terhubung langsung ke PostgreSQL. Komunikasi dilakukan melalui backend/API.

## Catatan Data Contoh

File `06_seed_data.sql` berisi data contoh untuk kebutuhan pengujian dan pengembangan.

Data akun di dalamnya menggunakan identitas dummy dan placeholder hash password. Data tersebut bukan akun login siap pakai. Backend perlu menyediakan hash password yang valid sebelum akun digunakan untuk autentikasi.