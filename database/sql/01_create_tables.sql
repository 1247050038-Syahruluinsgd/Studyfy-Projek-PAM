--
-- PostgreSQL database dump
--

\restrict gtmw1el4lxiRVS8Wt950gxPngqo9X1sbAbt1e1ATHmHrcVs6MW7rhzsP6YRTcJC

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
-- Name: update_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: detail_krs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.detail_krs (
    id bigint NOT NULL,
    krs_id bigint NOT NULL,
    kelas_kuliah_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: detail_krs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.detail_krs ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.detail_krs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dosen; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dosen (
    id bigint NOT NULL,
    prodi_id bigint NOT NULL,
    nidn character varying(20) NOT NULL,
    nama_lengkap character varying(100) NOT NULL,
    email character varying(100),
    status character varying(20) DEFAULT 'aktif'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT dosen_status_check CHECK (((status)::text = ANY ((ARRAY['aktif'::character varying, 'nonaktif'::character varying])::text[])))
);


--
-- Name: dosen_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dosen ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.dosen_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: jadwal_kuliah; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jadwal_kuliah (
    id bigint NOT NULL,
    kelas_kuliah_id bigint NOT NULL,
    hari character varying(10) NOT NULL,
    jam_mulai time without time zone NOT NULL,
    jam_selesai time without time zone NOT NULL,
    ruangan character varying(50) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT jadwal_kuliah_check CHECK ((jam_selesai > jam_mulai)),
    CONSTRAINT jadwal_kuliah_hari_check CHECK (((hari)::text = ANY ((ARRAY['Senin'::character varying, 'Selasa'::character varying, 'Rabu'::character varying, 'Kamis'::character varying, 'Jumat'::character varying, 'Sabtu'::character varying, 'Minggu'::character varying])::text[])))
);


--
-- Name: jadwal_kuliah_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.jadwal_kuliah ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.jadwal_kuliah_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: kelas_kuliah; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kelas_kuliah (
    id bigint NOT NULL,
    mata_kuliah_id bigint NOT NULL,
    dosen_id bigint NOT NULL,
    semester_id bigint NOT NULL,
    nama_kelas character varying(10) NOT NULL,
    kapasitas smallint NOT NULL,
    status character varying(20) DEFAULT 'dibuka'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT kelas_kuliah_kapasitas_check CHECK ((kapasitas > 0)),
    CONSTRAINT kelas_kuliah_status_check CHECK (((status)::text = ANY ((ARRAY['dibuka'::character varying, 'ditutup'::character varying])::text[])))
);


--
-- Name: kelas_kuliah_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.kelas_kuliah ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.kelas_kuliah_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: krs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.krs (
    id bigint NOT NULL,
    mahasiswa_id bigint NOT NULL,
    semester_id bigint NOT NULL,
    tanggal_pengisian timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status character varying(20) DEFAULT 'draft'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT krs_status_check CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'tersimpan'::character varying])::text[])))
);


--
-- Name: krs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.krs ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.krs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: mahasiswa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mahasiswa (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    prodi_id bigint NOT NULL,
    nim character varying(20) NOT NULL,
    nama_lengkap character varying(100) NOT NULL,
    angkatan smallint NOT NULL,
    status character varying(20) DEFAULT 'aktif'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT mahasiswa_angkatan_check CHECK (((angkatan >= 1900) AND (angkatan <= 2100))),
    CONSTRAINT mahasiswa_status_check CHECK (((status)::text = ANY ((ARRAY['aktif'::character varying, 'cuti'::character varying, 'nonaktif'::character varying, 'lulus'::character varying])::text[])))
);


--
-- Name: mahasiswa_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.mahasiswa ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.mahasiswa_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: mata_kuliah; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mata_kuliah (
    id bigint NOT NULL,
    prodi_id bigint NOT NULL,
    kode_mk character varying(20) NOT NULL,
    nama_mk character varying(100) NOT NULL,
    sks smallint NOT NULL,
    semester_rekomendasi smallint,
    deskripsi text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT mata_kuliah_semester_rekomendasi_check CHECK (((semester_rekomendasi >= 1) AND (semester_rekomendasi <= 14))),
    CONSTRAINT mata_kuliah_sks_check CHECK (((sks >= 1) AND (sks <= 6)))
);


--
-- Name: mata_kuliah_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.mata_kuliah ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.mata_kuliah_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: program_studi; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.program_studi (
    id bigint NOT NULL,
    kode_prodi character varying(20) NOT NULL,
    nama_prodi character varying(100) NOT NULL,
    jenjang character varying(10) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT program_studi_jenjang_check CHECK (((jenjang)::text = ANY ((ARRAY['D3'::character varying, 'D4'::character varying, 'S1'::character varying, 'S2'::character varying, 'S3'::character varying])::text[])))
);


--
-- Name: program_studi_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.program_studi ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.program_studi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: semester; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.semester (
    id bigint NOT NULL,
    nama_semester character varying(30) NOT NULL,
    tahun_ajaran character varying(9) NOT NULL,
    jenis_semester character varying(10) NOT NULL,
    tanggal_mulai date NOT NULL,
    tanggal_selesai date NOT NULL,
    status character varying(20) DEFAULT 'akan_datang'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT semester_check CHECK ((tanggal_selesai > tanggal_mulai)),
    CONSTRAINT semester_jenis_semester_check CHECK (((jenis_semester)::text = ANY ((ARRAY['Ganjil'::character varying, 'Genap'::character varying])::text[]))),
    CONSTRAINT semester_status_check CHECK (((status)::text = ANY ((ARRAY['aktif'::character varying, 'selesai'::character varying, 'akan_datang'::character varying])::text[])))
);


--
-- Name: semester_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.semester ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.semester_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    email character varying(100) NOT NULL,
    password_hash character varying(255) NOT NULL,
    role character varying(20) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['admin'::character varying, 'mahasiswa'::character varying])::text[])))
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.users ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: v_jadwal_kuliah; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_jadwal_kuliah AS
 SELECT kk.id AS kelas_id,
    mk.kode_mk,
    mk.nama_mk,
    mk.sks,
    kk.nama_kelas,
    d.nidn,
    d.nama_lengkap AS nama_dosen,
    s.nama_semester,
    kk.kapasitas,
    kk.status AS status_kelas,
    jk.hari,
    jk.jam_mulai,
    jk.jam_selesai,
    jk.ruangan
   FROM ((((public.kelas_kuliah kk
     JOIN public.mata_kuliah mk ON ((mk.id = kk.mata_kuliah_id)))
     JOIN public.dosen d ON ((d.id = kk.dosen_id)))
     JOIN public.semester s ON ((s.id = kk.semester_id)))
     JOIN public.jadwal_kuliah jk ON ((jk.kelas_kuliah_id = kk.id)));


--
-- Name: v_krs_mahasiswa; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_krs_mahasiswa AS
 SELECT k.id AS krs_id,
    m.nim,
    m.nama_lengkap AS nama_mahasiswa,
    s.nama_semester,
    k.status AS status_krs,
    mk.kode_mk,
    mk.nama_mk,
    mk.sks,
    kk.nama_kelas,
    d.nama_lengkap AS nama_dosen,
    jk.hari,
    jk.jam_mulai,
    jk.jam_selesai,
    jk.ruangan
   FROM (((((((public.krs k
     JOIN public.mahasiswa m ON ((m.id = k.mahasiswa_id)))
     JOIN public.semester s ON ((s.id = k.semester_id)))
     JOIN public.detail_krs dk ON ((dk.krs_id = k.id)))
     JOIN public.kelas_kuliah kk ON ((kk.id = dk.kelas_kuliah_id)))
     JOIN public.mata_kuliah mk ON ((mk.id = kk.mata_kuliah_id)))
     JOIN public.dosen d ON ((d.id = kk.dosen_id)))
     LEFT JOIN public.jadwal_kuliah jk ON ((jk.kelas_kuliah_id = kk.id)));


--
-- Name: v_ringkasan_krs; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ringkasan_krs AS
 SELECT k.id AS krs_id,
    m.nim,
    m.nama_lengkap AS nama_mahasiswa,
    s.nama_semester,
    k.status AS status_krs,
    count(dk.id) AS jumlah_mata_kuliah,
    COALESCE(sum(mk.sks), (0)::bigint) AS total_sks
   FROM (((((public.krs k
     JOIN public.mahasiswa m ON ((m.id = k.mahasiswa_id)))
     JOIN public.semester s ON ((s.id = k.semester_id)))
     LEFT JOIN public.detail_krs dk ON ((dk.krs_id = k.id)))
     LEFT JOIN public.kelas_kuliah kk ON ((kk.id = dk.kelas_kuliah_id)))
     LEFT JOIN public.mata_kuliah mk ON ((mk.id = kk.mata_kuliah_id)))
  GROUP BY k.id, m.nim, m.nama_lengkap, s.nama_semester, k.status;


--
-- Name: detail_krs detail_krs_krs_id_kelas_kuliah_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detail_krs
    ADD CONSTRAINT detail_krs_krs_id_kelas_kuliah_id_key UNIQUE (krs_id, kelas_kuliah_id);


--
-- Name: detail_krs detail_krs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detail_krs
    ADD CONSTRAINT detail_krs_pkey PRIMARY KEY (id);


--
-- Name: dosen dosen_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dosen
    ADD CONSTRAINT dosen_email_key UNIQUE (email);


--
-- Name: dosen dosen_nidn_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dosen
    ADD CONSTRAINT dosen_nidn_key UNIQUE (nidn);


--
-- Name: dosen dosen_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dosen
    ADD CONSTRAINT dosen_pkey PRIMARY KEY (id);


--
-- Name: jadwal_kuliah jadwal_kuliah_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jadwal_kuliah
    ADD CONSTRAINT jadwal_kuliah_pkey PRIMARY KEY (id);


--
-- Name: kelas_kuliah kelas_kuliah_mata_kuliah_id_semester_id_nama_kelas_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kelas_kuliah
    ADD CONSTRAINT kelas_kuliah_mata_kuliah_id_semester_id_nama_kelas_key UNIQUE (mata_kuliah_id, semester_id, nama_kelas);


--
-- Name: kelas_kuliah kelas_kuliah_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kelas_kuliah
    ADD CONSTRAINT kelas_kuliah_pkey PRIMARY KEY (id);


--
-- Name: krs krs_mahasiswa_id_semester_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.krs
    ADD CONSTRAINT krs_mahasiswa_id_semester_id_key UNIQUE (mahasiswa_id, semester_id);


--
-- Name: krs krs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.krs
    ADD CONSTRAINT krs_pkey PRIMARY KEY (id);


--
-- Name: mahasiswa mahasiswa_nim_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mahasiswa
    ADD CONSTRAINT mahasiswa_nim_key UNIQUE (nim);


--
-- Name: mahasiswa mahasiswa_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mahasiswa
    ADD CONSTRAINT mahasiswa_pkey PRIMARY KEY (id);


--
-- Name: mahasiswa mahasiswa_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mahasiswa
    ADD CONSTRAINT mahasiswa_user_id_key UNIQUE (user_id);


--
-- Name: mata_kuliah mata_kuliah_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mata_kuliah
    ADD CONSTRAINT mata_kuliah_pkey PRIMARY KEY (id);


--
-- Name: mata_kuliah mata_kuliah_prodi_id_kode_mk_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mata_kuliah
    ADD CONSTRAINT mata_kuliah_prodi_id_kode_mk_key UNIQUE (prodi_id, kode_mk);


--
-- Name: program_studi program_studi_kode_prodi_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.program_studi
    ADD CONSTRAINT program_studi_kode_prodi_key UNIQUE (kode_prodi);


--
-- Name: program_studi program_studi_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.program_studi
    ADD CONSTRAINT program_studi_pkey PRIMARY KEY (id);


--
-- Name: semester semester_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.semester
    ADD CONSTRAINT semester_pkey PRIMARY KEY (id);


--
-- Name: semester semester_tahun_ajaran_jenis_semester_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.semester
    ADD CONSTRAINT semester_tahun_ajaran_jenis_semester_key UNIQUE (tahun_ajaran, jenis_semester);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_detail_krs_kelas; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_detail_krs_kelas ON public.detail_krs USING btree (kelas_kuliah_id);


--
-- Name: idx_dosen_prodi; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dosen_prodi ON public.dosen USING btree (prodi_id);


--
-- Name: idx_jadwal_kelas; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_jadwal_kelas ON public.jadwal_kuliah USING btree (kelas_kuliah_id);


--
-- Name: idx_kelas_dosen; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_kelas_dosen ON public.kelas_kuliah USING btree (dosen_id);


--
-- Name: idx_kelas_mata_kuliah; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_kelas_mata_kuliah ON public.kelas_kuliah USING btree (mata_kuliah_id);


--
-- Name: idx_kelas_semester; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_kelas_semester ON public.kelas_kuliah USING btree (semester_id);


--
-- Name: idx_krs_mahasiswa; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_krs_mahasiswa ON public.krs USING btree (mahasiswa_id);


--
-- Name: idx_krs_semester; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_krs_semester ON public.krs USING btree (semester_id);


--
-- Name: idx_mahasiswa_prodi; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mahasiswa_prodi ON public.mahasiswa USING btree (prodi_id);


--
-- Name: idx_mata_kuliah_prodi; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mata_kuliah_prodi ON public.mata_kuliah USING btree (prodi_id);


--
-- Name: dosen trg_dosen_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_dosen_updated_at BEFORE UPDATE ON public.dosen FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: jadwal_kuliah trg_jadwal_kuliah_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_jadwal_kuliah_updated_at BEFORE UPDATE ON public.jadwal_kuliah FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: kelas_kuliah trg_kelas_kuliah_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_kelas_kuliah_updated_at BEFORE UPDATE ON public.kelas_kuliah FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: krs trg_krs_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_krs_updated_at BEFORE UPDATE ON public.krs FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: mahasiswa trg_mahasiswa_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_mahasiswa_updated_at BEFORE UPDATE ON public.mahasiswa FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: mata_kuliah trg_mata_kuliah_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_mata_kuliah_updated_at BEFORE UPDATE ON public.mata_kuliah FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: program_studi trg_program_studi_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_program_studi_updated_at BEFORE UPDATE ON public.program_studi FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: semester trg_semester_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_semester_updated_at BEFORE UPDATE ON public.semester FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: users trg_users_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_users_updated_at BEFORE UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: detail_krs detail_krs_kelas_kuliah_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detail_krs
    ADD CONSTRAINT detail_krs_kelas_kuliah_id_fkey FOREIGN KEY (kelas_kuliah_id) REFERENCES public.kelas_kuliah(id) ON DELETE RESTRICT;


--
-- Name: detail_krs detail_krs_krs_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detail_krs
    ADD CONSTRAINT detail_krs_krs_id_fkey FOREIGN KEY (krs_id) REFERENCES public.krs(id) ON DELETE RESTRICT;


--
-- Name: dosen dosen_prodi_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dosen
    ADD CONSTRAINT dosen_prodi_id_fkey FOREIGN KEY (prodi_id) REFERENCES public.program_studi(id) ON DELETE RESTRICT;


--
-- Name: jadwal_kuliah jadwal_kuliah_kelas_kuliah_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jadwal_kuliah
    ADD CONSTRAINT jadwal_kuliah_kelas_kuliah_id_fkey FOREIGN KEY (kelas_kuliah_id) REFERENCES public.kelas_kuliah(id) ON DELETE RESTRICT;


--
-- Name: kelas_kuliah kelas_kuliah_dosen_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kelas_kuliah
    ADD CONSTRAINT kelas_kuliah_dosen_id_fkey FOREIGN KEY (dosen_id) REFERENCES public.dosen(id) ON DELETE RESTRICT;


--
-- Name: kelas_kuliah kelas_kuliah_mata_kuliah_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kelas_kuliah
    ADD CONSTRAINT kelas_kuliah_mata_kuliah_id_fkey FOREIGN KEY (mata_kuliah_id) REFERENCES public.mata_kuliah(id) ON DELETE RESTRICT;


--
-- Name: kelas_kuliah kelas_kuliah_semester_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kelas_kuliah
    ADD CONSTRAINT kelas_kuliah_semester_id_fkey FOREIGN KEY (semester_id) REFERENCES public.semester(id) ON DELETE RESTRICT;


--
-- Name: krs krs_mahasiswa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.krs
    ADD CONSTRAINT krs_mahasiswa_id_fkey FOREIGN KEY (mahasiswa_id) REFERENCES public.mahasiswa(id) ON DELETE RESTRICT;


--
-- Name: krs krs_semester_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.krs
    ADD CONSTRAINT krs_semester_id_fkey FOREIGN KEY (semester_id) REFERENCES public.semester(id) ON DELETE RESTRICT;


--
-- Name: mahasiswa mahasiswa_prodi_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mahasiswa
    ADD CONSTRAINT mahasiswa_prodi_id_fkey FOREIGN KEY (prodi_id) REFERENCES public.program_studi(id) ON DELETE RESTRICT;


--
-- Name: mahasiswa mahasiswa_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mahasiswa
    ADD CONSTRAINT mahasiswa_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE RESTRICT;


--
-- Name: mata_kuliah mata_kuliah_prodi_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mata_kuliah
    ADD CONSTRAINT mata_kuliah_prodi_id_fkey FOREIGN KEY (prodi_id) REFERENCES public.program_studi(id) ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict gtmw1el4lxiRVS8Wt950gxPngqo9X1sbAbt1e1ATHmHrcVs6MW7rhzsP6YRTcJC
