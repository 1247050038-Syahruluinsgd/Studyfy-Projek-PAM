
    krs {
        bigint id PK
        bigint mahasiswa_id FK
        bigint semester_id FK
        timestamptz tanggal_pengisian
        varchar status
        timestamptz created_at
        timestamptz updated_at
    }

    detail_krs {
        bigint id PK
        bigint krs_id FK
        bigint kelas_kuliah_id FK
        timestamptz created_at
    }
```

## Keterangan

- PK (Primary Key): identitas unik setiap data.
- FK (Foreign Key): penghubung antar tabel.
- Satu akun pengguna dapat memiliki maksimal satu profil mahasiswa.
- Satu program studi dapat menaungi beberapa mahasiswa dan dosen.
- Satu program studi dapat menyediakan beberapa mata kuliah.
- Satu mata kuliah dapat dibuka dalam beberapa kelas.
- Satu dosen dapat mengajar beberapa kelas kuliah.
- Satu semester dapat memiliki beberapa kelas kuliah.
- Satu kelas kuliah dapat memiliki jadwal perkuliahan.
- Satu mahasiswa dapat memiliki KRS pada beberapa semester.
- Satu KRS dapat memiliki beberapa detail mata kuliah.
- Satu kelas kuliah dapat dipilih pada beberapa detail KRS.

## Jumlah Entitas

Total: **10 tabel utama** dengan 12 hubungan antarentitas.
