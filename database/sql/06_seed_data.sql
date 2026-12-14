--
-- PostgreSQL database dump
--

\restrict ZkZSz2Rz8PffiGfe2CcLkyja9WhGj68g7v1FgXWdsYVfcd6Z5OONr7Oqkkk1TS0

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: program_studi; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.program_studi (id, kode_prodi, nama_prodi, jenjang, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 'TI', 'Teknik Informatika', 'S1', '2026-12-13 17:15:36.687923+00', '2026-12-13 17:15:36.687923+00');


--
-- Data for Name: dosen; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.dosen (id, prodi_id, nidn, nama_lengkap, email, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 1, '0000000001', 'Dosen Contoh 1', 'dosen1@example.test', 'aktif', '2026-12-13 17:15:36.687923+00', '2026-12-13 17:15:36.687923+00');
INSERT INTO public.dosen (id, prodi_id, nidn, nama_lengkap, email, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (2, 1, '0000000002', 'Dosen Contoh 2', 'dosen2@example.test', 'aktif', '2026-12-13 17:15:36.687923+00', '2026-12-13 17:15:36.687923+00');


--
-- Data for Name: mata_kuliah; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.mata_kuliah (id, prodi_id, kode_mk, nama_mk, sks, semester_rekomendasi, deskripsi, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'IF101', 'Algoritma dan Pemrograman', 3, 1, NULL, '2026-12-13 17:15:45.240443+00', '2026-12-13 17:15:45.240443+00');
INSERT INTO public.mata_kuliah (id, prodi_id, kode_mk, nama_mk, sks, semester_rekomendasi, deskripsi, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (2, 1, 'IF102', 'Basis Data', 3, 2, NULL, '2026-12-13 17:15:45.240443+00', '2026-12-13 17:15:45.240443+00');
INSERT INTO public.mata_kuliah (id, prodi_id, kode_mk, nama_mk, sks, semester_rekomendasi, deskripsi, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (3, 1, 'IF103', 'Pemrograman Web', 3, 3, NULL, '2026-12-13 17:15:45.240443+00', '2026-12-13 17:15:45.240443+00');
INSERT INTO public.mata_kuliah (id, prodi_id, kode_mk, nama_mk, sks, semester_rekomendasi, deskripsi, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (4, 1, 'IF104', 'Matematika Diskrit', 3, 1, NULL, '2026-12-13 17:15:45.240443+00', '2026-12-13 17:15:45.240443+00');
INSERT INTO public.mata_kuliah (id, prodi_id, kode_mk, nama_mk, sks, semester_rekomendasi, deskripsi, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (5, 1, 'IF105', 'Jaringan Komputer', 3, 3, NULL, '2026-12-13 17:15:45.240443+00', '2026-12-13 17:15:45.240443+00');


--
-- Data for Name: semester; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.semester (id, nama_semester, tahun_ajaran, jenis_semester, tanggal_mulai, tanggal_selesai, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 'Ganjil 2026/2027', '2026/2027', 'Ganjil', '2026-08-01', '2026-12-31', 'aktif', '2026-12-13 17:15:45.240443+00', '2026-12-13 17:15:45.240443+00');


--
-- Data for Name: kelas_kuliah; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.kelas_kuliah (id, mata_kuliah_id, dosen_id, semester_id, nama_kelas, kapasitas, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, 1, 'A', 30, 'dibuka', '2026-12-13 17:16:10.280084+00', '2026-12-13 17:16:10.280084+00');
INSERT INTO public.kelas_kuliah (id, mata_kuliah_id, dosen_id, semester_id, nama_kelas, kapasitas, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (2, 2, 2, 1, 'A', 30, 'dibuka', '2026-12-13 17:16:10.280084+00', '2026-12-13 17:16:10.280084+00');
INSERT INTO public.kelas_kuliah (id, mata_kuliah_id, dosen_id, semester_id, nama_kelas, kapasitas, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (3, 3, 1, 1, 'A', 30, 'dibuka', '2026-12-13 17:16:10.280084+00', '2026-12-13 17:16:10.280084+00');
INSERT INTO public.kelas_kuliah (id, mata_kuliah_id, dosen_id, semester_id, nama_kelas, kapasitas, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (4, 4, 2, 1, 'A', 30, 'dibuka', '2026-12-13 17:16:10.280084+00', '2026-12-13 17:16:10.280084+00');
INSERT INTO public.kelas_kuliah (id, mata_kuliah_id, dosen_id, semester_id, nama_kelas, kapasitas, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (5, 5, 1, 1, 'A', 30, 'dibuka', '2026-12-13 17:16:10.280084+00', '2026-12-13 17:16:10.280084+00');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.users (id, email, password_hash, role, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 'admin@example.test', 'NOT_A_REAL_HASH_ADMIN', 'admin', '2026-12-13 17:15:36.687923+00', '2026-12-13 17:15:36.687923+00');
INSERT INTO public.users (id, email, password_hash, role, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (2, 'mahasiswa1@example.test', 'NOT_A_REAL_HASH_MHS1', 'mahasiswa', '2026-12-13 17:15:36.687923+00', '2026-12-13 17:15:36.687923+00');
INSERT INTO public.users (id, email, password_hash, role, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (3, 'mahasiswa2@example.test', 'NOT_A_REAL_HASH_MHS2', 'mahasiswa', '2026-12-13 17:15:36.687923+00', '2026-12-13 17:15:36.687923+00');


--
-- Data for Name: mahasiswa; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.mahasiswa (id, user_id, prodi_id, nim, nama_lengkap, angkatan, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (2, 3, 1, '000000002', 'Budi Santoso', 2024, 'aktif', '2026-12-13 17:15:36.687923+00', '2026-12-13 17:15:36.687923+00');
INSERT INTO public.mahasiswa (id, user_id, prodi_id, nim, nama_lengkap, angkatan, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 2, 1, '000000001', 'Andi Pratama', 2024, 'aktif', '2026-12-13 17:15:36.687923+00', '2026-12-13 17:18:18.437664+00');


--
-- Data for Name: krs; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.krs (id, mahasiswa_id, semester_id, tanggal_pengisian, status, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, '2026-12-13 17:17:02.889854+00', 'tersimpan', '2026-12-13 17:17:02.889854+00', '2026-12-13 17:17:11.387772+00');


--
-- Data for Name: detail_krs; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.detail_krs (id, krs_id, kelas_kuliah_id, created_at) OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, '2026-12-13 17:17:11.387772+00');
INSERT INTO public.detail_krs (id, krs_id, kelas_kuliah_id, created_at) OVERRIDING SYSTEM VALUE VALUES (2, 1, 2, '2026-12-13 17:17:11.387772+00');
INSERT INTO public.detail_krs (id, krs_id, kelas_kuliah_id, created_at) OVERRIDING SYSTEM VALUE VALUES (3, 1, 3, '2026-12-13 17:17:11.387772+00');


--
-- Data for Name: jadwal_kuliah; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.jadwal_kuliah (id, kelas_kuliah_id, hari, jam_mulai, jam_selesai, ruangan, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'Senin', '08:00:00', '10:30:00', 'Ruang 101', '2026-12-13 17:16:16.072771+00', '2026-12-13 17:16:16.072771+00');
INSERT INTO public.jadwal_kuliah (id, kelas_kuliah_id, hari, jam_mulai, jam_selesai, ruangan, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (2, 2, 'Selasa', '08:00:00', '10:30:00', 'Ruang 102', '2026-12-13 17:16:16.072771+00', '2026-12-13 17:16:16.072771+00');
INSERT INTO public.jadwal_kuliah (id, kelas_kuliah_id, hari, jam_mulai, jam_selesai, ruangan, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (3, 3, 'Rabu', '10:00:00', '12:30:00', 'Lab Komputer 1', '2026-12-13 17:16:16.072771+00', '2026-12-13 17:16:16.072771+00');
INSERT INTO public.jadwal_kuliah (id, kelas_kuliah_id, hari, jam_mulai, jam_selesai, ruangan, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (4, 4, 'Kamis', '08:00:00', '10:30:00', 'Ruang 103', '2026-12-13 17:16:16.072771+00', '2026-12-13 17:16:16.072771+00');
INSERT INTO public.jadwal_kuliah (id, kelas_kuliah_id, hari, jam_mulai, jam_selesai, ruangan, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES (5, 5, 'Jumat', '13:00:00', '15:30:00', 'Lab Komputer 2', '2026-12-13 17:16:16.072771+00', '2026-12-13 17:16:16.072771+00');


--
-- Name: detail_krs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.detail_krs_id_seq', 3, true);


--
-- Name: dosen_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dosen_id_seq', 2, true);


--
-- Name: jadwal_kuliah_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.jadwal_kuliah_id_seq', 5, true);


--
-- Name: kelas_kuliah_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.kelas_kuliah_id_seq', 5, true);


--
-- Name: krs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.krs_id_seq', 1, true);


--
-- Name: mahasiswa_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.mahasiswa_id_seq', 3, true);


--
-- Name: mata_kuliah_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.mata_kuliah_id_seq', 6, true);


--
-- Name: program_studi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.program_studi_id_seq', 1, true);


--
-- Name: semester_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.semester_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 4, true);


--
-- PostgreSQL database dump complete
--

\unrestrict ZkZSz2Rz8PffiGfe2CcLkyja9WhGj68g7v1FgXWdsYVfcd6Z5OONr7Oqkkk1TS0
