--
-- PostgreSQL database dump
--

\restrict V7wbaPCsHhAa3KYh3DaukABmfudOcMDhq9B3vbtRvizZ3swTIYLtjc3ULOVHfsq

-- Dumped from database version 16.14
-- Dumped by pg_dump version 16.14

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

ALTER TABLE IF EXISTS ONLY public.users_non_asn DROP CONSTRAINT IF EXISTS users_non_asn_opd_id_fkey;
ALTER TABLE IF EXISTS ONLY public.users_non_asn DROP CONSTRAINT IF EXISTS users_non_asn_jam_kerja_id_fkey;
ALTER TABLE IF EXISTS ONLY public.users_asn DROP CONSTRAINT IF EXISTS users_asn_opd_id_fkey;
ALTER TABLE IF EXISTS ONLY public.users_asn DROP CONSTRAINT IF EXISTS users_asn_nip_fkey;
ALTER TABLE IF EXISTS ONLY public.users_asn DROP CONSTRAINT IF EXISTS users_asn_jam_kerja_id_fkey;
ALTER TABLE IF EXISTS ONLY public.user_akses_opd DROP CONSTRAINT IF EXISTS user_akses_opd_user_nip_fkey;
ALTER TABLE IF EXISTS ONLY public.user_admin DROP CONSTRAINT IF EXISTS user_admin_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.undangan_kegiatan DROP CONSTRAINT IF EXISTS undangan_kegiatan_opd_id_fkey;
ALTER TABLE IF EXISTS ONLY public.undangan_kegiatan DROP CONSTRAINT IF EXISTS undangan_kegiatan_kegiatan_id_fkey;
ALTER TABLE IF EXISTS ONLY public.roster_jadwal_shift DROP CONSTRAINT IF EXISTS roster_jadwal_shift_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.roster_jadwal_shift DROP CONSTRAINT IF EXISTS roster_jadwal_shift_non_asn_id_fkey;
ALTER TABLE IF EXISTS ONLY public.roster_jadwal_shift DROP CONSTRAINT IF EXISTS roster_jadwal_shift_jam_kerja_id_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_non_asn DROP CONSTRAINT IF EXISTS presensi_non_asn_opd_id_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_non_asn DROP CONSTRAINT IF EXISTS presensi_non_asn_non_asn_id_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_non_asn DROP CONSTRAINT IF EXISTS presensi_non_asn_nik_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_non_asn DROP CONSTRAINT IF EXISTS presensi_non_asn_jam_kerja_id_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_kegiatan DROP CONSTRAINT IF EXISTS presensi_kegiatan_kegiatan_id_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_asn DROP CONSTRAINT IF EXISTS presensi_asn_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_asn DROP CONSTRAINT IF EXISTS presensi_asn_opd_id_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_asn DROP CONSTRAINT IF EXISTS presensi_asn_nip_fkey;
ALTER TABLE IF EXISTS ONLY public.presensi_asn DROP CONSTRAINT IF EXISTS presensi_asn_jam_kerja_id_fkey;
ALTER TABLE IF EXISTS ONLY public.master_jam_kerja DROP CONSTRAINT IF EXISTS master_jam_kerja_opd_id_fkey;
ALTER TABLE IF EXISTS ONLY public.jadwal_kegiatan DROP CONSTRAINT IF EXISTS jadwal_kegiatan_opd_id_fkey;
ALTER TABLE IF EXISTS ONLY public.jadwal_kegiatan DROP CONSTRAINT IF EXISTS jadwal_kegiatan_created_by_fkey;
ALTER TABLE IF EXISTS ONLY public.devices DROP CONSTRAINT IF EXISTS devices_registered_by_fkey;
ALTER TABLE IF EXISTS ONLY public.audit_logs DROP CONSTRAINT IF EXISTS audit_logs_actor_user_id_fkey;
ALTER TABLE IF EXISTS ONLY backup_legacy.users DROP CONSTRAINT IF EXISTS users_jam_kerja_id_fkey;
ALTER TABLE IF EXISTS ONLY backup_legacy.presensi DROP CONSTRAINT IF EXISTS presensi_kegiatan_id_fkey;
ALTER TABLE IF EXISTS ONLY backup_legacy.presensi DROP CONSTRAINT IF EXISTS presensi_jam_kerja_id_fkey;
DROP INDEX IF EXISTS public.uq_roster_non_asn_tanggal;
DROP INDEX IF EXISTS public.idx_users_non_asn_opd_id;
DROP INDEX IF EXISTS public.idx_users_asn_role;
DROP INDEX IF EXISTS public.idx_users_asn_pin;
DROP INDEX IF EXISTS public.idx_users_asn_opd_id;
DROP INDEX IF EXISTS public.idx_roster_user_tanggal;
DROP INDEX IF EXISTS public.idx_presensi_non_asn_tanggal_opd;
DROP INDEX IF EXISTS public.idx_presensi_non_asn_nik_tanggal;
DROP INDEX IF EXISTS public.idx_presensi_kegiatan_nip;
DROP INDEX IF EXISTS public.idx_presensi_asn_user_pin;
DROP INDEX IF EXISTS public.idx_presensi_asn_tanggal_opd;
DROP INDEX IF EXISTS public.idx_presensi_asn_spot_sync;
DROP INDEX IF EXISTS public.idx_presensi_asn_nip_tanggal;
DROP INDEX IF EXISTS backup_legacy.idx_users_role;
DROP INDEX IF EXISTS backup_legacy.idx_presensi_tanggal_tugas;
DROP INDEX IF EXISTS backup_legacy.idx_presensi_pin_waktu;
ALTER TABLE IF EXISTS ONLY public.users_non_asn DROP CONSTRAINT IF EXISTS users_non_asn_pkey;
ALTER TABLE IF EXISTS ONLY public.users_non_asn DROP CONSTRAINT IF EXISTS users_non_asn_nik_key;
ALTER TABLE IF EXISTS ONLY public.users_asn DROP CONSTRAINT IF EXISTS users_asn_username_key;
ALTER TABLE IF EXISTS ONLY public.users_asn DROP CONSTRAINT IF EXISTS users_asn_pkey;
ALTER TABLE IF EXISTS ONLY public.users_asn DROP CONSTRAINT IF EXISTS users_asn_nip_key;
ALTER TABLE IF EXISTS ONLY public.user_akses_opd DROP CONSTRAINT IF EXISTS user_akses_opd_pkey;
ALTER TABLE IF EXISTS ONLY public.user_admin DROP CONSTRAINT IF EXISTS user_admin_pkey;
ALTER TABLE IF EXISTS ONLY public.presensi_kegiatan DROP CONSTRAINT IF EXISTS uq_presensi_kegiatan_nip;
ALTER TABLE IF EXISTS ONLY public.undangan_kegiatan DROP CONSTRAINT IF EXISTS uq_kegiatan_opd;
ALTER TABLE IF EXISTS ONLY public.undangan_kegiatan DROP CONSTRAINT IF EXISTS undangan_kegiatan_pkey;
ALTER TABLE IF EXISTS ONLY public.roster_jadwal_shift DROP CONSTRAINT IF EXISTS roster_jadwal_shift_user_id_tanggal_key;
ALTER TABLE IF EXISTS ONLY public.roster_jadwal_shift DROP CONSTRAINT IF EXISTS roster_jadwal_shift_pkey;
ALTER TABLE IF EXISTS ONLY public.presensi_non_asn DROP CONSTRAINT IF EXISTS presensi_non_asn_pkey;
ALTER TABLE IF EXISTS ONLY public.presensi_kegiatan DROP CONSTRAINT IF EXISTS presensi_kegiatan_pkey;
ALTER TABLE IF EXISTS ONLY public.presensi_asn DROP CONSTRAINT IF EXISTS presensi_asn_pkey;
ALTER TABLE IF EXISTS ONLY public.master_opd DROP CONSTRAINT IF EXISTS master_opd_pkey;
ALTER TABLE IF EXISTS ONLY public.master_jam_kerja DROP CONSTRAINT IF EXISTS master_jam_kerja_pkey;
ALTER TABLE IF EXISTS ONLY public.jadwal_kegiatan DROP CONSTRAINT IF EXISTS jadwal_kegiatan_pkey;
ALTER TABLE IF EXISTS ONLY public.hari_libur_custom DROP CONSTRAINT IF EXISTS hari_libur_custom_pkey;
ALTER TABLE IF EXISTS ONLY public.data_pegawai DROP CONSTRAINT IF EXISTS data_pegawai_nip_key;
ALTER TABLE IF EXISTS ONLY backup_legacy.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY backup_legacy.users DROP CONSTRAINT IF EXISTS users_nip_unique;
ALTER TABLE IF EXISTS public.users_non_asn ALTER COLUMN non_asn_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.users_asn ALTER COLUMN user_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.undangan_kegiatan ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.roster_jadwal_shift ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.presensi_non_asn ALTER COLUMN log_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.presensi_kegiatan ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.presensi_asn ALTER COLUMN log_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.master_jam_kerja ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.jadwal_kegiatan ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.audit_logs ALTER COLUMN log_id DROP DEFAULT;
ALTER TABLE IF EXISTS backup_legacy.presensi ALTER COLUMN log_id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.users_non_asn_non_asn_id_seq;
DROP TABLE IF EXISTS public.users_non_asn;
DROP SEQUENCE IF EXISTS public.users_asn_user_id_seq;
DROP TABLE IF EXISTS public.users_asn;
DROP TABLE IF EXISTS public.user_akses_opd;
DROP TABLE IF EXISTS public.user_admin;
DROP SEQUENCE IF EXISTS public.undangan_kegiatan_id_seq;
DROP TABLE IF EXISTS public.undangan_kegiatan;
DROP TABLE IF EXISTS public.sn_mesin;
DROP SEQUENCE IF EXISTS public.roster_jadwal_shift_id_seq;
DROP TABLE IF EXISTS public.roster_jadwal_shift;
DROP SEQUENCE IF EXISTS public.presensi_non_asn_log_id_seq;
DROP TABLE IF EXISTS public.presensi_non_asn;
DROP SEQUENCE IF EXISTS public.presensi_kegiatan_id_seq;
DROP TABLE IF EXISTS public.presensi_kegiatan;
DROP SEQUENCE IF EXISTS public.presensi_asn_log_id_seq;
DROP TABLE IF EXISTS public.presensi_asn;
DROP SEQUENCE IF EXISTS public.master_opd_id_seq;
DROP TABLE IF EXISTS public.master_opd;
DROP SEQUENCE IF EXISTS public.master_jam_kerja_id_seq;
DROP TABLE IF EXISTS public.master_jam_kerja;
DROP SEQUENCE IF EXISTS public.jadwal_kegiatan_id_seq;
DROP TABLE IF EXISTS public.jadwal_kegiatan;
DROP TABLE IF EXISTS public.hari_libur_custom;
DROP TABLE IF EXISTS public.devices;
DROP TABLE IF EXISTS public.data_pegawai;
DROP SEQUENCE IF EXISTS public.data_pegawai_id_seq;
DROP SEQUENCE IF EXISTS public.audit_logs_log_id_seq;
DROP TABLE IF EXISTS public.audit_logs;
DROP TABLE IF EXISTS public.app_settings;
DROP TABLE IF EXISTS backup_legacy.users;
DROP SEQUENCE IF EXISTS backup_legacy.presensi_log_id_seq;
DROP TABLE IF EXISTS backup_legacy.presensi;
DROP SCHEMA IF EXISTS backup_legacy;
--
-- Name: backup_legacy; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA backup_legacy;


ALTER SCHEMA backup_legacy OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: presensi; Type: TABLE; Schema: backup_legacy; Owner: postgres
--

CREATE TABLE backup_legacy.presensi (
    log_id bigint NOT NULL,
    device_sn character varying(50),
    user_pin character varying(50),
    waktu_presensi timestamp without time zone NOT NULL,
    tipe_absen character varying(3),
    status_kehadiran character varying(11),
    keterlambatan_menit integer,
    kegiatan_id integer,
    latitude_scan double precision,
    longitude_scan double precision,
    foto_presensi text,
    tanggal_tugas date,
    jam_kerja_id integer
);


ALTER TABLE backup_legacy.presensi OWNER TO postgres;

--
-- Name: presensi_log_id_seq; Type: SEQUENCE; Schema: backup_legacy; Owner: postgres
--

CREATE SEQUENCE backup_legacy.presensi_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE backup_legacy.presensi_log_id_seq OWNER TO postgres;

--
-- Name: presensi_log_id_seq; Type: SEQUENCE OWNED BY; Schema: backup_legacy; Owner: postgres
--

ALTER SEQUENCE backup_legacy.presensi_log_id_seq OWNED BY backup_legacy.presensi.log_id;


--
-- Name: users; Type: TABLE; Schema: backup_legacy; Owner: postgres
--

CREATE TABLE backup_legacy.users (
    user_id integer NOT NULL,
    user_nip character varying(50),
    user_pin character varying(50),
    nama_lengkap character varying(100),
    opd_id integer,
    role character varying(11),
    password_hash character varying(255),
    is_face_registered boolean,
    approval_status character varying(20),
    created_at timestamp without time zone,
    username character varying(100),
    jam_kerja_id integer
);


ALTER TABLE backup_legacy.users OWNER TO postgres;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: backup_legacy; Owner: postgres
--

ALTER TABLE backup_legacy.users ALTER COLUMN user_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME backup_legacy.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: app_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.app_settings (
    setting_key character varying(50),
    setting_value character varying(100),
    description text,
    updated_at timestamp without time zone
);


ALTER TABLE public.app_settings OWNER TO postgres;

--
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.audit_logs (
    log_id bigint NOT NULL,
    actor_user_id integer,
    action character varying(50),
    target_table character varying(50),
    target_record_id character varying(50),
    ip_address character varying(50),
    keterangan_detail text,
    created_at timestamp without time zone
);


ALTER TABLE public.audit_logs OWNER TO postgres;

--
-- Name: audit_logs_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.audit_logs_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.audit_logs_log_id_seq OWNER TO postgres;

--
-- Name: audit_logs_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.audit_logs_log_id_seq OWNED BY public.audit_logs.log_id;


--
-- Name: data_pegawai_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.data_pegawai_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.data_pegawai_id_seq OWNER TO postgres;

--
-- Name: data_pegawai; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.data_pegawai (
    id integer DEFAULT nextval('public.data_pegawai_id_seq'::regclass) NOT NULL,
    pin character varying(50),
    nip character varying(50),
    nama_lengkap character varying(100)
);


ALTER TABLE public.data_pegawai OWNER TO postgres;

--
-- Name: devices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.devices (
    sn character varying(50),
    name character varying(100),
    device_name character varying(100),
    mac_address character varying(50),
    ip_address character varying(50),
    fw_version character varying(50),
    platform character varying(50),
    last_activity timestamp without time zone,
    timezone character varying(50),
    verified boolean,
    initial_sync_completed boolean,
    user_count integer,
    transaction_count integer,
    opd_id integer,
    registered_by integer,
    anti_spoofing_enabled boolean NOT NULL
);


ALTER TABLE public.devices OWNER TO postgres;

--
-- Name: hari_libur_custom; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hari_libur_custom (
    id integer NOT NULL,
    tanggal date NOT NULL,
    keterangan character varying(200),
    created_at timestamp without time zone
);


ALTER TABLE public.hari_libur_custom OWNER TO postgres;

--
-- Name: hari_libur_custom_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.hari_libur_custom ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.hari_libur_custom_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: jadwal_kegiatan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jadwal_kegiatan (
    id integer NOT NULL,
    nama_kegiatan character varying(150) NOT NULL,
    keterangan text,
    alamat_lokasi text,
    latitude_target double precision NOT NULL,
    longitude_target double precision,
    radius_toleransi integer DEFAULT 100 NOT NULL,
    tanggal_mulai date NOT NULL,
    tanggal_selesai date NOT NULL,
    opd_id integer,
    created_by integer NOT NULL,
    created_at timestamp without time zone DEFAULT (now() AT TIME ZONE 'Asia/Jakarta'::text),
    is_global boolean DEFAULT false,
    jam_mulai time without time zone,
    jam_selesai time without time zone
);


ALTER TABLE public.jadwal_kegiatan OWNER TO postgres;

--
-- Name: jadwal_kegiatan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jadwal_kegiatan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jadwal_kegiatan_id_seq OWNER TO postgres;

--
-- Name: jadwal_kegiatan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jadwal_kegiatan_id_seq OWNED BY public.jadwal_kegiatan.id;


--
-- Name: master_jam_kerja; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.master_jam_kerja (
    id integer NOT NULL,
    nama_shift character varying(100) NOT NULL,
    jam_masuk time without time zone NOT NULL,
    jam_pulang time without time zone NOT NULL,
    mulai_scan_masuk time without time zone NOT NULL,
    akhir_scan_masuk time without time zone NOT NULL,
    mulai_scan_pulang time without time zone NOT NULL,
    akhir_scan_pulang time without time zone NOT NULL,
    menit_toleransi integer DEFAULT 0,
    is_lintas_hari boolean DEFAULT false,
    abaikan_libur boolean DEFAULT false,
    opd_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.master_jam_kerja OWNER TO postgres;

--
-- Name: master_jam_kerja_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.master_jam_kerja_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.master_jam_kerja_id_seq OWNER TO postgres;

--
-- Name: master_jam_kerja_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.master_jam_kerja_id_seq OWNED BY public.master_jam_kerja.id;


--
-- Name: master_opd; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.master_opd (
    id integer NOT NULL,
    nama_opd character varying(100),
    kode_opd character varying(50),
    alamat_opd text,
    created_at timestamp without time zone
);


ALTER TABLE public.master_opd OWNER TO postgres;

--
-- Name: master_opd_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.master_opd_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.master_opd_id_seq OWNER TO postgres;

--
-- Name: master_opd_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.master_opd_id_seq OWNED BY public.master_opd.id;


--
-- Name: master_opd_id_seq1; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.master_opd ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.master_opd_id_seq1
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: presensi_asn; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.presensi_asn (
    log_id bigint NOT NULL,
    user_id integer NOT NULL,
    nip character varying(50) NOT NULL,
    user_pin character varying(50) NOT NULL,
    nama_lengkap character varying(100) NOT NULL,
    opd_id integer,
    jam_kerja_id integer,
    tanggal_tugas date NOT NULL,
    waktu_scan timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    tipe_absen character varying(3) NOT NULL,
    status_kehadiran character varying(20) DEFAULT 'ON_TIME'::character varying NOT NULL,
    keterlambatan_menit integer DEFAULT 0 NOT NULL,
    device_sn character varying(50) DEFAULT 'WEB_APP'::character varying NOT NULL,
    foto_presensi text,
    spot_sync_status character varying(20) DEFAULT 'pending'::character varying NOT NULL,
    spot_synced_at timestamp without time zone,
    spot_response text,
    CONSTRAINT presensi_asn_spot_sync_status_check CHECK (((spot_sync_status)::text = ANY ((ARRAY['pending'::character varying, 'synced'::character varying, 'failed'::character varying])::text[]))),
    CONSTRAINT presensi_asn_tipe_absen_check CHECK (((tipe_absen)::text = ANY ((ARRAY['IN'::character varying, 'OUT'::character varying])::text[])))
);


ALTER TABLE public.presensi_asn OWNER TO postgres;

--
-- Name: presensi_asn_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.presensi_asn_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.presensi_asn_log_id_seq OWNER TO postgres;

--
-- Name: presensi_asn_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.presensi_asn_log_id_seq OWNED BY public.presensi_asn.log_id;


--
-- Name: presensi_kegiatan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.presensi_kegiatan (
    id bigint NOT NULL,
    kegiatan_id integer NOT NULL,
    nip character varying(50) NOT NULL,
    waktu_scan timestamp without time zone DEFAULT now() NOT NULL,
    device_sn character varying(50) NOT NULL,
    latitude_scan double precision,
    longitude_scan double precision
);


ALTER TABLE public.presensi_kegiatan OWNER TO postgres;

--
-- Name: presensi_kegiatan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.presensi_kegiatan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.presensi_kegiatan_id_seq OWNER TO postgres;

--
-- Name: presensi_kegiatan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.presensi_kegiatan_id_seq OWNED BY public.presensi_kegiatan.id;


--
-- Name: presensi_non_asn; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.presensi_non_asn (
    log_id bigint NOT NULL,
    non_asn_id integer NOT NULL,
    nik character varying(16) NOT NULL,
    nama_lengkap character varying(100) NOT NULL,
    opd_id integer NOT NULL,
    jam_kerja_id integer,
    tanggal_tugas date NOT NULL,
    waktu_scan timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    tipe_absen character varying(3) NOT NULL,
    status_kehadiran character varying(20) DEFAULT 'ON_TIME'::character varying NOT NULL,
    keterlambatan_menit integer DEFAULT 0 NOT NULL,
    device_sn character varying(50) DEFAULT 'WEB_APP'::character varying NOT NULL,
    foto_presensi text,
    CONSTRAINT presensi_non_asn_tipe_absen_check CHECK (((tipe_absen)::text = ANY ((ARRAY['IN'::character varying, 'OUT'::character varying])::text[])))
);


ALTER TABLE public.presensi_non_asn OWNER TO postgres;

--
-- Name: presensi_non_asn_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.presensi_non_asn_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.presensi_non_asn_log_id_seq OWNER TO postgres;

--
-- Name: presensi_non_asn_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.presensi_non_asn_log_id_seq OWNED BY public.presensi_non_asn.log_id;


--
-- Name: roster_jadwal_shift; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roster_jadwal_shift (
    id integer NOT NULL,
    user_id integer,
    tanggal date NOT NULL,
    jam_kerja_id integer NOT NULL,
    keterangan character varying(100),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    non_asn_id integer
);


ALTER TABLE public.roster_jadwal_shift OWNER TO postgres;

--
-- Name: roster_jadwal_shift_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roster_jadwal_shift_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roster_jadwal_shift_id_seq OWNER TO postgres;

--
-- Name: roster_jadwal_shift_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roster_jadwal_shift_id_seq OWNED BY public.roster_jadwal_shift.id;


--
-- Name: sn_mesin; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sn_mesin (
    sn character varying(50),
    opd_id integer NOT NULL,
    nama_lokasi character varying(100)
);


ALTER TABLE public.sn_mesin OWNER TO postgres;

--
-- Name: undangan_kegiatan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.undangan_kegiatan (
    id integer NOT NULL,
    kegiatan_id integer NOT NULL,
    opd_id integer NOT NULL
);


ALTER TABLE public.undangan_kegiatan OWNER TO postgres;

--
-- Name: undangan_kegiatan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.undangan_kegiatan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.undangan_kegiatan_id_seq OWNER TO postgres;

--
-- Name: undangan_kegiatan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.undangan_kegiatan_id_seq OWNED BY public.undangan_kegiatan.id;


--
-- Name: user_admin; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_admin (
    id integer NOT NULL,
    user_id integer NOT NULL,
    bound_device_sn character varying(50),
    created_at timestamp without time zone
);


ALTER TABLE public.user_admin OWNER TO postgres;

--
-- Name: user_admin_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.user_admin ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_admin_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user_akses_opd; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_akses_opd (
    id integer NOT NULL,
    user_nip character varying(50),
    opd_id integer NOT NULL,
    approval_status character varying(20),
    created_at timestamp without time zone
);


ALTER TABLE public.user_akses_opd OWNER TO postgres;

--
-- Name: user_akses_opd_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.user_akses_opd ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_akses_opd_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: users_asn; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users_asn (
    user_id integer NOT NULL,
    nip character varying(50) NOT NULL,
    pin character varying(50) NOT NULL,
    nama_lengkap character varying(100) NOT NULL,
    username character varying(100),
    opd_id integer,
    role character varying(20) DEFAULT 'asn'::character varying NOT NULL,
    password_hash character varying(255),
    is_face_registered boolean DEFAULT false NOT NULL,
    approval_status character varying(20) DEFAULT 'approved'::character varying NOT NULL,
    jam_kerja_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_asn_role_check CHECK (((role)::text = ANY ((ARRAY['asn'::character varying, 'admin_opd'::character varying, 'super_admin'::character varying])::text[])))
);


ALTER TABLE public.users_asn OWNER TO postgres;

--
-- Name: users_asn_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_asn_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_asn_user_id_seq OWNER TO postgres;

--
-- Name: users_asn_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_asn_user_id_seq OWNED BY public.users_asn.user_id;


--
-- Name: users_non_asn; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users_non_asn (
    non_asn_id integer NOT NULL,
    nik character varying(16) NOT NULL,
    nama_lengkap character varying(100) NOT NULL,
    opd_id integer NOT NULL,
    jam_kerja_id integer,
    is_face_registered boolean DEFAULT false NOT NULL,
    approval_status character varying(20) DEFAULT 'approved'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users_non_asn OWNER TO postgres;

--
-- Name: users_non_asn_non_asn_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_non_asn_non_asn_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_non_asn_non_asn_id_seq OWNER TO postgres;

--
-- Name: users_non_asn_non_asn_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_non_asn_non_asn_id_seq OWNED BY public.users_non_asn.non_asn_id;


--
-- Name: presensi log_id; Type: DEFAULT; Schema: backup_legacy; Owner: postgres
--

ALTER TABLE ONLY backup_legacy.presensi ALTER COLUMN log_id SET DEFAULT nextval('backup_legacy.presensi_log_id_seq'::regclass);


--
-- Name: audit_logs log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs ALTER COLUMN log_id SET DEFAULT nextval('public.audit_logs_log_id_seq'::regclass);


--
-- Name: jadwal_kegiatan id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jadwal_kegiatan ALTER COLUMN id SET DEFAULT nextval('public.jadwal_kegiatan_id_seq'::regclass);


--
-- Name: master_jam_kerja id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_jam_kerja ALTER COLUMN id SET DEFAULT nextval('public.master_jam_kerja_id_seq'::regclass);


--
-- Name: presensi_asn log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_asn ALTER COLUMN log_id SET DEFAULT nextval('public.presensi_asn_log_id_seq'::regclass);


--
-- Name: presensi_kegiatan id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kegiatan ALTER COLUMN id SET DEFAULT nextval('public.presensi_kegiatan_id_seq'::regclass);


--
-- Name: presensi_non_asn log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_non_asn ALTER COLUMN log_id SET DEFAULT nextval('public.presensi_non_asn_log_id_seq'::regclass);


--
-- Name: roster_jadwal_shift id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roster_jadwal_shift ALTER COLUMN id SET DEFAULT nextval('public.roster_jadwal_shift_id_seq'::regclass);


--
-- Name: undangan_kegiatan id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.undangan_kegiatan ALTER COLUMN id SET DEFAULT nextval('public.undangan_kegiatan_id_seq'::regclass);


--
-- Name: users_asn user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_asn ALTER COLUMN user_id SET DEFAULT nextval('public.users_asn_user_id_seq'::regclass);


--
-- Name: users_non_asn non_asn_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_non_asn ALTER COLUMN non_asn_id SET DEFAULT nextval('public.users_non_asn_non_asn_id_seq'::regclass);


--
-- Data for Name: presensi; Type: TABLE DATA; Schema: backup_legacy; Owner: postgres
--

COPY backup_legacy.presensi (log_id, device_sn, user_pin, waktu_presensi, tipe_absen, status_kehadiran, keterlambatan_menit, kegiatan_id, latitude_scan, longitude_scan, foto_presensi, tanggal_tugas, jam_kerja_id) FROM stdin;
1	WEB_APP_01	WEB-0311887910	2026-04-02 11:05:45	IN	ON_TIME	0	\N	\N	\N	\N	2026-04-02	\N
2	WEB_APP_01	WEB-0311887910	2026-04-02 11:05:45	IN	ON_TIME	0	\N	\N	\N	\N	2026-04-02	\N
3	WEB_APP_01	WEB-0311887910	2026-04-07 11:41:06	IN	ON_TIME	0	\N	\N	\N	\N	2026-04-07	\N
4	WEB_APP_01	WEB-0311887910	2026-04-08 11:52:46	IN	LATE	232	\N	\N	\N	\N	2026-04-08	\N
5	WEB_APP_01	WEB-0311887910	2026-04-08 18:24:39	OUT	ON_TIME	0	\N	\N	\N	\N	2026-04-08	\N
6	WEB_APP_01	WEB-0311887910	2026-04-09 10:16:24	IN	LATE	136	\N	\N	\N	\N	2026-04-09	\N
7	WEB_APP_01	WEB-0311887910	2026-04-10 15:41:32	OUT	ON_TIME	0	\N	\N	\N	\N	2026-04-10	\N
8	WEB_APP_01	WEB-0311887910	2026-04-11 18:18:23	OUT	ON_TIME	0	\N	\N	\N	\N	2026-04-11	\N
9	WEB_APP_01	WEB-0311887910	2026-04-14 10:25:45	IN	LATE	145	\N	\N	\N	\N	2026-04-14	\N
10	HP_Anak_magang	WEB-0311887910	2026-04-15 09:15:50	IN	LATE	75	\N	\N	\N	\N	2026-04-15	\N
11	HP_Anak_magang	WEB-0311887910	2026-04-16 09:35:40	IN	LATE	95	\N	\N	\N	\N	2026-04-16	\N
12	HP_Anak_magang	WEB-0311887910	2026-04-21 09:00:13	IN	LATE	60	\N	\N	\N	\N	2026-04-21	\N
13	HP_Anak_magang	WEB-0311887910	2026-04-28 09:38:21	IN	LATE	98	\N	\N	\N	\N	2026-04-28	\N
14	RKQ1.201112.002	WEB-0311887910	2026-04-29 09:24:27	IN	LATE	84	\N	\N	\N	\N	2026-04-29	\N
15	RKQ1.201112.002	WEB-0311887910	2026-04-30 11:42:06	IN	LATE	222	\N	\N	\N	\N	2026-04-30	\N
16	RKQ1.201112.002	WEB-0311887910	2026-05-04 15:09:33	OUT	ON_TIME	0	\N	\N	\N	\N	2026-05-04	\N
17	RKQ1.201112.002	WEB-0311887910	2026-05-05 08:34:33	IN	LATE	34	\N	\N	\N	\N	2026-05-05	\N
18	RKQ1.201112.002	WEB-0311887910	2026-05-06 07:15:42	IN	ON_TIME	0	\N	\N	\N	\N	2026-05-06	\N
19	RKQ1.201112.002	WEB-0311887910	2026-05-11 11:07:09	IN	LATE	187	\N	\N	\N	\N	2026-05-11	\N
20	RKQ1.201112.002	11612	2026-05-11 11:52:11	IN	LATE	232	\N	\N	\N	\N	2026-05-11	\N
21	RKQ1.201112.002	WEB-0311887910	2026-06-03 09:48:56	IN	LATE	108	\N	\N	\N	\N	2026-06-03	\N
22	RKQ1.201112.002	WEB-0311887910	2026-06-08 10:00:29	IN	LATE	120	\N	\N	\N	\N	2026-06-08	\N
23	BP2A.250605.031.A3	11612	2026-06-08 11:18:19	IN	LATE	198	\N	\N	\N	\N	2026-06-08	\N
24	RKQ1.201112.002	WEB-0311887910	2026-06-11 08:39:33	IN	LATE	39	\N	\N	\N	\N	2026-06-11	\N
25	RKQ1.201112.002	WEB-0311887910	2026-06-12 09:09:57	IN	ON_TIME	0	\N	\N	\N	\N	2026-06-12	\N
26	RKQ1.201112.002	WEB-0311887910	2026-06-15 08:36:01.375786	IN	ON_TIME	0	\N	\N	\N	\N	2026-06-15	\N
27	RKQ1.201112.002	WEB-0311887910	2026-06-18 08:48:34.389618	IN	ON_TIME	0	\N	\N	\N	\N	2026-06-18	\N
28	RKQ1.201112.002	WEB-0311887910	2026-06-30 08:36:51.601492	IN	ON_TIME	0	\N	\N	\N	\N	2026-06-30	\N
29	RKQ1.201112.002	WEB-0311887910	2026-07-08 09:21:28.720139	IN	ON_TIME	0	\N	\N	\N	\N	2026-07-08	\N
30	RKQ1.201112.002	WEB-0311887910	2026-08-12 16:00:36.83109	OUT	ON_TIME	0	\N	\N	\N	\N	2026-08-12	\N
31	RKQ1.201112.002	\N	2026-08-12 16:01:08.279041	OUT	ON_TIME	0	\N	\N	\N	\N	2026-08-12	\N
32	RKQ1.201112.002	WEB-0311887910	2026-08-20 10:52:20.64545	IN	LATE	52	\N	\N	\N	\N	2026-08-20	\N
33	RKQ1.201112.002	\N	2026-08-20 10:52:39.55364	IN	LATE	52	\N	\N	\N	\N	2026-08-20	\N
34	RKQ1.201112.002	031188791093271576	2026-08-27 11:29:41.17778	IN	LATE	89	\N	\N	\N	\N	2026-08-27	\N
35	RKQ1.201112.002	1234567860864315	2026-08-27 11:31:28.374456	IN	LATE	91	\N	\N	\N	\N	2026-08-27	\N
36	RKQ1.201112.002	031188791093271576	2026-09-15 08:53:47.543288	IN	ON_TIME	0	\N	\N	\N	\N	2026-09-15	\N
37	RKQ1.201112.002	200103052025041004	2026-10-21 09:33:10.75991	IN	ON_TIME	0	\N	\N	\N	\N	2026-10-21	\N
38	RKQ1.201112.002	031188791093271576	2026-10-21 11:42:45.355646	IN	LATE	102	\N	\N	\N	\N	2026-10-21	\N
39	RKQ1.201112.002	031188791093271576	2026-10-28 10:47:04.649039	IN	LATE	47	\N	\N	\N	/static/uploads/presensi/2026/10/28/031188791093271576_IN_104704.webp	2026-10-28	\N
40	RKQ1.201112.002	031188791093271576	2026-10-29 09:32:35.889726	IN	ON_TIME	0	\N	\N	\N	/static/uploads/presensi/2026/10/29/031188791093271576_IN_093235.webp	2026-10-29	1
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: backup_legacy; Owner: postgres
--

COPY backup_legacy.users (user_id, user_nip, user_pin, nama_lengkap, opd_id, role, password_hash, is_face_registered, approval_status, created_at, username, jam_kerja_id) FROM stdin;
1	admin001@kabtangerang.go.id	\N	Super Admin Diskominfo	1	super_admin	scrypt:32768:8:1$QPNTesUxemr0VBQW$efff8f0d4da745f5f72dbe9108a129d6a01836d250674f3aab6c619e4e8635a1474f2dbd54da9375d36fd1c7e66093e7656e8c0aaa7f3cd5e666ea68d7a9da84	f	approved	2026-03-30 09:56:16	admin001@kabtangerang.go.id	\N
51	admin999@test.go.id	ADM-BBF5BA	Test999	2	admin_opd	scrypt:32768:8:1$euXMCFzKNrvVSI2z$6cad94f3944189745097a2a5dd67e698ea2a0fa62526f9712d307e158cc2fb7585b96e4f95134172b2421a0f129cbbfcf24b0efd72d7ba5510a1b21d5c5d80b2	f	approved	2026-04-02 04:39:13	admin999@test.go.id	\N
57	1234567860864315	\N	rizky	1	non_asn	\N	t	approved	2026-07-08 14:22:22.451511	\N	6
5	123631216161316132	WEB-1236312161	Eko Setyawan	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
6	196704132001121002	WEB-1967041320	Diaz Mardiwibowo	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
7	197110111997031007	4297	heru susanto	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
8	197312152007011007	74	Cecep Hapipi	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
9	198204222025212002	13678	Niar Afridaniah	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
10	198507172020121004	11612	Budi Kurniawan	1	admin_opd	scrypt:32768:8:1$M51DdphAjeOjbxaV$c56d9ad4c76cbc61f199042d3df3b018e05073e227383ca8a1428d00bb8e1d85895373e609bc23e75142183fb9ee13ee59be3c9c59652027f4de3de0a3010bf7	t	approved	2026-04-01 07:47:35	admin02.diskominfo@kabtangerang.go.id	1
11	198510112020121002	11414	Wawan Duwi Lestari	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
12	198705132020122008	11375	Mellisa Edrianingtyas	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
13	198709072022032003	12509	KANIA ZAKIAH	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
14	198801032022032006	11982	DIAN PUJI KRISTIANI	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
15	198801152010011006	102	Ahmad Taufiq Jamaludin	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
58	2154034943793492	\N	teguh suwandi	1	non_asn	\N	t	approved	2026-08-12 15:58:50.857242	\N	6
4	031188791093271576	WEB-0311887910	Muhamad Tarekh	1	admin_opd	scrypt:32768:8:1$ZMc1iy3NS1VbqFXn$6e643d307406faaaec52354fc981de806d99bcaae86c25bf587c6a34834a8df2f261c7b9a1415edd7b45de9a87e2379e48292456e1585dc43fa6932310678f95	t	approved	2026-04-01 07:47:35	admin01.diskominfo@kabtangerang.go.id	6
16	198810122025211003	13684	Teddy Hermawan	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
17	199001052019032009	11050	Anita Giriyana Yusuf	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
18	199002182022031004	12378	Achmad Setiawan	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
19	199002212019031009	11055	baihaqi yogie prasetyo	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
20	199003212022032004	12507	Ayu windy astuti	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
21	199010272020121014	11311	Khresnario Surya Gumilang	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
22	199107042020122024	11346	Devita Rulyana	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
23	199111042022031002	12166	Syafrizal Riony	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
24	199407272022031007	12458	FAJAR YULIYANTO	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
25	199412022022032011	12046	Deroshinta Dwi Ning Tias	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
26	199504192020122022	11406	Lismayani Usman	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
27	199506182025042001	14431	Nourmayanti Kencananingtyas	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
28	199508052025041001	14433	Muhammad Mustofa	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
29	199603122025041001	14437	Muhammad Prayogi	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
30	199607172020121012	11269	Isnan Asseghaf	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
31	199608162022032016	12404	SWASTESSA DAMAYANTI	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
32	199610192025212003	13681	Nurul Hikmah	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
33	199701222022032011	11994	NUR FITRIANA	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
34	199705272022032016	12234	Windyana Pusparani	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
35	199706172022031007	11951	Ahmad Rifki Firmansyah	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
36	199709022022031008	12262	Maulana Azka	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
37	199803172022032016	11974	Nabila Sita Farky	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
38	199804162022031005	12064	Ardiansyah	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
39	199808022025212001	13682	Nindy Magfirohtul Ulum	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
40	199902052025211001	13683	MUHAMAD RIZKY IQRA BAHARI	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
41	199908282025042003	14458	Fardilla Rahmawati	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
42	200103052025041004	14460	sultan muhammad habibi	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
43	200110232025042003	14464	NANA OKTAVIANA	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
44	360303580302000700	WEB-3603035803	NINA SETYAWATI	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
45	360303700896000300	WEB-3603037008	sylvia irawan winata putri	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
46	360308490385000400	WEB-3603084903	Triwulan Ambarwati	1	asn	\N	t	approved	2026-04-01 07:47:35	\N	1
\.


--
-- Data for Name: app_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.app_settings (setting_key, setting_value, description, updated_at) FROM stdin;
BATAS_TERLAMBAT	10:00:00	Batas jam presensi dinyatakan ON_TIME	2026-06-12 02:08:20
JAM_KELUAR_AKHIR	20:00:00	Jam batas akhir absen pulang	2026-05-05 23:32:13
JAM_KELUAR_MULAI	15:00:00	Jam mulai sesi absen pulang	2026-05-05 23:32:13
JAM_MASUK_AKHIR	12:00:00	Jam batas akhir absen masuk	2026-05-05 23:32:13
JAM_MASUK_MULAI	06:00:00	Jam mulai sesi absen masuk	2026-05-05 23:32:13
SPOT_OVERRIDE_SN		SN perangkat terpusat opsional jika server SPOT hanya memverifikasi satu SN	2026-11-17 13:01:04.430724
SPOT_CRON_ENABLED	true	Status aktif penjadwal pengiriman otomatis Cron Job SPOT	2026-11-17 13:01:04.431728
SPOT_CRON_INTERVAL_MINUTES	5	Interval eksekusi Cron Job sinkronisasi SPOT dalam menit	2026-11-17 13:01:04.433728
SPOT_AUTO_PUSH	true	Kirim log presensi ASN secara langsung saat scan wajah berhasil	2026-11-17 13:01:04.434727
SPOT_STATUS_MODE	in_out	Aturan kolom ke-3 Status ATTLOG: in_out (0/1), always_0 (0), atau auto_255 (255)	2026-11-17 13:01:04.434727
SPOT_VERIFY_MODE	15	Aturan kolom ke-4 VerifyMode ATTLOG: 15 (Wajah) atau 1 (Sidik Jari)	2026-11-17 13:01:04.435727
SPOT_VALIDATION_VAL	0	Nilai kolom ke-5 Validation pada payload ATTLOG	2026-11-17 13:01:04.437728
SPOT_WORKCODE_VAL	0	Nilai kolom ke-6 WorkCode pada payload ATTLOG	2026-11-17 13:01:04.438728
SPOT_BASE_URL	https://absen.meteoronyx.my.id	URL server tujuan pengiriman log presensi SPOT	2026-11-17 13:35:34.505937
SPOT_LAST_CRON_SUMMARY	[CRON] 0 terkirim, 0 gagal (dari 0 antrean)	Ringkasan hasil eksekusi Cron Job sinkronisasi SPOT terakhir	2026-11-27 12:33:14.236918
SPOT_LAST_CRON_RUN	2026-12-02 15:13:08	Waktu terakhir Cron Job sinkronisasi SPOT dijalankan	2026-12-02 15:13:08.5591
\.


--
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audit_logs (log_id, actor_user_id, action, target_table, target_record_id, ip_address, keterangan_detail, created_at) FROM stdin;
1	1	ADD_OPD	master_opd	-	\N	Menambah OPD: TEST	2026-04-02 02:58:15
3	1	ADD_DEVICE	sn_mesin	-	\N	Daftar Mesin SN d23456ugh ke OPD ID 1	2026-04-02 03:43:19
5	1	ADD_ADMIN	users	-	\N	Membuat akun Admin OPD untuk: Muhamad Tarekh	2026-04-02 04:30:25
7	1	ADD_ADMIN	users	-	\N	Membuat akun Admin OPD untuk: Test999	2026-04-02 04:39:13
8	1	DELETE_USER	users	-	\N	Menghapus ASN coba (NIP: 9999999999999991)	2026-04-07 16:26:08
9	1	CROSS_OPD_REGISTER	user_akses_opd	-	\N	ASN Muhamad Tarekh menambahkan akses wajah lintas instansi untuk OPD ID 1 (Dinas Komunikasi dan Informatika)	2026-04-07 17:19:52
10	1	ADD_DEVICE	devices	HP_Anak_Magang	\N	Daftar Mesin SN HP_Anak_Magang (IP: -) ke OPD ID 1	2026-04-14 05:10:18
11	1	UPDATE_DEVICE	devices	HP_Anak_Magang	\N	Memperbarui info Device SN HP_Anak_Magang	2026-04-14 05:12:22
12	1	UPDATE_DEVICE	devices	HP_Anak_Magang	\N	Memperbarui info Device SN HP_Anak_Magang	2026-04-14 06:34:13
13	1	APPROVE_ASN	users	031188791093271576	\N	Status ASN Muhamad Tarekh (NIP: 031188791093271576): 'approved' -> 'approved'	2026-04-16 05:10:25
14	1	APPROVE_ASN	users	031188791093271576	\N	Status ASN Muhamad Tarekh (NIP: 031188791093271576): 'approved' -> 'approved'	2026-04-16 05:10:33
15	1	REJECT_ASN	users	031188791093271576	\N	Status ASN Muhamad Tarekh (NIP: 031188791093271576): 'approved' -> 'rejected'	2026-04-16 05:13:35
16	1	APPROVE_ASN	users	031188791093271576	\N	Status ASN Muhamad Tarekh (NIP: 031188791093271576): 'rejected' -> 'approved'	2026-04-16 05:46:22
17	1	APPROVE_ASN	users	031188791093271576	\N	Status ASN Muhamad Tarekh (NIP: 031188791093271576): 'approved' -> 'approved'	2026-04-16 06:14:50
18	1	APPROVE_ASN	users	031188791093271576	\N	Status ASN Muhamad Tarekh (NIP: 031188791093271576): 'approved' -> 'approved'	2026-04-16 06:32:27
19	1	APPROVE_ASN	users	031188791093271576	\N	Status ASN Muhamad Tarekh (NIP: 031188791093271576): 'approved' -> 'approved'	2026-04-16 06:33:18
20	1	APPROVE_ASN	users	031188791093271576	\N	Status ASN Muhamad Tarekh (NIP: 031188791093271576): 'approved' -> 'approved'	2026-04-21 02:58:54
21	1	APPROVE_CROSS_OPD	user_akses_opd	031188791093271576	\N	Akses lintas instansi Muhamad Tarekh ke TEST: 'pending' -> 'approved'	2026-04-21 07:14:26
22	51	BIND_DEVICE	devices	WEB_APP_01	\N	Re-bind device SN WEB_APP_01 ke TEST oleh Test999	2026-04-28 14:28:08
23	1	DELETE_DEVICE	devices	WEB_APP_01	\N	Menghapus Device SN: WEB_APP_01 (IP: 10.0.2.16)	2026-04-28 16:20:39
24	51	BIND_DEVICE	devices	RKQ1.201112.002	\N	Registrasi baru device SN RKQ1.201112.002 ke TEST oleh Test999	2026-04-28 16:47:37
25	1	DELETE_DEVICE	devices	RKQ1.201112.002	\N	Menghapus Device SN: RKQ1.201112.002 (IP: 192.168.100.14)	2026-04-28 16:49:41
26	51	BIND_DEVICE	devices	RKQ1.201112.002	\N	Registrasi baru device SN RKQ1.201112.002 ke TEST oleh Test999	2026-04-28 17:39:18
27	1	DELETE_DEVICE	devices	RKQ1.201112.002	\N	Menghapus Device SN: RKQ1.201112.002 (IP: 192.168.100.14)	2026-04-28 17:43:53
28	\N	BIND_DEVICE	devices	RKQ1.201112.002	\N	Registrasi baru device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-04-29 00:12:56
29	1	DELETE_DEVICE	devices	RKQ1.201112.002	\N	Menghapus Device SN: RKQ1.201112.002 (IP: 192.168.100.14)	2026-04-29 04:41:58
33	1	ELEVATE_TO_ADMIN	users	4	\N	Elevasi ASN 'Muhamad Tarekh' (NIP: 031188791093271576) menjadi Admin OPD	2026-04-29 04:44:49
35	4	BIND_DEVICE	devices	RKQ1.201112.002	\N	Registrasi baru device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-04-29 05:00:59
36	1	RE_REGISTER_FACE	users	031188791093271576	\N	Re-registrasi wajah ASN Muhamad Tarekh (NIP: 031188791093271576) dengan 5 foto baru	2026-04-29 06:18:06
37	1	UPDATE_ASN	users	031188791093271576	\N	Update profil ASN Muhamad Tarekh: Wajah di-registrasi ulang (5 foto baru)	2026-04-29 06:18:06
38	4	BIND_DEVICE	devices	AE3A.240806.046.T1	\N	Registrasi baru device SN AE3A.240806.046.T1 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-05-04 06:24:19
39	1	UPDATE_DEVICE	devices	RKQ1.201112.002	\N	Memperbarui info Device SN RKQ1.201112.002	2026-05-05 04:30:43
40	1	DELETE_DEVICE	devices	d23456ugh	\N	Menghapus Device SN: d23456ugh (IP: -)	2026-05-05 14:31:47
41	1	DELETE_DEVICE	devices	HP_Anak_Magang	\N	Menghapus Device SN: HP_Anak_Magang (IP: 10.10.10.104)	2026-05-05 14:32:31
42	1	RE_REGISTER_FACE	users	198507172020121004	\N	Re-registrasi wajah ASN Budi Kurniawan (NIP: 198507172020121004) dengan 5 foto baru	2026-05-11 04:50:21
43	1	UPDATE_ASN	users	198507172020121004	\N	Update profil ASN Budi Kurniawan: Wajah di-registrasi ulang (5 foto baru)	2026-05-11 04:50:21
44	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.0.116	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-03 02:47:59
45	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-08 03:24:44
46	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat realme RMX2061 (SN: RKQ1.201112.002)	2026-06-08 03:24:44
47	4	BIND_DEVICE	devices	BP2A.250605.031.A3	10.10.10.42	Registrasi baru device SN BP2A.250605.031.A3 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-08 03:47:35
48	1	UPDATE_DEVICE	devices	BP2A.250605.031.A3	127.0.0.1	Memperbarui info Device SN BP2A.250605.031.A3	2026-06-08 04:06:04
49	1	UPDATE_DEVICE	devices	BP2A.250605.031.A3	127.0.0.1	Memperbarui info Device SN BP2A.250605.031.A3	2026-06-08 04:06:34
50	1	TOGGLE_ANTI_SPOOFING	devices	BP2A.250605.031.A3	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat samsung SM-X526B (SN: BP2A.250605.031.A3)	2026-06-08 04:06:34
51	4	BIND_DEVICE	devices	BP2A.250605.031.A3	10.10.10.42	Re-bind device SN BP2A.250605.031.A3 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-08 04:17:28
52	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-11 02:05:31
53	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Mengaktifkan kembali fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-11 02:05:31
54	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-11 02:51:21
55	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-11 02:51:21
56	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-11 03:20:55
57	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-11 03:21:00
58	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Mengaktifkan kembali fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-11 03:21:00
59	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-11 03:39:52
60	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-11 03:39:52
61	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 06:21:42.859599
62	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 06:21:46.821584
63	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 06:25:08.930505
64	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 06:26:07.070414
65	1	UPDATE_ASN	users	031188791093271576	127.0.0.1	Update profil ASN Muhamad Tarekh 01: Nama: 'Muhamad Tarekh' → 'Muhamad Tarekh 01'	2026-06-12 06:28:15.548406
66	1	UPDATE_ASN	users	031188791093271576	127.0.0.1	Update profil ASN Muhamad Tarekh: Nama: 'Muhamad Tarekh 01' → 'Muhamad Tarekh'	2026-06-12 06:28:28.192128
70	1	UPDATE_ADMIN	users	51	127.0.0.1	Mengubah data Admin OPD: Test999 → Test9	2026-06-12 06:33:01.771098
71	1	UPDATE_ADMIN	users	51	127.0.0.1	Mengubah data Admin OPD: Test9 → Test999	2026-06-12 06:33:13.791362
72	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 06:54:31.581664
73	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 06:54:38.094821
74	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 06:55:30.81415
75	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:09:10.086663
76	1	ADD_OPD	master_opd	1	127.0.0.1	Menambah OPD: Dinas Sosial	2026-06-12 07:25:37.46797
77	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:33:16.359811
78	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:34:27.127097
79	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:34:36.08782
80	1	ELEVATE_TO_ADMIN	users	10	127.0.0.1	Elevasi ASN 'Budi Kurniawan' (NIP: 198507172020121004) menjadi Admin OPD	2026-06-12 07:36:32.710116
81	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:38:33.850058
82	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:44:30.877001
83	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:45:23.910193
84	4	BIND_DEVICE	devices	RKQ1.201112.002	10.10.10.49	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-12 07:48:30.615588
85	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:48:41.484983
86	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 07:57:43.990244
87	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 08:09:19.17035
88	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat realme RMX2061 (SN: RKQ1.201112.002)	2026-06-12 08:09:19.17035
89	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-12 08:09:28.32716
90	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Mengaktifkan kembali fitur Anti-Spoofing pada perangkat realme RMX2061 (SN: RKQ1.201112.002)	2026-06-12 08:09:28.32716
91	1	UPDATE_DEVICE	devices	BP2A.250605.031.A3	127.0.0.1	Memperbarui info Device SN BP2A.250605.031.A3	2026-06-12 15:22:32.655786
92	1	TOGGLE_ANTI_SPOOFING	devices	BP2A.250605.031.A3	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat samsung SM-X526B (SN: BP2A.250605.031.A3)	2026-06-12 15:22:32.655786
93	1	CREATE_KEGIATAN	jadwal_kegiatan	1	127.0.0.1	Membuat kegiatan 'Rapat Uji coba' dengan 4 peserta	2026-06-15 07:11:58.061831
94	4	CREATE_KEGIATAN	jadwal_kegiatan	2	127.0.0.1	Membuat kegiatan 'Rapat Uji coba 02' dengan 44 peserta	2026-06-15 08:59:52.970885
95	1	CREATE_KEGIATAN	jadwal_kegiatan	3	127.0.0.1	Membuat kegiatan 'Rapat Uji coba 3' (LOCAL) dengan 0 peserta	2026-06-15 10:20:04.663155
96	1	CREATE_KEGIATAN	jadwal_kegiatan	4	127.0.0.1	Membuat kegiatan 'Rapat Test' (LOCAL) dengan 0 peserta	2026-06-15 11:19:34.510573
97	1	CREATE_KEGIATAN	jadwal_kegiatan	5	127.0.0.1	Membuat kegiatan 'APALAH' (LOCAL) dengan 0 peserta	2026-06-15 11:48:09.468321
98	4	DELETE_KEGIATAN	jadwal_kegiatan	5	127.0.0.1	Menghapus kegiatan 'APALAH'	2026-06-15 11:50:31.765423
99	4	DELETE_KEGIATAN	jadwal_kegiatan	4	127.0.0.1	Menghapus kegiatan 'Rapat Test'	2026-06-15 11:50:34.809198
100	4	DELETE_KEGIATAN	jadwal_kegiatan	3	127.0.0.1	Menghapus kegiatan 'Rapat Uji coba 3'	2026-06-15 11:50:38.159083
101	1	CREATE_KEGIATAN	jadwal_kegiatan	6	127.0.0.1	Membuat kegiatan 'Rapat Gabungan' (LOCAL) dengan 0 peserta	2026-06-15 11:52:52.487197
102	1	CREATE_KEGIATAN	jadwal_kegiatan	7	127.0.0.1	Membuat kegiatan 'Rapat Gabungan' (GLOBAL) dengan 0 peserta	2026-06-15 13:23:36.302421
103	4	DAFTAR_PESERTA	peserta_kegiatan	7	127.0.0.1	Mendaftarkan 6 peserta ke kegiatan 'Rapat Gabungan' (skipped: 0)	2026-06-15 13:25:07.144776
104	4	DAFTAR_PESERTA	peserta_kegiatan	7	127.0.0.1	Mendaftarkan 1 peserta ke kegiatan 'Rapat Gabungan' (skipped: 0)	2026-06-15 13:25:27.680786
105	51	DAFTAR_PESERTA	peserta_kegiatan	7	127.0.0.1	Mendaftarkan 1 peserta ke kegiatan 'Rapat Gabungan' (skipped: 0)	2026-06-15 13:26:22.585983
106	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-15 14:28:49.551423
107	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-15 14:28:49.551423
108	4	DELETE_KEGIATAN	jadwal_kegiatan	6	127.0.0.1	Menghapus kegiatan 'Rapat Gabungan'	2026-06-15 14:36:16.789812
109	1	CREATE_KEGIATAN	jadwal_kegiatan	8	127.0.0.1	Membuat kegiatan 'Rapat Besok' (GLOBAL) dengan 0 peserta	2026-06-15 15:02:14.910429
110	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-17 18:34:16.702651
111	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Mengaktifkan kembali fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-17 18:34:16.702651
112	1	DELETE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Menghapus Device SN: RKQ1.201112.002 (IP: 192.168.100.14)	2026-06-17 21:20:55.895028
113	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.14	Registrasi baru device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-17 21:54:42.852508
114	1	DELETE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Menghapus Device SN: RKQ1.201112.002 (IP: 192.168.100.14)	2026-06-17 21:55:19.33531
115	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.14	Registrasi baru device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-17 21:56:39.213851
116	1	DELETE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Menghapus Device SN: RKQ1.201112.002 (IP: 192.168.100.14)	2026-06-17 21:57:12.202479
117	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.14	Registrasi baru device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-17 21:58:02.38581
118	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-18 08:54:50.336929
119	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat realme RMX2061 (SN: RKQ1.201112.002)	2026-06-18 08:54:50.336929
120	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-25 10:27:36.066439
121	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Mengaktifkan kembali fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-25 10:27:36.066439
122	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.13	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-25 11:00:14.41658
123	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.13	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-25 11:02:06.482344
124	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.13	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-25 11:16:05.580125
125	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.13	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-25 11:33:34.228455
126	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.14	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-25 12:22:04.541468
127	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-25 12:23:29.44707
128	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat realme RMX2061 (SN: RKQ1.201112.002)	2026-06-25 12:23:29.44707
129	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-25 12:24:08.12055
130	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Mengaktifkan kembali fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-25 12:24:08.12055
131	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-25 12:25:55.10377
132	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-25 12:25:55.10377
133	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-06-25 12:47:20.234854
134	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Mengaktifkan kembali fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-06-25 12:47:20.234854
135	1	DELETE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Menghapus Device SN: RKQ1.201112.002 (IP: 192.168.100.14)	2026-06-30 07:24:20.950377
136	4	BIND_DEVICE	devices	RKQ1.201112.002	10.176.133.160	Registrasi baru device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-06-30 08:34:28.505245
137	4	BIND_DEVICE	devices	RKQ1.201112.002	192.168.100.13	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-07-07 00:02:16.763297
138	1	ADD_OPD	master_opd	4	127.0.0.1	Menambah OPD: Test Opd 003	2026-07-07 09:00:56.504404
139	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-07-08 09:20:17.407583
140	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat realme RMX2061 (SN: RKQ1.201112.002)	2026-07-08 09:20:17.407583
141	4	BIND_DEVICE	devices	RKQ1.201112.002	10.10.10.48	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-07-08 12:11:37.741066
142	4	BIND_DEVICE	devices	BE4B.251210.005	10.10.10.70	Registrasi baru device SN BE4B.251210.005 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-08-27 08:36:53.472446
143	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-08-27 12:40:28.125148
144	1	DELETE_DEVICE	devices	BE4B.251210.005	127.0.0.1	Menghapus Device SN: BE4B.251210.005 (IP: 10.0.2.15)	2026-08-27 12:45:44.748566
145	4	BIND_DEVICE	devices	BE4B.251210.005	10.10.10.70	Registrasi baru device SN BE4B.251210.005 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-08-27 14:01:09.188809
146	1	DELETE_DEVICE	devices	BE4B.251210.005	127.0.0.1	Menghapus Device SN: BE4B.251210.005 (IP: 10.0.2.15)	2026-08-27 14:42:19.874762
147	4	BIND_DEVICE	devices	BE4B.251210.005	10.10.10.70	Registrasi baru device SN BE4B.251210.005 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-08-27 14:43:21.802806
148	4	BIND_DEVICE	devices	AE3A.240806.046.T1	192.168.100.57	Re-bind device SN AE3A.240806.046.T1 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-08-27 20:14:46.215003
149	4	CREATE_KEGIATAN	jadwal_kegiatan	9	127.0.0.1	Membuat kegiatan 'Test Jadwal kegiatan' (GLOBAL) undangan 0 OPD	2026-09-01 09:20:15.265028
150	4	BIND_DEVICE	devices	RKQ1.201112.002	10.10.10.141	Re-bind device SN RKQ1.201112.002 ke Dinas Komunikasi dan Informatika oleh Muhamad Tarekh	2026-09-01 10:44:28.830665
151	1	ADD_OPD	master_opd	5	127.0.0.1	Menambah OPD: Test lagi	2026-09-01 11:43:57.60751
152	4	RE_REGISTER_FACE_KIOSK	users	031188791093271576	10.10.10.169	Re-registrasi wajah Muhamad Tarekh (NIP: 031188791093271576) via kiosk (kemiripan terverifikasi: 72.2%)	2026-10-21 11:42:22.118019
153	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-10-21 11:53:30.211997
154	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Mengaktifkan kembali fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-10-21 11:53:30.211997
155	1	UPDATE_JAM_KERJA	master_jam_kerja	1	127.0.0.1	Memperbarui profil jam kerja 'Reguler'	2026-10-29 09:48:38.440185
156	4	CREATE_JAM_KERJA	master_jam_kerja	5	127.0.0.1	Membuat profil jam kerja 'test' (OPD #1)	2026-10-29 11:16:48.558035
157	4	DELETE_JAM_KERJA	master_jam_kerja	5	127.0.0.1	Menghapus profil jam kerja 'test'	2026-10-29 11:16:54.592276
158	4	BULK_ASSIGN_JAM_KERJA	users	0	127.0.0.1	Menetapkan jam kerja 'Default Global' secara massal untuk 45 pegawai	2026-10-29 11:22:16.986843
159	4	BULK_ASSIGN_JAM_KERJA	users	1	127.0.0.1	Menetapkan jam kerja 'Reguler' secara massal untuk 43 pegawai	2026-10-29 11:22:41.806255
160	1	CREATE_JAM_KERJA	master_jam_kerja	6	127.0.0.1	Membuat profil jam kerja 'JK Anak Magang' (Global)	2026-10-29 11:24:53.731612
163	1	UPDATE_DEVICE	devices	RKQ1.201112.002	127.0.0.1	Memperbarui info Device SN RKQ1.201112.002	2026-10-29 12:07:15.502121
161	1	BULK_ASSIGN_JAM_KERJA	users	6	127.0.0.1	Menetapkan jam kerja 'JK Anak Magang' secara massal untuk 2 pegawai	2026-10-29 11:25:26.391075
162	1	SAVE_ROSTER_BATCH	roster_jadwal_shift	4	127.0.0.1	Menyimpan 4 jadwal roster & mereset 0 jadwal ke default	2026-10-29 11:26:20.228498
165	4	BULK_ASSIGN_JAM_KERJA	users	6	127.0.0.1	Menetapkan jam kerja 'JK Anak Magang' secara massal untuk 1 pegawai	2026-10-29 12:50:55.023756
164	1	TOGGLE_ANTI_SPOOFING	devices	RKQ1.201112.002	127.0.0.1	Menonaktifkan fitur Anti-Spoofing pada perangkat Kiosk Mobile (SN: RKQ1.201112.002)	2026-10-29 12:07:15.502121
166	1	SPOT_HANDSHAKE_DEVICES	devices	4	127.0.0.1	Handshake 4 perangkat Kiosk ke server SPOT (https://absen.meteoronyx.my.id): 4 berhasil, 0 gagal	2026-11-17 13:02:09.394841
167	1	SPOT_SYNC_BATCH	presensi_asn	0	127.0.0.1	[MANUAL] 0 terkirim, 14 gagal (dari 14 antrean)	2026-11-17 13:02:40.425843
168	1	UPDATE_SPOT_CONFIG	app_settings	SPOT_CONFIG	127.0.0.1	Memperbarui konfigurasi SPOT (URL: https://absen.meteoronyx.my.id, Interval Cron: 5 menit)	2026-11-17 13:03:18.980952
169	1	UPDATE_SPOT_CONFIG	app_settings	SPOT_CONFIG	127.0.0.1	Memperbarui konfigurasi SPOT (URL: https://absen.meteoronyx.my., Interval Cron: 5 menit)	2026-11-17 13:35:06.190405
170	1	SPOT_HANDSHAKE_DEVICES	devices	4	127.0.0.1	Handshake 4 perangkat Kiosk ke server SPOT (https://absen.meteoronyx.my.): 0 berhasil, 4 gagal	2026-11-17 13:35:14.925594
171	1	SPOT_HANDSHAKE_DEVICES	devices	4	127.0.0.1	Handshake 4 perangkat Kiosk ke server SPOT (https://absen.meteoronyx.my.): 0 berhasil, 4 gagal	2026-11-17 13:35:23.094206
172	1	UPDATE_SPOT_CONFIG	app_settings	SPOT_CONFIG	127.0.0.1	Memperbarui konfigurasi SPOT (URL: https://absen.meteoronyx.my.id, Interval Cron: 5 menit)	2026-11-17 13:35:34.53007
173	1	SPOT_HANDSHAKE_DEVICES	devices	4	127.0.0.1	Handshake 4 perangkat Kiosk ke server SPOT (https://absen.meteoronyx.my.id): 4 berhasil, 0 gagal	2026-11-17 13:35:39.392492
174	1	SPOT_HANDSHAKE_DEVICES	devices	4	127.0.0.1	Handshake 4 perangkat Kiosk ke server SPOT (https://absen.meteoronyx.my.id): 4 berhasil, 0 gagal	2026-11-27 12:29:19.042963
175	1	SPOT_SYNC_BATCH	presensi_asn	0	127.0.0.1	[MANUAL] 0 terkirim, 0 gagal (dari 0 antrean)	2026-11-27 12:29:25.227728
176	1	UPDATE_KEGIATAN	jadwal_kegiatan	1	127.0.0.1	Mengubah kegiatan 'Rapat Uji coba' (INTERNAL) undangan 2 OPD	2026-12-01 16:18:49.996284
\.


--
-- Data for Name: data_pegawai; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.data_pegawai (id, pin, nip, nama_lengkap) FROM stdin;
4	259	197807192010011005	PURWAHIDIN
9	276	198010092010011005	HUDORI
12	13096	198103042025211029	AMUDIN
13	11306	199308252020121010	OPI GUSSENO PARISHA
14	13100	197308112025211002	RAMIDIN
15	13102	197207052025211002	SUDARJAT
17	13105	196805072025211004	DURAHMAN
18	13106	200005242025212003	HESTI KHANIFAH
19	13107	199810262025212001	VIRA ULFIA CHOERUNNISA
20	13110	199709122025211002	RANDIKA EGI SAPUTRA
21	13111	199609112025211002	BICKO RAMBAY PRATAMA
24	13117	199609212025211001	MUSPIROH
25	13119	199505202025211003	AGIVIA SUTIANA BAYAN FAHLEVY
26	13122	199502152025212005	INDIANA
28	13126	199409212025211002	ASEP SEPTIAN FIRDAUS
29	13128	199212212025211001	SIGIT HERNOWO
31	13130	199110122025212003	OKKY NUR YANTI
33	13132	199107212025212003	NUR KHOLISOH
34	13134	199107062025211004	DAYAT
35	13136	198702142025211002	IPA MUSTOPA
37	13141	198503262025211001	MULYAWIGUNA
39	13143	198303152025212002	DEDE WIYANTI
40	13145	198302252025211002	SUKMAJAYA
44	13153	198102192025212010	DEWI KOMALASARI ARIFIN
45	13156	197804242025211003	DEDI
47	13161	197707152025211005	MUHAMAD SOLEH
49	13163	197112022025211002	HADI RIYADI
50	13165	196908072025211001	SAIDI
60	13179	199701022025211016	YOPI ROSSATUBAGUS HIDAYAT
91	209	197105232009061002	SUBUR
141	264	197901062012122001	GITA AMALYA
145	272	198004272014071003	INDRA PRATAMA
148	278	198104132010012012	SYARIFAH AENI
149	281	198105212012122001	IDA ZUBAIDAH
158	294	198208172008011005	AGUS SUTISNA
159	295	198209162008011004	UUS KUSMAYANTO
161	299	198212152006042021	ESTER BR SURBAKTI
163	304	198308162005021003	YUDDI PRASETYO HARTANTO
164	306	198402162010012012	WATI SUKMAWATI
177	176	196711211991022001	INANG WIDININGSIH
178	178	196712221991031007	SURACHMAN
179	182	196805062012121001	DADAN ANSORI
180	183	196807121993122003	drg. RATNA YULIANTI WIJAYA
181	185	196808142010011001	SIM WAWIH
182	186	196809072007011016	BAHRUDIN
183	187	196812012007011012	MULYANA
185	190	196901212008011006	YOYO SAHRODIN
186	197	196911222003121001	HARUN
188	200	197007172007011022	MOH SUTONI
190	207	197103082010012002	SITI ROHANI
193	214	197112062002121004	MASYKUR KURNIAWAN
194	215	197201012012121001	MUHAMMAD SOPYAN
197	222	197405162009011003	ADE SUWITAZI HAMDANI
198	223	197405212008011005	YASIN
199	224	197407042008011005	YULIYANTO
200	226	197408162012121001	AGUS DIAN
206	239	197609042009011002	MUSTOFA
208	242	197701092002121005	ARIF RAHMAN HAKIM
214	253	197712142003122004	LITA JUITA
216	13062	198201012025211007	MUDI MUDISTIRANDI
217	13071	197907062025211006	BURHAN
219	13081	197901192025211003	HENDI SUHENDI
220	13083	197604082025211012	DULMANAP
234	13042	197604212025211002	SUHERMAN
235	13045	200107122025212002	FIKA LUSTIANA FIRAMIKA
236	13048	199904222025212002	INdr.I REVISA
237	13051	199107262025212003	SUHERNI
238	13055	198904132025211001	SENA TEGUH FIRMANs.YAH
250	334	196802212007011007	HARIS
251	336	196806102014071001	RACHMAT MAULANA
252	338	196910132007011012	GATOT DARLYANTO
253	339	197001012010011012	SAHRUDIN
254	343	197008262005012006	EUIS KOMALASARI
255	344	197011042007011009	RAHMAT
256	345	197109212007011004	TISNO
258	349	197407112014081001	SAIFULLAH YACUB
268	363	197909122014071002	FIRMAN REZA ARDIANSYAH
270	365	198003152009011010	WAHYU MARHATA
272	367	198202102010012018	PARIDAH
274	370	198501192010011007	ONGKA SABUAN
284	14111	198205012025211003	ABDUL MALIK
285	14112	198704152025211005	MOCHAMAD SYARIF NUR HIDAYAT AFRIADI
286	14113	199907312025212002	YOLAMITA
337	3800	196803201995032002	Dra. RESMIYATI MARNINGSIH
377	3817	197301202007011009	ENDANG SUHENDAR
380	3830	197810132008011004	SUKIMAN
382	3834	198007312002121005	DEDI HERIYADI
385	13374	198212182025211003	DENI FARIANA
389	13402	198208112025211003	IIS MULYADI
390	13405	198103152025211005	DWI SETYO SUSILO
391	13406	198004062025211003	SUHENDAR
392	13407	197911102025211004	SARNO SANTOSO
393	13408	197705292025212001	IDAYANI
394	13410	197705152025211004	ENDANG
395	13411	197604212025211003	AMIRUDIN
396	13413	197309142025211003	ASEP RUSTAM
397	13415	197207172025211001	ACHMAD JURJANI
398	13416	197207072025211004	CECEP MAMUN
399	13417	197205232025211001	YADI NURYADI
401	13418	197203082025211001	SYAMSUL BAHRI
402	13419	197112152025211001	HISYAM
403	13420	197003052025211001	SIBLI
406	14221	196910022025211001	MUHTAJI
407	13201	199906262025211002	MOCHAMAD SOLdr.Y MAULADAN
408	13202	199812222025211001	FADHIL RAMADHAN SAPUTRA MUCHTAR
410	13204	199711272025212001	NOVIOLA ERISA
412	13205	199610042025212002	NIA OKTA RINA
413	13207	199606202025212002	DEVI ARISANDI
414	13208	199606182025212004	RAGITA ANDARI PRAHASTIWI
415	13210	199605122025211002	ALDI ANUGRAH ILLAHI
417	13211	199508152025211004	AHMAD MAULANA
418	13213	199410262025212002	RIZKA PARAMITHA OKTAVIA
420	13214	199409282025211003	MAULANA YUSUF
421	13215	199408272025212024	GUSTI HERMAWATI
422	13217	199406182025211002	GILANG ENdr.IANs.YAH PUTRA
423	13218	199312292025211004	VIPA AYU SETIAWAN
424	13219	199208062025211005	REGI GUSTRIYANA
425	13220	199208012025211006	YOGA FERDIANs.YAH
426	13221	199203142025211003	AJI SETIAWAN
427	13222	199201042025211005	MUHAMAD RIKI HENdr.IANTO
428	13223	199110202025212004	ROSMIYANTI
429	13224	199109162025211003	HAMDAN QADARSYAH
430	13225	199104022025211002	EDI
431	13226	199102202025211004	SUPRIATNA
432	13227	199011182025211004	DANANG INdr.ATMOKO
433	13228	199010062025211003	BUDI ALI HERIYANTO
434	13229	199008142025211007	ASEP GUNTUR AGUSTA
435	13230	199005052025211012	JAKARIA
436	13231	199005012025211007	ADI CAHYADI
437	13232	198903132025211003	MARDIANTA
438	13233	198807292025211002	YAKRIM
439	13234	198704282025211022	PRIMA RAMADHAN HERMANs.YAH
440	13235	198607302025211003	EKA YULIYANTO
441	13236	198603272025211002	HAMZAH
442	13237	198602132025211002	ABDUL KHOLIK
444	13238	198512122025211006	KHAIRUDIN
445	13239	198405132025212003	MAE MULYANI
446	13240	198303282025211002	BUDIAWAN
447	14269	200501132025042001	BELVA CECILIA
448	14270	200305022025042001	SRI ANNISA WULANDARI
449	14271	200303022025041001	FIRDAUS HAJIYANSAH
450	14272	200302072025042001	AULIA POETRI HAPSARI
451	14273	200201312025042001	DEVI RAHMAWATI
452	14274	200103212025041002	MUHAMMAD RIZKY FARHAN
453	14276	200005252025041003	MUHAMAD MUHIDIN
454	14277	199612172025042002	NISAA ASHRIA NURRIZQI
455	14278	199608282025041003	BUDI DARMAWAN
456	14279	199110082025041002	ADENG RUKMANA
462	4779	196907071990031007	ANA SUPRIYATNA
465	4776	196804252002121003	NUR ARIEF HIDAYAT
466	4778	196905172008011008	RUDI HARTONO
467	4780	196912072008011008	MASHUDI
470	4783	197005272008011002	URIP SYARIFUDIN
471	4784	197007162010011004	MOHAMAD CECEP
472	4785	197008182008011009	SUPENDI
473	4786	197111132008011003	AKHMAD NURHAENDI
475	4788	197202272008011004	KOSIM
476	4790	197304122008011011	SUPANDI
477	4791	197306012008011008	SLAMET BAYU SENTOSA
478	4792	197312092007011006	DJUHAERUDIN
479	4793	197404102008011008	MULYANA
480	4794	197406042008011008	MURSID HANANTO
482	4796	197702172008011004	MAULANA SOLEH
484	4798	197708082008011009	RUDI
485	4799	197709012008011005	FITRAH SURYANA
486	4800	197709022007011008	HAERUDIN
488	4802	197804152008011004	DEDI KURNIADI
489	4803	197809062007011007	ACHMAD DASUKI
491	4806	197910282008011003	OKI NURHIKMAT
492	4807	198103152008011009	TISNA
493	4808	198104142008011007	MILKI DRAJAT APRIAN
494	4809	198105172008011005	MADLUDIN
495	4810	198107032010011010	ENUR
496	4811	198209092008011008	SAEPUL AHMAD AMAMI
497	4812	198306062008011005	FAIZAL ARIEF
498	4813	198309232008011003	ANDUNG SUGIAWAN
500	4815	198405272014062001	SUHERNAH
501	4816	198406042008011002	JAMALUDIN
502	4817	198408122008011004	TB MOH. AUGUS SURYA DHARMA
503	4818	198412092014071002	IBNU FIRMANSYAH
506	13824	197509252025211003	MOHAMAD SUPRIYADI
508	13825	197601212025211001	SARWANI
509	13826	197602202025211001	ASNAWI
510	13827	197606082025211001	MUSI
511	13828	197609022025212001	LENI NURRAENI
512	13829	197611012025212001	NIDA NOVIANI
513	13830	197705072025211003	EPI
514	13831	197707042025212002	NENHA SUMIARTI
515	13832	197711132025211003	MINGGUS NOPANDI
516	13833	197803162025211002	UDIN
518	13834	197804242025212018	ANDRIANI KUSUMAWATI
519	13835	197810252025212001	YUTIN OKTORA
520	13836	197811032025211003	SUHERMAN EFENDI
521	13837	197902262025211007	HIDAYATULLOH
523	13838	197904042025211003	ABDUL HAERSYAH
524	13839	197906062025212001	DEDAH JUBAEDAH
525	13840	197907182025211003	EKO PURWANTO
527	13841	197908252025211001	ENDANG SUTISNA
529	13842	197912202025212001	LILIS ANGGRAENI
530	13843	198003042025211001	CEVI PONCO PRIBOWO
531	13844	198008142025211002	ALEK
532	13845	198008202025211002	MOHAMAD IKBAL
534	13846	198105122025211021	ABDUL ROHMAN
535	13847	198107202025211002	ARIS MUNANDAR
536	13848	198202162025211012	ACHMAD WILDAN
538	13849	198203092025211004	ASEP ISMAIL
539	13850	198207042025212005	EKA YULIANTI
540	13851	198212032025211005	MOHAMAD RAUP
541	13852	198303292025211005	BUDI YANSYAH
542	13853	198307252025211003	SUHAEDIH
543	13854	198410292025211003	ARMAN IROHMAN
545	13855	198504262025211002	TAMSIN ALRIZAL
546	13856	198603052025211006	HOLIDIN
666	13794	196804152025211002	SUHERMAN
667	13795	196809042025211001	KOSASIH
668	13796	196812082025211002	SANUDIN
669	13797	197007092025211002	YAYAT SUPRIYATNA
670	13798	197007182025212001	TATU WAWAT. S
672	13799	197105122025212001	NYI SUMARNI
673	13800	197202072025211001	TANA
674	13801	197202082025211001	MAMAT
675	13802	197203072025211001	AAN ROMANSYAH
676	13803	197210282025212001	SUSI ENDARWATI
678	13804	197211042025211001	ABDUL BAKAR
679	13805	197211292025211003	MULYANA
681	13806	197212032025211001	ASTARI
682	13807	197212262025211003	SYAIFUL HAKIM
684	13808	197301162025211004	AHMAD FAJARULMAN
685	13809	197303232025212001	AINI BURHANAH
687	13810	197304162025211002	PENDI
689	13811	197307242025211001	ABDUL WAHID
690	13812	197308112025211003	AYEP GUNAWAN
691	13813	197310052025211001	KHAERUL ANWAR
693	13814	197404262025211001	AJA
694	13815	197406112025211005	FADLILAH
695	13816	197406122025212001	NUNUNG ANDRIYANI
696	13817	197411062025211002	MUKSIN
698	13818	197501172025211002	ENDANG ROHMAT
699	13819	197503282025212003	SUKRIAH
700	13820	197504182025211001	MUHAMAD JAMSARI
701	13821	197507112025211001	ROHMANI
702	13822	197508082025211002	SOPIAN
703	13823	197509202025211014	BUDIONO
712	7936	196808261994031006	UJANG MAMAT
715	8704	197010112014062001	SUPIYANTI
720	9984	197707222012122001	DWI YULIARTI
756	7171	196607071991032011	ADE NAJAT
772	7172	196607071992031007	LARTO
798	9989	197708012014072002	NURYANI
800	10501	198010292006042007	YUKASMAINIJH
803	6918	196510221988032005	EEN HENAWATI
810	8710	197010152008011006	SUGIYANTO
816	10246	197902052014061001	HERIYANTO CHANRA
821	7175	196607081999032001	Dra. SITI KIPTIYAH RETNOWATI
823	7687	196802041993031007	Drs. IYEP
829	9479	197408192014062001	NANI SUMARNI
837	7176	196607101988032009	IKA MULYANI
847	10248	197902112008012008	SULASTRI
852	7177	196607101992122003	SUKMIYATI
881	7179	196607111994121002	SUARDI
889	9227	197212012014061002	ROHIDI
897	7180	196607112000032003	Dra. TRI RAHAYU NINGTYAS
912	7437	196704231988031005	II SOBIRI
931	8974	197111131997031004	RIDWAN
939	6927	196511061988031009	DULSAI
945	8975	197111132014062001	IDA ROSIDA
952	6928	196511071986102007	NENI SIRNAWATI
971	8465	197002202014072001	DEDEM
982	7442	196704271992021002	NAHRANI
994	6931	196511072008012002	ANAH MULYANAH
998	7955	196809241992031005	ABYAD EFENDI
1027	7445	196705021988031008	SOBRI
1029	8981	197111282008011003	KOSWARA
1035	10773	198306192014062001	LENY JUNIAWATI
1046	10262	197903082014072003	TATI SURYAWATI
1053	7703	196802181991031007	ASTARIWIJAYA
1061	10007	197708272014062001	NUNUNG NURHAYATI
1065	6936	196511111994031008	Drs. PAIDI
1066	7192	196607161991032006	RUYATI
1069	7960	196810051991031006	ZAHRUDIN
1071	8472	197003011991031002	SUHANDA
1078	10264	197903152014062001	YETI RAHAYU
1096	7194	196607172007011014	Drs. BAHRUDIN
1101	8474	197003051995081001	KURTUBI
1113	7451	196705051988031007	MUHAJAR
1115	7963	196810052008012005	Dra. ROSITA NURGRAWATI SYACHRONI
1119	8987	197112051997021002	MUHAMMAD AGUS SALIM
1139	6941	196511261986031008	DADAN ROSNAWAN
1140	7197	196607181988032009	SETIAWATI
1153	6942	196511272007011009	Drs. DAHYAR
1155	7454	196705052008011003	Drs. YAHYA
1167	10526	198101292014062002	IKA FARIHA
1171	7455	196705071988032011	ROSMIATI
1177	8991	197112152008011005	HIDAYAT
1185	6944	196511301999031003	Drs. CATUR RESTYANTA
1190	8736	197012011993072001	FITRIYANA SARI
1200	7457	196705111989021001	Drs. MOH ABDUL MALIK
1202	7969	196810121998022006	HERBARINI
1206	8993	197112252006041012	MUHAMAD SUNARDI
1214	7458	196705112007012017	Dra. NENAH
1227	6947	196512011995012001	Dra. MASWATI
1230	7715	196803012007011016	NURHAEDI
1247	7972	196810152014061001	RUMSIDI
1258	10788	198309062014061001	MUHAMAD HISAM
1259	6949	196512031988032007	JUHARIYAH
1263	8229	196906231999032001	Dra. YUNIARTI PRASTUTI
1291	7975	196810191998032003	ARINA ISRANI
1292	8231	196906241994122003	N TITIN SUPRIATIN
1297	9767	197606062014062001	MARDIYAH
1298	10023	197709252014061001	CHAMDAN SUYUTI
1299	10535	198102242014072003	KURNIASIH
1302	7464	196705182012121002	ZAENAL ABIDIN
1309	9768	197606082014062001	PRIMAS DIAN LAKSITASASTRI
1314	6953	196512101986102004	SURYATI
1316	7465	196705182014061001	MARWANDI
1333	7978	196810271997032004	Dra. HELIYATI
1334	8234	196906262014062001	Dra. NUR VADIAH
1344	6955	196512111986101002	ENDANG HAERUDIN
1348	7979	196810281991031006	ENDI SUANDI
1360	7212	196608102000122002	Dra. MIMI ROHMIATI
1362	7724	196803051992121004	MARJI
1373	10796	198310092014062001	RIKA OKTAPIANI
1374	6957	196512161990091001	MASDI MARJUKI
1389	6958	196512211986101002	AHMAD SUJAI
1390	7214	196608122010011004	Drs. MUTAMAR
1394	8238	196907012007011015	UUS SUHENDAR
1400	9774	197606231999032003	DWI HARYATI
1408	7727	196803061994012001	ELIN WELINA
1420	6960	196512271986031006	BAMBANG JOKO BASUKI
1423	7728	196803071993011002	Drs. SANUSI
1424	7984	196811071991032009	IRWAH SUNDARI
1437	7217	196608151989041001	AKHMAD YUSUF
1438	7473	196705291988031007	SYAEFUL BAHRI
1439	7729	196803072000031002	SARMILI
1442	8497	197003191991032005	IYUM
1453	7218	196608151991031010	HUDALLAH
1454	7474	196706031989032003	TRI WAHYUNI
1466	6963	196512302007011010	TASWIN
1470	7987	196811102008012020	Ir. YUDIASTUTI
1474	9011	197201272014062001	RIDA WAHYU RIANI
1476	9523	197412152014072001	EUIS PERMATA MIRA
1497	7477	196706061990032012	LATIFAH
1516	8246	196907071990031006	DENI WIRATNA
1522	9782	197607122014071002	SODRI
1545	7992	196811151992031006	SUPARLAN
1556	7225	196609021986102007	NUHAEROH
1558	7737	196803102008012009	ENOK YUNINGSIH
1571	7226	196609021999032002	Dra. CHATARINA JATI WURYANINGTYAS
1602	7740	196803122014061001	AKHMAD DIMYATI
1615	7485	196706102014061001	KUSMAERI
1630	7230	196609071989022003	MARIANA ULPAH
1644	6975	196601152003122001	Dra. Hj. LENI YULIANI
1660	7232	196609101992121001	MA`MUN
1667	9024	197202172014071001	MAHJUMI
1668	9280	197304032014062001	JAKYATUN NAPSIAH
1670	9792	197607252014072001	SITI AMANAH
1674	10816	198402072014061001	KHAERUDIN
1675	6977	196601262000121003	Drs. NASRUN MIRROBBI
1710	8003	196812091991031003	TAUFIK HIDAYAT
1730	9540	197502022014061001	KOMARUDIN
1736	7493	196706141998021001	MOEHAMAD DENI MARJOSO
1754	8006	196812121991032013	DESSY HERAWATI
1772	8775	197102022014061001	IMADUDIN
1783	8008	196812141995031004	SYAEFUDIN ZUHRI
1797	7753	196804011992022001	YAYAH ROKAYAH
1803	9289	197304272008011005	ARIEF FAUJILAH
1809	6986	196602111988031007	SOLIH
1815	8778	197102102014062001	KOMARYATI
1822	7243	196609172014071001	SUNARTO
1825	8011	196812152002121006	SAYUTI
1830	9291	197305042008012009	ERNAWATI
1831	9547	197502112014062003	ROPIAH
1853	6989	196602131986031005	SUKANDI
1869	7246	196609211992021001	Drs. DADANG HIDAYAT
1870	7502	196706171992021002	PARDI
1875	8782	197102152007012009	MULYANAH
1884	6991	196602131988032012	HOLILAH
1928	10833	198405072014062001	PADMI PERTAMI
1945	6739	196505021988031014	YUSRI
1948	7763	196804042014072002	TUTI SUPRIYATI
1960	10835	198405092014061001	DIDI SARMADI
1961	6740	196505021988032011	RUNAH
1963	7252	196610091991032003	RUMHAYATI
1976	6997	196602261999032002	Dra. ROSIANA GENTUR ASKINI
1985	9557	197503062014062001	YULYANAH
1992	6742	196505031990032011	ROHAYATI
2007	7511	196707011988032009	IKA YULIANA
2019	7000	196603021988031011	AWIN
2026	8792	197103072006042010	PUPU MAPHUMAH
2034	6745	196505041986101009	IDIS
2036	7257	196610151989041001	Drs. AHMADIN
2039	8025	196901012007011042	WARYOMAN
2048	10585	198108172014061001	AGUS HARI MAHARDIKA
2061	9818	197609122014061002	BACHRUDIN
2062	10074	197802062014082001	MUNAWAROH
2097	7005	196603051988032009	JUHENAH
2100	8029	196901021995121001	Drs. BICAR SUNJAYA
2107	10333	197908022008012006	SURIANAH
2114	8286	196908092008012007	Dra. NURAENI
2157	7009	196603071986102006	ENI HAYATI
2163	8545	197005051990052002	ENI RUKMAWATI
2189	7011	196603091986102003	SUHAEMI
2190	7267	196611021998022001	Dra. ERLITISDA
2191	7523	196707081999031001	Drs. KENEDI
2192	7779	196804141990031008	ASAN BASRYYAH
2204	6756	196505091986102006	ASMAWATI
2221	7013	196603102000121005	TATANG SUTARJO
2222	7269	196611041991031004	MA`MUN
2235	6758	196505101989041002	MUJAD SUDRAJAT
2244	9318	197307162014062001	Dra. CUCU WIDANINGSIH
2255	8039	196901121992022001	ETIN KURNIAWATI
2266	6760	196505121984102005	NUR ENCIH
2271	8296	196908212014062001	Dra. INDRIYATI BUDIRAHAYU
2281	6761	196505131986031012	A HAERUDIN
2288	8553	197005132007012015	EUIS KOMALASARI
2301	7786	196804161997022001	Dra. H. MUSTIKA SARIWATY
2312	10858	198409122014061002	BASUNI
2313	6763	196505131988031013	KULUNAPSIN HAFIZ
2316	7787	196804211991032009	RAHAYU SUSENO
2330	7020	196603151990031008	ABDUL MAJID
2331	7276	196611101985111001	IIS SUADI
2343	10604	198109232014071001	UJANG WAHYUDIN
2344	10860	198409282014061002	INDRA SUPRIYATNA
2348	7533	196707141988032010	NURYANI
2353	9069	197204202014071001	MIFTAHUL JANAH
2361	6766	196505161990031003	SUKARDI
2366	8046	196901181991031007	AHMAD DURI
2393	10863	198410042014072002	NENG KOMARIAH
2629	9087	197205102008012012	SITI MARYAM
2412	7281	196611132007012007	ZARNI YANTI
2421	10097	197804022014072001	SRI HAWEANINGSIH
2426	7282	196611141990092001	ENI KULSUM
2429	8050	196901271991031001	BAMBANG BASUKI RAHMAT
2439	10866	198411012014062003	SRI NURANI
2440	6771	196505211995122001	Dra. BUDI SRIWAHYUNI
2441	7027	196603202007012012	Dra. TRI WAHYUNI
2443	7539	196707221991031007	MAIN
2457	7028	196603211992121001	SUJAAN
2459	7796	196805042002121003	KUSWARA ADI SAPUTRA
2490	7286	196611171986102002	ASNAH
2493	8054	196902011991031008	KASIM
2523	8056	196902021991032011	MELATI
2529	9592	197506022014061001	AHMAD JOKO PRAKOSO
2544	9337	197308232014062001	SURIYAH
2551	6778	196506011989021004	NASRUDIN
2559	9338	197308252000031007	RD MARNO AGUSTYAN
2567	7291	196611222007012012	Dra. UMMI ZUMROH MAHBUBAH
2580	7548	196707301990032006	SRI RAHAYU
2581	7804	196805101992021002	SARIPUDIN
2584	8572	197006012008012021	ACIH MINTARSIH
2594	7037	196603271989042001	MULYANI
2602	9341	197308311999032008	ANI KUSNINDAR
2612	8318	196909112014061001	Drs. SAIDIL HUDRI
2617	9854	197612052008012008	RUMINAH
2618	10110	197804202014061003	MOHAMAD AWALUDIN
2621	6783	196506042007011043	Drs. SUPARMIN
2622	7039	196604011988031010	SALIHAN
2624	7551	196708031992121001	MUHADAN
2625	7807	196805111991032011	IDAH MEIDAH
2636	6784	196506051986102012	JUJU JUHAERIAH
2647	10112	197804242014071001	ADE RUDIANA
2648	10368	197910122014061002	AGUNG HERMANTO
2653	7297	196611251991031006	SUDARMIN
2660	9601	197506172014071001	YALATIF
2662	10113	197804272014061001	TOYIB
2666	6786	196506061986102009	ELI HERLIATI
2673	8834	197104162014062001	SITI ROFIKOH
2681	10882	198412252014061002	MUHAMAD ISANATALIS FIRDAUS
2682	7043	196604041997021002	Drs. HERU JOKO PITOYO
2685	7811	196805141990031009	ISMAIL
2688	8579	197006081990032002	MARYAMAH
2695	10627	198111162008012011	HERAWATI
2700	7556	196708061992022002	MARSIAH
2726	10629	198111232014061001	AHMAD DARU HERIYANTO
2728	6790	196506081986032017	WIWI WINARNI
2738	9606	197506282014062001	RINI HASTUTI
2745	7559	196708091990031004	PAIDI
2748	8583	197006111990031004	RUSDI
2772	6793	196506091993011002	Drs. ASEP HERI
2781	9097	197205182008012005	KOYATUL APSAH
2788	6794	196506101984122006	Dra. MUTIAH
2806	7307	196612171988031007	TABRANI MABDUL SYUKUR
2808	7819	196805252014062001	SUMIYATI
2809	8075	196902151999031007	Drs. BUDI HARIMAN
2820	7052	196604101992121001	JAYADI
2821	7308	196612191999031003	Drs. KUSRIYONO
2823	7820	196805301990052001	SUAELIAH
2838	8077	196902172014061001	JARKASIH
2849	10893	198502202014062002	ADE KURNIASIH
2851	7054	196604111989042001	NURHAYATI
2852	7566	196708282014071001	NURDIN
2857	8846	197105062008012010	UCHTI MUKARROMAH
2858	9102	197205312006041005	MAMAT NASARUDIN
2867	7055	196604111992021001	AHMAD YANI
2874	9103	197206012012122001	SUSWANTINI
2881	10895	198502222014062001	EKA PUSPITASARI
2882	6800	196506131988031011	ABDUL NAJAR
2885	7568	196709012007011009	MUHAMAD SOLEH
2906	8593	197006191991032002	MURTASIAH
2918	7314	196612301990052002	RACHMASITA
2929	10898	198503032014061001	BUBUN MULDANI
2930	6803	196506141988031011	ADE SUBARLI
2946	7060	196604121991032008	SARKINAH
2958	10644	198201022014062001	ENUNG SUPRIATIN
2987	9878	197702042014072004	LINDA LILYANA
2991	6807	196506161995121002	Drs. NGATEMAN
2993	7575	196709112007012011	IRUL RUKMINI
3000	9367	197312012008012006	ETIN SUDARSIH
3019	6809	196506201984121001	ASEP DADANG SANUSI
3021	7321	196701041988031002	SUHENDI
3030	9881	197702112014062002	KUSRIYANTI
3094	7070	196604161986102007	TATI ASNAWATI
3099	8606	197006301994122001	Dra. SUHASTUTI
3123	6816	196507051992032003	Dra. S LULIK INPATWATI
3129	8608	197006302014061001	KARMIDI
3139	7073	196604181990031006	KUSNAWAN
3143	8097	196903121990031006	OMAY ISMAYA
3149	9889	197702282014061001	MUHAMAD SUBCHAN
3155	7074	196604201988032012	JUMIATI
3158	8098	196903121990032004	SUNTINAH
3167	10914	198506132014061001	NURUL HIDAYAT
3174	8355	196911021991031006	SYAMSUL
3185	6820	196507101986032024	MUNIROH
3191	8868	197106072006041015	WAWAN ERAWAN
3200	6821	196507102007012012	Dra. TUTI MULYATI
3203	7845	196806181997032003	SUMARNI
3207	8869	197106082014061001	JAKA SAPUTRA
3215	7078	196604241986102004	TITI SUPRIATI
3250	7336	196701192014062001	YANNI DEWIDA
3256	9128	197207011999031005	DADAY HIDAYAT
3293	10410	198002172014071002	PRATAMA SUSILO WINARDI
3295	10922	198507162014062002	ENDAH KUNCORO
3297	7083	196604291993012001	IDA IRNAWATI
3333	8621	197007211991032006	ECIN KURAESIN
3338	9901	197704062008012013	NURLAELA
3343	6830	196507171991031012	BUDI PRIYONO
3344	7086	196605011988031010	WAHYUDI
3345	7342	196701282007012009	Dra. YASMA AZRIDA
3364	8623	197007251991031005	ABDUL AZIZ
3373	7088	196605061990032006	MAS`AMAH
3374	7600	196710191994032003	Dra. SUGRAHONOWATI
3379	8880	197106252014071001	ABDURACHMAN
3387	6833	196507201986102011	SRI ROHYULYATI
3403	7090	196605061999031007	Drs. ARSULINDA
3410	8882	197106282006041009	DEDI SUMARNA
3422	7603	196710221998022003	SRI DARMASTUTI
3437	6836	196507231988032005	ELY LATIFAH
3438	7348	196702032007012014	TITIN MUNIFAH
3440	7860	196807051990031007	AHMAD BAEDILLAH
3442	8372	196911232008011005	Drs. MUNTAKO
3443	8628	197008011999031005	Drs. AGUS SULISTIYONO
3453	7093	196605091986101004	AMZAH SUPRIADI
3455	7861	196807051991031011	NAKUM ROMANSYAH
3456	8117	196904042008011007	JUANDA
3470	7862	196807052007012017	MAHDIATUL UMAMAH
3481	7095	196605101988031021	EDY  SUPRIADI
3482	7351	196702051988032006	SITI PURHANI
3483	7607	196710271993021001	DADANG SULASTOWO
3488	9143	197207132014061001	AMAT SUPIYULLA
3496	6840	196508021994121001	Drs. BADRU SOLIHIN
3512	6841	196508031986102009	NURHASANAH
3527	6842	196508031988031009	HASAN BASRI
3528	7098	196605121995121002	Drs. MARIMAN
3531	7866	196807111990031006	MUCHTAR
3534	8634	197008062007012018	SULASTRI
3544	6843	196508031992032009	NURMI
3563	7356	196702061998022002	Dra. UTAMI
3564	7612	196711041994031006	HAMIDI
3565	7868	196807112007011013	TATENG JULIANA
3576	10684	198206012008011004	NAHRAWI
3578	7101	196605151988031014	SUPRIYADI
3580	7613	196711051988031008	USUP SUSANTO
3593	6846	196508051994031008	Drs. AGUS MULYADI
3595	7358	196702091988032004	YOYOH ROHAYATI
3602	9150	197208011999031001	SURATMAN
3615	8127	196904131992031005	AKHMAD AZIZI
3617	8639	197008101991031010	MUHAMAD AGUS TAUFAN
3636	9920	197705022014071001	SUKARYA
3638	10432	198004272014062004	DENI HANDAYANI
3651	9665	197510092014062001	HUMAYAH
3658	7362	196702121988031007	A HAKIM
3669	10690	198207142014071001	ENDANG SUPIANA
3671	7107	196605161989032009	NANI SUHARNI
3673	7619	196711082003122003	Dra. SUTINI
3687	6852	196508101986032025	HASANAH
3688	7108	196605161994031006	ARYASIN
3689	7364	196702132014061001	SUHERDI
3705	7109	196605171988032014	ENTIN TURYATI
3707	7621	196711091998022002	Dra. CUCU NURHALIKA
3711	8645	197008142007011015	ASMAR
3722	7622	196711101992031007	SUHAERUDIN
3724	8134	196904152008012012	Dra. ROHMAH EMI SETIANINGSIH
3757	8136	196904172014061002	MADROMI
3768	7113	196605251997022001	Dra. RADEN RARA SRI MURNIHARTATI
3771	7881	196807212014062001	MASLULAH
3786	7370	196702172005012002	SOBRIYAH
3788	8138	196904181997022003	Dra. SUNARNI
3800	7115	196605271988031004	HAMDANI
3842	10445	198005262008012007	MILAWATI
3847	7630	196711162002122003	Dra. N IMAS ROHMAWATI
3856	9934	197705152014061002	ANIS FUAD
3861	6863	196508192007012005	Dra. EPON HARYATI
3875	10959	198602212014062002	ELIA SETYOWATI
3882	8400	196912152007012027	EL MUSDALIPAH
3893	7121	196606021988032006	SUKARYATI
3945	8404	196912201991032008	MARDIYAH
3974	7638	196712012008012008	Dra. SULISTIYANI
3977	8406	196912251990032006	ASWANIH
3989	7383	196703071993012002	SITI ROHANI
4003	6872	196509071992022001	NURDIANAH
4007	8152	196904282008012008	Dra. ATRISNAH
4017	7129	196606061987032006	Dra. SRI SUKARMIATI
4018	7385	196703082007011012	AHMAD ROHILI
4022	8409	196912272007012013	OOM KOMARIYAH
4049	7899	196808052002121006	Drs. H. BUSRO
4051	8411	196912282007012013	UMI RAHAYU
4056	9947	197706032014061002	IWAN YUNIARSA
4071	10204	197810122014062001	SITI HASANAH
4075	6877	196509112012122002	Dra. RINOWATI TRI HANDAYANI
4086	10205	197810142014062001	ADE CANTI YUNITA
4089	6878	196509121989032004	TITIN KOMARIAH
4090	7134	196606101989032011	UPEN SALBIAH
4105	6879	196509121989041001	MUHAMAD ROMLI
4112	8671	197009111990092001	DEDEH KURNIASIH
4137	6881	196509121998022001	Dra. ERNADELIS
4143	8417	197001022000031007	SUKARTA
4147	9953	197706092014062002	MASRUROH
4150	10721	198212102014062001	ISTI ZAENUR ANISTI
4151	6882	196509122007012012	Dra. PENI HERMAWATI
4153	7394	196703201992121001	ARYANI
4179	10211	197810312014062002	NIRA ROSANTI
4183	6884	196509141989031009	A NASUTION
4186	7652	196712191998022002	Dra. ITA CAKRA WISITASARI
4187	8164	196905072008011011	RAPIUDIN
4189	8676	197009142008011007	SUMIYADYH
4198	6885	196509141994031005	Drs. UMAR KOMARUDIN
4200	7653	196712281994032002	Dra. ERMIYANTI URM
4201	7909	196808111995122003	Dra. ROSLINA HENNIWATY GURNING
4213	6886	196509151991032006	ITA ROSITA
4220	8934	197108241998021001	M ALI SOBARUDIN
4223	9702	197601202014061001	WANI KURNIAWAN MUHAMAD
4229	7143	196606141998021001	Drs. DIDIK INDARTO
4230	7655	196712291994032004	SRI HARYATI
4235	8935	197108292007011006	MOHAMAD NUR
4243	6888	196509212000121002	Drs. SUNARDI
4248	8424	197001071992021001	MUHAMAD SAYUTI LUKMAN
4272	6890	196509241989031016	Drs. ANANTA YONATHAN
4273	7146	196606161988032013	NURFADILLAH
4274	7402	196703292005012003	RITA ROSITA ISWARA
4276	8170	196905102014062003	MASITOH
4281	9706	197602012008012012	JULAEHAH
4287	6891	196509252014061001	SUPRIONO
4306	7916	196808162014071001	YAYAT RUDIAT
4318	6893	196509301986031009	WARYO
4320	7405	196704021991031009	SUHERMAN
4335	6894	196509301989022001	MAHMADAH
4347	10478	198008162014072001	AAS
4353	7663	196801032008012013	SUPRIATIN
4368	7664	196801041989022001	SUDARMI
4381	7409	196704051989022001	ANA CHRISTINA HARIYANTI
4393	6898	196510012007012012	HANIFAH
4408	10994	198612022014062001	DELITA RESTULAHI
4433	9204	197210152008011003	JUPRI
4459	8182	196905222014061001	ADE MULYADI
4468	10486	198009172008012015	ISTIKOMAH
4472	7159	196606271988031006	AHMAD SUPENDI
4473	7415	196704081988032011	UMIYATI
4477	8695	197010082000031007	AGUS WIJAYANTO
4486	6904	196510111986031014	HASAN BASRI
4487	7160	196606271999031003	Drs. MARSIDI
4488	7416	196704091986031005	RADEN ADE PUJIHARYANA W
4504	7417	196704091988031010	MADROHIM FIRMANSYAH
4507	8185	196906021991032007	HERLINA SUHARJO
4513	9977	197707152014061001	KHOLIL
4520	7418	196704091989041001	AMIN ABDULLAH
4521	7674	196801171991032002	MAEMUNAH
4553	8188	196906031990092001	ARYATI
4557	9212	197210272014072001	YULIA WARDAH
4565	7165	196607032002122002	MASMATUL YUSRO
4567	7677	196801221992032008	TATI SURYATI
4569	8189	196906031991032010	ULPAH LATIPAH
4610	7937	196808262007011015	JUNAEDI
4611	8194	196906052000031010	NURDIN
4612	7688	196802051991121001	SAEPUL ULUM
4615	9994	197708102000031006	MOCH AMINUDIN
4619	9744	197604182014061001	MUHENDANG
4621	7701	196802151988121002	MOHAMAD SAIH
4622	10517	198101012014071005	GUSNUL YAKIN KRIDA LAKSANA
4623	10267	197903272014062003	NURLAELAH
4625	10780	198307172014071003	HAERUS SOLIHIN
4627	10022	197709232014062001	MAPROHAH
4630	10290	197905052010011026	MULYADI
4631	10548	198105012014061001	PEPEN HERMAYANA
4632	10804	198312072014062002	DESSY HIRAWATI
4633	8759	197101042006041013	RASIAN
4634	9016	197202052014061002	FARID
4635	9534	197501122014081001	MULYADI
4636	9791	197607212014062002	RIKA MERDEKAWATI
4638	10820	198402172014071002	RIFQI AWAMI
4639	10057	197712282014062002	DIAN PERMANA DEWI
4643	10321	197907102014061001	AJAN JUNAEDI
4645	9556	197503012014071001	NANA PERMANA
4647	8022	196812311991121002	ATMAWIJAYA
4648	8534	197004232000031006	ADI SUPRIADI
4652	10331	197907252014071002	ENJEN
4653	8797	197103112014062001	FITRIA WAHYUNI
4655	10080	197803012014062001	ADE MULYATI
4658	9828	197609252000031002	ABDUL KODIR
4659	8293	196908201990031003	KHOTIB
4660	9829	197609252010011006	ALBETRI
4663	9075	197204252014061002	DIAN PERMANA
4664	9077	197205022014061003	NURDIN
4665	10870	198411182014071001	BADRU SALAM
4666	9083	197205062010011004	ISKANDAR
4667	9852	197612042014061002	NANA MULYANA
4668	9598	197506121999031007	NEDHA SYAM
4669	10366	197910102008011010	SUHAEMI
4670	7552	196708041986031002	AMANG
4671	7809	196805122014062001	ETI PURWANINGSIH
4672	8321	196909132014062002	BANDAWATI
4673	7810	196805141990031008	SATIBI
4677	10887	198501162014061001	LUTFIYANTO
4678	9096	197205172008012007	NURHAJANAH
4679	8331	196910011999031007	IWAN RISWANDA
4681	9356	197310312014061001	NURHAYADI ZAINI
4682	9612	197507052000031002	HARIRI
4683	10636	198112162014062002	DENIK PRIHATI
4684	8335	196910042014061001	ATANG
4686	7315	196701011991031013	SUARDI
4690	10647	198201092008012006	SRI YULIAH
4691	7576	196709121988031005	ASRI
4692	9368	197312082014062001	KUSRIYAH JUNIAWATI
4693	10137	197806072014062003	NURWAHYUNI
4694	9882	197702132014071003	BUNYANI
4697	10653	198202022000121002	IMAN NURYADIN
4699	10399	198001192008012008	ADE TRIANINGSIH
4703	8100	196903151999031007	ACUN
4704	8618	197007112008011006	AIRUDIN JAFAR
4707	7599	196710172010011001	ACHMAD SUHERMAN
4708	10928	198508122014062002	FELA ALIF FALUMI
4709	6834	196507201991122001	DJUBAIDAH
4710	9142	197207122014071002	MADSOIH
4711	9910	197704152008011003	SAPTAMIHARJA
4713	10173	197807241999031001	IBNU QULYUMI
4716	10434	198004292014061002	ANDI ISNAYADI
4718	7626	196711112014061001	MUHIDIN
4719	9163	197208122014061001	MUHAMAD MAULA KHANA
4720	10188	197808172014061002	AHMAD YANI
4723	8143	196904242014081001	FAYUMI FUAD
4724	10961	198603032014072001	WIWIK KARTIKA SARI
4725	10706	198209202014061001	NURDIYANSYAH WIJAYA
4727	9941	197705242000121001	HARIANTO
4728	10200	197810052014072001	MISLIYATI
4732	9948	197706052000031002	SAMSUL MUIS
4733	7645	196712102014081001	IDAT KODRAT KADARUSMAN
4734	9693	197512222014061001	IWAN KURNIAWAN
4735	10973	198605172014061001	WAWAN SUPRIYADI
4736	10718	198211272014061001	INDRA SAFARI
4737	10207	197810252014072001	JUHERIYAH
4739	10977	198606082014062001	FITRIYAH
4742	10470	198008012014062001	ADE RAHMAWATI
4744	8426	197001082010012002	ENEH
4746	10735	198301222014062002	EKA WAHYUNI
4748	10480	198008202014061002	BUDI STIADI
4749	7665	196801042012121001	TUNGGAL RASA
4751	8179	196905192000121002	ANTA
4752	7413	196704052014062001	HADIJAH
4753	10743	198302092014071002	IWAN PRIYAWAN
4754	7672	196801161991031003	HOLILI
4755	10746	198303092008012004	SRI MUNIARSIH
4758	10750	198303282014062003	NUR NISPU DIYOWATI
4759	14219	196711172025212002	IIS YULIANINGSIH
4760	14220	197106052025211002	ROSADI
4762	14164	196810052025211002	ISHAK
4763	14165	197306212025211001	SUHERI
4764	14166	197808272025212001	NURMALASARI ROMADHONA
4767	14122	199208252025212005	SITI ZAKIYAH
4768	14123	199912232025211003	DRAZAT TRISNA PRAYOGA
4769	14178	198202282025211003	ASEP SAEFUDIN
4770	14179	198512272025212001	SITI NURWATI
4772	14168	199104232025212002	FITRI APRILIANI
4773	14195	197712042025212002	SUHAIDAH
4774	14196	198511142025211004	IRFAN SETYADI
4777	14132	197707022025211002	SUHARTA
4778	14133	197902202025211001	SONI SANJAYA
4779	14134	198207212025211002	TUTUR ROHMAT
4780	14135	199306062025211002	SUTISNA
4783	14148	196903172025211001	UDIN WAHYUDIN
4784	14149	197803152025211001	ADNA
4785	14150	198306072025211001	WENDI
4786	14191	197207242025211001	AHMAD HAJIJI
4787	14192	197404292025211001	ARYANTO
4789	14204	197009012025211001	ANDI SUPRIYANDI
4790	14205	198312102025211002	SUPARTA
4791	14206	198904162025211005	UUF SYAEFULLAH
4792	14207	199206012025211003	ANGGA
4794	14143	197605122025211002	DIDING DAMYATI
4795	14144	198104162025211017	MAHMUDIN
4796	14145	199301022025211002	ARIF INDIARTO
4797	14169	197902272025211001	AHMAD SOPIYAN
4798	14170	198611022025212002	JARIYAH AMALIYAH
4801	14138	197310152025211001	FATWA IMADUDIN
4802	14139	197502222025211001	MUMU MUARI
4803	14140	198507132025211001	JAMHARI
4804	14141	198701072025211003	JEMI MAULANA
4806	14194	197604292025211003	HERI WALUYO
4807	14188	198312162025212002	SITI ROGAYAH
4810	14116	197112152025212001	SITI AMINAH
4811	14117	197405202025212002	YUYUN YUHANAH
4812	14118	197603032025211001	MARJUKI
4813	14119	198008072025211005	AAN ANDRIANTO
4815	14125	197307082025211001	MUHTAR
4816	14126	200003112025211001	NOER MUHAMAD BAGOES WIRA MORFHY
4819	14129	198405112025211009	WIJAYA UNTUNG
4822	14153	197501042025211001	HENDI
4823	14154	198209242025211008	DODI FIRMANSYAH ARIF
4824	14155	199107262025211002	AHMAD DAMROJI
4825	14156	199808012025212003	MUSLIHA
4826	14157	200109292025212006	SONIA NADIA MUSLIMAH
4828	14159	197409052025211002	EMAN SUMANTRI
4829	14160	198203292025211002	ENDANG MUSTOPA
4830	14161	199006152025211004	MUHAMAD ASEP NURJAYA
4831	14162	199902172025212001	LISDA AMALIA
4834	14182	196911032025211001	LUKMAN LUDY
4835	14183	197302182025211004	MADSALAEH
4836	14184	198507182025211003	AHMAD SUHILMI
4837	14185	198606122025212004	SUNENAH
4838	14186	198304012025212001	SURTINAH WATI
4839	14187	198610232025211001	PANJI KURNIA
4840	14189	198101172025211004	ABDUL RUSYDIYANA
4841	14190	198310132025212001	WIDIA PURWATININGSIH
4842	14197	196904022025211002	MANGSUR
4843	14198	198807272025211002	USMAN SUAEFI
4845	14200	197601072025211003	SAPTA
4846	14201	198209172025212001	DHIANI RIFQIA
4847	14202	199002092025212003	UFI YULIANTI
4849	14209	197101012025211003	DULHADI
4850	14210	197911082025211006	MOHAMAD SANUDIN
4851	14211	198203102025211005	SADUPI
4853	14213	196904292025211001	SUPRIYANTO
4854	14214	197203022025211015	EKO TALKA R
4855	14215	198206022025211030	JAYA KUSUMA
4860	14174	197208042025212001	AMILAH
4861	14175	197406052025211001	SUPENA
4862	14176	197702152025212002	LINA PARLINA
4863	14177	199402082025212003	INTAN AYU HARMUWANI
4865	14217	197404042025212001	UMAMATUL MAGFIROH
4866	14218	198105272025211004	MULYONO
4867	11520	199307112020122022	dr.. RAENI WULAN PERMATA
4873	13568	198806152025211002	ABDUL MUKTI
4875	12033	199406212022032010	dr. TIRTHA MAHARANI TIMOTIUS
4879	13569	199109162025211020	YOPI YANA SEPTIHAN
4883	12546	199306302022032016	DILLA WAHYUNI
4886	13570	199207132025211003	ARI PERMANA
4887	11523	199405242020122030	dr. MIA RAISSA ULINA
4893	13571	199403032025212003	META FITRIANI
4894	11524	198605202020122013	drg. LINTANG HAPSARI PUTRI
4897	12804	199008212024211007	dr.. NAPARUDIN
4899	13572	199701152025211001	RAMD ACHMAD NUARI
4900	11525	199208202020122017	dr. AMELIA ALRESNA
4904	13573	199704152025212002	SHELVA
4908	12806	199203242024212017	dr.. EVA SILVIA RUSDIANA
4910	13574	199901042025212002	RESDIANA
4914	12807	199204102024212022	dr.. RINDAYU AMBARSIH
4916	13575	198201202025211002	MARGIA
4918	12040	199206022022032011	dr. KHAIRUNISA SIREGAR
4929	11530	199201232020121012	drg.. THOMAS ANDREW
4936	11531	199001152020122014	dr.. DWI UNTOROWATI
4940	13579	197408112025211002	MUHTADIN
4941	11532	199010172020122012	drg. ANNISA AMALIA
4945	13580	197607292025211001	SARIPUDIN
4946	11533	199402122020121013	dr. ABDUL ROIS ROMDHON
4952	13581	197910232025211001	SRI MULYONO
4956	12814	199303112024212022	dr.. INTAN RUTH MARITO
4958	13582	198102202025211002	SUHENDRI
4959	11535	199009102020121011	dr. RIZKY SEPSARIANTO
4964	13583	199808022025212004	RISKA ARIYANI
4965	11536	199101122020121008	drg. MUCHAMAD ALAM HAMINATA
4970	13584	199411122025212003	LITA ANJANI
4971	11025	198108092010012009	drg. NOVI AGUSTIANTI ANGGRIAWAN
4972	11537	199402212020121012	drg. GUNTUR YUDHA DWI PUTRA
4978	13585	199507272025212004	SELVI ALVIANI
4979	14353	199508232025042003	drg. EMASTARI ROSYADA AGUSTIANA
4981	11538	199104102020122021	drg. ROMAULI MARGARETH
5000	12820	199403242024211011	dr.. ARGHA YUDIANSYA
5004	11029	197706172009022004	ELAH
5011	11542	199103122020122011	drg. RESTYANI DANIAR
5018	14358	199401052025042001	dr. EKAMALA PUTRI ALMI
5031	12824	199410102024212025	dr.. NAN IKO KARINA BERUTU
5033	13592	197603262025211002	RIFAID
5043	12058	199207302022032006	dr. RAYNI ANUGRAH
5048	13594	198703062025212002	dr. SAPUTRI DWILISTANTI MARTALENA
5064	13596	199008292025212001	EQY AROFAH
5066	11037	198701172019032011	dr. TITA YANWARITA
5067	11549	199103302020122009	dr. DIAN KUSUMA NINGRUM
5069	12829	199509132024212015	Ns.. VITA FATIMAH
5071	13597	198008282025211019	BAMBANG IRAWAN
5073	11550	198803082020122008	drg.. SYAFIRA ARIEFFAH
5080	11551	199309132020122013	dr. SYIFA QURROTU AINI
5105	11554	199102142020122012	drg.. NI WAYAN SRIWIJAYANTI
5113	11555	198903082020122013	drg. LESTI MERDALINA
5126	13604	197102272025212002	SOEBAEDAH
5128	11045	198312252019031007	dr.. JOKO HARYANTO
5129	11557	198511112020122009	drg. IMERIA DIANESTI
5134	13605	197404022025212001	HENI YUSANTI
5138	12070	199307082022032006	dr. KIKI ROSMAYANTI
5143	13606	197404302025211001	BUBUNG ABUL HAYAT
5152	13351	199203182025042001	drg. PUTRI BINANGSRI BARUS
5153	13607	197407292025212002	SRI YULIASARI
5155	11048	198512112019032008	dr.. ISNA HULLIYYAH
5156	11560	199305042020122023	drg. MAIRISA SULFANI
5157	11816	198710302022032002	drg. HELMY OKTAVIANY HAMKA
5162	13608	197408032025212001	NURHAYATI
5164	11561	199108252020122018	drg. MERCEDITA GINTING
5170	13609	198104232025212005	YENNY NUR AFRIANI
5172	11562	198908172020122009	dr.. FIRSTY AYUSHA KURNIASARI
5182	11819	198901202022032004	dr. JOANITA SANTOSA
5186	13355	199403032025042001	drg. AINI RAMADHANI
5195	13356	199404152025042002	dr. ELIZABETH SYAILENDRASTUTI SUSANTI
5200	11821	198903272022032008	dr. DINI PRIMA UTAMI
5208	11822	198901062022032004	dr. ANITA AMANDA DEWI
5213	13358	199504082025042001	drg. APRIANA NOFITA SARI
5222	13359	199506152025042003	dr. LORENZA CLARA BERINA
5227	11824	198807092022031004	dr. TAUFIK NUGRAHA
5231	13360	199706162025042003	dr. JENNIFER JANE
5232	13616	197610062025211001	RIFAI KAMIL
5235	11825	198911132022032004	drg. NOVI RUSTANTI
5239	13617	199410122025211001	ADE NURHOLIS
5241	11058	198710022019032007	dr.. WIDIANTI PRATIWI
5243	11826	199004042022032012	dr. SAMI RAHMAWATI
5249	13618	199612252025212003	DINA HERLINA
5251	11059	198804012019031008	dr. ARIE AKBAR
5252	11571	199210172020122020	dr. ANITA OKTAVIANI
5257	13363	199710042025041001	dr. EDMUNDO CAESARIO DWIPUTRA
5262	11828	198903072022032003	dr. ELOK FAIQOH
5266	13364	199802262025041003	dr. FIKRI WALIMAULANA BHAKTI
5269	11061	198907122019032020	dr.. GINA NINDYA NUR INDRIANI
5271	11829	198808312022032004	drg. TIAR RENNYKA
5274	12597	197910252010011011	dr. FERRY ARROCHMAN
5290	12087	198703302022032003	dr. SIERA ANASTASYA L
5292	12599	198506032010012005	DINIYATUL JALIYAH
5298	11832	198907172022031006	dr. ZAKY RIVANA NASUTION
5304	11065	199110302019031008	drg.. MUHAMAD IHSAN PRAMADYA IRAWAN
5305	11577	198708162020122006	dr. ASTUTI
5310	13369	199907272025041003	dr. RAMANDITA DUTA DEWANGGA
5313	11066	199208052019031015	dr. AHMAD RIZA FAISAL HERZE
5314	11578	199306082020122018	drg.. YUNITA SASKIA
5320	13370	199909032025041004	dr. MUHAMMAD NURHAZIM NUGROHO
5328	11580	199304202020122024	drg.. ELLIZA WARDHANI
5329	11836	198608262022032002	drg. NUNGKI ISNIASARI
5331	12604	197004202010012004	dr. ELISABETH UTI LASMANA
5342	12605	198405212022212005	drg. KUSNINGDIYAH RAKHMANING WULAN
5352	13630	198204242025211001	dr. BUDI SETIAWAN
5365	12096	198610162022032002	dr. DINA RATNASARI
5379	11586	199303272020121011	dr. ZAKI RUSMANA PUTRA
5380	11842	199310092022032007	dr. NURBAITI OKTAVIA AMINI
5387	11587	199104012020122016	dr. TRI WIDIA NINGSIH
5388	11843	199306062022032011	dr. RYZHA RYSKYANTY
5396	11844	199206222022032009	dr. ANNA ANDANY LESTARI
5402	14404	199207182025042001	drg. LIZA TRIWIDYASTUTI
5414	11846	199307092022032006	drg. NUR AMALIA PUSPITASARI
5417	12614	197902132006042022	dr. ALIAWATI ALBEK
5428	11848	199406092022032013	dr. SEKARAYU PUTRI KENCANA
5430	12616	198103312008012010	dr. IRA MARIA HARTI
5441	14409	199905022025042001	drg. GRISELDA ANNICE
5442	11082	199011292019032019	dr. ANISAH
5450	11083	199203312019031010	dr. FIKRI ADITYA GILANG RAHMANDA HARTONO
5453	12619	198408152022212015	dr.  DEFITA LIBRIANI
5460	11852	199312252022032008	drg. NADYA DARA WILADATIKA
5467	11853	199403062022032013	dr. RIEZKY YUDHA DEWANTY
5468	12109	198710232022032002	dr. RESTU LAILAFITRI ZACHRIANI
5470	12621	198604082022212014	dr. AFRIANI EDLIN PRATIWI
5476	11854	199310132022032009	dr. ANNISA RIZKY MAULIDA
5479	12622	198211032022212012	dr. SRI WULANDARI
5486	12623	198207272022211007	dr. HERI DANURI
5491	11856	199403062022032012	dr. NADYA MARSHA FITRI YULISTYA
5493	12624	198406142022212021	drg.  RAHMA INDRAWATI
5505	11090	199206162019031021	dr.. TRI YUDHA NUGRAHA
5514	12115	198906102022032004	drg. TIARA AYU NURJANAH
5515	12627	198408292022212008	drg. HAYATUN NUPUS
5531	12629	198604212022212018	dr.  AJENG PARAMITA MANGGI ASIH
5536	12118	198909292022032006	drg. RAHMA NISAWATI
5538	12630	198604052022212028	dr. APHRELIA BINTANG ALDILA
5547	12631	198605012022211007	drg. SAN MEY ANO KIANTONADI PUTRA SEJATI
5550	11096	199010062019032010	drg. LIDYA NAMORA
5553	12632	198509222022212008	dr. YUSNA
5559	11865	199107152022032009	dr. WAHYUNI UTAMI
5563	13657	197609172025211001	AAS PATAH HIDAYAT
5564	11098	199207252019032022	dr.. LENI YULIANI
5566	12122	198910072022031005	dr. ABDUL AZIZ MARWAN
5570	13658	198004032025211002	dr. JAYADI
5575	12635	197912122022211011	dr. MUHAMAD IRFAN
5578	13659	198204052025212002	dr. WAHYU INDAH PUSPASARI
5583	12636	198510272022212013	drg.  ROHDO ULINA SIRAIT
5586	13660	198701112025212002	dr NUROHTUN HASANAH
5594	13149	199001242025041001	dr. MOHAMMAD QASTHILIANO RIZKY
5596	11102	199108302019032023	dr. HANIFA FATHINATUL AMIRAHAYU
5605	11103	199307122019032020	drg. NURBAETTY ROCHMAH
5612	11872	199602022022032009	drg. RAHMADINA DYAH HERAWATI
5614	12640	198407172022212020	dr. SAM MARGARETA
5618	11105	199012252019032016	dr. SITI ZAKIYATUL FAHMI
5619	11873	199603302022032006	drg. RIDHA WIDYASTUTI
5624	11106	199010182019031011	dr. ANDRI SITEPU
5626	11874	199510242022032015	drg. OVY ZAIRANI
5628	12642	198507212022212017	dr. LINDA MIRAWATI
5637	11108	198609272019031008	dr. T BARLIAN
5639	12644	198110122022212004	drg. RIY RIY HENDRIASTUTI
5642	11109	198509012019032008	dr. JATTY PUSPANINGTIAS
5644	12133	198901012022032004	drg. NINA RESTIANA
5664	11112	198710062019032008	drg.. TARULI GLORIA OKTAVINA KALANGIT
5665	11880	199504142022032014	dr. RAFA ALWANAH
5675	12649	198302102022212012	dr. SISKA VERONICA
5680	12650	197912072022212004	drg. DILA ROSSA ANDYRESS
5692	12652	198510112022212013	dr. ISTIANAH
5705	12142	199008042022031006	dr. WAHYU TRI UTOMO
5714	12655	198512262022212014	dr. ANI WAHYUNI
5720	12656	198204162022211007	dr.  HADI FATHUR RAHMAN
5733	11890	199410092022032014	dr. ROSSY IFTAH NURDIYANA
5735	12658	198909302022212005	drg. BETY ASTRIVA SARI
5742	12915	199105032024211007	RAMLI IRTANI PRAZELLA
5760	11894	199407202022031005	dr. MUHAMMAD MUAMIN
5773	11896	199409072022032010	drg. DANARWATI BUDININGRUM
5792	11899	199410032022031012	dr. OLGA ADHITYA
5800	12156	198708222022031002	dr. DODI MUHAMAD NASRULLAH
5807	11901	199505082022032020	drg. NISRIN YAUMI NAHRI
5825	11904	199501102022032011	dr. PUTRI ALIF PERMATASARI
5832	12161	198806142022031004	dr. TOBIAS REINALDO TOTI
5852	11652	198604302014052001	dr. NANI NURDIYANI
5853	12164	198801012022032007	drg. INDAH SULISTIANI
5867	11654	198209102014052001	dr. DIAN ARYANI
5873	11911	199410232022032010	drg. CYNTHIA OCTAVIA PURNAMA SARI
5890	11914	199512282022031003	drg. MUHAMMAD AL-FATIH
5903	11660	197606202010012006	dr. YUSNIDAR NENGSI
5921	11919	199603022022031011	dr. AHMAD SOFYAN WIBBISANA
5966	11671	198011022008011016	dr. RUDI HARTONO SINAGA
6087	12199	199412262022032008	drg. TIARA HAJAR HAKIM
6092	11176	198809202019032014	dr.. SAFRINA RAHMASARI
6099	11177	199012162019031014	dr. GAMAL HARIANSYAH
6156	12208	199202072022032010	drg. LENNY
6173	14258	199502122025042001	dr. NYIMAS AMELIA PEBRINA
6185	12724	197602132009022003	dr. MARNI
6219	12729	197010112006041001	dr. MUHAMMAD OETAMA DJAMIL
6256	11200	199005312020062001	drg. RIZKA RADIHASPUTRI
6305	11209	199006252020121014	dr.  IMAM BAIHAQI
6310	11210	199201202020121013	drg.. ARIEF ZUAMA DWITANI
6315	11211	198702192020121005	dr. ARIF HILMI
6338	11215	198906052020122012	drg. FITRIYANI Z
6343	13263	199108282025041001	dr. ADMIRAL CONOLLIN ZEGA
6344	11216	199301162020122022	drg. IRADATUL HASANAH
6349	13264	199204152025042004	dr. SUCI LESTARI
6354	13265	199506292025041003	dr. IDA BAGUS UDAYANA KRAMASANJAYA
6355	11218	198601282020122005	drg. DARA WARDHANI
6361	13266	199507162025042001	dr. INAYATUL MAULA
6368	11220	198707262020121005	dr. . AGUNG SUWARGA
6374	11221	199104242020122024	dr. HUSNA OFILATIFAH
6380	11222	199303012020122018	drg. MARTA ULINA NAIBAHO
6412	13020	200603232025042001	NABILAH RATNADUHITA
6414	11997	199202232022032003	dr. HANIFAH
6426	12000	199302192022032005	drg. DIAN FAJARIANI
6438	12003	199307072022032013	dr. SYAHNITA MAWARNI LARAS
6461	12009	199403182022032008	dr. DEWI AJENG RAHMAWATI
6471	12011	199405012022032011	dr. PUTRI MEIDIANA AYU
6505	12017	199310192022032009	dr. HILMY SYARIFAH SYEHABUDIN
6509	13553	197309022025212001	ELLIS SUHAYATI
6515	13298	199312092025041002	dr. SAYYID AFFAN MUADZI
6516	13554	197405042025212001	INDAWATI
6522	13299	199409192025042005	dr. GISNI LUTHVIATUL ZACHRA
6523	13555	198801282025211002	YUDI AHMAD
6526	13556	200010132025212001	EGGA SILVIA NABILA
6530	12789	198510222024212005	dr.. SITI ZAENAB OKTARINA
6539	11511	198804162020122014	dr. GRACE AKMALIA ANGGAITA
6545	12792	198701012024212022	dr.. FAJAR PERMATA SARI
6548	11513	199107102020122024	drg. ANITRA AZIMAH
6552	12793	198701052024212008	dr.. THAIRA PELANGI
6553	13305	199702152025041002	dr. ANDHIKA DIMAS ADYATMA
6555	11514	199309202020122018	drg. JESSICA RENATA IMELDA
6566	12795	198705012024212010	dr.. ZHIAN FHARDIANI
6567	13563	197002112025211002	SANUKI
6573	13564	197111202025211001	ARIEF SUTRISNA
6574	11517	199209112020121002	dr.. NOVA ARDIANTO
6578	13565	197905142025211001	MEMED
6579	11518	199303032020122024	dr. DINA NURMALA SARI
6583	12798	198805012024212015	dr.. FAUZIA AMARYLLIS
6584	13310	199708012025042001	dr. FAUZIA SYIFA IMTIHANI
6585	13566	197906072025211003	SUKARJA
6588	12799	198808062024211003	dr.. ARIE SETIAWAN
6590	13567	198704262025212002	IRMA HERMAYANTI
6595	1554	197101181990032002	NI LUH EVA SISWANTI
6597	2070	197708012007012011	Dr. SRI INDRIYANI
6599	1818	197410302008012010	dr. SITI SALAMAH
6601	1311	196705222003122001	Dr. SUMIHAR SIHALOHO
6602	1312	196705251989021002	MAMAN RACHMAN
6604	1824	197412021993022001	DESI SITOMPUL
6605	2088	197709282005012011	dr. REKA INDRAYANI
6606	1841	197503062010012003	dr. HERLIN HIDAYATI
6610	1335	196710272007012012	drg. DIAH MUSTIKA INTANI
6611	1848	197503282009021001	dr. MOCH YASIR
6612	2107	197712292008011006	dr. UDIN SUPRAYOGI
6613	1344	196712192002122003	dr. CORAH
6629	2426	198202042010011013	dr. DADANG KURNIAWAN
6630	1918	197601102008011011	dr. DWI YANTO
6636	1686	197212202002121002	dr. DICKY SOEGIHARTO
6639	1440	196905132001121001	Dr. BUDIYANTO
6640	1954	197606062010011013	dr. AHMAD RUYANI
6650	1484	197001101991012003	RIZA BARZERA
6653	2261	197910152010012009	drg. MADE KUSUMA DEWI
6655	1754	197401012008012005	dr. RIESDA NANDINI YANUMASARI
6659	2035	197704102009021001	drg. DONO KOESOEMOATMODJO
6660	2036	197704142009022002	dr. UGUN MARYANI
6661	2038	197704282008011006	dr. AANG SUNARTO
6666	1793	197407042007012008	FARIDA
6667	2049	197705201998031006	YAYAT HIDAYAT MAHARDIKA
6668	2305	198006182005012013	SITI HOLILAH
6672	2562	198404162010012013	dr. SUSILOWATI
6674	1795	197407062008012007	DARSIYAH
6676	2307	198006212011012001	dr. ARFIANTI CHANDRA DEWI
6685	1286	196701011993032010	drg. CHRISTINA HANDAR MUJATI
6686	2054	197706192008012007	drg. EKO HARTATI
6687	2310	198007082008012010	drg. ERLYN YOLANDA
6693	2056	197706302011012002	drg. QORI`AH DINI SILMI
6696	1545	197012161990032002	YAYAT SURYATI
6697	1801	197408062012122001	IIS NURAIDA
6705	1547	197012251992032012	UPIT SUMIARTI
6706	1803	197408102006041004	dr. ZAIRIN RAMBE
6707	2059	197707062006042033	ULYATI
6709	1804	197408122014072001	YUYUN YULIANAH
6718	1806	197408252007012007	dr. ENDAH SRI RAHAYU KURNIAWATI
6728	2064	197707202011012001	dr. MAFTUHA DAROJAT
6729	2320	198008272011012003	dr. LIDYA KURNIA PERTIWI
6732	2321	198008292006042007	drg. AKMALIA KURNIATI
6736	2066	197707242008012006	WIWI WIDIYANTI
6739	1555	197101181992032006	MUCHIDAH
6741	2067	197707242010012002	drg. MAYA JULIATI
6742	2323	198009142008032002	drg. WIDYANINGTYAS KUSUMA PUTRI
6744	1812	197410212005012010	ENDAH KUSMIATI
6745	2068	197707262000122002	LIA YULIANA
6746	2324	198009152008012010	DEWI KENIA
6762	1817	197410292007012008	YERNA KURNIAWATI
6766	2330	198010122009022003	LINA HERLINA
6769	1563	197103031992032004	TITING MARDIYAH
6773	1564	197103162002122003	dr. RESPINAH SARUMPAET
6781	1310	196705191989012001	LISBET BR TOBING
6782	1566	197103231991032004	CUCU SETIAWATI
6783	1822	197411041993032001	NOVITA IDA ERYANTI
6788	1823	197411161998032001	WARSIYATUN
6792	2080	197708272009021002	dr. LUTFI SYEBAN
6797	1314	196706011994031008	UCA SUKARSA
6798	1570	197104041992032006	DESI IRAWATI
6802	1315	196706121991032016	IDA GUNAWATI
6803	1571	197104091992031005	SURYA DARMA
6806	2339	198011182009022002	drg. SUCI NOVIANTI
6821	1320	196707031993031009	MUHAMMAD SANI
6824	2344	198012242014112001	drg. DESY NATALIA
6826	1321	196707042006042005	MAWA WEDAR BUDIARTI
6827	1577	197105061992032006	INDAH IRWANI
6828	1833	197501121997031007	AMIRUDIN
6832	2090	197709302011012002	dr. PRASTYA HASTUTI
6833	2346	198101182009021002	dr. MUHAMAD FARIDZI FIKRI
6835	1323	196707081990031004	ABUDIN
6840	1324	196707111989011004	SUHARTA
6846	1837	197502032008011008	dr. DENY ERFIN
6849	2350	198102102010012002	drg. NI WY RIMA TIARA WAHYUDIANA
6854	2095	197710252011012001	drg. TAMBA OCTAVIA RONDANGRIA TRI HANDAYANI
6856	1584	197106032000032002	drg. JUNI SULSTYA KESUMA TOBING
6859	1329	196708061992031008	SYAHRIN
6864	1330	196708081988031007	AGUS SUHARTONO
6871	2611	198412122010012028	dr. AGNES THIA
6872	1332	196708221992032004	drg. EVI SURIANI
6876	1333	196710051994031019	SARJUDIN
6890	1592	197107022003121004	drg. NURYAWAN CAHYA PUTRA
6899	2362	198104252009022004	dr. NITA MEGAWATI
6900	1595	197107161992021001	MUHAMMAD RIDWAN SURYADINATA
6901	1851	197504082007012011	LELY ANDRIANI
6903	1852	197504092007012005	LINDA RAHMAWATI
6905	1341	196712021990031002	AAT SAMHUDI
6907	1853	197504132006041009	AHMAD MUSTABINUL KH
6913	2366	198105082006042016	drg. MEIGI SURYANI
6915	1599	197108012006042008	drg. SUSI ERLINAWATI
6918	2367	198105082010012009	dr. MUBAROKAH
6921	1345	196801011990032015	JUANAH
6927	1858	197504282014112001	drg. AULIA FRIYANTY
6937	1349	196802101989012002	ROIYAH
6938	1605	197109252005012002	dr. FAIZAH
6939	1861	197505122012122001	JUJU JUHAERIAH
6941	2373	198106052009022008	ASMANAH
6942	1606	197111031992031003	BADUL IHWANUDIN
6948	1863	197505252010012006	Dr. KUSTRI SUHARNINGSIH
6956	1353	196802231988032001	ERIYANTI EMI RETNANINGSIH
6957	1609	197111082005012007	drg. NENI DIRMAYANTI
6958	1865	197505292007012009	PAETOMAH
6962	1610	197111181995031002	SUKRA
6963	1866	197506012005011015	drg. MUSLIM
6970	2635	198506022010012017	SITI NURHASANAH
6971	1356	196803101989032005	TATI SUPRIATI
6972	1612	197112022002122005	Dr. DEWI DARMAWATI
6973	1868	197506052006042031	ENIH
6984	2382	198106272009022005	drg. META MARIA PRITANINGRUM
6987	1615	197112091992032002	PUJI DWI MULYANI
6988	1871	197506142012122001	TITIN WIRIYANTINI
6989	2127	197803092010012004	drg. SINTA ULI
6998	2129	197803122014072002	SITI HOLILAH
7000	1362	196803231989032006	UMIATUN
7006	2131	197803252006042007	dr. RADIANTI BULAN MERLIANA TOBING
7007	2387	198107172005012016	ITA RU`YANTI
7011	1876	197507132005012012	EVIE YULIATI WULANDANI
7013	1365	196804011995031001	NUR ISMAIL YUSUF
7015	1877	197507142008012009	dr. TUTI
7017	1622	197201142006041010	dr. DAVID SETIAWAN
7024	2135	197804232012122001	TUTI HERAWATI
7028	2136	197804292008012008	dr. SARI APRIYANTI
7045	2651	198508042011011001	dr. AKHMAD RIFAI
7047	1372	196804241992021002	ABDUL RAHMAN
7063	2399	198109232011012002	drg. ANIS WITANIASIH
7066	2144	197805242007012007	Dr. AI SITI ZAKIYAH
7072	1890	197508242008012010	dr. SHELMI JOHAN
7073	2146	197805312008012006	SUSI
7075	2658	198509242014082001	dr. INDAH LIBRYAN SEPTIANI
7076	1379	196805081991031010	RAHMAT
7077	1635	197204011991032004	IIS HERNI SUMILAWATINI
7080	1380	196805131990032001	LASRIA
7083	2148	197806022008012017	Dr. SULASTRI
7086	1893	197508302005011006	dr. A RUHPEDI YUNSA
7089	1382	196805201990032007	YATI SURYATI
7097	2151	197806122008012014	SRI ROSNAENI
7107	2153	197806131998032002	HESTI YUNIARTI
7109	1386	196806241989011001	LUKMAN ABADI
7110	1642	197204192006042002	dr. LINDA FATMAWATI
7114	2155	197806192009021002	dr. DANI AMINUSIN SIREGAR
7115	2411	198111162011011004	dr. WIDYA SISTHA PRIMA
7121	2413	198111302010012007	dr. ERVIANTI ABAS
7125	2158	197807052009021004	dr. AHMAD SOBARI
7126	1391	196808061988032006	LATIFAH S
7127	1647	197205161992032006	DEDED NURENDAH
7129	1392	196808061988032007	UMIYATI
7133	2416	198112202010012007	drg. NATALIA KRISNA MULYA
7135	2161	197807212007011008	YUSUF FURKON
7144	1396	196809011991032006	MULIATI TADEHARI
7145	1908	197511302010012003	drg. HELLY HELYANI
7150	2421	198201142011011003	dr. ULIANDRI AMRULLAH
7154	2422	198201152011011001	dr. ARI HARDIYANTO
7156	1399	196809121988032002	HANDAYANI
7158	2167	197807312014072001	dr. EKA YULIANTI
7160	1400	196809151989012002	UWIN NURAINI
7161	1656	197207042014072002	dr. ELNIH
7166	2169	197808052008012015	dr. TRI RETNO WULANDARI
7169	1914	197601012006041022	KHAERUDIN
7170	2170	197808142002122006	ELAH HAYATI
7172	1915	197601071997032001	DEWI ROSMAWATI
7174	2427	198202152010012008	dr. YAYU NURAHAYU
7177	1405	196810271990031004	H. GOJALI
7178	1661	197208131993022001	MUTIAH NINGSIH
7184	2174	197808262007012006	dr. ELNI HANDAYANI
7194	1920	197601172009022003	SUPRIHARTINI
7197	2688	198604142009022002	SITI MUNAWAROH
7203	1410	196811281988031001	MUKDIN FERDIANSAH
7205	2178	197809012008011002	dr. TAUFIT WIRAWAN
7207	1667	197209071993012001	SITI MUNAWAROH
7212	1668	197209241994021001	ZENAL MUTAKIN
7218	1925	197602072008012008	NURLAELAH
7221	1926	197602102007011012	MOKHAMAD SUHARDI
7224	1415	196901121992032009	SUMIYATI
7225	1671	197210142006042010	dr. SECUNDA SUSWANTI
7230	1416	196901161991022002	AAN MINSARI
7235	1929	197602202007012007	WIWI LESTARI
7243	1931	197602272006041014	JAMSAR
7255	2445	198204272008011005	ERIK PURNAMA
7258	1422	196902171990032009	SIDAR NABABAN
7260	2190	197810212009021001	dr. BAMBANG SULISTYO
7262	1423	196902181989032003	SRI NURYATI
7263	1679	197211162000122002	Dr. NETTY MAWATY TAMBUNAN
7265	2191	197811022014112001	dr. SITI JAMILAH
7269	2192	197811122008012009	dr. ENDAH DWI PUTRIANTI
7270	1425	196902181993032004	SARNIYATI
7271	1681	197212022014072002	SARTIKA
7278	1427	196903221993122001	RITA HAERANI
7279	1683	197212082014111001	dr. NURSALIM
7303	1434	196904161991012002	SITI RATNAWATI
7310	1947	197605152009022001	drg. ERFIN KIRANA SAFITRI
7311	2203	197901142014071001	KODIM
7315	1692	197301081993032005	RITA SAFITRI
7319	1437	196904281990022002	POPPY MADYA
7325	1438	196905061990032003	SRI RUSMA HANDAYANI
7329	2463	198208142014112001	dr. DINNI SULASWATI
7334	1441	196905161989032005	METI CANDRASARI
7342	2211	197902142003121006	MAUSUL
7353	2214	197903082008012006	drg. RETA RIANTI
7359	1448	196906251989012001	SUMIATI
7361	2216	197903202009092003	dr. HANIARTA GEMILANG SARI
7363	2728	198702102009032004	DWI INDRI LESTARI
7366	2217	197903292010012004	drg. LINA MARDALENA
7373	1707	197303191996031002	AHMAD BUSTOMI
7375	2219	197904012009022001	dr. DINI AFRHITA
7380	2476	198211102010012008	drg. NUPRYANTI
7382	1453	196907311989031002	AKHMAD KHOTIB
7383	1709	197303301993012001	ELMI ROSITA
7386	2477	198211102011012002	SITI MAEMUNAH
7389	2222	197904152009022002	dr. MISTUTI ALWIYAH
7397	1200	196509291986032008	HARYANIH
7399	1712	197304152007012016	NAHDIYATI
7411	2226	197905132010011007	dr. AHMAD MULYADI SUNARYA
7414	1459	196908131989032002	LISTIAWATI
7420	1716	197305051993012003	TRI WIDIYASTUTI
7425	2485	198301022014121002	dr. ANDRIAN PRATOMO
7426	1462	196908141992022001	SRI ANDAYANI GUSTI WINARSIH
7428	2230	197905212010012008	drg. TOHIROH
7434	2231	197905272010012013	drg. NUR ISNAINI
7436	1720	197305191993012003	ANIDA ROSITA
7438	2232	197905281998032001	YUMELDIAN TRIANDA
7442	2233	197906052009021002	UDIN SAHRUDIN
7445	1466	196909021989032004	MARIA MAGDALENA SRI RAHAYU
7450	1467	196909102000122006	dr. DWIYANA RUSPIANTI ARIEF
7451	1723	197306052012122001	MARIAM
7456	1213	196601242002122001	dr. DEWI ANITA ETIKASARI
7460	2238	197907042014112001	dr. EVI YULIANI LESTIAWATY
7462	1215	196602111998032001	drg. SYAFRIDA
7463	1471	196910021991032004	RISNAYATI
7465	1983	197608262011012003	drg. ERI KUSRIANTI
7470	2240	197907082005012012	dr. R.ASTRID HERALINE
7486	1732	197307272007012011	dr. SALWAH
7491	1989	197609162000032001	WIWI FITRIANINGDIAH
7499	1223	196603112002122002	drg. AFRIYANTI
7501	1991	197609192010012002	dr. YASMINA EDIANI
7503	1480	196912131990022002	CHAMIDAH
7507	1737	197308211996032003	HOTIMAH
7508	2249	197908102005021010	LUKMAN HAKIM
7516	2251	197908242012122001	IDA ROSYIDA
7517	2507	198305232009021001	dr. BONDHAN PRAJATI
7523	1997	197610152014072001	ROSLIN HOTMAULI NABABAN
7532	1487	197001221994031004	SELAMET RIADI
7535	2255	197909122010011010	dr. ATOT RIDWAN
7538	1488	197001282002122002	drg. JANTHI RATNASARI
7543	1489	197002021990032002	ATI SULASTRI
7549	2002	197610302005012009	dr. CORRY IRIENE ANDRIYANI OKTARIEN
7553	1236	196605041989032006	HIDAYATI
7554	1492	197002161992031004	DIDIN KOMARUDIN
7555	1748	197312032008011008	dr. ABDUL YAYI
7556	2260	197910082010012007	drg. MUTMAINAH
7559	1493	197002221995032002	SITI ZAHRAH TUAKIA
7561	2005	197611121995032003	RINI NURHAYATI
7564	1238	196605111994012001	drg. HUSNA MEIYANTI
7572	2519	198308062010012006	drg. JUWITA PRIYANASARI
7575	1752	197312232005012005	dr. LIDIA ARITA
7576	2008	197611242010012004	dr. ASTRI ANNATASIA
7590	2267	197910272010012011	dr. IIK RACHMAWATI
7598	1245	196605251987032008	DEDE JUBAEDAH
7599	1501	197005101991032006	TOBA ARITONANG
7605	2014	197612222008012006	YANI MULYANI
7609	2015	197612292014072002	DEWI SUSANTI
7610	2527	198309182010011022	drg. AKBAR AJI WIGUNO
7612	1504	197005311991032005	YAYAH ROHAYATI
7613	2272	197912012000032002	ING KADIR
7615	1505	197006052006042009	Dr. IRDA DINUL KHOYYIMAH
7616	2017	197701062014062001	YAN WULANDARI
7623	1251	196606281993032003	drg. TITIN JUNIATI
7627	2531	198310022010012005	drg. NARIZA PUTRI PURBORINI
7629	1508	197006121991011002	SURYADI
7636	2277	197912252014062002	KARTINI
7641	2534	198311112014071002	SOFYAN SAURI
7647	1768	197404011993012002	NI NYOMAN SUKINI
7648	2024	197702102012122001	DAHMILA LUBIS
7651	1257	196607301993022001	drg. SANDRA DEVI
7652	1513	197007011990032004	IYAH ANDRIYANA
7654	1514	197007031990032002	EFI CHULFIYAH
7656	2282	198001212010012008	drg. DEWI PUJI HASTUTI
7659	2283	198001252010012006	dr. TITA MAULITA SAWITRI
7661	1772	197404241995032003	EEN SUKAENAH
7664	1517	197007121991021001	MUHAMMAD TIJARUDDIN
7676	2032	197703082012122001	NENG ITOH
7682	1522	197008061994031007	SUBRI
7683	1778	197405101994032004	YATI SULIATI ISWARA
7692	1781	197405162005012009	SAUNAH
7696	2294	198004102009021008	ASEP SYAEFULLAH
7699	2039	197704282011011001	dr. MAS NURIMAN SYAH
7700	2295	198004162006041013	SUDARWAN
7701	1528	197008191992032004	MARINSYAFIA HELINGSIH
7706	1785	197406032014071002	MAMAN HAERUMAN
7707	1274	196610301989032006	MIKE HERI HENDRAWATI
7709	1786	197406041998032003	YUSTIN ARYANI
7710	2042	197705042008012024	dr. QOTRUN NADA
7716	1532	197009261993022001	MUSTIKA DEWI
7718	2300	198005072014112001	dr. DINA MAILINA
7725	2046	197705122005011007	SAMSURI
7729	1535	197010072001121002	dr. ALLAN SARTANA
7732	1792	197407032007011011	RIFAI ZEN
7734	1794	197407052014072001	NURYANAH
7742	1290	196702031987032004	SANATI
7746	1551	197101102014072001	MAHMUDAH
7748	2069	197708012007011005	AGUS SAEBANI
7751	2071	197708012014072001	NENY RISDIANTY
7754	1819	197411022009012003	INDAH WAHYUNI
7757	1313	196705252007012013	OOM
7758	1569	197104032008011010	AKHMAD JAELANI
7763	1318	196706241991032008	SITI WAHYUTI
7764	1830	197501022014071001	MA`MUN SOLLEH
7765	1319	196707011994031006	DADANG HARTONI
7767	2087	197709272014112001	dr. ASRI NUR KARTIKA SARI
7770	1578	197105062007012007	EEM SUWARTI
7772	1835	197501242010012004	Dr. INTAN LANDIASARY
7777	1838	197502132014072003	SUNARSIH
7783	1331	196708172007011020	JAELANI
7785	2100	197711242014072001	YATI NURHAYATI
7788	2103	197712102014062002	PURMAWATY PURBA
7791	1338	196711062007012010	SURYANI
7792	1850	197504062014061001	APIPI
7793	2618	198502102014092002	ROSIDAWATI
7795	1340	196711121991021001	NOPRIYADI
7797	2108	197801012014072002	SITI MULYANAH
7800	1342	196712111989032009	SITI NURMALIA
7801	1854	197504162014082001	TANTI SUKAEMI
7805	1600	197108112014062002	MURIAH
7806	1856	197504242014062001	SITI SUAEDAH
7807	2112	197801142014072001	IIS ISNAWATI
7810	1347	196801042007011015	WAGINO
7811	1859	197505102014061003	DADANG SUMIRAT
7815	2118	197802062014062002	ENENG SRI NURHAYATI
7818	1357	196803112007011010	SARIKUN
7819	2637	198506112014071001	MUHAMMAD RIZKI SAWALDI
7821	1873	197507042014072001	YULIANAH
7828	1878	197507152014071002	ACHMAD NIZAR
7831	1370	196804152007011021	KHOTIB
7832	1626	197202031994022001	SRI SETIYANI
7833	1629	197202162014072001	SRI SURYANI
7836	2143	197805232014082001	IVA CHRISTIANA DEWI
7846	2663	198510282014071002	ARDIANSYAH
7849	1643	197205042007012009	EKA RATNA MARDINAH
7853	1389	196807212014071001	ZAINAL ARIFIN
7858	2159	197807072014072001	NUR RODIYAH
7859	2415	198112112010012018	dr. TITAH RAHAYU
7861	1905	197511182014072001	RINTIK
7862	2417	198112252009021002	Dr. EKO CHRIS BUDIHARTO
7869	1398	196809072014072001	NURNINGSIH
7873	1403	196810112014062001	ROHYATI
7874	1659	197207272014072001	ANI ROHANI
7877	1916	197601072014062001	TITIN RUSTINI
7878	2172	197808212014072002	TISAH SASWATI
7879	1408	196811082014071001	MINGTRIDES ROBERT MARINGAN HUTABARAT
7888	2184	197809272014062001	YUNARNI
7891	2185	197810012014072002	WIWIN OKTAVIANI
7900	2193	197811242014072001	NURHASANAH
7902	1939	197604152014072002	SARTINI
7908	2200	197812302007012009	PON HAPANA
7910	1945	197605122014072001	YATI SASWATI
7917	1694	197302062014062002	SITI KOMALASARI
7919	1439	196905131991031005	BUNYAMIN
7924	1953	197606032006042009	SOFI RAHMAWATI
7933	1447	196906152007011017	dr. SABANA
7934	2727	198702062010012009	SUHERNI
7935	1960	197606202014071002	UANG MUSAERI
7937	2218	197903302007012011	drg. CHAIRUMI ALFISYAHR
7940	2220	197904042014072004	HUMMAIRA HELVINA
7941	2225	197905042014062002	NURFADILA
7943	1971	197607272014072002	ADE SURYATI
7944	2228	197905182014071001	ADIK PURBANTARA
7949	1974	197608062014072001	YOYOH MAGFIROH
7953	1977	197608172014071002	DADI RESTURI
7954	1722	197306022014072001	SITI AMINAH
7960	2237	197907042008032001	Dr. DEWI YULIANA LESTARI
7962	1470	196909262014071001	E. JAENUDIN
7963	1982	197608252014061003	HERU CAHYONO
7966	1216	196602201989012002	NENENG SUHAEMI
7969	2244	197907162014072002	HUSAYAROH
7972	2247	197908032014072001	SITI ROHMAH
7978	1994	197610042011012002	drg. SOVIE NURAINI HIDAYATI
7979	1995	197610062014071001	AHMAD HAMBALI
7988	2003	197611052014061001	MARWIAJI
7993	2006	197611161997022001	NINE MULYANAH
7996	2009	197611282014072001	HOTMAULINA SIPAYUNG
8002	2271	197911292014072001	IIS KURAESIN
8006	2274	197912042014072002	TATI MULYATI
8010	1509	197006152014111001	dr. ACHMAD FAHRUDIN MARASABESSY
8011	2022	197701202014062003	DWI ARIYANI
8013	2023	197701202014082001	OMAY TRIANI
8015	1769	197404122014072001	EVA SUSIANTI
8017	2026	197702252014062002	SITI NAPSIAH
8019	2028	197703032014062001	SUMIATI
8024	1521	197008021992032009	AGUSMINI
8027	1779	197405112014072002	SITI ROMLAH
8032	2041	197705032014062001	JUMINI
8040	1791	197407012014072002	YULIATUN
8060	14064	198006212025211016	MOHAMMAD SYAH IQBAL
8062	14066	196806062025211002	RUDIYANTO
8063	14067	197410212025211002	AHMAD PURKON
8064	14068	197907052025211002	HAMDANI
8065	14069	197909222025212004	HUSNIAH
8066	14070	199106162025212004	YOSI RAHMANIA
8067	14071	199611132025211002	RIZKY RAVANELLI PRATAMA
8068	14072	199910032025211001	MOCHAMAD OKA NURIDWAN
8078	3614	196705142007011018	MAMAT
8079	3615	196705171989122002	RITA EMILIA
8080	3619	196801291991031001	MOHAMMAD HASAN
8081	3621	196902032007011018	SAADULLAH
8082	3622	196905202007012016	NENENG SUSILAWATI
8087	3635	197912312008011009	LUCKY NURCAHYADI
8088	3636	198008172008011009	SYARIFUDIN
8089	3637	198101082010012006	NANI NURIANINGSIH
8090	3638	198206112012121002	A. LUKMAN SOBANA
8092	3640	198306122008011004	MAHJUMI
8095	11777	197911222021211004	NASRULLAH
8103	11785	198403292021212004	drh. RAHAYU
8113	14419	199908262025042004	drh. HANIRASTANIA
8114	14421	199307262025042001	drh. LINDA YULIANA SARI
8125	14034	197901022025211002	AMSIN
8126	14035	198512012025212007	SITI DAHLIA
8127	14036	198909222025212003	RESTI ANUGRAH PRIHATINI
8128	14037	199105312025211005	DIKI SHUBHAN FAHROJI
8129	14038	199203022025211003	BHAKTI RESTU FAUZI
8131	11739	196706102021212003	SRI SUPENTI
8132	11740	196802192021212003	drh. TITI HERYATI
8133	11741	196807122021211002	MAHPUDIN
8134	11742	196904202021211005	SUPRIYADI
8136	11744	197007082021211002	KUSNADI
8138	11746	197109152021212002	PAYUDAH
8140	11748	197211252021211003	THOLIUDIN
8146	11754	197307142021211003	JUNAEDI
8147	11755	197309042021211003	SAMUDIN
8149	11757	197310282021211005	AHMAD HAERUDIN
8150	11758	197402012021211003	DAUD
8154	11762	197510262021212003	drh. AYU PUSPARIANA
8157	11765	197612252021212006	HARINA SUSANTI
8158	11766	197612312021211027	ABDUL ROSYID
8160	11768	197702172021211002	SUDARMO
8174	3452	196902181999032004	drh. FEBYA SATYANINGSIH
8183	3481	197705302010012005	drh. RENI ERYANI
8191	3495	198202182017062002	SITI SAPRIDAH
8192	3496	198206092017061001	SUHERMAN
8193	3497	198207012017061001	ABDUL MURSID
8194	3498	198207152010011021	drh. YOGA PRATAMA ADRIANATA DANANJAYA
8196	3503	198302072011011003	drh. RIDWAN MUHLIS
8197	3504	198302202017061004	CHAFID MUNAWAR
8198	3517	198510062011012007	drh. EKA SULISTIANINGSIH
8199	3440	196706152007011021	JASAM
8201	3447	196801031994031009	MOH ENDAY ISKANDAR
8202	3449	196804122007011027	SUPRIATNO
8203	3450	196812042007011016	DULHAB
8204	3451	196901042007011014	AHMAD KOSASIH
8206	3455	197004212010011001	IMAM MUDIN
8209	3458	197010122007011010	DULHAK
8210	3459	197101012000031015	MAHPUDIN
8215	3466	197109212008011004	MOH. RIDWAN
8216	3468	197202202007011013	MAKSUM
8218	3470	197305092008011002	RIKI KURNIAWAN
8220	3474	197503202008012006	drh. MELIYANA
8228	3494	198201242017062003	SITI NURJANAH
8233	3506	198303272014072003	ESKI NUGRAHENI
8242	3515	198507252017061002	ADI TAUFIK R
8246	3520	198807012017062001	ESTETIKA RATNA AYU NINGTYAS
8247	3521	198903052017061001	HASAN BADRI
8248	3522	198907192017061001	ROCHMATULLAH
8273	13538	198404132025211002	SAEPUL ANWAR
8274	13539	199007272025211002	ADITHYA NUGRAHA
8275	13540	199511202025212003	SITI AVIANI NUR AZIZAH
8276	13541	199606192025211001	ABDUL AZIS
8278	13542	199704062025212005	SARAH NURGAHAYU
8280	13543	199709112025211014	FADLI PANGESTU ROSADI
8294	936	196711282012121001	ANDIK GUNAWAN
8295	938	196802052010012001	KUKUS KUSRIAH HAYAROH
8296	941	196907111990031005	NURDIN
8301	952	197311102005011014	ABDUL HAMID RIFAI
8303	954	197407312009012001	IKE KARTIKA
8307	960	198007302005011005	MAMAN
8309	964	198207152008011007	SUHADI MARPAUNG
8312	967	198407082010012010	IYUS YULIASTUTI
8326	13891	199701142025212002	INDAH RAMADHANTI
8327	13892	200008122025212003	ESSI NURSIFA
8356	3160	196810151990101001	SAHRUDIN
8357	3163	197005271990031001	ARIANTO
8385	13912	196712122025211003	JUMADI
8386	13913	196805172025211002	KASANUDIN
8387	13914	196811112025211003	TRI SUSENO
8388	13915	196908122025211001	ARSAN
8389	13916	196911182025211001	SUYATNO
8390	13917	196912112025211001	MHASANI
8391	13918	197005132025211001	MADRONI SAMSO KOMARUDIN
8392	13919	197009092025211010	ANDI RINALDY
8393	13920	197101022025211002	AMSAYA
8394	14432	200306052025041001	MUHAMMAD HARYO PAMBUDI
8395	13921	197102182025211001	ISKANDAR
8396	13922	197112312025211005	FERY GRANFRA SAMUELS
8397	14434	199801292025041001	ANUGRAH SASI RAMADHAN
8398	13923	197202202025211001	JUNED
8401	13924	197212022025211001	MAS ALI JAYA
8403	13925	197305042025212002	HALIMAH
8404	13926	197402212025211001	ACUN
8406	13927	197404102025211001	SAMSUL MAARIF
8408	13928	197404132025211002	ARFIANDI
8410	13929	197406262025211003	BADRUDIN
8412	13930	197409072025211001	HARYANTO LESTARI WAHYUDI
8414	13931	197502042025211002	KHAIRUJAMAN
8416	13932	197504012025211001	DIDIN PAHRUDIN
8417	13933	197506012025211003	ABDURAHMAN
8418	13934	197509162025211002	UBAYUDIN
8419	13935	197512062025211001	SUWARNO
8420	13936	197606232025211001	MOHAMAD NAZIL
8421	13937	197701062025211003	MADROJI
8422	13938	197705142025211014	JUNAEDI
8423	13939	197709082025211003	YAYAN SURYANA
8424	13940	197709262025211010	NURHASAN
8425	13941	197711032025211001	AGUS PERMANA
8426	13942	197804042025211004	YANA
8427	13943	197805032025211005	ACING RAMADAN
8428	13944	197805102025211004	NANANG SUPRIADI
8429	13945	197806152025211002	WAWAN BUDIAWAN
8430	13946	197808042025212002	IDA HAMIDAH
8431	13947	197808052025212006	SITI NURSEHA
8432	13948	197808122025211003	SAPEI
8433	13949	197808292025211002	ROLAN HERMANTO SIDJABAT
8434	13950	197810102025211001	ROHIYAT
8435	13951	197901232025211001	AKHMAD GUNAWAN RACHMAT
8436	13952	197902052025211004	AHMAD
8438	13953	197903132025211003	SOPIYAN
8439	13954	197905052025211002	SAMSUDIN
8440	13955	197905062025211001	RIFKI IMANULAH
8441	13956	197907012025212007	KUSMIATI
8442	13957	197909022025211001	JAHRONI
8443	13958	197909052025211002	SAKIYANA
8444	13959	197912082025211001	ABDUL ROHMAN
8445	13960	198003092025211007	AKHMAD SUDRAJAT
8446	13961	198007072025211005	RAFLI DASRA
8447	11658	198209202008011004	EDI SURYANTO
8448	13962	198007292025212003	SUHERTI
8449	13963	198008082025211001	KHAIRUL ANAM
8450	13964	198008112025211004	SUPARDI
8451	13965	198103142025211002	IBRAHIM
8452	13966	198111082025211001	CHABIB ROCHMAT
8453	13967	198202122025211002	MOHAMAD SAEPUDIN
8454	13968	198207022025211026	HENDRA WIJAYA
8455	13969	198207162025211008	MUHAMAD NURYASIN
8456	13970	198208052025211007	CECEP TEDI IRAWAN
8457	13971	198303052025212002	EKAWATI
8458	13972	198306102025211001	JOHAR
8459	13973	198403202025211001	MANIN NASRUDIN
8460	13974	198404062025212001	PATMAWATI
8461	13975	198406062025211005	LILIK YUNIANTO
8462	13976	198507152025211002	SUSANTO
8463	13977	198603212025211014	ZAMALUDIN
8464	13978	198607072025211008	ERIS YULIADI
8465	13979	198804172025211004	MUHAMAD IRFAN RIFAI
8466	13980	198905142025211031	AHMAD KHOIRUDIN AL HAITAMI
8467	13981	199011132025211005	FAJAR WAHYUDI
8468	13982	199111262025211002	BERHANUDDIN
8469	13983	199203022025212005	MARIETA HADIRATUL RAMADIAN
8470	13984	199204062025212004	SIPAH PAUJIAH
8471	13985	199205062025211004	AZIS MUKHSIN ARDIYANSYAH
8472	13986	199306072025211004	IKHWAN AFFIYANA
8473	13987	199308272025211003	AHMAD SUHENDI
8474	13988	199401302025211002	AHMAD MAHBUBI
8475	13989	199411202025212002	PURI ADRIANI
8476	13990	199504062025212002	FRIDA RIES MALITA
8477	13991	199512132025212001	SITI NUR ANISAH
8478	13992	199602132025212002	EKA NUR FITRYANI
8479	13993	199701242025211001	AGAM RIZAZ
8480	13994	199703202025211002	MUHAMAD ABDUL RASYID
8481	13995	199905052025212001	ITANIA MAY BEBRI
8482	13996	200006082025212001	SISWANTINI
8483	11199	199410302016091002	MUHAMAD RIZWAN AFFANDI
8498	3213	196708072003121003	Drs. M ADI FAIDZAL
8499	3217	196712211991031006	RUDI HARTONO
8508	3212	196707062007011020	NAFIAN
8511	3216	196711282007011022	HERRY GUNAWAN
8514	3227	197107182006041007	LILI JAJULI
8515	3228	197110092009011005	DANI HENDIANA
8516	3229	197205272014081001	MULYADI
8517	3230	197302262010011003	RAHMAN ISMAIL
8518	3232	197307042007011008	DEDY KARYADI
8520	3235	197401151996121001	ERIANTO
8522	3238	197501142008011008	MAMAN S
8524	3241	197705302002121009	SE. BUDI SANTOSO
8525	3242	197709272008011006	CECEP SUHANDI
8560	13684	198810122025211003	TEDDY HERMAWAN
8592	73	197010142008011005	ADE TIRTA MULYANA
8593	74	197312152007011007	CECEP HAPIPI
8595	76	197407171996011001	ENGKOS KOSASIH
8596	77	197507232007011005	AGUS RULLY SUPRIYATNA WIJAYA
8597	78	197510102010012005	RAHAYU NILASARI
8599	80	197804042008011008	GUNAWAN
8600	81	197806062010011006	ANIS RAHMATULLAH
8603	84	198008132008011004	YAYAT SUPRIATNA
8606	102	198801152010011006	AHMAD TAUFIQ JAMALUDIN
8613	3110	198308242014071001	DEDEN SUHARNA
8620	13735	197705102025211001	LUKI LUKMAN NULHAKIM
8621	13736	199005212025211007	ASEP ROSADY PRATAMA
8622	13737	199109022025211002	TOMMY SEPADINATA
8624	13738	199111152025211003	ARIF ROHMAN HABIBI
8625	13739	199309262025211006	MUHAMAD TAUPIK ARIP
8669	3073	197311052007011011	SUBCHAN WANGSA MIHARJA
8674	3085	197607032008011007	NURDIN
8679	3092	197811072009012002	WIWI HELWIYAH
8685	3098	198009172008012016	LIA ROSMALYA SAMSOEL
8694	3108	198302022009011007	HERI HERMAWAN
8699	3114	198405122010011010	BUDI SATYA KURNIAWAN
8702	3117	198603302008011001	SUKMAJAYA
8706	2986	197502192005012003	AFIFAH
8707	3040	196705201991012001	MIMIN SITI UTAMI
8709	3046	196807292007012006	ATI JULIATI
8714	3055	197003312005012005	N EVI SILVIA
8716	3059	197012082007011013	AGUS SALIM
8718	3061	197101262010011006	DEDEN SUGANDI
8719	3063	197109102007012010	HAYANI
8721	3067	197302072007011010	SOBARI
8722	3069	197304052005012010	SRI KUSLANA
8748	13707	197504042025211001	ACUK SOFYAN SUKARYA
8749	13708	197712052025211001	MUHAMAD YUSUF
8750	13709	198208222025211008	ADI PAKHROZI
8751	13710	197107022025211002	JUMADI
8752	13711	197206042025211002	AKIN
8758	2848	196508121989031014	Ir. ASEP JATNIKA SUTRISNO
8787	2857	196708022007011013	DADANG KUSTIAWAN
8788	2861	196810252007011013	SYACHRUL
8789	2865	196911062007011012	A FATONI
8790	2868	197004182007011010	MARYONO
8791	2871	197109292012121001	TB. M. SOLEH
8792	2872	197110202007011012	RUSDI GATOT SANTOSO
8793	2873	197111132007011007	ENDA
8794	2874	197203252007011007	EMPUD SAEPUDIN
8795	2875	197210252008011008	FACHRI AMIRULLAH
8796	2876	197211082012122001	SRI FITRIANI
8797	2878	197211152007011009	ZULKIFLI
8799	2882	197311232008012003	HENNY NOVIANI
8800	2885	197406222010011001	ANDRI GALIH PERMANA
8801	2888	197503092008011006	IRWAN HIDAYAT
8802	2889	197511292007011002	UDIN SAMSUDIN
8804	2894	197610262008011003	AHMAD SOPIAN
8805	2898	197803252009012005	NANI MULYANI
8811	2909	198006232008011006	PURNAMA WAHYU PRIYADI
8817	2917	198312312010011017	GATOT BINTORO PITOYO
8836	14014	197801052025212002	YAYAN HASANAH
8837	14015	198604102025211003	HARRY PERMANA WATULINGAS
8838	14016	197507062025211002	BAHROMI
8842	3311	196801081993031005	Ir. INDRA DARMAWAN
8855	3332	197901282002121003	RISMAN KUSUMO
8862	3341	198608022010011008	RORO KUSMANA
8865	3317	197306222007011006	YUDI AFFANDI
8866	3318	197308132007012004	ENTIN PRIHARTINI
8870	3324	197608212010012005	SITI JUBAEDAH
8891	14019	197305282025211001	ACHMAD HAERUDIN
8892	14020	197804072025211003	IWAN SAHRONI
8893	14021	197804072025211007	JAJANG WIJAYA
8894	14022	198111122025211003	ADIH
8895	14023	198406092025212004	MULYANAH
8896	14024	198606282025211003	RDEDE RAHMAT MULYANA
8897	14025	198608102025212004	SANTIA RESTIANA
8898	14026	200009072025212001	SALSA NABILA PUTRI
8907	3359	196912161993122001	Dra. DHIAN HARTATI
8912	3352	196612071992032006	Dra. A. TATIEK SOERYANI ERNAWATI
8918	3363	197105252009012002	NUNING RACHMANINGSIH
8926	3360	197001252007012004	CUCU HERYANTI
8927	3367	197207172008011008	SAUKI
8928	3369	197301192007012006	ANDRIYANI
8929	3370	197303052008012009	SUPINAH
8932	3377	197607252007012011	ISNAWATI
8933	3378	197710302007012012	EVI HERAWATI
8935	3381	198001142014071001	FADLY JANUARDHI
8936	3383	198005182014061001	DEDI HERMAWAN
8938	3388	198303212010012011	KARTINA FALUFI
8993	13521	197811202025211009	MOHAMAD AL ANWAR
8994	13522	197903102025211006	ABIDIN
8995	13523	197903132025211002	MAHILA RIZAL
8997	13524	197911212025212001	EVA CHOLIVAH
8999	13525	198101102025212002	LISTYANINGSIH
9001	13526	198210102025211003	HAMIM
9002	13527	198304152025211002	JUPRI KURNIAWAN
9003	13528	198309012025211009	MIFTAH HILMANI
9004	13529	198312222025211002	DEDE SANDI
9005	13530	198402072025211002	SYEKH NUR AWALUDIN
9006	13531	198505142025211006	ANGGA ARDIANSYAH
9007	13532	198909102025212004	EMPI
9038	822	196705012014061001	EDY KUSUMA ARIO PURBO
9039	823	196706092008011002	KURTUBI
9041	825	196710012007011013	MARWAN EFFENDI
9048	835	196903092007011016	EMAD
9050	838	196907052007011032	YAYAT SURYADI
9052	841	196909052012122001	EEN MASERI
9053	842	197001032009011002	MOCHAMAD HIDAYAT
9055	846	197105142007011010	RADEN MULYADI HENDRA KUSUMAH
9056	848	197111162005011003	SUPRIATNA
9057	849	197202202012121001	WANTA HERDIANSA
9058	850	197204112007011008	BARMAWI
9059	851	197204242014081001	WIYONO
9060	852	197205042007011039	SUHERMAN
9064	861	197210312007011008	ABDUL AZIS
9065	862	197305152007011014	HERYANA SAPUTRA
9068	869	197407272014071001	KOMARUDIN
9076	889	197807312014071001	RINTO ARDY SETIAWAN
9084	901	198012252009011005	NANA SURYANA
9085	902	198103122014071001	EFI SETIADI
9087	904	198106102010012014	LIDYA ASTUTI
9089	906	198203122014061001	R. LUKMAN MACHDIANSYAH BRATA
9091	909	198302062014062001	R PETTY FATIMAH
9092	911	198402132014061002	DIDIN ROJUDIN
9095	914	198511302014061001	TRI SAPTO MULSUPRIYADI
9096	915	198602182014061001	INDRA MAHENDRA SUKARDI
9102	14081	197304042025211006	JAMJAMI
9103	14082	198007052025211007	DEDY ISKANDAR
9104	14083	199508062025212005	GHANITA DWI ANDARA
9150	3667	196705222007011006	EMAN HERYAMAN
9151	3668	196707251987031001	RACHMAN INDRA YANTO
9152	3669	196711072007011006	ABDUROCHMAN
9153	3670	196805182008011002	ZULFIKAR
9154	3672	196901171998032001	YUMINA
9156	3675	196912132006041006	MULYANTO
9159	3679	197105232007011004	M SURIANSYAH
9160	3680	197108302005012004	DIAN SRI IMBAWATI
9161	3682	197201202010011004	ACHMAD NURZAHIR
9164	3685	197206072007012009	DEWI ANGGRAINI
9165	3686	197206152007011023	AMIRUDIN SOMAD
9166	3687	197207172008011009	JAJULI KARYADIN
9170	3692	197306222007012005	NENENG JAMILAH
9178	3704	197702102010011004	IING MUNANDAR SUGIRI
9179	3705	197702152008011006	AHMAD SOPIAN
9180	3706	197703012006041003	MOH RIDWAN ABDULLAH
9181	3708	197802022008011006	SARIPUDIN
9182	3709	197809192001121002	ILHAM JAYA KESUMA
9185	3713	198005282010011011	ACHMAD YUDIANTO
9217	14043	196802052025211001	MOHAMMAD SOLIHIN
9218	14044	197009292025211001	KEMALUDIN
9219	14045	197702112025211002	EKO PRASETIYO
9220	14046	198301252025212002	IRA MARIATHUS SOLEHAH
9221	14047	198309052025211003	ARIPIN
9222	14048	198504222025211003	ABDUL MALIK
9223	14049	198507172025211009	ACHMAD JAENAL
9224	14050	198907222025211005	EDISON
9225	14051	199408062025212022	INDAH LUSIANA RAHMAN
9226	14052	199409102025211002	SAPUTRA
9228	14053	199605122025211017	FAHMI ZAKARIA NAWAWI
9229	14054	199707232025211001	DWIKI TRI JULIANA
9230	14055	199710092025212002	OLGA OKTAVIA OROH
9243	3585	197905152007011008	MUHAMMAD USMAN
9246	3589	198012142008011003	DAHTUL KAHFI
9247	3590	198107292008011008	RIVKI IRVAN
9248	3592	198201172012122001	SARI HIDAYANTI
9252	3596	198312152014061002	DEDIK  SUBROTO
9255	3548	196802142007011031	ENDANG SUNARDI
9256	3549	196804111998031003	R TOMI PURNAMA
9258	3552	196808042008011007	ZAHARDI
9260	3554	196808182007011021	AYUM
9264	3558	196907091993032005	YULIYANTI
9266	3566	197111102009011003	SUKNI
9267	3568	197206142003121004	ANDY SOSIAWAN
9270	3573	197405272008011006	HAERUMAN
9273	3577	197609272008012009	FITRIYANI
9274	3578	197704082008011006	ABDUL GHOFUR
9275	3580	197802142008011008	SYAMSUL ANWAR
9276	3581	197802242009011002	I NYOMAN LINGGA SANDI ARI JAYA
9277	3583	197805122008011005	AKIM
9303	14106	198204032025211003	SANTA
9304	14107	199112312025211007	ABU RIJAL FIRDAUS
9305	14108	199907282025212001	AYUNDA NETTA GUMELAR
9318	3760	197604191998031001	NOER DWINANTO
9321	3752	197004162007011019	SONI PERMANA
9329	3765	198207172014071002	SAPRUDIN
9346	13726	197512042025211001	ABDULLAH
9347	13727	197709222025212001	NUR ROHMAH
9348	13728	199610262025211003	TOPAN THANZANY
9349	13729	199908062025212001	ELIA ERVIANA KHOIRUNNISA S
9351	3076	197408031998031003	Drs. YUDIANA
9355	2974	196703262008011003	MUHAMMAD KUSNADI
9356	2975	196710072007011015	DEPI RUSPIANDA
9358	2978	196902112007011024	ANA. S
9359	2980	196906181990031006	ABDULLOH
9360	2982	197104292009011003	PUJI SUTRISNO
9366	2989	198010182009011006	MUHAMMAD ROYANI
9380	13717	198206302025211001	DODI WAHYUDI
9381	13718	198811272025211003	ANDI
9389	2936	196806171995031003	Drs. NURUL HUDA
9390	2938	196909211992032007	Dra. BUDI LESTARI
9397	2937	196901312005011005	SUTARYA
9398	2940	197104162009062001	HAMDIATUL AKMALIAH
9400	2942	197206052007012021	SUTJIATI
9401	2943	197206142010011004	DEDI TURSADI
9404	2947	197510242008011006	TEGUH IMAN YUDA NEGARA
9405	2948	197704201999031004	MUHIDIN
9409	2954	198107032014071002	MADJOLI MA MUR
9422	14000	198208182025211006	drh. AGUS PERMANA
9431	14009	197312182025211001	DESEMON ANDILALA
9438	3278	197007301992031006	ARIEF FEISAL
9446	3274	196805142007012010	SUSILOWATI
9447	3276	196907082007011011	MASUDI
9449	3281	197603041999032004	MARETA SUSIANTY
9451	3285	197703092012122001	RINA ROHAYATI
9461	13690	197602222025211009	TUBAGUS MUHAMAD CHOLID
9483	2807	196908071993031005	DE ENANG
9487	2817	197810132010011006	GATOT RUSDITIO
9489	2819	197907312009011002	IMBANG SANAGARI
9490	2820	198205022008011005	MOCHAMAD HILFAN SIWAN
9492	2824	198508272010012012	ELSA HIJJATHIN
9494	2804	196708092010011001	NURHIDAYAT
9496	2811	197111172010011001	ADE SAEPUDIN
9505	11113	196710291990021001	IMAM SUBEKHI
9510	13731	197907232025211003	BAMBANG UMBAR SANTOSO
9511	13732	198205152025211004	AJI
9512	13733	198606012025212001	EKAYUNI RAHMAWATI
9525	3007	196902282005011006	ASEP SYAIFUL NURHAKIM
9526	3008	196910102006041004	WAHYU SAPUTRA
9527	3009	197001042007011017	CARTAM
9528	3010	197002052008011009	SUHARYO
9531	3017	197610112007011009	UDIN
9532	3018	197701022008011009	MAS DEDEN ADI SANTOSA
9533	3019	197801022008011011	OMAY RISMAYA
9534	3020	198009202009011006	OKI NURHAYAT
9535	3022	198203042010011005	UJANG SOBAR
9563	13506	197205102025212001	NENG IMAS
9564	13507	198306052025211006	AGUS SUPRIADI
9565	13508	198407152025211002	ENDANG SUDRAJAT
9566	13509	198502032025211003	NURYASIN
9567	13510	199102142025212003	INNA ANINDHITA PRADISTI
9568	13511	199702142025211002	ADITYA FEBRIAN
9571	719	196708291992031008	Drs. YULINAR FIRDAUS
9584	721	196808052007011028	KOSASIH
9585	722	196808151998031005	HADIS WAHYUDI
9587	729	197205202010011010	WESKURNI
9589	733	197304081992121001	ALI NURDIN
9591	736	197603222007012009	TITIN MARYANI
9592	737	197606042012121003	TATANG KURNIA
9594	739	197608272010011011	DONNY WARDIANA
9595	740	197609032012121001	SYISMAN WAHYUDDIN SURYA
9596	741	197609272009011003	MUHAMAD ISHAQ
9602	750	197907102009012006	YANTI RAKHMAWATY
9605	753	198007102009011008	IRFAN SUHAERI NASUTION
9610	759	198310252010011009	ADI ROHMAN
9644	13494	198108052025211003	FIRMAN WAHYUDI
9645	13495	198706152025211005	MUHAMMAD SYAHRUL MUTAQIN
9646	13496	199109222025212003	SITI ROSIAH
9647	13497	199207242025211001	RIJAL FURQONI
9648	13498	199304112025211030	DEA AFRIAN PANGESTU
9659	671	197411241995111001	MULYADI
9668	649	196712102007011009	DIDIN
9669	650	196801122005011006	DEDEN ISMAIL
9671	652	196907032007011020	EDI WAHYUDI
9672	653	196910122007011011	HARIS
9673	654	197003122002121006	IRWAN HIKMAWAN
9674	656	197005212007011015	ENCANG
9685	670	197411012008011005	MUHAMAD NURTJAHYADI
9687	674	197607032010012006	NOVIETA YULIESTIANIE
9688	675	197707022008011005	FARID
9690	678	197712062008011010	HAMBALI
9694	684	197907102008011011	DEDE KOMARUDIN
9696	689	198008192010011006	AGUS AMALUDIN
9699	692	198108022008011002	ERLIYANTO
9700	693	198204042009012005	SARTIKA
9701	694	198207022014071003	MOH BAYU HENDARTA
9702	695	198304162009012005	EVA MARDIANA
9703	696	198307212012121001	DEDDY HIDAYAT
9705	698	198309182010012010	AULIA ROCHMAH
9706	699	198404212010011017	WIRA NURUL ABDULAH
9753	13478	197504122025211002	NAJMUDIN
9754	13479	197710292025211001	ISMAN SUHARDI
9755	13480	197905152025211003	WANDI GUNAWAN
9756	13481	198509102025211003	GEDE DEBBY HARRIYANTO
9757	13482	199412142025211012	HADDY KUSHARDIANSYAH
9802	529	196707012010011002	A. ALAWI
9804	531	196801072008011004	DODI YUWONO
9805	532	196806082005012010	RADEN TETY HIDAJAH SETIAWATI
9806	534	196806292007011004	TB. M. DIDI SUNARDI
9807	535	196808052007011029	SUPANI
9808	536	196809282008011005	EMAN SULAEMAN JAZULI
9809	537	196811202008011007	SUDIN
9812	545	197004252007012014	INAH
9813	548	197009182010012001	IDA MARYANI
9814	550	197105122002121006	MISAR
9817	553	197106262007011012	RADEN MUHAMMAD SOBAR HARUMAN
9819	557	197112082007012010	HARTETI SAGIFARITI
9820	559	197203052008011004	TATANG
9821	560	197204102008011014	ACHMAD SUHENDI
9822	561	197206192005011003	GIMAN NURJAMAN
9824	564	197303122008011003	MUSLIM RC
9825	565	197303262007012005	LUSIANA
9827	568	197307032007011012	SUHARI
9830	571	197308282007011011	AMIAH
9832	574	197404242010012004	MARMI
9833	575	197405141995031001	AHMAD HIDAYAT
9834	576	197405202008011003	IWAN WIJANARKO
9835	577	197405252002121008	UCI SANUSI
9838	582	197508212008012004	HANY SURYANI
9840	585	197603012007011012	AJEN ADE
9850	598	197803082009012003	EEL SRI RATNAWATI
9854	602	197808272010011009	KOMARUDIN
9861	612	198010122009012004	OKTAVIA SUSANTI
9862	615	198012182005012017	SHELAMETA FATIMAH
9864	617	198101042010012012	NELI HUDAYANI
9866	620	198301242014081001	ADI MAHESA AGNI
9874	630	198610212014071003	MOCHAMAD LUKMAN ARIEF
9878	13056	199902102025212002	DINA PEBRIYANA
9880	13060	200009232025211001	ASRIYUDI NUR IMANs.YAH
9881	13065	200101092025212003	DEBBY ANGELA MELATI SILITONGA
9931	13043	198307052025211003	AHMAD JAJULI
9934	13053	199512032025212003	PATHATUR ROHMAH
9938	11	196808062008011008	RUSDI
9941	18	197105152010011008	JOJO SUDRAJAT
9946	25	197401082008011004	RUSYANA ANHAR
9948	28	197505152003121003	ASAD ZA`IM
9949	31	197612172010011005	MUSTAR KELANA
9950	32	197701302008012006	MAYA NUR HAYATI
9951	33	197704082014062001	TATI SUPRIATI
9952	36	197711272008011003	ACHMAD SYAHRONI
9954	39	197808192008011005	SUHARNA
9956	41	197810182014071003	M NURUL IQBAL
9959	46	198001012014071002	SANTO HARDI
9961	50	198011302014071002	AKHMAD BUDAERI
9962	51	198211052008011003	SUHARJA
9963	52	198306172008011004	ABDUL KHAFIZ
9967	57	198503012014071001	EKA WAHYUDI
9970	62	198701012014081001	AMIRUDIN
9981	13	196905081989121003	WIDIAR KESMARA ISWANDI
9983	14	196912101994031010	ASEP PERMANA
9988	13313	197308292025211002	RANUN
9990	13059	200111142025041002	FANY NURROCHMAN
9991	13061	200208152025041001	MAHFUDH NASHRULLOH
9992	13317	197608282025211003	DENI RAMDANI
9993	13320	197704062025211002	SUWANDI
9995	14347	199510122025211005	HAERUL FIQRI
9996	13324	197804142025211018	HAMDANI
9997	14348	199602192025211003	AHMAD MALIK
9998	14349	199603292025211003	REGY HASTONI
9999	14350	199606082025211006	MUHAMAD YANI
10000	13327	197806132025211001	HARI KURNIANTO
10001	14351	199606222025211002	MUCHAMAD ADITYA FAZRI
10002	14352	199607082025211001	JUNALDI NAWAWI
10004	13375	197808222025211003	SUHERDI
10005	13376	198002202025211001	YADIH
10006	13377	198008172025211003	ANDIYANA
10007	13378	198009032025211004	SOEROYO
10008	13383	198111122025211001	MULYONO
10009	13386	198203012025211004	KOSASIH
10010	13389	198302162025211001	GURUH SENTOSA
10011	13391	198407092025211002	ROJANI
10012	13392	198504042025211004	AHMAD KOSASIH
10013	13393	198508242025211008	WAWAN KURNIAWAN
10014	13394	198510262025211005	ZULFILMAN TRISNA
10015	13395	198512242025211003	ASEP KURNIAWAN
10016	13396	198606242025211002	AGUNG PRIYONO
10017	13397	198704142025212002	APRIATI
10018	13398	198804192025211004	FARANDHIKA AVIANASTA
10019	13399	198806112025211004	ANGGY HANGGARA PERDANA P
10020	13400	198810062025211001	DERY PRATAMA
10021	13401	198810312025211001	SAMSUL ROMLI
10022	13403	198903172025211004	IRFAN ANGGRIAWAN
10023	13404	198912232025211003	SYAMSUL BACHRI
10024	13409	199004262025211001	HASANUDIN
10025	13412	199010102025212006	HILDAWATI
10026	13414	199012052025211002	FRIZAL FERDIANA
10034	13449	199607172025211001	MUHAMAD TAJUL MULUK
10036	13451	199609132025212001	NENG DEVI
10037	13452	199611212025211004	ANDI KURNIYAWAN
10038	13453	199703212025211001	MOCH.RIDWAN
10040	13454	199704142025211004	MUHAMAD FAUZI
10041	13455	199707152025211005	IDAM KHOLID
10042	13456	199801032025211003	BUDI TRI SANYOTO
10043	13457	199801172025211002	TRI RACHMAN WIDJAYA
10044	13458	199802242025211002	EGI FEBRIANSYAH
10046	13459	199804012025211003	MOHAPRIASNYAH
10047	13460	199804122025211002	SONI SANTOSO
10048	13461	199805282025211004	PURWO ARI WIBOWO
10050	13462	199808102025211002	AHMAD HUDAIBI
10051	13463	199906022025211001	LUCKY ALAMSYAH
10052	13464	199907202025211001	ANGGA HIDAYAT
10054	13465	199908072025211003	AGUNG LESMANA
10055	13466	199909092025211003	VERDY SUTISNA
10056	13467	199909162025211003	AHMAD RIZAL MUHAEMIN
10058	13468	199911262025211001	PANDI PERMANA
10059	13469	199912212025211001	ANDRE KODARUDIN
10060	13470	200104212025211001	MUHAMMAD HADIID AKBAR MUBAROK
10061	13471	200106302025212002	GAYATRI PRASTICA SARI
10063	13472	200110212025212001	NURUL ZAHRO MIFTAHUL AULIA
10064	14264	199012142025211004	AHMAD FAUZI ARDABILI
10065	14265	199108062025211003	VICKYH WIJAYA
10066	14266	199112232025211006	YOGA PRASETIA KUSBANDY
10067	14275	199201252025211002	DEDI RUHAEDI
10069	14287	199204072025211005	YONGKI APRIYANTO
10070	14291	199208042025211002	MUHAMAD JAELANI
10071	14298	199211132025211003	MUHAMAD ANdr.IAN
10074	14301	199302022025211003	ARDIANs.AH
10075	13280	196910032025212001	BARKAH
10076	14308	199308022025211005	ROHIMAT
10077	14310	199401262025211002	AHMAD RIFAL GEOFANI
10078	14314	199410282025211006	MUHAMMAD DODI
10079	14319	199505122025211013	DENY ABDILLAH
10080	14321	199508082025211002	DENI NUGRAHA
10081	13300	197102102025211002	SADELI
10082	13303	197104022025212001	YANI SULISTRIANI
10083	13049	199205292025211003	ASEP PIRDAUS
10084	13307	197201032025211001	SUKMAWIJAYA
10085	13308	197203142025211001	AMAT DJAMPANG
10086	13309	197204302025211002	JOKO MURJITO
10091	395	196705212007011013	ODIH HAIRUDIN
10092	396	196706112007011033	JUMADI
10093	397	196707141997031005	BENY BUNANSAH
10094	401	196805022008011014	SUPARMAN
10095	402	196806062008011009	MAULUDIN
10096	403	196809132007011011	KUSNADI
10097	404	196809182008011006	SURATMAN MUSTAWAN
10098	405	196904102007011021	IWAN SETYADI
10102	409	196910052008011007	SUARTA
10103	412	197005202010011004	MARLANIH
10104	413	197008052008011018	BANDI HERI SUSANTO
10105	414	197011222008011003	NOVIAR IRWAN SETIAWAN
10106	415	197103172008011003	SUMINTA
10108	417	197110242008011002	BOY RAKHMAT FIRDAUS
10110	419	197205132008011006	SAMSUL
10111	420	197211272008011004	RACHMAT SALEH
10113	422	197303032008011008	H. DARDA KHADAFY
10114	423	197303122008011004	SUHADI
10116	425	197306072008011008	SUPRIANTO HIDAYAT
10117	426	197307172008011003	BUDI GUNAWAN
10120	429	197401142008011004	BOB SULAEMAN
10124	433	197405142008011005	TAUCHID SUYANTO
10126	435	197411102008011008	TONI
10127	436	197503212008011004	MASBUDI SANGKA
10128	437	197505062008011005	HARI ANDRIANTO
10129	438	197507032008011003	ENDAR
10130	439	197508032007011005	IRMAWAN
10131	441	197508312008011001	PURWANTO
10132	442	197510152008011007	HERWANTO
10133	443	197510272007011005	MUHAMAD WAHYUDI
10135	446	197609182007011004	MUHAMAD ALI
10136	447	197703012008011006	RUSAMSI
10137	449	197704262008011007	DEDE KUSNANDANG
10139	451	197706212008011006	IWAN DADANG SETIAWAN
10141	453	197708042008011008	KAMIM
10142	454	197710152008011008	SYAMSIDI
10145	457	197801092008011003	AMIRUDIN
10150	462	197805182008011003	WANDYANA
10152	464	197812042008011006	IWAN KOSASIH
10153	465	197812172008011004	DEDI SAPUTRA
10156	468	198006202008011006	WAWAN HERMAWAN
10158	470	198101012008011014	SHOLIHIN
10159	471	198103122008011003	ANDI LALA
10160	472	198103302008011011	RIJALUS SOLIHIN
10161	473	198202132009011003	LUKMAN NULHAKIM
10162	474	198207202014061001	IWAN YULIANTO
10163	475	198210112008011004	DEVI SUHENDRA
10164	476	198211022008011002	MUHAMAD TOHIR
10165	477	198212052008011002	OO TRESNA KOMARA
10166	478	198404142008011002	ARIEF ZULAIMAN
10167	479	198407102008011004	DEDE YULYANA
10171	3857	197408021999011001	RUSYDIANTO
10173	3859	197711082008011005	ANWAR MUSADAD
10174	3860	197806102008012017	LENI INDRIANI JUMIATI
10182	13090	197206022025211003	MAHDUM
10183	13094	197210092025211001	TRI WIDODO
10184	13098	197706092025211001	EVI KURNIA
10185	13103	197903082025211001	MARADONA
10186	13104	197908182025211001	MAD UWES
10187	13108	198007122025211001	SAHRONI
10188	13109	198010212025211001	ADE MAHPUD
10189	13112	198108242025211003	AGUST BUDI NUGROHO
10190	13121	198405032025211003	HAMDANI
10191	13124	198407152025211004	RIZKI YULIANTO RAHMATIKA
10192	13137	199102032025211004	ZULFIKAR FAISAL KHOLID
10193	13151	199203102025212002	RAHMA NURMALATI
10194	13154	200005242025211001	MUHAMAD NUR ILMAN
10215	3879	197007122009061001	ENDANG ISWARA
10216	3881	197111042014081001	MATIN
10218	3884	197512112009011003	ENDANG SUHERMAN
10222	3903	196707251993031008	Drs. HENDAR HERAWAN
10235	3902	196706032009061002	ADINATA
10236	3906	196806292009061002	MUHAMAD DAHLAN
10237	3912	197411042008011003	ENDIN SYAIFUDIN
10239	3916	197508052009061003	ENDANG SURYANA
10240	3918	197510172010011010	ROJALI
10241	3920	197705182008011006	MOHAMAD ADE ANSORI MAHYUDIN
10243	3924	197804212010012007	NENDEN HERDIANA
10244	3925	198008252009012003	NINIK KURNIAH
10245	3927	198011302008012005	NOFY WAHYUNINGSIH
10257	3947	196903122010011004	UJAR
10258	3948	196908012010011004	ADE HAERUDIN
10259	3949	197004132007011008	RUSLI
10261	3955	197406062008011013	ERFAN RAHMAPUTRA
10263	3958	198001112014071001	RIHTER RIADI
10273	3973	196705102007011016	JUNAEDI
10274	3974	196811292009061001	NANA MULYANA
10275	3977	196910092010011001	SULIAN WIBISONO
10276	3980	197411162010011008	NAJARUDIN
10277	3983	197706142010011006	SALEHUDIN
10280	3986	198412092014071001	UNGGUL KLIADI PRATAMA
10288	4003	196804202008011009	Drs. DEDY SUPRIADI
10304	4009	197304152010012002	ATING RETNO YUNINGSIH
10305	4010	197401202001121001	ADE MANAP
10309	4024	198112202009011009	H. HAFIZUDDIN
10310	4025	198306302010011005	IWAN RIDWAN SYARIFUDIN
10311	4026	198504302014081001	HERI SANDI
10312	4028	198604022010011011	AHMAD MUBAROK
10319	4037	196708142007011031	SOLIKAN
10321	4041	197001072009061006	ALIUDIN
10322	4042	197005121993031006	SARWONO
10325	4047	198111102014061002	SYARIF HIDAYAT
10335	4054	196705102007011044	JUHRI
10336	4055	196708222009061001	ENDANG MARLINDA
10338	4057	196801272009011001	HERI BASUKI RIADI
10339	4060	196902182009061001	ASBARI
10340	4061	196910052008011008	JAJA SIROJA
10341	4062	197107062007011020	TASLIM
10342	4063	197107072009061003	MADHOLIDIN
10343	4064	197207122009061002	ASMUN
10344	4065	197208232000031001	AHMAD JUAENI
10345	4069	198005052008011008	M. SUGIANTO
10346	4070	198006042010011004	WAWAN ISWANDIE
10352	4083	196801052007011037	SIHABUDIN
10353	4087	197206102009061002	MUHAMAD SADROI
10354	4089	197405022010011004	AGUS SUHENDAR
10355	4091	197810142010011005	ODAY HUDAYA
10374	4128	197008062014061002	SAHRUL BADRI
10376	4132	197304262009012001	AFNITA FEBRIANTI
10378	4135	197408132008012007	TUTI ALAWIYAH
10379	4138	197706082007011004	SASI KAPOER
10381	4141	197805081998031008	SEIKO
10382	4142	197808122008011010	BAMBANG SETIAWAN
10385	4145	198010242009011006	DOMI SUGARA
10394	4165	196902102007011018	ADE MAHDI
10396	4169	197405052007011015	HALAPEN
10397	4170	197502082009061001	HAERUDIN
10398	4171	197503042009061001	MUHIDIN
10400	4173	197605152010011031	ABDUL MAJID
10403	4176	197904102012122001	RENIH
10404	4177	197907272014071003	AHMAD HILMAN
10405	4178	198201242010011002	NAWAWI
10418	4195	196708172007011056	TIHAM AGUSTIAN
10419	4197	196806302007012010	ROSTI WIYANTI
10420	4198	196808151989031005	ABDUL MUTHOLIB
10421	4201	196902252014071001	ALBERTO
10424	4206	197004301990031003	AGUS SETIADI
10425	4209	197012112014081001	MANSUR SUTEJA
10427	4211	197107072010012003	LILIS SURYANI
10428	4213	197109232009061002	ENDANG TRISNA
10430	4220	197605022010011002	SURYANTO
10431	4221	197805152014071002	DEDI WAHYUDI
10764	4731	197001182009061001	ISMA
10432	4222	197806062009011010	NANANG SURYANAH
10433	4223	198012082010011007	SUDARMO
10439	4237	196712182009061001	YUSUP
10440	4238	197001042009061003	NURYAMAN
10441	4241	197111072009061002	SUPARDI
10442	4242	197205122008011006	AHMAD NOH
10443	4243	197206082009061002	MULHAT
10444	4244	197206172009011002	LATIP
10445	4245	197307112010011004	FATAWI
10446	4246	197905032008011010	MOCH. ASMAYADI
10447	4248	198607082010011001	SUPRIATNO
10458	4263	197111012009061004	SABRORI
10459	4264	197208102009061001	SUHENDI
10460	4265	197307052009061004	RUSLAN
10461	4266	197308092009061003	ABU
10462	4267	197507172008011007	BAYU HARYANTO
10463	4268	197507212010011003	SUKEMI
10465	4270	197909172010011002	BAYUNI
10476	4290	196706012009061001	ARWITA
10479	4294	196907172008011007	SUHAMID
10480	4295	197003122010011003	KUSNADI
10481	4298	197112152007011010	SAEPULAH
10482	4299	197206092010011002	OMAN SUROHMAN
10484	4302	197504242010011008	DAMAI KURNIAWAN
10485	4305	197707052012121001	MUHAMAD NUR
10488	4309	198012302008011004	MUHAMAD AKMAL HADI
10489	4310	198105042009011007	MUHAMAD YUSAK
10490	4311	198112142008011008	GUGUN GUNAWAN
10494	4326	196708171988011002	Drs. HERU ULTARI
10500	4324	196705072007012014	EMAH SARI RAHMAWATI
10501	4325	196707202009061001	WARDI
10505	4332	196912082007011020	JAYANI
10506	4334	197012042010011003	TAJUDIN
10507	4336	197204142010011007	MUCHTAR
10509	4339	197212122010011008	BAGIO WIJAYA
10510	4341	197403052010011007	MUHAMMAD ALI
10511	4343	197902062008011003	YAYAN SOFYAN
10519	4362	196710052007011046	ARMAN
10520	4363	196906062009061005	NIMAN
10521	4364	197009212009061003	H. NABHANI
10522	4365	197508172010011010	SODIKIN
10523	4367	197612082007011005	MOH ASMARUDIN
10524	4368	198003082010011006	MAKI
10528	4383	196903161991031007	YAYAN JARIAN
10533	4379	196709072014061001	ABDUL HOLIK
10535	4381	196806052008011013	JAMALUDIN
10536	4384	197002042007011036	MUSLIH
10538	4386	197109221991032004	ISLIANI FATIMAH
10539	4387	197206112007011029	YOYO SUTRAYOGI
10540	4388	197208172012121002	AGUS SANTOSO
10542	4391	197405102008011012	IBROHIM
10543	4392	197504122014061001	NURSASIH
10544	4393	197512242014071001	DADANG SUPARDI
10546	4397	197806042010011010	MUSLIHAT
10548	4399	198204022014061003	MAD YANI
10550	4401	198411272014061001	LUTHFI TANZIL
10551	4402	198503092010012010	ULUMIYAH
10552	4403	198608082014061001	MUHAMAD SIROJUDDIN
10561	4421	197002212007011028	SUARGIANTO
10563	4423	197209022009061001	MUHAEMIN
10565	4427	197607142009061002	SAHLAN
10566	4428	197610182010011003	MUHAMAD DARUS
10567	4429	197707012010011010	JAELANI
10568	4430	197803042010011004	ACENG SURYADI
10569	4431	197806162010012005	LILIK NURHAYATI
10571	4433	197904272010011006	NANA
10572	4437	198503182014081001	ACHMAD MUAMAR KADAFI
10573	4438	198707302010011002	DEDI MADIN
10587	4454	197003072009061004	ASMADI
10590	4457	197402202009062001	MAMIH MULYAWATI
10591	4460	197605212009061001	RUSWANTO
10592	4461	197711242009011006	KOMARUDIN
10595	3243	197711102008011005	SAYUTI
10604	4501	197801022002121006	DAWUD PRASETYO
10607	4484	196803212007011021	JUANDA
10608	4485	196810052005011008	BADING ISWAHYUDI
10609	4488	196908142009061002	JAMALUDIN
10610	4490	197007152009061006	SYAIPUL BAKTI
10612	4492	197104122009061001	MADI AHMADI
10614	4495	197404172010011006	ROJALI SAPUTRA
10615	4497	197405272010011008	ADE ALWI AMIR
10616	4498	197502222009012001	LAELAH JULAELAH
10617	4503	197904122010011005	AYATULLAH KHUMAENI
10618	4504	198208232009011008	IWAN IRAWAN
10622	4518	196912281995031002	EDI RAKHMAT WAHONO
10628	4521	197008152010011004	SURADI
10629	4522	197105102007011032	ABDUL GANI
10631	4525	197308171994021001	GUSNA VELLY
10632	4526	197503162007011018	NURJALI
10633	4527	197505262009061001	SUHERMAN
10635	4529	197709102010011006	SAMSUL ROMLI
10636	4530	197901162010011013	AMRI
10637	4534	198209112008011003	MUHAMAD ATOILLAH
10643	4552	196705022007011041	MUSTA
10644	4553	196706302007011005	AZIS SYAHLANI
10645	4554	196712272008011005	M. YUNUS S
10646	4555	196808252007011013	MUHAMAD MUKHTAR
10647	4559	197010182007011008	SUHERMAN
10648	4560	197106012007012010	LAELATUROBIAH
10649	4562	197303092010011001	SUKARDI HERMANTO
10650	4563	197506052010011011	SUBHAN
10651	4565	197810072010011007	THOHARUDIN
10652	4566	198104282014061001	MOCHAMAD IQBAL
10657	4587	196906042009061007	AHMAD
10658	4588	196909102009061002	BOAN
10659	4590	197209091993031005	ANDI ERWIN
10663	4594	198005072008011004	ASEF ARIFIYANTO
10673	4609	196807162009061006	ABDUL HALIM ISMANTO
10676	4607	196706271989121002	SATRIO PRIHANTONO
10685	4625	196804222009061003	MADYANI PRIBADI
10686	4626	196805172009061002	RAHMAT
10687	4627	196806122009061002	TIRMAN
10688	4630	197301122010011006	MURDHYA
10689	4633	198610102014081002	INDRA KUSUMA MAULANA WIJAYA
10697	4646	196811272009011001	SOHIB
10698	4647	196911192009011002	BUSTOMI
10701	4650	197202232009012002	RD EUIS RUKMINI
10703	4652	197210142010012001	NINA TRISNAWATI
10705	4654	197303072009061001	MULYADI
10706	4655	197311122009061001	MANSUR
10708	4658	197804212010011004	MUHAMAD MADHALI
10709	4660	198108072010011007	AHMAD YANI
10716	4673	196712082010011001	SUKRANI
10717	4675	196802062008011007	Drs. TABRIJI
10718	4678	197103122009061002	EKA SUDIATNA
10719	4679	197202062010011007	SUARTA
10721	4682	197704032010011009	SUBKI
10732	4698	196804082010011005	JAMILUDIN
10733	4700	196903032009061009	AHMAD HUDRI
10737	4706	197110182009011004	HERMAWAN PURNAMA
10740	4709	197210212010011004	DEDI SETIAWAN
10744	4716	198507242008011002	LEGI BUDIANTO
10749	4728	196804211993031007	SARJANA
10761	4725	196706062007011054	EDIH
10763	4727	196801012007011086	JARKASIH
10765	4732	197105102009061003	BAHRUDIN
10767	4736	197206072009061003	NURUL JALAL
10768	4738	197303012009061001	ISMAIL
10769	4739	197303042009061002	MOHAMAD MUHDI
10770	4740	197309192008011005	SOFYAN HADI
10771	4741	197402212010012001	CICIH ROSITA
10772	4743	197603152010011009	MUHAMAD SUHENDRA
10773	4744	197612272012122001	YANTI DESYANTI
10774	4747	197810092008012009	RADEN POPON
10775	4748	197904012010011004	IRWAN SYAH
10776	4749	197910252008012014	EKA RISTIYANTI
10778	4753	198202162012121001	MAKMUR ROJAK
10779	4754	198406202014071001	ISAK AWALUDIN
10780	PIN-ADMIN-01	admin001@kabtangerang.go.id	Super Admin Diskominfo
10792	ADM-BBF5BA	admin999@test.go.id	Test999
10786	97	196704132001121002	Ir. DIAS MARDIWIBOWO, M.Si
10793	1	196011241987121001	SUWARNO, SE
10794	2	196103311987022002	NURHAYATI, SE
10795	3	196109201986071001	ACHIR GUNTUR, BA
10796	4	196208061988031008	Drs. SLAMET
10797	5	196306111985031008	H. ACHMAD SURYAWIJAYA, S.IP.,M.Si
10798	6	196503262003122001	ANI HARIANI SUMIASIH, SE
10799	7	196605292006041001	Drs. AHMAD SOBARI
10800	8	196610261986091001	Drs. DEDI RUSWANDI
10801	9	196612092002121003	H. LUKI LUKMAN FAUZI, S.Ag, MM
10802	5450	196108031982041008	ENGKUS KUSMAYADI
10803	5451	196108031982042010	SUTARTI, S.Pd.SD
10804	5452	196108051982042019	YATIKUSMIYATI, A.Ma.Pd
10805	5453	196108071986032009	ROKAYAH
10806	10	196703291997031001	MUHAMMAD SAPTONO, SE
9939	12	196904032010011007	NURYADI, S.E
10807	5454	196108081982042015	ANI SUPRIANI
9986	15	196912292007011010	R A BENNY PURWANA, SH, M.Si
9984	16	197003272010011003	SASTRA, S.Kom
9940	17	197006192007012007	NURHAESIH, S.E
9942	19	197105272007012006	RUDIANCE TAKOI, S.IP.
10808	5455	196108101983052006	OOM SITI MASROH
10809	5456	196108111983052005	JULAEHA
10810	5457	196108131983051006	UCU SUMARNO
9980	20	197111102002122006	ANDRIYANI, SP, MM
9943	21	197202012008011005	ACHMAD HANAFI, S.IP
9944	22	197301142014112001	CUCU YUNINGSIH, S.E
9979	23	197303262001121001	ABDULOH SEPTIAN, SP, M.Si
9945	24	197306301997032004	YUNIAR, SE
10811	5458	196108141983052007	HARINI
10812	5459	196108161984101003	H. ABIDIN, S.Pd
9947	26	197404092005011007	SUKRI ARIANSYAH, SE, MM
8686	27	197405052005012015	SRI RESMINAR, SE
10813	29	197512152005012012	CHICHA DEWI LARASATI, SE, MM
10814	5460	196108171984121003	AGUS SUPRIADI, S.Pd
10815	5461	196108201982042005	SALAMAH
10816	15421	199208172025211151	AGUS SETIANDI
8641	30	197608271998031001	ANDI GUNAWAN, S.Sos, MM
9974	34	197705082007011012	HERI SUPARJA, S.Sos, M.Si
9976	35	197709092009011003	JUHRI SAPUTRA, S.Pd.I
9953	37	197801042014081001	SOPYAN, S.Pd, M.Si
9975	38	197806082008011006	IYAN SOPIYANI, S.KOM, MM
10817	100	196106221986031005	TAUFIK, SH
9955	40	197808312011012003	RINI ANGGRIANI, S.Kom
9977	42	197905072002121001	ISKANDAR NORDAT, SP, MM
9957	43	197907172010011021	ACENG MAOLANA AHYAR, S.AB
9958	44	197909062008011009	DARULLOH, SE.
9978	45	197912102007011007	DEKRI PRAMUDIYANTO YUNAR, SKM
9960	47	198002052006042012	AFNI FEBRI MAULANI, S.Pd
10818	48	198008022014061001	RAKHMAT HIDAYAT
10819	138	196208051984122005	KAMSANAH, S.Pd
10820	5492	196110151984122003	E KOMARIAH
10821	5493	196110161979122002	SUMILAH, S.Pd.SD
10822	5494	196110171982042005	DEDEH KURNIASIH
10823	5495	196110171982042006	ROKAYAH, A,Ma.Pd
10824	15103	199404292025211072	RIZKY ALIF PRATAMA
9935	49	198008282010012008	LILIS HENDARWATI, A.Md
9964	53	198310232010012008	ELMY INDRYA SUKMAWATI, S.H.
9965	54	198409072010011011	NUH HABIBI, S.IP
150	283	198107252006041004	SYARIF, S.SOS
9982	55	198410142002122002	RIESNASARI CITRA IRENA, SSTP., M.Si
9966	56	198410282014061002	ADE KUSUMO WARDOYO S, S.IP
9936	58	198505102010012017	SORAYA ALATAS, S.Psi
10825	3643	196104211989031008	Ir. MUT IM ACHMAD
9937	59	198511082011012007	GAYATRI KOESOEMAWARDHANI, S.Psi
9968	60	198511202009012007	SULAMATUL HIMMAH, S.Kom
9969	61	198602182010011004	SYUBKI SETIAWAN, S.AP.
9971	63	199101042014062001	DWI LAELA PUTRI WULANDARI, S.STP
9972	64	199309242015072001	ADE KHAIRUNNESYA, S.STP
9985	65	199401022015072001	SITI SARAH, S.STP
8543	66	197306231997031001	BANGBANG ISMAIL, S.Sos MAP
10826	5496	196110171982042007	ERAH SUHAERAH
10827	5497	196110191984121001	MUHAMAD RACHMAT
10828	5498	196110201982042009	ETI RACHMAWATI
10829	15104	199407082025211092	DWI SUPRIYANTO
10830	67	196208222008011001	ACUN SAMSUNI
10831	68	196402052007011016	NINGKAT
10832	69	196409072007011009	NANANG MASRI
10833	70	196507202007011008	ASEP SUPRIYATNA
10766	4733	197105132007011014	DEDEN JUNAEDI, S.IP
8598	79	197709012009012001	RINRIN MUTIARA SARI, S.IP
4265	9193	197209192014062001	NURHAYATI, A.Ma
10834	71	196510121988031011	BAI MAHDI, SH
10835	72	196608182007011013	AGUS SAPUTRA
8594	75	197403162007012010	MARISKA, SE
10836	5499	196110211982012005	SETIAWATI
10837	5500	196110261982042008	ENE SUKAESIH, S.PD.SD
10838	5501	196110311985021001	Drs. UNTUNG LAKSANA
8601	82	197810212010011008	YUDI IRHAMSYAH, S.Kom
8602	83	198006122010011016	RIKO YUANDA SUSANTO, S.Kom
8604	85	198109022009021002	BAGUS PURNO CATUR SANCOYO, S.Kom
10839	5502	196111011981092002	Hj. YATI AHDIYATI, S.Ag
10840	5503	196111011982041006	HERNAYATMAN, S.Pd.SD
8605	86	198204132011011004	CEPI BUDIMAN, S.Kom
8583	87	196708291992032004	YENI SURYANI, MM
8584	88	196705231993111001	DADAN SUHENDAR, S.Sos
10841	89	196104191987012001	SRI MURWATI, SE
8585	90	197002202007011019	SUGEMA, S.Sos, M.Si
10842	5504	196111011986032003	MAGFIROH, S.Pd.SD
10843	5505	196111061984102002	SRI REJEKI, S.Pd
10844	5506	196111092014061001	SUNARYO, S.Pd
8586	91	197008062006041007	DULHAK, S.Kom
8587	92	197601092006041004	JIMMY PANUSUNAN, S.ST
8588	93	197906042003122004	YUNITA NURLAILA CH, S.Kom
10845	94	196408041996031004	AGUS DWI WIDODO, S KOM MM
10846	95	196108211982031004	PENINDAN HOMBARTUA SIMATUPANG
10847	5507	196111101981092003	SAOMI
10848	5508	196111111984031003	NANA SURYANA, S.Pd. M.Pd
10849	5509	196111111990112001	IDA NURHAIDA
10850	15105	199407122025212102	YULIANA INDRIANI PUTRI
10851	96	197402052008011007	JALALUDIN, SH
10852	98	196202051991031006	SYAMSUL BAHRI, S.Pd
8589	99	197805112006041006	CECEP KHAERUDIN, S.ST
10853	5510	196111141983052003	KARTI
10854	5511	196111151981091002	BUANG
10855	5512	196111161982041001	UCU KUSWANDI
10856	5513	196111171982042003	TITIN NURHAYATI
10857	15106	199610042025211094	MOHAMAD JAMALUDIN HALIM
10858	101	197101272000041001	MOHAMAD BAYUNI, S.Pd.,MM
10859	103	196501051992011002	CECEP DARAJAT, SE
8590	104	197105302007011006	H. AJIZ MUSLIM, SE
10860	5514	196111181982041003	MOHAMAD TURJAMAN, S.Pd
10861	5515	196111181986031006	MAD YASIN, S.PD
10862	5516	196111201984102001	SAMSIRAH
10863	15107	199408172025211122	MUHAMMAD DIRGA MULYA DARMA
8591	105	198710162010012003	TRI MASLENA OKTAVIANI, SH
9893	106	197007011992031005	ACHMAD KASORI, S.KM., M.Si
10864	107	196102201989032001	ENI SUMIANI
10865	108	195706141986032002	RINI PRIYANTINI, SPD
10866	109	195806071982061003	AHYANI, A.Ma.Pd
10867	110	195902221980032005	WASNI, S.Pd
10868	111	195902281980031005	Drs. ABDUL HALIK, MM
10869	112	195906111983081003	HAERUDIN
10870	113	195910081984101001	MAHPUDIN
10871	114	195910291986032011	MASNAWIYAH
10872	115	195912061982031006	SUEDI, A.Md.
10873	116	196001031986101001	SUJANA, S.Pd
10874	117	196001131987112001	dr. UDJIANI EDI PAWITRO, Sp.A
10875	118	196002111986111002	MAULANA
10876	119	196004061979121012	MADRUIH
10877	120	196005061989031008	TOHA
10878	121	196006141979031001	HAERUDIN, S.IP
10879	122	196009051987031004	REFDAS
10880	123	196010142006041007	UMANG SUNARYA
10881	124	196011111986031020	Drs. ADIYAT NURYASIN, M.Si.
10882	125	196011252006041002	MOHAMAD NURDIN, S.Pd
10883	126	196012221987012001	Hj. ENDEH FARIDA, SE, M.Si
10884	127	196103121983051007	ASNAPI, A. Ma. Pd.
10885	128	196106051983052006	MIMIN AMINAH
10886	129	196107121986032007	TINI ROSTINI
10887	5517	196111221992122001	MUSTARSIAH, S.Pd.SD.
10888	5518	196111231982041003	ADANG ROHENDI, S.Pd
10889	130	196109192007011004	SAID
10890	131	196111091989031010	ASEP LUNARDI LUKMAN, SH
10891	132	196112251986031010	Drs. ABDULLATIF SOLIKHUN
10892	133	196203182010012001	SRI MULYANI, A.Ma.Pd
10893	134	196205021986032015	SRI SULISTRIANI, SE, MM
10894	135	196206011987032003	Hj. CUPI MUTIANI, SH MM
10895	136	196206201987031006	Drs. TISNA HAMBALI RUDANI, M.Si
10896	137	196207151997031001	Drs. MOH AKASYAH
10897	15108	199410282025211080	SYARIPPUDIN
10898	139	196208121986081001	Dr. H. HERY HERYANTO, M.Si
10899	140	196209081986032004	WATI SUTINI, SE.,MM
10900	141	196209102008011002	YANTO SUHARTO
10901	142	196209221998031001	BUDIMAN, SE
10902	143	196212012007011006	SUPRIATNA
10903	144	196212081992031004	AHMAD DJUMHANA
10904	145	196301081983052009	SATINAH
10905	146	196301171986031008	RADEN LUKMANUL HAKIM, SE
10906	147	196301181983081001	AKHMAD
10907	5519	196111231982042010	JAMIYAH, S.PD.SD
10908	5520	196111241982041004	DENI RIADI, S.Pd.I
10909	148	196305261986031005	Drs. AMAT, M.Si
10910	149	196306092007011007	ROHANA
10911	150	196308061996031001	M RUKMAN, SE, MM
10912	151	196308132002121004	SUTARNO, SH
10913	152	196401181986031008	ISKANDAR, S.Sos, M.Si
10914	4321	196505132009061001	YAYAT RUHIYAT
10915	153	196403052002121003	E KHAERUDDIN
10916	154	196403172007011008	SUTRISNO
10917	155	196404131993111001	MANSUR, SE
10918	156	196405122007011007	NURYADIN, S.IP
10919	157	196406011991081001	H. YANI SUTISNA, SH, M.Si
10920	158	196406102010011002	ASMAD
10921	159	196407272007012004	NIDA BINA RULI
10922	160	196412042005011002	RAMDAN
10923	161	196412142007011005	SUDIN, SH
10924	162	196503261987032006	HENDARSIH, SPd
10925	5521	196111251982042009	EPI SUHERNI
10926	5522	196111291982041003	RUSLAN
10927	5523	196112011983052002	EDAH BAEDAH
10928	163	196504101998031006	Drs. SUKISMAN
10929	164	196505042005011006	DJAMALUDIN
10930	165	196508172005011003	AGUS DERMAWAN
10931	166	196509191992032008	ANAH SUHAENAH, S.Pd.SD
10932	167	196512062008012009	WAHYUNINGSIH
10933	1082	196307121986032013	RATININGSIH
77	168	196603201986101001	AKAM, S. Pd
10934	169	196604122007011020	AIDILAH
10935	170	196606042007011015	SAHRI
10936	171	196607222005012002	LIA YULIATI, SH
10937	172	196612112005011001	BAEDOWI BANI ANDONI
10938	5524	196112051982042012	EDAH SITI JUBAEDAH, S.Pd
10939	5525	196112061982041003	DEDI SUKANDAR
10940	5526	196112061984102003	ETY DWIWATI, S.Pd.SD
10941	5527	196112071982041002	RAIP SANTOSO, S.Pd
10942	5528	196112081982041007	MADSUDIN
108	173	196701211987092001	Dra. Hj. NURUL HAYATI, M.Si
10943	174	196702152002122003	EUIS SUKMAWATI NINGSIH, S.Sos
10944	175	196703222008011004	Drs. HARSANA
10945	177	196712091993031006	JAENUDIN, SE
109	179	196802062006041007	TEGUH SYAHRONI, SE, M.Si
110	180	196804152007011020	ACHMAD DASUKI, S.IP
111	181	196804222002121003	SURACHMAN, S.Kom, MM
112	184	196807191997031004	RUSLAN FARID, SP, MM
10946	5529	196112101981092003	NENENG SUNENGSIH
10947	5530	196112101982042016	ROHMAH, S.Pd.I
10948	15109	199411132025211068	RIFKY WIDAYAT
184	188	196901012007012036	MISDAYANTI, S.Pd.SD
10949	189	196901061991031003	RAPEI, S.Pd.SD
10950	191	196902092003121004	DR.M.LUKMAN SUYUTI WAHID
10951	5531	196112111982041005	SAPRUDIN, S.Pd
10952	5532	196112111983021003	WAWA
10953	5533	196112121982041007	KHOIRUDDIN
10954	5534	196112131984101004	SYAFRUDIN
10955	192	196903022007011016	DODO RISNANDAR
10956	193	196903312007012014	PRIYANI RATNA. N
113	194	196904232005011007	ALIMARISAN, S.Pd
10957	195	196906292014072001	ETI ROHAYATI, S.Pd
114	196	196908031993112001	SRI REJEKI, SP
10958	5535	196112141984101002	MAMAN SOMANTRI, A.Ma.Pd
10959	5536	196112181998021001	Drs. SUMAR
10960	5537	196112191983082002	Hj. NURFIAH, S.Pd.I
187	198	197003032008011010	AGAN, S.IP
115	199	197007172006041008	MUHAMAD SURO, SE, M.Si
171	315	198912022010101001	M. GILANG PRATAMA PUTRA, S.STP
116	201	197008112007011013	ABUANI, S.Ag
189	202	197010282002121007	SADINO, S.IP
117	203	197011121992031007	HARTONO, SKM
10961	204	197101042009061002	MADRONI
10962	205	197101061998031005	HASANUDIN
10963	206	197101181998022003	SRI HARTATI, S PD
9836	579	197406112014071001	AHYAR, S.Kom
191	208	197104301999012001	LILIS SURYANI, SH
192	210	197107042012121001	SUPRIYANI, S.Ag
92	211	197109142006041011	YAYAT SUPRIYATNA, S.Pd.SD
118	212	197110112008011003	AHMAD UWES AL QURNI, S.AG.,M.Si
8631	213	197111112007011009	DADAN RISNANDAR, SE
10964	15110	199501012025211175	MADROBI
10965	216	197201022008012008	AMIK SUTRISMIYATI, S.Pd
195	217	197202192006041003	EKO SUYANTO, SE
10966	218	197203222002121007	Ir. BENY
134	219	197210122005011002	RUDY PERMANA, SH
10967	321	196109191982032005	MURYATI
119	220	197306252001122002	SRI PUJI JATNIAH, SE
196	221	197308272009011003	HAERUN, S.IP
8642	580	197408101995021001	MUDJI WIDODO, S.ST, Ak
10968	5538	196112201984032005	SITI ISTIANAH
10969	5539	196112211982042007	IIN JARLINA
10970	5540	196112241983051003	ALI MANGKUJAYA
10971	5541	196112281982122001	SITI NURLAELAH
120	225	197408052005011009	FAISAL RIZKI, SE
121	227	197410201993111001	R DICKY BURHANUDDIN, AP, M.Si
10972	228	197411281993022001	SITI NOVIATI CHASANAH, A.M.Keb
10973	789	196401082008011003	ABDUL SAEPUROHMAN, SE
10974	229	197502022009011001	ABDURACHMAN AJI, A.Md
135	230	197503142009021002	MUHAMMAD FAJURI, ST, MM
201	231	197505272008011005	ROJUDIN, S.H
101	232	197507062005011011	DASUKI, S.P.d
202	233	197507072007011015	ZAENUDIN, S.IP
203	234	197507172008011005	IMAM, SE
10975	5542	196112301983052004	DEDEH KURNIASIH
122	235	197508132008011006	ABDULLAH RIJAL, SH, M.Si
204	236	197509102014071002	ALWAN SIROD, SH
123	237	197602252006042003	TRI HANIK HAPSARI, SKM
205	238	197606042010011013	MATLUBI, A.md
126	252	197710042009011003	TRIYANA, S.Sos
207	240	197610132011011001	IBRAHIM UJI, S.Pd
10976	241	197611252008011004	MARSON NOPENDI YONO, S.Pd.I
209	243	197704042009011008	ILMAN HAERI, S.Sos
124	244	197704082008011007	MULYONO, SE
210	245	197705042014071002	RAFI, S.Pd.I
211	246	197705162010012004	NADIROH, S.Kom, MAP
10977	247	197706092010012006	SUSILAWANI
212	248	197708082006042008	KUSUMASTUTI, A.Md
213	249	197708202010011006	ACHMAD JUAENI, S.IP
125	250	197709021996022001	DIYAN MAYANG SARI, S.STP. M.Si
10978	251	197709252014112002	dr. ASTARINA HAPIP
215	254	197712182009012002	ANI SUPRIYATI SUKANDI, SE
127	255	197712262003121004	DEKI KUSUMAYADI, S.IP
136	256	197806032010011007	SRI WIDODO, M.Pd.I
10979	257	197806052008011009	MASKUR, A.Ma
137	258	197807182010011011	SUHAEDI, A.Md
10980	15111	199502032025211070	HENDRIK
138	260	197808272009012004	GAYIROH, S.Sos
11273	765	196103151983031017	SAHAM
128	261	197808302006041007	BINSAR LEONARDUS SIMAMORA, S.Kom
139	262	197809092002122001	SELFY ANDREANY, SAB, MAB
140	263	197811302008012003	INA NURJANAH, SE
10981	801	196505152007011024	SUMANTA
10982	15112	199502122025211090	MUHAMMAD CHAERUL ASWARULLAH
142	265	197904062010011011	JAMALLUDIN, S.Sos
10983	266	197904152014062001	RENI FRIZIA
143	267	197907212008011004	SELAMET RIYADI, S.IP
10984	268	197907292008012006	dr. SARI INDAH JAYA
10985	269	197907302011011002	R. SANDI HENDARWIN, ST
144	270	197908102008011011	AGUS SETIAWAN, S.IP
129	271	198004241999121001	HADINATA, S.Sos
8	273	198007232008012006	NURHAYATI, S.Pd.I
146	274	198008122008011007	SUPRIYATNA, S.Sos
130	275	198009112008011003	RAHARJO, S.IP
10986	327	196511052005012005	RITA YANINGSIH, SE
147	277	198010152010012007	INDAH RAHMAWATI, S.IP
10987	279	198105162002121006	DANY MADRANI HAP, SH.,M.Si
103	280	198105172008011004	M. FARID MA`RUP, S.Sos
131	282	198106302017042001	NANA PURWASIH, A.Md.Keb
10988	5543	196112312000121016	Drs. KARYANA
10989	5544	196201011986101004	SARIKAM
151	284	198108092009022002	LINDA PURNAMAWATI, SH, MAP
152	285	198108172010011020	AGUS SETIAWAN, SE
153	286	198110152006042031	SARNAMAH, S.Pd
154	287	198111292010012010	SELLY SAGITA, SE
104	288	198112182010012019	DESYANTI, SH, MH
155	289	198204132010012012	SHOFIYA ULFAH, A.Md
9352	290	198205132006042001	RINI FAZRIAH, SH
10990	5545	196201021984101007	SAYUTI KASIMAN
10991	5546	196201031983051004	APENDI
10992	5547	196201031984101009	MASDUKI RACHMAT
10993	5548	196201031986032003	HERNAWATI, S.Pd
156	291	198205232008011006	TB EKA SURYA LAKSANA, S.IP
157	292	198207182011012001	WIDHA YURIDHA ARYANI, S.Sos
105	293	198208022001122001	INTAN RAHAYU KUSUMAWARDANI, S.STP
10994	5549	196201041983051008	MADA
10995	5550	196201041984101007	MULYADI
10996	5551	196201051982042004	ENCIH MINTARSIH, S.Pd
160	296	198210042010012009	JULEHA, SE
10997	297	198210252009022005	YUESI ARIZONA, AM.AK
132	298	198211122009011010	ERVAN HARIZA YAHSAUNA, S.Sos
10998	5552	196201051982042005	NENEH MUTO`AH, S.Pd
10999	5553	196201061984101007	RUSWANA, SPd. M.Si
11000	5554	196201101982041007	ENDANG HERYANA, S.Pd
11001	5555	196201111982042005	JOJOH SARTIJAH
106	300	198302082002121002	HENDARTO, S.STP, M.Si
162	301	198306012011012003	ENI BUDIARTI, SE.
11002	302	198307062009022004	FITRIA YULYATI, A.Md.Kep
16	303	198308052011012006	CESHARIA HARDINI, S.Farm.Apt
11003	5556	196201111983052006	AAT KUSMAYATI, S.Pd
11004	5557	196201131982041004	SUKINA, S.Pd.
11005	15113	199504012025211081	APRIZAL RUSDIKA
133	305	198310062017042004	SITI MUDALIYAH, A.Md.Keb
165	307	198406142017042011	MURYANAH, A.Md.Keb
166	308	198406242010012006	REFA YUNI FITRIA, SE
167	309	198412252009041001	MAULANA ILYAS, S.Sos
9008	812	196606301987031003	Drs. H. SLAMET BUDHI MULYANTO, M.Si
107	310	198504102003121002	RIZKIA NURUL FAJAR, S.STP
168	311	198508102011011006	AGUS RIZKI, SE
169	312	198509162017042001	RANI, A.Md.Keb
11006	313	198512272010011012	EGIES FIRMAN JUDHISTIRA, A.Ma.Pd
170	314	198612192010012006	GITA JUMISTIANI, S.S.T, M.Si
11007	818	196612301989031007	ABDUL RAHMAN, SE
11008	5558	196201131984101004	DADANG SUMARSANA
11009	15114	199504262025211066	ZUHRI ADI PAMUNGKAS
172	316	198912242012061001	NINO SUPRAYITNO, S.STP, M.Si
173	317	199005292010101002	RAKA ADIPUTRA, S.STP
174	318	199108112014061001	MOCHAMAD FARLY GUSRIADI, S.STP, M.Si
175	319	199110182012061001	ADI NUGRAHA, S.STP
176	320	199209092015071001	ACHMAD MAULANA SEPTIADIN, S.STP
11010	5559	196201141984031003	NURSILA
11011	5560	196201151996012001	SRI HURMIATI, A.Ma.Pd
4388	9969	197707052014062005	ENIH SURYANI, S.Pd
11012	322	196201111983031002	Drs. HASYIM, M.Si
11013	323	196311052007011007	HUSNI
11014	324	196403222002121001	MUHAMMAD THAUFIK
11015	325	196406021986021004	NURIL ANWAR
11016	326	196502202005011008	YOPHI SULHI FAZALY, SE
11017	5561	196201181984102002	SUWARSIH, S.Pd.SD
11018	5562	196201211982042013	TUTI SUMARNI, S.PD
11019	328	196511232008011002	ANDRIANA
11020	329	196512272002121002	DARIUS IMAM
11021	330	196602182007011008	TB AHMAD YANI
11022	331	196709032007011010	KOMON
249	332	196710052007012013	NENENG DJUARIAH, S.IP
11023	15115	199506082025211074	ALDI SETIAWAN
239	333	196711271999011001	DEDY MUCHDI, SH
240	335	196803181994031006	Drs. H. ASHROF FARHAN FIRZADA, SE, M.Si
241	337	196808082002121005	R AGUS GUNAWAN, S.Sos, MM
11024	5563	196201281983052003	AISYAH, S.Pd.I
11025	5564	196202031984101009	APIPUDIN
11026	5565	196202041984101009	MUHIDIN
11027	15116	199610092025211076	SULAIMAN HILMI
242	340	197005051997031003	ASEP SUHERMAN, SH, MBA, MM
243	341	197005121997032003	NENENG ALMIRAH, S.E
260	352	197502102002121004	FAHRUROZI, SH, M.Si
11028	15117	199507282025211085	KHAIRUL SALEH
11029	342	197008102012121001	SALEH
244	346	197204052009011003	JAJAT, S.Sos
11030	353	197509072012121001	RUSLAN LESMANA
257	347	197303102007011013	SARJAN, SE
245	348	197303132000122001	IIS KURNIATI, SE
259	350	197408282009011005	WAWAN SETIAWAN, SE.
11489	1028	196201201983092004	KUSMARLINAH
246	351	197409172005011003	DEDE SUPARDI, SE
10593	4462	198012312011011006	SUWARSONO, SE
247	354	197606252002122007	NENENG JULAEHA, SE.,MM
261	355	197607282012121001	SYUKRON JAJULI, SH
262	356	197703052014071003	BAI SUBIAT, S.Ag.
263	357	197712232009011001	ACHMAD YUDI, SH
264	358	197803082010012012	RINI SUNARTI, SE
11031	5566	196202041984122006	SITI CHOTIJAH
11032	5567	196202041987031012	WAHYUDIN
11033	15118	199508282025211095	ACHMAD FAUZI
265	359	197804052012121001	SULASNO, S.Sos
266	360	197808022009011004	SUDARJO, S.IP
267	361	197903032009011005	ZAENAL ABIDIN, SE
248	362	197907122007011013	SUBARNA, SH, M.Si
11034	5568	196202051982042010	EMA SUHAEMA
11035	5569	196202051982042011	YUYUN YUNINGSIH, A.Ma.Pd
11036	15119	199509232025211068	GILANG PRADIKA
269	364	197912292009011004	SUDRAJAT, SH, M.Si
271	366	198104292005011007	KANKAN SURYADI, SE
11037	368	198302172010012010	EVA SITI LATIFAH, SH
11038	5570	196202051983052008	Hj. YETI SUNENGSIH, S.Pd
11039	5571	196202052007011007	BASUKI, S.Pd
11040	5572	196202061984101010	DULMALIK
273	369	198302182011012003	FEBBRY SILVYA, S. Sos. M.A
11041	371	198502052014072003	FITRIANA PRAMITASARI
11042	372	196011232006041013	AHMAD SUPENDI
11043	373	196101071992031004	SAILAN, S.Pd. MM
11044	5573	196202062000121001	SARIF HIDAYAT
11045	5574	196202071982041007	SAYUTI, S.Pd
11046	5575	196202081984121003	KULYUBI, A.Ma
11047	5576	196202081986022004	SITI PURHATI, S.PD
11048	374	196107042007011003	MUNADJAT SOFYAN
11049	375	196207071986031023	Drs. OSMAN JAYANI, M.Si
11050	376	196212132008011001	EFFENDY SURATMAN
11051	377	196302102007011011	MADIL ALPIAN
11052	378	196305041998031002	ENCEP ROSYADI, S.E
11053	379	196308031986031012	ARIS JUARSA, BA
11054	380	196309032008011001	WALID
11055	381	196309131984101006	KOSRUDIN
11056	382	196312251985031008	NAJAMUDIN, SE
11057	383	196405242008011001	SAIFULHADI
11058	384	196410031989031011	HAMDAN, A.Md
11059	385	196411011990031004	IWA HARIWINATA
11060	5577	196202091982042007	ENDANG SUSETIYOWATI, S.Pd.SD
11061	5578	196202091983051006	DULMAJID
11062	5579	196202091983052012	RUKIYAH
11063	5580	196202091983052014	Hj. MAEMUNAH, S.Pd
11064	386	196501032005011002	MATUR, S.IP
11065	387	196503022008011002	YONO TRISNO
11066	388	196603112008011004	RD. DEDI RAHMADI
10087	389	196604091986031005	Drs. H. AGUS SURYANA, M.Si
11067	390	196607092002121003	SAMAN, SE
11068	391	196610201992021001	Drs. MASHUDI, M.Si
11069	392	196611262007011012	HEDI SOFYAN
11070	393	196702072008011006	JUHRO
11071	394	196703052007011020	SAMSUL BAHRI
11072	5581	196202091984101005	MUHAMAD NUR
11073	398	196710101999011002	AHWAN NURYADIN, S.PD
10088	399	196711162008011006	MOCHAMAD PRIDHARMA PATIAWAN, ST
10089	400	196801281997031006	Ir. BARUNO RACHMADI, MT
11074	509	196412072003121002	KAMAL PRIATNA
10099	406	196905152008011015	ONI SAHRONI, S.IP
10100	407	196908032007011011	BASRI, S.IP
10101	408	196908172005011012	KUSNADI, S.AP
11075	510	196503142005011004	ABDUL HAKIM, S.IP
11076	410	196911122008011010	HAERUDIN
11077	411	197004112008011006	ARIS PURWADI
10107	416	197110062007011009	SUGITA, S.IP
10109	418	197201142008011005	ANDI KARYANI, S.IP
10125	434	197410062007012010	NAIMAH, SE
10112	421	197301132007011007	MOH SHALI DARMA, SE
11078	486	196205022007011010	JAJA SUBARJA
10115	424	197304182009011003	AHMAD FUDOLY, S.SOS
10118	427	197307282010011007	ACHMAD MAHFUD, SH
10119	428	197312122008011012	NURSIN, S.IP
11079	5582	196202101982042014	SITI AISYAH
11080	5583	196202101983052017	AMYATI
11081	15120	199512252025211092	NASRUDIN
10121	430	197404122008011006	HUSNI, S.IP
10122	431	197404182008011004	SURYADI, S.IP
10123	432	197405132008011006	SUTARJO, S.IP
11082	5584	196202101983052018	SATINAH, S.Pd
11083	5585	196202111984101006	JAYANA
11084	5586	196202121982061003	TAHIDIN
11085	5587	196202141981031002	M.A ABDUL HADI, S.Pd
11086	5588	196202141983042003	HADIYAH
11087	5589	196202141983051009	NAPIS
11088	5590	196202141983051010	PARJANA
11089	5591	196202151982061002	SOPYANI
11090	5592	196202181982042011	SITI JURIAH
10175	440	197508302007011004	AGUS MARGONO, S.AP
11091	5593	196202181988031005	H. JAWANG
11092	5594	196202181989031007	UKAY IRIYANA
10134	444	197601222008011003	DEDI SETIADI, S.IP
11093	445	197607142008011007	BAYI HARNO
11094	1121	196404141991032008	HASANAH
10090	448	197703112005012009	DIAH YULITA SARI, ST.,MT
10138	450	197706152008011005	SUPENDI, SH
10140	452	197706302007011007	JOJO SUDARJO, S.IP
11095	518	196512071996011001	ANDANG HERI BUANA, SE
10143	455	197711202010032001	FARIDA DIANA, SE
10144	456	197712202007011008	HARIYANTO, S.IP
11096	5595	196202191984101006	MARNA, S.Pd
11097	15121	199601222025211063	MOHAMMAD ZAKARIA RAMADHAN
10146	458	197802062008011001	HOTIB, SH
10147	459	197803252011012002	MARYATI, S.Kom
10148	460	197804231999012001	UMI SURYANAH, SE
10149	461	197805051999032002	SITI NURAINI, SE
11098	5596	196202231983052006	CUCU SUTRIYANINGSIH
11099	5597	196202251981031003	SUHERMAN, S.Pd
11100	15122	199602212025212053	NURFITRIYANI
10151	463	197807072008011012	AZHARI ALMAHI, S.IP
10154	466	197902242008011004	ANRI SURYANA, S.IP
10155	467	197906212008011005	MUHAMMAD DADIH, SH
11101	5598	196202271983051005	SARTAMA, S.Pd
11102	5599	196202271992021001	M NASHIR
11103	5779	196207231986021004	MAKHMUD
11104	5780	196207241982061001	MISTA
11105	5781	196207241983081004	SARNIPAN
10157	469	198008152008011011	SAMHANI, S.IP
8609	524	196612301986091002	Drs. SOMA ATMAJA, M.Si
11106	15123	199604032025211076	BAGUS ERIONO
11107	480	196102112006041002	MOHAMAD SUDARMONO
11108	481	196106142007011001	ENEN
11109	507	196406182002121002	HARYUDI SUMARDIANA
11110	482	196107052006041006	MAMAN EFFENDI
11111	483	196108201981032002	R SUSI GURNIASIH
11112	484	196111101989031019	LILI SURYAPERMANA
11113	485	196202192001121001	MOH. IKBAL
11114	5628	196203291982042005	JUDIYAH, S.Pd.SD
11115	5629	196203311982042010	YATI SUMIATI
11116	5630	196204011988031010	SANUN
11117	5631	196204021983051008	HABIBULAH
11118	5826	196209051991122001	SUJIYEM
11119	487	196205101992021002	KASTORI
11120	488	196205221998031001	AAN BUDHIANA
11121	489	196210092007011003	TB. M. NAZAMUDIN
11122	490	196211291990031006	AJAT DRAJAT, S.Sos
11123	508	196409052007011007	ADE SUHANDI
11124	491	196302142007011005	BAHTIAR
11125	492	196303031990031016	HERI IRIANA FAHRIZAL
11126	493	196303142002121003	DIRMA LESMANA, SE
11127	494	196303191989031015	SUKARNO, S.Sos. M.Si
11128	495	196304031989031010	SUGIMAN
11129	5632	196204021983052015	KUNAH, S.Pd.SD
11130	15124	199604172025212084	EVI ANDRIANI
11131	496	196304071986031015	AHMAD FAUZI
11132	497	196305081986032012	AMI FARDIAH, S.Sos, M.Si
11133	498	196305172007011007	UJU KURNIADI
11134	499	196310032002121002	MOHAMMAD ZARKONI NASUTION
11135	500	196311292007011005	KHAIRIL ANWAR
11136	501	196401142007011006	HARIS R FRIYATNA
11137	502	196402012007011012	ENDAY
11138	503	196402092007011007	JAYADI
11139	504	196402211993011001	MAMAN HILMAN
11140	505	196406092010011005	ENDANG KUSWANDI
11141	506	196406151986032017	NURAENI
11142	5633	196204021984101014	Drs. RUSDIA
11143	15125	199606102025212089	FATIMAH SYIFA NABILA
11144	511	196503262005011002	MUHAMAD CHOLID HUDRI
11145	512	196504102002122002	SETIAWATI, SE
11146	513	196504142008012003	TINI TILAWATI
11147	514	196507212007011010	ADE SUPRIATNA
11148	515	196508171998032003	Hj. DWI DASAWARSIH, S.IP, MM
11149	516	196509242002121001	ACH TAFIF SARIPUDIN, SE
11150	517	196510102005011009	UGAN WIJASMI
11151	519	196512142005011003	MUHAMAD APERANSYAH FITRI
11152	520	196602072007011015	IKIN ASIKIN
11153	521	196606122002121003	ADE ZAINAL, SE
11154	522	196608152005011006	AGUS MULYADI
11155	523	196610142007011012	DEDI KUSBANDI
11156	5634	196204021984102005	SITI MAELIAH, S.Pd
11157	5635	196204021984121004	SOFWAN, S.Pd
11158	525	196701032007011010	MUSTOPAL MUKHTAR
11159	526	196701252002121001	ILHAM BUDIANSYAH, SE.,MM
11160	527	196703072010011003	ABDUL HARIS
9801	528	196706142010011003	AHMAD FURQON, S.IP
9815	551	197105272005011004	RACHMAT MULYAWAN, S.IP
11161	15126	199610232025212075	SABILA NURSALMA AWALIA
9803	530	196711182007011007	EDDY ROCHYANI, SE
11162	533	196806171998031006	TAJUDIN AHMAD SOLIHIN, S.Sos
9782	538	196812232002122001	LILIS MULYANI, S.Sos
9783	539	196905092002121003	H. MOHAMAD SUPRIYATNA, S.Sos, MM
11163	5636	196204031984101008	MAR`AT, S.Pd
11164	5637	196204031984101009	JAZUDIN, S.PD
11165	5638	196204032007012002	MURJINAH, S.PDI
11166	15127	199606242025211068	ANDI
9784	540	196907082003121003	ACHMAD DADANG SUHENDAR, SE, M.Si
9785	541	196909152007011020	ODING SUBANDI, S.Sos
9786	542	197001191999011001	SLAMET SETYAWAN, SE. M.Si
9810	543	197002102007011009	PENDI WAHYUDI, SE
9811	544	197004092005011014	ADI SETIADI, S.IP
9787	546	197008282002122004	OON RONASARI, S.Sos, M.Si
9788	547	197009062010011004	RAMDANI, S.Sos, M.Si
11167	549	197010212006042006	RINI RISSJAMSINAR
11168	15128	199608312025211075	ANTO SISWANTO
9816	552	197106112002121001	ATEN IMRON HOLID, SH
9789	554	197109252008011009	IMAM SUDRAJAT, SE
9790	555	197110092003121003	TOMI AB, SH., M.Si
9818	556	197111062002121001	ELA SUHENDAR, SH
11169	5639	196204041982042008	AEN SUHAENAH
9791	558	197112182008011002	YUDHA ABIDIN, S.Sos
9823	562	197206282010012003	NENENG NANI SUKAESIH, S.E.
9792	563	197212192009011001	ASEP SAEPUDIN, SH
2943	10387	197911302010011009	PALGUNADI, S.Pd
9826	566	197303292002121006	ELVINE PALESTINE, SE
11170	567	197304142007011015	AYI HASAN ALAWI, SE
9828	569	197307032010011006	IWAN KURNIAWAN SINGAWIJAYA, S.Sos
11171	5640	196204041983052017	AI HARIROH, S.Pd
11172	5641	196204051983051012	FAHRUDIN
11173	5642	196204051984101007	NURYADI, S.Pd
11174	5643	196204061984101012	MUHRIJI
11175	5644	196204061984101013	SLAMET, SPd
9829	570	197307052002122003	R DIDAH HAMIDAH, SE
11176	572	197312061998031005	MADANI, S.IP
9831	573	197404122006042026	ITA NURDIANINGSIH, SE
9837	581	197505202003121008	JENIH, S.IP
11177	5645	196204071982042006	RATNAWATI, S.Pd
9793	578	197405262009011002	LUTFI BADRANI, SE
11178	5646	196204071984121004	MUHAMMAD, A.Ma.Pd
11179	5647	196204071985122001	IDA RUFAEDAH
9794	583	197510032002121009	MOHAMAD FAIZAL RIDWAN, SE.Ak. MM
9839	584	197601232008012003	WAHYUNI, SE
9841	586	197603132005011011	WIGANDA SAPUTRA, SE
11180	978	195910171981052001	N JUBAEDAH, S.Kep
9842	587	197608032009031003	LEO TUMPAL BINSAR PARDOMUAN, SE
9843	588	197701132008011005	DIKI MUNAJAT, S.IP
9844	589	197702082011011001	BUDI SUSANTO, A.Md
9795	590	197704032005012012	FARHANAH, S.Kom, M.Si
9845	591	197704162009012003	DEWI KANIA DWIPAYANI, SE
11181	979	195910271989022001	drg. AFIFAH
11182	5648	196204081982042006	NANI SUMARNI, S.Pd.SD
11183	5649	196204081982042007	EEN ROHAENI, S.Pd SD
9846	592	197706142010011007	FARID IMAN SANTOSO, SE
9796	593	197706172010011007	ASTA RANGGA JIWO, SH., LL.M
9847	594	197707042010012002	MIMIN MINTARSIH, SE
9797	595	197709072001121004	AUDY IKHSAN ARIEF, S.Sos
11184	5650	196204101982121001	ANDI
11185	5651	196204101986101004	MUKRI, S.Pd.I
11186	5652	196204111983051014	AMSAR
11187	5653	196204111984031006	ESO KARSONO,  S.Pd.
11188	5654	196204111984102005	SALBIAH
9848	596	197712272008012009	ASNA DEWI, SE
9849	597	197801072001122002	FARIDA, SE
9851	599	197803302002122003	DEWI KOMARO, S.IP
9852	600	197806022010011006	ARIEF CHAER MUZAKIR, ST
9853	601	197807112008011001	AHMAD ALIYUDIN, SE
9855	603	197810032002122006	HANIFAH, S.E
9798	604	197810262006041009	DHOLLY OKTAFI ADHI, SE, M.Si
9856	605	197902242010012001	DIAN AVIANI, SE
11189	606	197903272005011010	WAHYU HIDAYAT, S.Hut
9857	607	197905212002121004	UCU DARSONO, S.IP
9858	608	197907032009021001	DICKY ALI PERMANA, SE
9859	609	197910312010011008	ADAM MAULANA, S.Sos
9860	610	198001012010011025	TETEP MISBAHUDIN, S.T.
9799	611	198009171999122001	YANNI, S.STP
11190	613	198011242010011003	RUSTANDI
8644	614	198011302010011008	NURMAN RUSMANA, S.IP, MM
11191	5682	196205011984101011	AEP KARLAN, S.Pd
11192	5683	196205021983081004	BAIJURI
11193	5684	196205032014061001	NURDIN
11194	15129	199608292025211063	SYARIF HIDAYAT
9863	616	198101022009011005	YAN HARYANTO, SH
9865	618	198205032014061002	ADE HERMANSYAH, A.Md
8645	619	198209112009021003	AKBAR YOGASWARA, SH,MH
9708	701	198501062010012007	ANDINI TRIRAHAYU, SE
9867	621	198304172010012010	NENENG NURUL JANAH, SE
9868	622	198308012008011005	UDI SANTOSA, S.Kom
9869	623	198311032011011002	M. ARIE PRADANA, SE, MSi
9800	624	198405032002121001	DWI CHANDRA BUDIMAN, S.STP, M.Si
11195	643	196606151993031013	MINTRI
8705	625	198409052010012009	MUSYAROFAH, S.E
9870	626	198503192010011006	INDRA SETIAWAN, SE.
9871	627	198506052011011004	DHONA PRASETYADI, SE, M.Si
9872	628	198506192010012008	ALLIN ESA YUNIA FITRI, S.Kom
9873	629	198507072010011013	AKBAR JULIZAR, S.SOS,M.Si
9697	690	198101272011011003	WASKITO, SE.
2454	10867	198411052010012008	NUR HIKMAH, S.Pd
9875	631	198801122011011002	VERDI ANDRIANTO, A.Md
9876	632	198808042007012002	DINAH PERMATASARI, S.IP
9877	633	199002062014062001	FEBRIAN PRADITA, S.STP
11196	634	195909011986031013	Drs. HENDRA IRSANSYAH
11197	635	196111171998031001	M YUSUF HADINATA, SH
11198	636	196303161986031031	H. ALWANI, S.Sos, MM
11199	637	196312052007011009	SUTIKNO
11200	638	196412182005011001	R.AGUS SOFYAN.G
11201	5685	196205041984101007	WALUYO
11202	5686	196205041984121006	ABDUL KOHAR
11203	5827	196209061982062001	Hj. ZAHARA YENITA, S.Pd
11204	5828	196209061983082003	ROHMAH
11205	639	196501012002121005	SUTONO, SH
11206	640	196507271989032008	NURCHASANAH, SE
11207	641	196507312002122001	LELY JULIA
11208	642	196509101992031015	IPAN, SE.Ak, MT
11209	710	196303051986031017	H. ADE UJANG, S Sos
11210	644	196610132007011009	HAIRUL IBAD
11211	645	196612222008012006	Dra. HETY NURANI WATI
9667	646	196708102003121003	ABDULLAH, SH
9653	647	196711221988031002	MUHAMMAD HIDAYAT, SE
9654	648	196712042008011002	TATANG SAFE`I, SE
11212	15130	199702122025211058	SYAWALUDIN SOLEH
9670	651	196809282007011009	ABDUL ROJAK, S.IP
9593	738	197607302009011005	FAHRUROJI, S.IP
9655	655	197005181995031002	EDDY SUPRIYATNA, S.Kom,M.Si
11213	5709	196205191984032003	SURYATI, S,Pd
11214	5710	196205192008012001	SUTARINI, S.Pd.SD
11215	5711	196205201988031011	SAIFUL ANWAR
11216	5712	196205211986061001	MADSOLEH, SPD
11217	15131	199703142025211057	ACHMAD FAZA ABDAN SYAKUR
9675	657	197009011993032005	SHOLEHA, S.Sos
9676	658	197010092007012008	MARYATUN, S.IP
9677	659	197207032008011008	NURDIN, SE
9678	660	197208262007011007	CECEP DEDY, S.IP
9679	661	197304042008012003	DAIS NURAPRILIA, SE
11218	15132	199703202025212069	NOVIA ANONITA
9680	662	197306062005011011	SUHENDRA, S.IP
9656	663	197312242003121001	ATAULLAH, SE
9657	664	197405052005011010	AEP MULYADI, S SOS, M.Si
9681	665	197405122003121003	MUHAMAD TAMIM, S.IP
11219	1264	196608171989032012	DEWI WARNA
9658	666	197407021994021001	FAHMI FAISURI, SE
9682	667	197408012006041003	TOTO FURWANTO, S.IP
9683	668	197408062008011006	AGUS SOFIAN, S.IP
9684	669	197409272007012007	TINI MASLIANTINI, SE
11220	5713	196205211989022001	ERLYANA SURYAPRIHATINI
11221	15133	199703242025211059	MUHAMAD ABDUL AZIS
8650	672	197508102009011005	AMIR MAHMUD, SH, MM
9686	673	197510152009022003	ANYS RISWATY, S.IP
9660	676	197710102009022007	DEWI AMALIA, SE
11222	5714	196205241983052006	SUKNIATI, S.Pd
11223	5715	196205241983052007	SUKERSIH, S.Pd
9689	677	197710282011011003	ANDY LUTHFI WIBHAWA, SE., MM
9661	679	197804112006042005	EVA MARLINA, SE, M.Si
9691	680	197808142010011009	ABDUL MUTI, SE
9662	681	197810032006042005	YETTY SUGIARTI, SE
11224	5716	196205241983052008	KOMARIAH
11225	5717	196205251983052015	SITI JULAEHA, S.Pd
11226	5718	196205251984122004	MARYAMAH, S.Pd.I
11227	5719	196205271982041003	HAJAR MULYANA, A.Ma.Pd
9692	682	197811162010012003	NOVIRI HARLINI, S.AP
9693	683	197905282009012003	SUHERNI AR, SE
9695	685	197910152014072003	EUIS OKTAVIANI, SE, M.Si
9707	700	198408142010012001	HANI HANDASAH, SE
9663	686	197911102008011012	SONI, S.Pd
9664	687	197912081998102002	NANIK HADININGSIH, S. STP
9665	688	198003272006042007	IKA RETNO WARDATI, S.Si
11228	5720	196205301984101001	EMAD, S.Pd
11229	5721	196205301984121002	ASMUNI
11230	5722	196206011982042008	ETI ROHAETI
11231	5723	196206021982042007	NUNUNG KUSNAENI
11232	5724	196206021983051013	DODI HERDIANA
9698	691	198104042009012006	RINI SUNARYA, SE
11233	5725	196206031982042006	SOPIAH
9704	697	198309112008011002	SOLIHIN, S.IP
11234	5726	196206031983052010	SUMIYATI, S.Pd
11235	5727	196206051982041007	SAYIM SURYANA, S.Pd
11236	5728	196206051983052020	APUS PITASARI
11237	5729	196206051983082008	ENI YULIATI, S.Pd.I
11238	15134	199704212025211051	MUHAMMAD ANDRYANSYAH
9709	702	198502072010011009	FEBRI VERNANDO PARSAULIN, SE
9666	703	198502282009042003	FLORENTINA NANCY SUPRA DEWI, SE
9710	704	198511062010011006	HARRY PURNAMA, SE
9711	705	198607242010011004	ACEP MUNANDAR, SE
11239	777	196203281992021003	LUKMAN ARIANTO SUKARNO PUTRA, ST.,M.Si
9712	706	198610182011012004	MITA MULYA PERMATA, S.Kom
9713	707	199308132015071001	ABDI PRAJA ARI PUTERA, S.STP
11240	708	195901031986031012	Ir. H. DIDIN SAMSUDIN, M.Si
11241	709	196106021986031011	Drs. AJAT SUDRAJAT
11242	5730	196206071983051011	BAHTARI
11243	5731	196206081986031011	MOHAMAD SUPENDI
11244	5732	196206091982042012	TATI KARNATI, M.M
11245	5733	196206091984101009	NURJA
11246	5829	196209091983052009	TIEN SUMARTINI, S.Pd
11247	711	196305111986031017	H. PIPIN SAMSUL ARIFIN, ST, MT, M.Si
11248	712	196310041986112003	RADEN NURJANAH, S.Sos
11249	713	196310051991031013	HUSNI THAMRIN, SH
11250	714	196406211993031005	YUSNI FERRY HUTAGALUNG
11251	5774	196207151984101006	DEDE SOFYAN
11252	5830	196209112007012002	SUNAENAH, S.Pd
11253	5831	196209121983081002	JUHRI
11254	15135	199705152025211069	INDRA SAPUTRA
11255	715	196412301991091001	NASIRWAN
11256	716	196507141995031002	Ir. CUCU HERI RUKMANTARA, M.Si
11257	717	196605081994031007	Ir. CECEP SUHENDAR, MSi
11258	718	196703271994031004	BUKHARI, S.Pd, M.M.Pd
11259	15136	199705242025212063	MITHA DWIANA
9572	720	196712012007012017	Dra. UPIT KURNIASIH, S.Sos
9573	723	196809212002121003	JAYA HARTONO, ST
9586	724	196901241994032004	EFI INDARTI, SKM
11260	5832	196209131982122002	HARDIJAH
9574	725	197005101991021002	KIRWAN, SKM, M.Si
8651	726	197005122006041006	LANY MAULANA, SE, M.Si
9575	727	197103261999021001	UJANG SUDIARTONO, ST, MT
9576	728	197108122008011003	ARRY BANUARLY ALSYAH, ST
11261	5833	196209141984102003	SUHAETI
11262	5834	196209141986031010	AKDI, S.Pd.M.Pd
9588	730	197208042010012003	DWI PUTRI PUSPITASARI, S.P, M.Si
9577	731	197210081994031008	SAMSUL ROMLI, SE, MM
9578	732	197211222009011003	MOHAMMAD IQBAL, SH
11263	15137	199706292025211058	DIMAS ARIE PANGESTU
9590	734	197408202010011008	SAIPUL ANWAR, S.Pd.I
9579	735	197411131999012001	MARINE PRIMA NOVITA, S Si, MM
11264	771	196107281989031010	ARI SAFARI SANTANA
9597	742	197610032006042005	WIDYANINGSIH, SE, MM
9580	743	197612172002122005	YENI YULIAWATI, S.Sos, MM
9598	744	197707032009021003	MUHAMMAD ZAINUDDIN, S.T.
9599	745	197708202005012013	EMYLIA ASNAT RETANG, S.AP
9581	746	197809102006042009	TITIE RAHAYU, S.Pd
9600	747	197809252008011009	DENIH AHMAD SOBARI, S.IP
9601	748	197810162009021001	DADI SUTISNA, A.Md
11265	819	196701142008012001	TATI ROSITA, S.IP
9582	749	197905172005011012	ERWIN MAWANDY, ST.,M.Si
9603	751	198003062010011007	HEKSANDRI SATRIO, ST
9604	752	198006242010012008	YUYUN YUNIARTATI, ST,M.Si
11266	788	196312302002121002	KISWANDONO, SE
9606	754	198008182005011012	AGUS SALAM, S.I.P
9583	755	198103032011012003	LITA PUSPITA, S.Si, M.Pd
9607	756	198105042010011005	FAISAL KURTUBI, S.E.
9608	757	198105142011011006	HELI SUPARDI, ST
9609	758	198109112009011003	MOCH FADLI, SE
9611	760	198408092011011003	PERI RAMDANI, S.T.
9612	761	199305252015071001	EKA CHAEDAR KUSUMA WIJAYA, S.IP
11267	762	196009011982031011	ZAENIR
11268	763	196009031982031006	ARJA WINATA
11269	764	196102121997031002	MARWAN
11270	5835	196209141995122001	Ir. AMALIA PRIBADININGSIH
11271	5836	196209171983052006	NUNUNG HASANAH
11272	5837	196209201983051003	Drs. MOHAMAD SAID TAHIR, S.Pd
11274	766	196103301989031002	NGATIMAN, S.Sos
11275	767	196105051989121001	MAJAR
11276	768	196106051997031003	SUPARLAN
11277	769	196106181994031004	SYAHMADI
11278	770	196107061987081002	KASWANDA, A.Md
11279	772	196108242006041002	H. DAWAMI
11280	773	196201131998031002	OMANG
11281	774	196202071993031005	TATANG, S.IP
11282	775	196202152007011009	PADMA
11283	776	196202171990031007	IDRUS HIKAYAT
11284	15138	199708162025211052	HELMI FAIZAL
11285	778	196203301986031009	NANA SUJANA
11286	779	196204032008011003	SULAJI
11287	780	196204061990011003	ASEP ZARKASIH, SE
11288	781	196205011986031015	SATA
11289	782	196205141997031001	NONO BAMBANG SUTRISNO, SE
11290	5838	196209221983052006	IYOS SOPIYAH
11291	5839	196209251984102003	MARYANI
11292	5840	196209261982042004	TUTI RUSTIKA, S.Pd.SD
11293	5841	196209271983052007	ROBIANA LEGIAWATI
11294	14673	198502222017042001	RINA FERDIYANTI, A.Md.Keb.
11295	783	196206122007011007	R. ISKANDAR
11296	784	196209131990031003	ROMLI
11297	785	196302161994011001	JAHRUDIN
11298	786	196303141990031009	JOHANI
11299	787	196308252007011004	ALANUR
11300	5842	196209271986011003	FATAH NUR AMIN
11301	790	196405282007011003	M. TOHA
11302	791	196407172007011009	EDDY GUNARDY
11303	792	196408032002121001	MOH. YUNUS, S.IP
11304	793	196411151995031001	KMS HUSIN DARMAJAYA, MM
11305	794	196412132005011001	ACHMAD SHOLEH
11306	795	196412251991031006	HIDAYAT FIRDAUS
11307	5870	196211051985032005	SRININGSIH
11308	5871	196211071983052005	KUSUMAWATI
11309	14674	200303102026021001	ACHMAD KOMARUDIN, S.Tr.Tra
11310	796	196501252007011006	UDIN SAHRUDIN
11311	797	196503062007011010	NURSIH
11312	798	196503112005011003	OYOK KUSNADI
11313	799	196504032008011006	YANTO
11314	800	196504162007011009	SYAMSUDIN, S.IP
11315	5872	196211081984101007	ENTANG JAELANI, A.Ma.Pd
11316	5873	196211091983051002	SUHERMAN
3721	6854	196508102014062001	WENTI KUSTIATI, S.Pd.SD
11317	802	196507042005011006	MAHADI.IY, SE
11318	803	196507072008011003	RUSTA, SE
11319	804	196509012007011012	H. MULYADI
11320	805	196510102007011016	NANTO HERYANTO
11321	806	196512011992021002	Drs. H. SUJATMIKO, MM
11322	14675	200306192026022001	LUTHFIANA ADININGSIH, S.Tr.Tra
11323	807	196512052007011019	SUGIONO
11324	808	196602152007011009	MUSTOPA
11325	809	196605052007011020	AWING
11326	810	196606052007011019	NURYADI, ST
11327	811	196606052008011008	PARMAN, SE
11328	5894	196212021984101001	BAMBANG SASMITO YUDO, A.Ma.Pd
11329	5895	196212081984101007	MUHAMAD JUKI
11330	5896	196212101984101007	DADUN KAMALUDIN
11331	5897	196212101986031030	H. AGUS YULIADI, S.Pd
11332	813	196607042008011002	TARSANA, S.IP
11333	814	196607212007011009	JAKA SURAHMAN
11334	815	196609092005011007	DEDI SUKARDI, S SOS.,M.Si
11335	816	196609102005011005	SUWARNO, S.Kom, M.Si
11336	817	196611181997031005	SANAWI
11337	15139	199712112025212063	NURVIA DAMIATI FAUZIAH
11338	820	196703192008011002	H. SUKARI, SE
11339	821	196704212008011003	HELDI APRIYADI
9043	829	196803112007011011	ACHMAD SURYATMAN, S.IP
11340	14676	200212242026021001	WINDRA CIPTA SEMBADA, A.Md.Tra
9040	824	196709302007011010	SUDIYANTO, SE, M.Si
9009	826	196710081992031012	M PAJRI SIHABUDIN, S.IP, M.Si
9042	827	196712082007011008	SLAMET RIYADI, S.IP
9010	828	196801122010011002	MASYHURROFIQ, ST
9011	830	196803232002121007	IWAN FIRMANSAH EFFENDI, S.Sos, MS.i
9044	831	196805202007012020	SITI MARYAMAH, SIP
9045	832	196806252010011002	NURUDIN, S.IP
9046	833	196809172008011007	ALAN SUHERLAN, SE
11341	5898	196212121982042011	HARMISASIH
11342	5899	196212121983051007	DIAT
11343	5900	196212121986031021	ALWANIH
11344	5901	196212122000032002	ROHANA S, S.Pd.SD
11345	15140	199710262025212061	OKKI YANTI NOVALIANA
9047	834	196903032007011016	ENJAT, S.IP
9049	836	196903162014071001	R. BENY ACHDANI, A.Md
9012	837	196905211998031004	Ir. MUCHAMAD SOLEHHUDIN, M.Si
11346	5902	196212161983052006	DEDEH KURNIASIH, S.Pd.SD
11347	14677	200304202026021001	MUHAMAD IQBAL APRIA REZA, A.Md.Tra
9051	839	196907052007012018	MUDRIYAH, S.E
9013	840	196907092007011013	SUHANDA, SH
9054	843	197011052010011003	RUDI HAERUDIN, S.IP
9021	866	197402122002121004	ENDANG SUKENDAR, ST,M.M
9014	844	197011111998031001	RIJAL MUHAMMAD FIKRI, ST, MT
9015	845	197103101997032004	DEFITRI YENI, ST., MT
9016	847	197109022002121007	YAWAN DURIYAWAN, ST
9017	853	197205202006041014	RADEN SONNY, ST,M.Si
11348	860	197210182002122003	RINI SRI PUJI ASTUTI, ST.,MM
11349	15141	199801152025211043	MUHAMAD YUSUP
9061	854	197207192007012007	HUSNUL CHOTIMAH, S.Sos
9062	855	197207242010012004	SUHARYATI, S.IP
11350	856	197208022010011004	MUJI HARTONO, S.IP
9063	857	197208122007011019	KOSASIH, S.IP
11351	858	197209142008011005	KOMARUDIN SALEH S, ST
9018	859	197210102008011014	IRWAN HENGKI, SH.,M.Si
11352	5903	196212181986032005	Dra. WIDAYATI WARDANI
3736	6855	196508111985032005	N SITI KURAESIN, S.Pd.AUD
9019	863	197305232006041013	YUDI IRYADI MAIRABUGI, ST
9066	864	197307192008011002	MUCHAMAD SURYANA, S.IP
9020	865	197308192009011008	JUHRI, S.IP,M.si
9022	867	197405252009011004	CECEP SUHENDRA, S.Sos
9067	868	197406132008012004	HUZAEMATUN, S.IP
9023	870	197412032008012004	EVY WULANSARI, SE
11353	871	197412181997031001	BARIYANSYAH, A MD LLAJ
9024	872	197504052006041013	AMRIL HASAN, ST
11354	5904	196212211982042005	Hj. AI KURNIASIH, S.Pd.
11355	5905	196212251982041004	TOHA
11356	5906	196212252007012004	Dra. LATIFAH
9025	873	197602232005011008	SYAIFUL ALAM, ST.,MM
9069	874	197606042010012008	LINA KARLINA, SE
9070	875	197609092014072003	HARWIDA DWI MURTI, SE
9026	876	197610052008011009	AGUNG RUMEDI, ST
9027	877	197612082003121003	ISMAIL HASAN, ST
11357	5907	196212291986112001	ZUBAIDAH
11358	5908	196212301983052011	WAHITA, S.Pd
11359	5909	196212311983032390	HARTATI
9028	878	197612142008011009	DIKDIK MUNARDI, ST, MT
9029	879	197612202006041011	FREDDY CHAHYADI, ST
9030	880	197701172008011003	EKO SUWANDHI, ST
9071	881	197704242010012007	NURPADILAH, S.E
9072	882	197706292008012011	YUNITASARI, S.IP
11360	5910	196212312002121055	LASWARDI, S.Pd
11361	5911	196301011982061001	MARKAWI
8646	883	197707282010011003	CAHAYA GATRA MAHARDHIKA, S.H.
9031	884	197712112006041002	EDWIN SAIDI, ST
9073	885	197801112014072001	KRISWIYARTI, SH
9032	886	197802022009022003	KURNIA SANTY, ST
9074	887	197806032010011010	SUNUHADI YONI SUWIGNYA, ST
11362	5912	196301011984101016	KOMARUDIN, S.Pd
11363	5913	196301011986031040	ABDUROHMAN
11364	5914	196301011991031022	BAHRUDIN
9075	888	197807122010012007	CUCU KOMALASARI, S.IP
8647	890	197811072009011003	KIKI ISLACH BAEHAQY, SE
9033	891	197902232009021001	BAYU NUGRAHA, ST
9077	892	197903062014062003	SOFIA MARTIANI, A.Md
11365	5915	196301021986032009	YULI ASTUTI
9034	893	197904152011011002	MUHAMAD NABAWI, ST
9078	894	197908212008011004	TAUFIK HIDAYAT, S.IP
9079	895	197911262012121001	DENY SARDI, ST
9080	896	197912012010012009	PURWIDIYANTI, S.IP
9035	897	198002202006041008	MUHAMMAD RIJAL AONILLAH, ST
11366	5916	196301031984101004	NAHRUDIN
9081	898	198005212008011007	YANYAN ARIVIANTO, S.IP
9082	899	198008062008011008	ZULFIKRI KURNIAWAN, S.IP
9083	900	198008172012122002	LISNA, A.Md
11367	5917	196301041988032005	ENDUS SUNDUSIAH
11368	15142	199804172025211061	MUHAMAD SOBHAN AFRIANSYAH
9086	903	198105082007011004	LUKMAN NULHAKIM, S.IP
9088	905	198112142011012003	APHRODITA RIZKI HAPSARI, ST
9090	907	198205162008011004	GIGIH SISWONO, S.IP
9036	908	198210112010012007	FINA NUROCTAVIYANA, SH, M.Si
9037	910	198308042010011011	ARDIANSYAH PUTRA, ST, MT
9093	912	198405162010012007	IMELDA, SE
9094	913	198509162011012005	ARUM ROHMIYATI, S.T
9097	916	198605282011012007	MIA IFTITA DEVI, ST
11369	921	196206281982121001	ACHMAD SYAH, SH
9098	917	198606192010012007	MEGA PRIMADEWI, ST
9099	918	198703242011012002	SOCA ANGGORO WULAN, ST
9100	919	198809092011012008	WIDYASTUTI SUGIHARTINI, S.T.
11370	920	196109142007011001	KOMARUDIN
11371	973	195709061987122001	dr. SYLVIA E NURUTH, Sp.Bp
11372	5918	196301061982061001	JOHANI
11373	5919	196301081983052008	ADE KURNIASIH, S.Pd
11374	5920	196301101986032009	EEN SAENAH
11375	922	196208151992032005	SRI SISWANTI, BA
11376	923	196301191986032005	TITA ROSITA, S.Sos
11377	924	196303291985031007	Drs. H. SYAFRUDIN, M.Si
11378	925	196311061986031007	KASPUNNAJAT
11379	5921	196301131983051001	MUHADI, S.Pd.I
11380	5922	196301151982042002	AAY FATIMAH, S.Pd.SD
11381	5923	196301171983081001	ALIPIN
11382	5924	196301181983052009	JAMILAH
11383	926	196405251998031004	AOM MUHARAM, SE
11384	927	196406071992031004	Drs. ANENG SUTARJO
11385	928	196407101988031013	LADI
11386	929	196408282007011007	AGUS WAHYUDIANTONO
11387	930	196410311986032004	ENDANG TUGYHASTUTI SARININGSIH
11388	5925	196301211982122001	YULIANA SURTI HANDAYANI
11389	14678	200401202026021001	IRVAN JONATHAN, A.Md.Tra
11390	931	196601072005011003	SAEFUL BAHRI, S.IP
11391	932	196602112008011002	IBRACHIMANSJAH GENTARUDIN, SE
11392	933	196608191992021001	AGUS FANANI, SE
11393	934	196612242002121001	HARMONI SARDJONO, S.H
8283	935	196709051994032013	MA`WAH, S . Sos, M.Si
11394	5926	196301231984101004	FUAD BUSRO, S.Pd.SD
11395	5927	196301271983051004	NANDAN WAHIDIN, S.Pd
11396	5928	196301301994031002	SAPTA, S.Pd
11397	15143	199804242025211045	MUHAMMAD ALI AKBAR
11398	937	196802032009011002	HEFY SAHLANI
11399	939	196809251990092001	Dra. ELFIDA, M.Si
11400	5929	196302011984101011	ANYANG GINANJAR, S.Pd
11401	5930	196302011984102012	MARYAMAH, SPD
11402	5931	196302011986021006	BIBING SUDARMAN, S.Pd, M.SI
8284	940	196903152002121001	JOKO SARTONO, SH.,MM
11403	942	196909092007011018	DENNY AKHMAD SALAHUDIN
8285	943	197003212007011011	AGUS TONI FAUZI, S.Pd
11404	5932	196302021983052017	SUPIAH
11405	5933	196302041984102011	HALIMATUL ZAHRO, S.Pd
11406	5934	196302041986101005	RAIS
11407	5935	196302051984031004	SUHADI, S.Pd, MM
8297	944	197007012007011012	AZNI SANJAYA, S.IP
8286	945	197104021991021002	IWAN SUTRIAWAN, SKM.
8287	946	197202162006041002	MUHAMAD ROZALI, S.Kom
8288	947	197203111996032006	NURHAYATI, SE, MM
8298	948	197208082007011013	DIDIN SAMSUDIN, S.IP
11408	5936	196302052007012005	SURYATINAH, S.Pd
8299	949	197209082007012011	SITI ROHMANIAH, SE
8300	950	197212162010011004	ANDRI ARFIN, S.IP
8289	951	197305122006042006	NASVIEN SAMPERANTE, S.Sos
8302	953	197402042005011002	SOLIKHUL AMAL, S.IP.
11409	5937	196302061983052005	ROKASIH
11410	14679	200405142026022001	MAULIA DIARAHMA, A.Md.Tra
8304	955	197411282007011009	MAS ADE ADI WIJAYA, S.Sos
8305	956	197607061999031001	CECEP SUPRIADI, S SOS
8290	957	197705101997032004	SUSI SUCIATI, S.STP, MM
11411	958	197904062010011009	FUAD YUSUF, SE
8306	959	197912122010012014	DEFFI PRAMINCA, S.IP
8308	961	198103122010012004	HOLILAH, S.Sos
8291	962	198203112001122002	SPICA AYU PEMBAYUN SOEMARSONO, SSTP. MM
8293	963	198205202011012004	NINA USDAYANI, S.Si, MM
8310	965	198302182009012003	ELA KARMILA, SE
8311	966	198310202009011006	GATOT ERIYANTO, S.SOS
11412	5938	196302061993011001	AHMAD BADRI
11413	5939	196302071983042004	Dra. SUPARTINI
3753	6856	196508121994032005	MAESAROH, S.Pd.SD
8313	968	198604272010011006	LILI FADLI, SE, MM
8292	969	198703082006021001	MUHAMMAD MUMU MUKHLIS, SSTP
8314	970	199302132016092001	IRA SUSANTI, SSTP
11414	971	195610191984031003	dr. DJASARITO, Sp.OG
11415	972	195706111986111003	dr. BOYKE BOEDIMAN SUMANTRI, Sp.BU
11416	974	195807071989012001	dr. ELLY, Sp.KK.
11417	975	195807151983032008	drg. I DEWA AYU SUHATININGSIH
11418	976	195904241985021002	dr. PRAMUDJI ABDULGANI, Sp.B(K)Onk.
11419	977	195909271986122001	drg. UTAMI PANGESTU
11420	1548	197101031991021001	H. AGUS MULYAWAN, SKM, MMKes
11421	980	195912121991021001	dr. A MAXTO SANGGAM HUTASOIT, Sp.S
7558	981	196005121987012002	dr. IDA MAYESTI ARUAN, MM
7563	982	196005221995031001	dr. JOSEPH SATELNICK TALANGI, Sp.Rad
11422	983	196008021989122001	DEDE NURAENI, AM.Keb., SST.
11423	1019	196109271981121001	LEGIANTO K, S.Kep
7573	984	196008101985112002	drg. SUZANNA ASPARINI, M.Kes.
11424	985	196008171983011006	AHYADI
11425	986	196009031988021002	dr. NURMAN EFFENDI, Sp.OT.
11426	987	196009131993032001	DIAH SETIAWATI
11427	988	196009291987032009	drg. WIDYA ANGGRAENI, MKM
11428	5969	196303081983051006	RUSNAEDI, S.Pd.SD
11429	5970	196303091983052010	IYET WILUYASIH, S.Pd
11430	5971	196303091984101010	MOHAMAD YUSUP, S,PD
11431	5972	196303101983052011	YUYUM RATNA SUGIHARTI
11432	5973	196303101984102015	Hj. TITIN SUPENI
7597	989	196010041988032001	drg. METAWATI TARMIDI, Sp.PM.
11433	990	196011182006041003	MUCHTAR
11434	991	196012041980092001	WIWIEK DWI ASTUTI
11435	992	196012241985122001	MURDININGSIH
11436	993	196012291988032003	drg. RD DETI ADIPRIATI
11437	994	196012291991061001	PARWI
11438	995	196101071990012001	dr. Hj. YULIAH, M.Kes
11439	996	196101162014111001	dr. DEDI HILMAN
11440	5974	196303101999032001	Dra. THERESIA RINI DWIHARSANTI
11441	5975	196303111984101011	SAYADI
11442	5976	196303111989041001	SARHAWI
11443	5977	196303121982041001	AHMAD RIYATMAN
11444	997	196102041990031002	SUNARTO
11445	998	196102051991031004	H. AKHYANI
11446	999	196505171986031014	Drs. H. MOCH MAESYAL RASYID, M.Si.
11447	1000	196102221983032005	YASMIDAH
11448	1001	196103041981052001	ENI NURAESIH, AM.Keb
11449	5978	196303121983051015	SUPARMAN
11450	5979	196303121986032016	NASIPAH
3767	6857	196508131994032003	MIMI NURYATMI, S.Pd
11451	14723	198805092025211117	MAYUSHAR ISNAINI NUGRAHA
11452	1002	196103091986031008	RAMDONI
11453	1003	196104031986031014	SETIAWAN
11454	1004	196104191993031001	SENEN
11455	1005	196105031985021001	RANA HENDARWAN, BSC
11456	1006	196105091984032005	ENNY K, SE
11457	1007	196106051985032009	MARLIANA EKOWATI, ST.FT
11458	14724	198006132025211066	ABDUL SOMAD
11459	1008	196106121983072001	MARYAMAH
11460	1009	196107031985031014	SAHALI
11461	1010	196107101983072001	WDE MUHURISA
11462	1011	196107251985011002	ODANG MULYADI
11463	1012	196107271984022002	LILIS RUSLIATI
11464	1013	196108111985031010	ADANG SUGRIWA
11465	6007	196304071984101007	MADLIAS, S.Pd.I
11466	14725	198810302025211073	IRVAN HIDAYAT
11467	1014	196108141985031010	SUKMAJAYA
11468	1015	196108181984031004	LILI ROMLI
11469	1016	196109091982102002	LUH GEDE SUPARMINI, MMKes
11470	1017	196109141983122001	SARCI SUSIANI
11471	1018	196109191998031002	drg. ARLIAN  NASUTION
11472	6008	196304072007011008	SOHI
11473	6009	196304091984101010	DEDI HERMAWAN,  S.Pd
11474	6010	196304101984102008	PADILAH
11475	6011	196304101986101003	ARIMAN, S.Pd
11476	14726	198301032025211063	AGUS SARIPUDIN
11477	1020	196110092007012002	SARNAH
11478	1021	196110111988032004	WAHDIATI, M.KES, AM.KEB
11479	1022	196111111984032007	Dra. NURHASANNAH
7728	1023	196111121989032002	dr. DORMASARI SIPAYUNG, M.K.M
11480	1024	196112161988021002	KUSNADI, SKM
11481	6012	196304111984121003	SOBIIN
11482	6013	196304111986031011	AMIRUDIN, S.Pd.
11483	6014	196304121984032011	HASANAH
11484	6015	196304121984102018	SUNERIH
11485	6016	196304121984102019	SUBAEDAH, S.Pd.I
11486	1025	196112171986032004	MUKARROMAH
11487	1026	196112181986032005	drg. NANIEK ISNAINI LESTARI
11488	1027	196201051983071002	NANANG SUPARMAN, S.Pd, MM
11490	6017	196304141983081002	NURDIN
11491	6018	196304151983052010	TUTY SUTRIYATI
11492	6019	196304151984101011	RUSMAWARDI
11493	1029	196201271986031009	SUHARJO
11494	1030	196202131986012004	N UMIYATI
11495	1031	196203041989012002	dr. TINTIN MARTINI SALMAN, SpP
11496	1032	196203051989112001	Dr. NI WAYAN MANIK KUSMAYONI
11497	1033	196203071989032004	SRI HARINI PUJIASTUTI
11498	1034	196203151983032011	KASMADEWI SIMANJUNTAK
11499	6020	196304161988032004	WARIAH TRISNI
6704	1035	196203201988011002	dr. EDDY TOYNBEE, SpOG
11500	1036	196203231981032003	DEWI ERNAWATI
11501	1037	196204211989112001	Dr. SHIRLEY IVONNE MONINGKEY, MKes
11502	1038	196204271986032002	DERITA NAINGGOLAN
6722	1039	196205101988121001	dr. MAMAN KUSMANA RUSLAN, Sp.An.
11503	6021	196304171983052010	SARIYANIH
11504	14727	198310102025211135	DANI TRISMUHARDANI
11505	1040	196206092007011006	M. KARNADI
11506	1041	196206101987122002	drg. LELY ARYUNI
6734	1042	196206121989111001	dr. HARDJA PRIATNA, Sp.JP
11507	1043	196207071987032003	POPON SUPENTI
3784	6858	196508131994052001	NETY SUMIYATI, S.Pd.SD
3799	6859	196508162007012006	SURYATI, S.Pd.SD
3815	6860	196508172007012013	MULYATI, S.Pd.I
11508	14728	198501262025211063	DEDI
11509	1044	196208031984112001	ROSIDA
11510	1045	196208231983032007	TETY MULYANI
11511	1046	196210122007012002	SUKMARYATI
11512	1047	196211021991012001	Dr. MIDRAWATI
11513	1048	196211112007011004	R. TURMUJI, S.IP
11514	1054	196301101984092002	KUNKUN KUNDRIATI, S.Sos
11515	1049	196211211983031013	SUTARKONO
11516	1050	196212011990012001	dr. DESIRIANA DINARDIANTI, MARS
11517	1051	196212101988031013	JONNI NABABAN
11518	1052	196212281983072001	EUIS ROSLIANI, SST.Keb
11519	1053	196301091986032002	DWI HARTI NUGRAHENI, SKM
3830	6861	196508181994051002	ABU, S.Pd.SD
11520	14729	198502232025211068	SYAPRUDIN
11521	1055	196302081985032002	Hj. PUJIASIH, S.Sos,
11522	1056	196302141984122003	JENAB, SST
11523	1057	196303021983122001	HADIJAH
11524	1058	196303041990032003	PATIMAH
2609	7294	196611231986101001	RIDWAN, A.Ma.Pd
2623	7295	196611241992082001	KURNIASIH, A.Ma.Pd
11525	7296	196611242014062001	NURUL PURYATI
11526	1059	196303201989012001	SUKISMIYATI, S.ST
11527	1060	196303211989012002	Dr. DEDE WIDYAWATI
11528	1061	196303251986032009	ROHMAWATI, AM.Keb
11529	1062	196303251991031007	Dr. B R M SARSONO, Sp.B.
11530	1063	196304041986032008	ENI YUSMINARNI
11531	14730	198508122025211093	WAHYU GUSTIAWAN
11532	1064	196304141983122001	SARWINAH
11533	1065	196304171986112002	SITI WARMAH
11534	1066	196304181992032001	N SUHEMI, S.SOS
11535	1067	196304221993031004	TEDDY SUREGAR
11536	1068	196304261989032006	KUSTRI WIDANINGSIH, SKM
11537	14731	198601062025211074	WAHYUDIN
11538	1069	196305081984121004	SAMSUDIN
6847	1070	196305111990032002	dr. RATIH LINDA SARI, M.A.R.S.
11539	1071	196305191993032001	Hj. ENDANG PUJIWATI, S.Sos, M.Si
11540	1072	196305211987032002	SRI MAELANI, S.IP
11541	1073	196305212007011004	HERMAN
11542	1074	196305311985112001	SUKAYATI
11543	1075	196306032014121001	dr. JAP MUSTOPO BAKTIAR, Sp.KJ
1010	6932	196511082014061002	MARSIDI, S.Pd.I
11544	14732	198604182025211070	SUDIAR
11545	1076	196306062007011006	CECEP
11546	1077	196306081994032002	Hj. YOYOH ROHMAN, SKM
11547	1078	196306111987032004	SUPRIYATI, SST
6886	1079	196306131989112001	dr. DEWI LOKIDA, Sp.PK
11548	1080	196306252007011005	RASKAT
11549	1081	196307111989012001	Hj. ROSNETI
1025	6933	196511091992022001	ACA RUKIAH, S.Pd
11550	14733	198606182025211083	MUHAMMAD FURQON ALWAROH
11551	1083	196307141984022001	JULIASIH, AM.G
11552	1084	196308111985032007	A MARYATI
11553	1085	196308131988032008	RISNA PINEM
6910	1086	196308261989031006	dr. PUDJO RAHASTO, Sp.JP.
6914	1087	196308301989112001	dr. FALENTINA PANJAITAN, Sp.A.
11554	1127	196406051992101001	UDING MADRAIS
11555	1088	196309051985021002	JAYANUDIN
11556	1089	196309131990022001	dr. RENIATI, MKes
11557	1090	196309221988012002	NAPSIAH
11558	1091	196309271986031014	HAMID
6932	1092	196309271989022003	dr. CHAKRAWATI HAYUNINGSIH, Sp.PK
11559	1093	196310081984111002	SAARI PRIYADI, SKM, M.Si
11560	1094	196310251986032005	SULISTYORINI, AMK
11561	1095	196311061986102003	RITA ZAHARA
11562	1096	196311102007012005	SAMINEM
11563	1097	196311121984032007	IIS SUMIATI, S.Si.t
11564	6934	196511092007012008	SUMARNI
1050	6935	196511111990011002	SUKIRNO, S.Pd
1081	6937	196511121994032004	TATI SURYATI, A.Ma.Pd
11565	14734	198612282025211097	BAMBANG SUBANDI
11566	1098	196311301989031005	ANDREAS SARWONO, ST.FT
11567	1099	196312081993032005	drg. RADEN RORO TRULY KARTIKAWATIE
11568	1100	196312261984122003	Ns. ISMIYATI KUSTIWI, S.Kep
11569	1101	196401022007011010	LUKMAN
1436	6961	196512282007012003	ERMAWATI, S.Pd.Bio
1452	6962	196512292007012007	SOPIAH, S.Pd.SD
11570	14735	198703172025211079	HENDRY KUSMANTO
11571	1102	196401041984091001	JAJAT SUDRAJAT
11572	1103	196401081983112001	TITI JUHRIATI, SST
11573	1104	196401181983112001	ATIH RULIATI, S.Si.T
11574	1105	196401181986101002	PRAHARA BINTANG SURAJI
11575	1106	196402022006042003	FARIDAWATI, A.Md.Keb
11576	1107	196402041985031008	TEDY SAEPUDIN
1482	6964	196601011988032017	SAAMIH, S.Pd
1495	6965	196601012007012029	N. YENI YULIANI, S.Pd.SD
1511	6966	196601031992032009	MURSIDAH, S.Pd.SD
1527	6967	196601061992031003	JUHER, S.Pd.SD
11577	14736	198709122025211118	WAHYUDI WIBISONO
11578	1108	196402201985022001	HATI SUHARYATI, AMG
11579	1109	196403051990032005	SEMANGAT BR TARIGAN
11580	1110	196403101992121001	drg. TARIS SYAHRUL ALAM
11581	1111	196403212012122001	dr. EKA THESIS SISWARA
1542	6968	196601081988031007	MADSURO, S.Pd.SD
11582	6969	196601111988031012	AHMAD NURYAKIN
1570	6970	196601121991031010	ARDAWI SUTAWIJAYA, S.Pd.
1585	6971	196601121994032009	MARPUAH, S.Pd.SD
1599	6972	196601141988032006	DALIAH, S.Pd
11583	1112	196403221992032003	SONTI DELIMA SIREGAR, A.Md
7031	1113	196403231990111002	dr. ISMON K, Sp.B
11584	1114	196403252006042002	WASINAH
11585	1115	196403271990032004	HARYANI YUKE M, S.SIT
1614	6973	196601141989032009	TATI NURAENI, S.Pd.SD
1629	6974	196601151986102004	YAYAH SA`ADIAH, S.Pd
11586	14737	198908102025211131	AHMAD JAJULI MUHAJIR
7046	1116	196404061991021001	dr. I NYOMAN SUDIRGA, Sp.Pd
11587	1117	196404061996032002	SARWANI, A.M.Keb
11588	1118	196404101984022001	EVY HERAWATI, SST
11589	1119	196404121986032020	PARTINAH
11590	1120	196404131987031011	HARDI
1659	6976	196601182007012005	ESTRI BASUKI, S.Pd
1690	6978	196602021988032006	MURTAFI`AH, S.Pd
11591	14738	198712152025211086	SUNANDI
11592	1122	196405011988032010	MEIRIANY MAEMUNAH, SM IP
11593	1123	196405101986032016	HASLINDA, SST
11594	1124	196405251985012003	IQLIMA
11595	1125	196405281985012001	ELYS SUHAENINAH
11596	1126	196406041986032017	ARSINAH
1706	6979	196602032002122002	KAWIYEM, S.Pd.SD
1722	6980	196602042008011006	JUDIN, S.Pd.SD
1735	6981	196602081991031006	SANUSI, S.Pd
11597	14739	198911292025211089	UJANG SETIAWAN
11598	1128	196406131983101001	MULYADI, SKM.,MM.Kes
11599	1129	196406141999032001	dr. HAMIDAH, Sp.RM
11600	1130	196406181991021002	MADRONI
11601	1131	196406201983032001	N UDE AMINAH
11602	1132	196406212007011005	AHMAD YANI
11603	1133	196406241983112001	MARTINI, S.ST
11604	1134	196406282007012010	SUHAEMI DESIYANTI
11605	1135	196407042007012007	ARYATI
11606	1136	196407091983112001	RITA ROSDIANA DEWI, SST
1750	6982	196602082014072001	SITI MAEMUNAH, S.Pd.SD
11607	6983	196602101986032008	HETI KUNDARSIH
1781	6984	196602101987032006	HAYATI, S. Pd
1794	6985	196602102005012002	SAMIJEM, S.Pd.SD
11608	1137	196407121983122001	ERNA YULIAH
11609	1138	196407171989031014	SUMARYADI MARTONO, S KM
11610	1139	196407201986031015	ABDUL AZIZ HS, AMK
11611	1140	196408132014072001	RADEN SETIAWATI
11612	1159	196410281993012001	SITI MASTUROH, S.Sos
11613	1141	196408142007011007	MUHAMAD
11614	1142	196408151991032004	TITA YANUARITA
11615	1143	196408201984122002	AGUS TAVIP YETTI, SST
11616	1144	196408231991031008	FAHMINIDIN
11617	1173	196502141986031009	JUNAEDI JATMIKO
7293	1174	196502201991022001	drg. RETNOWATI GONDO SUDIRO, Sp.BM
11618	7034	196603241988031008	KAMAN S, S.Pd
11619	7035	196603251989031006	H. SAEFULLAH, S.Pd
11620	14740	199001052025211088	HERI KUSWANTO
11621	1145	196408241995032001	ELLY SOFIANI
11622	1146	196408311987031004	AGUS SUPRAPTO
11623	1147	196409071987031008	FATTAH UBAIDILLAH
11624	1148	196409101986031022	AGUS PRIHARTANTO, SKM
11625	1149	196409101986092003	TINI SUHARTINI, SST
11626	1150	196409221988032002	SARIA SRIWIDJAYATI
11627	1151	196410011986032011	Ns. SRI NANINGSIH, S.Kep.Ners
11628	1152	196410031983122001	Hj. WIRAHAYU, M.KM
11629	1153	196410141987031005	ASEP SAEFUDIN
11630	1154	196410141987032007	SRI RETNANINGSIH, SE
11631	7036	196603271989032010	ELIH SUPRIHATIN
11632	7038	196603291991031006	ASAN
11633	14741	199001152025211099	BUDI DARMAWAN
11634	1155	196410151986032007	SITI HUDRIYAH
11635	1156	196410221992032004	YUSDIANA, SKM
11636	1157	196410251986032011	SRI SUPADMI
11637	1158	196410281990032009	SUKAESIH
11638	1175	196502221986032008	IIS BUDIYAWATI
11639	1160	196411021991032005	Dra. DIDIET ETNAWATI, M.Si, Apt
7232	1161	196411141991022002	dr. HENNY HERLINA, SpA
11640	1162	196411151992031007	H. UUNG APENDI, SKM
11641	1163	196412141985012002	NUR QOMARIAH, SKM, MM.KES
11642	1176	196504071991032004	OMOH TASRIMAH
2637	7040	196604022002122001	SUGESTI, S.Pd.SD
2652	7041	196604032002122003	SUHERAH, S.Pd.SD
11643	1164	196412201986031007	TB MAKMUN
11644	1165	196412232000121004	dr. ISMOYO PRIYADI MOESTOPO
7257	1166	196412251990032007	dr. ELVI MANURUNG, Sp.GK,MS
11645	1167	196412281986032009	PATRIA KRESNAMORA DAMANIK
2667	7042	196604041994021005	AGUS SAMARQONDI, S.Pd.SD
2698	7044	196604051988031011	ARSADI, S.Pd
2712	7045	196604051988032017	ENOK JAHRO, S.Pd, MM
11646	14742	199512212025211061	HAERUL ANWAR
11647	1168	196501142014071001	MOHAMAD YASIN
11648	1169	196501161997032001	dr. SERITA BR GINTING
11649	1170	196502041989032008	TATI ASIP
11650	1171	196502081994032005	PATIMAH
11651	1172	196502082002121001	Drs. IMAM SYUHADA
2729	7046	196604061988032007	JUWARIYAH, S.Pd
11735	1268	196609291988031009	A SUHADIN
11652	1177	196504122006041009	dr. SUGIYANI H ABU BAKAR
11653	1178	196504252005012003	MEGAWATI, S.Sos
11654	1179	196504301990032006	HOTMAIDA, Am.Keb
11655	1180	196505041987032005	ROSITAWATI, A.Md.Keb
11656	7047	196604062014082001	JUHARYATI, S.Pd
2758	7048	196604071992031006	NAPIN, S.Pd
2773	7049	196604091994022001	ATIKAH, S.Pd.SD
2789	7050	196604092005011004	SUJAHRA, S.Pd.SD
2805	7051	196604092007012010	ZULFIATI, S.Pd
7318	1181	196505041992022001	drg. RENI KUSBANDINI, Sp.Perio.
7324	1182	196505142010012002	dr. AMALIA YUANITA, M.Kes, Sp.S
11657	1183	196505151995032004	MARIATI SEMBIRING
11658	1184	196505201986032012	ANISAH
11659	1190	196507051991022002	MASYATI, AMK
11660	1185	196505241986032009	NUNUNG
11661	1186	196506041986032020	SITI MARYATI
11662	1187	196506221988032007	TATI LATIFAH
11663	1188	196506241986031013	H. SUPRIATMAN, SKM.,MM.Kes
11664	1189	196507021989031006	YUSUP SUTARYAT
11665	14743	199001262025211076	SUHANDRI
11666	1191	196507082007011013	SLAMET RIYADI
11667	1192	196507091992031006	ARYENDI
11668	1193	196507112007011007	PULUNG MURSI
11669	1194	196507171989012001	ANNA RIANA, AMK
11670	1195	196507221987031005	YANTA ROSLANIA
11671	1196	196508171993032003	ROSITA AMBARITA
11672	1197	196509011989032008	YONA ERLINAWATI, S.Sos
11673	1198	196509031994031006	KUSNAEDI
11674	1199	196509151992032012	LINA HAIDA, SKM, MM
11675	1201	196510241989012001	TUTI HERYANTI, A.Md.Keb
2834	7053	196604101993031010	SAPRUDIN, S Pd
11676	14744	199003012025211102	GILANG WAHYU MULYANA
7408	1202	196510251993032006	HUSNUL CHOTIMAH, S.ST
11677	1203	196511031992032003	SRI PURWANTI
11678	1204	196511062005012004	EVI NOVIATI, S.IP
11679	1205	196511081987032010	NUNI PRABAYANTI
2883	7056	196604111993012001	LELI SULYATI, S.Pd.SD
2900	7057	196604112007012011	EBAH BAHRIAH, S.Pd.SD
11680	1206	196511101986031017	SYAHRIL
11681	1207	196511111988032009	SABAR YOHANA GULTOM, SKM
11682	1208	196511151989021001	ADIN SETIADIN
7439	1209	196511181991032004	TUTININGSIH, AMd.Keb
11683	1210	196512221986031008	AGUS DIARTO, SKM
11684	1284	196612201987032009	NUR AFIDAH, AMK
7449	1211	196601111986032006	SURAYAH, SST.Keb
7956	1212	196601151999032001	RIANTI, S.Kep, Ners
11685	1214	196602021987032010	IDA SUPRIDA
11686	1219	196602251992032001	drg. AMINATUSSUFIYAH
11687	1217	196602221993032005	SITI MARPUAH, A.MD.KEP
11688	1218	196602241987032002	ENCIH SUTARSIH
11689	1243	196605231989032006	CASTI SUKARTI
11690	14745	199008042025211093	FAHRUL MOCHAMAD SYAFEI
11691	1220	196602272006042003	drg. SRI MURNI GINTING
11692	1221	196603031988032010	NENGSIH
11693	1222	196603102009112001	dr. LIM CINDY ALODIA BENITA
11694	1224	196603131989012002	ENDANG ENTYASWATI
2917	7058	196604121986102012	SUHAETI, S.Pd
11695	14746	199010282025212104	SITI AWALIYAH
11696	1225	196603191988031009	SUHARTO, SKM
11697	1226	196603241994031005	ASEP ENDANG SUDIRMAN
11698	1227	196603311986032004	KUSWATI, Am.Keb
7980	1228	196603311987032002	SRI SUHERNI, S.ST
11699	1229	196604041989032014	ENI PURWANINGSIH, SKM, M.Si
2931	7059	196604121988032014	MARYANAH, S.PD.SD
11700	14747	199104182025211085	ASEP SOPIAN
11701	1230	196604081987031006	MUSLIHAT
11702	1231	196604092007011015	ISAK KULMUNIR
11703	1232	196604161992021001	MARDANI
11704	1233	196604171986032005	NURHAYATI
2961	7061	196604122007012012	MARSILAH, S.Pd.SD
2977	7062	196604122014062001	NURNAS, S.Pd.SD
11705	7063	196604131990031011	SUYANTO
2668	7298	196611291991032004	NENENG NURHASANAH, S.Pd.SD
11706	1234	196604241989032010	RITA ANDRIANI
11707	1235	196604301989022002	IIS MARYANI, A.M.Gz
11708	1237	196605051990032009	SAWIJI
11709	1244	196605242012122002	dr. SHINTA FATMA MEIROSYA
11710	1239	196605132007012008	TETET SUGIHARTATI, S.IP
11711	1240	196605161989032010	NINA KUSMADIANTI, S.Kp., MARS
11712	1241	196605171989032011	Hj. IMAS SUPITANINGSIH, S.Sos, M.Si
11713	1242	196605191989032007	SRI HUDAYAH MARUAPEY
3359	7087	196605032000122004	NAMI AMINAH, S.Pd
11714	1246	196606052007011020	PUDJI
11715	1247	196606131998032002	LINA, SE
11716	1248	196606151998031008	KASANA, S.KM. M.Kes
11717	1263	196608101994032003	DORMA, A.MK
11718	1249	196606201993032003	Dra. TASNIM WIDARSINI, A.Pt
11719	1250	196606222007012005	NARULITA
11720	1252	196607061988031017	MAHDIYAR
3388	7089	196605061992031009	UMDANI, S.Pd
3420	7091	196605071992121003	MASJA, S.Pd
11721	1253	196607092007012004	SITI ANIFAH
11722	1254	196607151989032008	BINTARTI CAROLINA
11723	1255	196607181989031007	SYAIFUL MUHARAM
11724	1256	196607212007011008	ENDI YUSNARDI
11725	1258	196607301995032001	IKA YULITA RIDAWATI
11726	1259	196608031988032010	NURHAYATI
11727	1260	196608041988032023	PARNI, A.Md.Keb
11728	1261	196608091987031002	ENCUP SUPARTO
11729	1262	196608101988031009	AGUS TIANTO
11730	7092	196605082005012004	ENI KAENI, S.Pd
11731	7094	196605091988031010	SUBANDI, S.Pd. M.Pd
3497	7096	196605101991032005	Hj. ROHANI, S.Pd.SD
11732	1265	196608221993032007	SITI SUHADAH
11733	1266	196609171989012002	NURWAHYUNIANTI
11734	1267	196609271988032008	TITIK ATIKAH
11736	1269	196609291988032007	SAODAH
3513	7097	196605101994022001	HALIMATUSSA`DIAH, S.Pd.SD
2683	7299	196612011991031014	DUL MAJID, S.Pd.
2699	7300	196612012002122001	SUHARNI, S.Pd.SD
2713	7301	196612032007012010	EUIS SUMIATI, S.Pd.SD
11737	1270	196609291989012005	KARMINAH
11738	1271	196610022007012008	DEDEH JULAEHA
11739	1272	196610061989032014	TETY MUSTIKA RAHMAWATI, S.KM, M.A.R.S
11740	1273	196610142007012004	SITI ALINAH
7712	1275	196611051986032008	NASRIYAH, S.S.T. Keb
11741	1276	196611161988032004	NATION SIRAIT
11742	1277	196611221991032007	ENI SETYOWATI, A.MK
11743	1278	196612011994031010	RAMIDES
11744	1279	196612031987032002	NINIK MULYA PRAMUKAWATI
4184	7140	196606122002122001	N EEN WAENDAH, S.Pd.SD
11745	7141	196606131988031017	SUYUD
4214	7142	196606132003121003	JANTARI, S.Pd.I
11746	7144	196606151994032006	MUNAYAH, S.Pd
11747	1280	196612061989031006	ELI JUMAELI
11748	1281	196612071988031010	AHMAD ABDUL HADI
11749	1282	196612081989022001	YETI SETIAWATI, A.Md
11750	1283	196612151988032010	RUMNI
11751	7166	196607051988031024	ROYADI
11752	1285	196612311989032037	ANI NURYANI, S.Kp, M.Si
11753	1287	196701041991032007	INDAH PURWATI
11754	1288	196701201990031009	UJANG AHMAD BAGDHOWI
6695	1289	196701211988032004	CUT KOMALASARI, SST
11755	7167	196607051990031009	UBAIDILAH, S.Pd
11756	1291	196702101987032007	OPIN SUANSIH
11757	1292	196702141992032002	ELVINA LAMBETI
11758	1293	196702171988032003	TATI SUPRIYATI
6716	1294	196702211996072001	ENDANG SRI RAHAYU, S.Kep.Ners
11759	1295	196702221988031004	ACHMAD SUHARMAN, AMK
709	7168	196607051992122002	BEDAH, S.Pd.SD
726	7169	196607052005012009	SURYANI, S.Pd.SD
742	7170	196607062002122001	MIMIN, S.PD
11760	1296	196702231989021002	UMAR MUSLIM
6730	1297	196702241992032005	RISMARITA BANJARNAHOR, SST
11761	1298	196703061989012002	HERLINA
11762	1299	196703121995032002	HELLY DANDY, S.ST
11763	1300	196703132007012009	HETTY SUHAENI
11764	1301	196703191994022001	drg. ETTA DARMAYANTI
11765	1302	196703212000031004	SUTIK ARIYANTO, S.Pd
11766	1303	196704051987031006	SUGIYARTO, SKM.,MKM
11767	1304	196704132007011019	CASMATARNESCI
11768	1305	196704162007011016	LASA
11769	1306	196704162008011003	MOH AWIN
6768	1307	196705081988032014	ESIH MUSTIASIH, A.Md.Keb
6772	1308	196705081990032007	SRI BUDI WALUYAWATI, SST
6777	1309	196705141993012003	MENDA SEBAYANG, SST
11770	14748	199110122025211095	INDRA KUSMAWANDI
6946	1351	196802141990032007	LILIS ASMANINGSIH, SST.Keb
11771	1316	196706121992032017	SOPIAH
6811	1317	196706222005012003	Ns. LELI WAHYUNI, S.Kep.
6831	1322	196707061987032004	Ns. NINING SRININGSIH, S.KP
788	7173	196607071992122002	NENENG SURYANIH, S.Pd.SD
804	7174	196607081992122001	N SAWIYAH, A.Ma.Pd
7773	1325	196707162005012006	KARTINI, AM.Keb
6848	1326	196707271990032006	ETI SUHETI, Amd.Keb
6851	1327	196707311987032001	ERNA ROSDIANA, SST
11772	1328	196708041988031006	ATA SUPRIYATNA
7084	1381	196805161988032004	LAELA, A.M.Keb.
868	7178	196607102003121003	SANAKA, S.Pd
6881	1334	196710151988032009	ERNAWATI, SST.Keb
6889	1336	196711031988032006	EMMAWATI, SST
11773	1337	196711041991031010	DEDI MULYADI
11774	1339	196711101989012003	NANI HERMANA LESTARI
7803	1343	196712151987032003	SUPRIATIN, S.Kep, Ners
6926	1346	196801041994032001	AGUS ASIAH, SKM
911	7181	196607112007012008	NENENG HARIYANTI, S.Pd.SD
925	7182	196607112007012019	UCU AMPERAWATI, S.Pd
11775	7183	196607121986101003	SARIPUDIN, S.Pd
953	7184	196607131992122001	CUCU KARTIKA, S.Pd.SD
7812	1348	196801111993032006	EMMA SUKMARIYAH, AMK
11776	1350	196802111988032002	ENUNG HERAWATI
7181	2685	198604022011012003	SUGIYARNI, A.Md.KG
6951	1352	196802192007012013	KRICER MATANIARI, S.S.T.Keb
6961	1354	196803041993032007	Ns. LASMA SIRAIT, S.Kep
6966	1355	196803051992032010	TETI NILAWATI, Am.Keb
11777	7185	196607131994121003	MADARIS, S.Pd
11778	7186	196607141988031007	SUHANDA
995	7187	196607141989022001	ARISMIYATI PURWATININGSIH, M.M
6980	1358	196803121989032010	ENI SUNDARI, A.Md.Keb
6986	1359	196803121998032001	SUHATI, S.ST
6617	1360	196803131991031010	AHMAD SURYADI, SKM.M.KES
6997	1361	196803211988032003	RINI WININGSIH, SST
6618	1363	196803311988032004	SITI SYURANINGSIH, AM.Keb
7009	1364	196803311991012001	ITA HERMAWATI, AMK
1011	7188	196607142007012012	ENIS YULIATI, S.Pd, S.Pd.SD
7016	1366	196804081989032010	YATMINI, A.Md.Keb
7021	1367	196804131989031007	WARID, S.KM
7026	1368	196804141989012002	YENI SUSIANI, AM.Kg
7032	1369	196804151991032009	NYI LILIH SOLIHAH, A.Md. Keb
11779	1371	196804211989032008	ENDAY SONDARI
7053	1373	196805041988032005	SRI ISWANTI, SST
7057	1374	196805041988032006	ELI HERNANINGSIH, SST
7060	1375	196805041989032007	HIJRAH SAFARJUNI, A,Md.Keb.
7065	1376	196805051991032014	TATI ASMARAWATI, A.Md.Keb
7840	1377	196805061988031003	KISAMUDIN, S.Sos
11780	1378	196805061991032011	FX HESTINA SAD NUGRAHENI, S.Sos
1026	7189	196607142007012014	Hj. LILIS  ZARMURO`ACH, S.PdI
2730	7302	196612052007011010	SOLU AMSOR, S.Pd.I
1377	7725	196803052006052001	DIAH SULISTYOWATI, S.Pd
1392	7726	196803052008011010	DASUKI, S.Ag
7094	1383	196806021993022002	Hj. MUIDA ROYANI, A.Md.Keb
7099	1384	196806061995032002	SRI SUTRIATI, SKM
7104	1385	196806091988032007	ASMI, S.Tr.Keb
11781	1387	196806241992032011	IDAH YUNIDAH, SKM, MM
7117	1388	196807101989032009	Ns. IDA KURNIATI, S.Kep.
7123	1390	196808041990032012	SURYANI, A.Md.Keb
7182	1406	196810281994032006	drg. RATNA SARI DEWI, Sp.KG
6623	1393	196808151993111001	MISKAM, S.Sos,M.Si
7137	1394	196808211991032003	UTIN JUM ATINI, SST
7864	1395	196808292014072002	NUR SUSWATININGSIH, SE
1375	7213	196608121986102003	JUBAEDAH, S.Pd
11782	14749	199204112025211100	AKHMAD ZAENI KAMAL ALKHUDRI
7148	1397	196809051997022002	Ners. TUTI WAHYUNINGSIH, S.Kep
7206	1411	196812142005011003	Ns. SUYONO, S.Kep
1406	7215	196608142007011011	DAMHURI, S.Pd.I
11783	14750	199601012025211127	ARYADILAH
11784	1401	196809201990031006	AHMAD SUHARDI
7167	1402	196809292003122003	AMILATI, S.Farm, Apt
11785	1404	196810211989032003	SITI ARYATI, A.Md.Keb
1421	7216	196608142007012008	ROHANAH, S.Pd.Fis
1467	7219	196608151995121001	HARTO, S.Pd
7187	1407	196811041991012003	MAYA RAMAYANTI, A.Md
7198	1409	196811181991032009	RINA ASHANI, Amd.Keb
1483	7220	196608152014062001	HETTI SUTIYAWATI, S.Pd
1496	7221	196608162007012008	PANCA KURNIASIH, S.Pd.SD
1512	7222	196608211994122002	MIAYAH, S.Ag
1528	7223	196608251988032008	YUYUN YUNINGSIH, S.Pd.SD
7211	1412	196812181989032002	DEDE DIAH NURMALA, A.M.Keb.
7216	1413	196901031998031006	ANTHONI TOGAR, SP.S
6631	1414	196901111996032003	ROPIKOH, SKM.,M.Si
11786	7224	196608282007012014	BAILIES INDRIANA, S.Pd.SD.
7233	1417	196901211997032004	BARITA ROSDIANA SIBUEA, S.Kep.Ners
7237	1418	196901271989122002	RIA SUTRIANI, A.Md.Keb
11787	1419	196902011992031017	EMAN DARUSMAN, S.SIT
7893	1420	196902042014072001	NOVI HAYATI, SH.
7251	1421	196902121992032010	SITI MUSRIAH, AMG
7267	1424	196902181990032002	SAMSIYAH, S.Kep
6633	1426	196903202003122003	dr. ENDANG WIDYASTIWI, M.MKes
3095	7326	196701062007012012	NURMALIAH, S.Pd.I
11788	7327	196701062008011001	HENDI SUHENDI, S.Ag
3125	7328	196701072007012011	LELI SULIARTI, S.Pd
11789	1428	196904021990031008	ALI MUSA, M.Si
6635	1429	196904052007011021	dr. MUH JUSRAN JUFRI, MM.Kes
11790	1430	196904121990032011	YUHANAH, AM.Keb
11791	1431	196904131991031007	JAMAN SETIAWAN
7298	1432	196904131999071001	dr. FAHRUL RAZI, Sp.An
3140	7329	196701102014072003	SUMIYATI, S.Pd.
11792	7330	196701121993072001	SUMIATI, S.Pd.SD
3170	7331	196701132007012005	ANAH JUHANAH, S.Pd.SD
11793	14751	199204272025211079	RIZAL BUNANI
7301	1433	196904151992022003	Ns. LAMBOK SIMANJUNTAK, S.Kep
7308	1435	196904201992022001	SUPRIANI, S.Farm, Apt
7314	1436	196904241995022001	KARLINA, SKM
3186	7332	196701151992022001	ULFIAH, S.Pd
3202	7333	196701172014062001	SUMIARSIH, S.Pd
3216	7334	196701181988092001	UCU KURNIATI, S.Pd
3233	7335	196701191992122002	RUSMIYATI, S.Pd.SD
3266	7337	196701201994022001	PIPIN SUKAESIH, S.Pd.SD
3283	7338	196701212007012010	DWI RIYANTI, S.Pd
3298	7339	196701251990031002	RAHMAT, S.Pd.
7336	1442	196905171990032007	LIES DIANA, A.Md.Keb
11794	1443	196905181993031008	FERI PRIATNA
11795	1444	196905221990032003	ENO KUSMAYANTI
6977	1869	197506082007012008	NURWIYAH, A.Md.Keb
7346	1445	196906121990032006	NI NENGAH ARINI, A.Md.Keb
7350	1446	196906121994032006	SUPIAH, A.Md.Keb
7364	1449	196906301994032010	HARTATI, ST
3314	7340	196701252007011006	DEDE CECE, S.Pd
11796	14752	199206272025211097	ANDI RAHMAN
7369	1450	196907051991021001	ABDUL PAKAR, SKM
7938	1451	196907061992021001	MISBAH, S.Kep
7378	1452	196907161989032005	N HENI HARYANI, A.Md.Keb
7387	1454	196908041991032015	SOLIHAT, SST
7604	1502	197005112014111001	dr. R. HANDAYA DIPANEGARA, Sp.AK
7392	1455	196908071992022001	MASLIHAT, AMK
7398	1456	196908081993031008	AGUS BUDI RAHARJO, ST. FT
7404	1457	196908102006042005	LOIDE SIMBOLON, AMK
6642	1458	196908111991032005	YETTY, SKM
11797	7341	196701271991031004	EKA WIJAYA
3360	7343	196702011986102002	MUHAYANAH, S.Pd
11798	7344	196702011988031010	SURYADI
11799	14753	199207072025211137	HUSNI MUBAROK
11800	1459	196808131989032013	LISTIAWATI, A.Md.Keb
7419	1460	196908141989112001	Ns. SAMITA GINTING, S.Kep
7422	1461	196908141990032007	Ns. ELI MARLINAH, S.Kep.
7431	1463	196908181992032010	OTIH ROHAYATI, AM.Keb
6643	1464	196908311993112001	SRI INDRIASTUTI WIDIYANINGSIH, SKM
7440	1465	196909011991032006	SRI PUSPITA SARI, STr.Keb
7454	1468	196909121993022002	PRI HELGA ISMIATI, SKM
7457	1469	196909241992032006	GUS YANTI, AMF
11801	7345	196702012000121003	SUPRIADI, S.Pd.SD, MM
11802	14754	199212192025211064	HARI SUBAGYA
7467	1472	196910072006042004	SITI ALIYAH, A.Md.Keb
6647	1473	196910101991031007	H. AHMAD SOBARI, SKM, M.SI
3404	7346	196702012007012016	SUPARTI, S.Pd.Mat
3421	7347	196702022007012012	SUMIYATI, S.Pd.SD.
11803	1474	196910171993031008	SARIPUDIN
7480	1475	196910221992032003	ELAND AISYAH, AM.Keb
7485	1476	196911141992032009	LAMIATI, SST
7489	1477	196911271990031004	INDRAWAN BUDIYANTO, SKM
7514	1483	196912302000032002	dr. MARHAENI SUDARMINI, Sp.THT, M.Si,Me
7494	1478	196911302014122001	dr. RATNA HANDAYANI, Sp.P.A.
11804	1479	196912041989031001	ROMI HARDIAN FAHMI
7506	1481	196912231993022001	RINI SUMARNI, SST
7509	1482	196912291995032003	Ns. MIEKE SUDARMIKA RAHAYU, S.Kep
7522	1485	197001112010012001	NURLENA, S.Kep, Ners
7527	1486	197001151991031005	W R HIDAYAT, S.Kep.Ns
7547	1490	197002131988112001	MAULINDA SADARI LUBIS, SST
6652	1491	197002131990031002	DADANG SYARIFUDIN, SKM, MM
1455	7730	196803072014082001	ROSLINA SIMATUPANG, S.Pd
1469	7731	196803081996031002	HAMBALI, S.Pd
1485	7732	196803082007012013	SITI SOLEHA, S.Pd
6654	1494	197003121991021002	IMAN BAHLAWI, S.KM, M.Si
7994	1495	197003261991032004	MARTALINA RISMAIDA, SKM, M.MKes
7574	1496	197004121990032004	TITIK SUKARTI, A.Md.Keb
7580	1497	197004191991012001	TITIN, S.SiT
1498	7733	196803092000031004	HUZAENI, S.Pd
1514	7734	196803092008012003	SITI NUR EUIS, S.Pd.SD
1530	7735	196803102000122001	PIAH SOPIAH, S.Pd
1544	7736	196803102007012016	MUNAWATI, S.Pd
11805	14755	199305202025211109	ADJIE HEIKAL USTMAN
7585	1498	197004211993012002	EKO ENI ASTUTI, AM.Keb
7588	1499	197005011993012001	MAIMUNAH, AMd.Keb
7593	1500	197005031994032008	NENENG GANTINI, S.Kep
1572	7738	196803112008012005	N. CAYAH, S.Pd
1587	7739	196803122008012008	SOBARIAH, S.Pd.I
6657	1503	197005121992031005	TOHA, SKM, M.SI
7620	1506	197006081991032004	TATI HILMIYATI, A.Md.Keb
7624	1507	197006111991032006	Hj. KARTIKAWATI, SST
1616	7741	196803132008012004	SUEBAH, A.Ma
1632	7742	196803142008011009	MUDALI, S.Pd
1647	7743	196803152000032005	DEDAH DJUBAEDAH, S.PD
7639	1510	197006192002122003	Dr. EDDY RIRIS ANITA TARIHORAN, MM.Kes
7642	1511	197006241994032005	NURHASANAH, S.ST
7646	1512	197006271990032001	ILMIYANI, A.Md.Keb
7657	1515	197007042006042010	SITI SAFA`AH, A.M.Keb
8018	1516	197007071994031007	WAESUL QURNI, AMK
8021	1518	197007211998031003	SUMARSONO, A.Md
10464	4269	197807072010011013	SAKUNI, SE
11806	1519	197007231991032011	LIN YU ROZANA ELLYAH, S.SIT
7674	1520	197007271992032005	NINA HASNIAWATI, A.Md.Keb
7681	2289	198003262014072002	INDAH RACHMAWATI SUSANTY, A.md.Keb
7686	1523	197008101991032012	DEDEH, SST
7687	1524	197008121992032003	YENY SAFITRI, Amd.Keb
7691	1525	197008151992032006	LINA HERLINA, AM.Keb
7694	1526	197008161994032019	Ns. RIAHTA BR SEMBIRING, S.Kep
7697	1527	197008171992032004	SUYATMI, AMKeb
11807	4284	196407241986031009	Drs. M SARIF HIDAYAT, MM
1662	7744	196803191991031005	TARIPIN, M.Pd
7705	1529	197009011990032003	EEN SETIANAH, SST
7708	1530	197009061997032006	Ns. ENRI SISWANINGSIH, S.Kep.
7713	1531	197009112007012016	dr. RAFIDYA INDAH SEPTICA, Sp.An
8039	1533	197009272002122004	KUSTRI RIMALAWATI, SKM
7723	1534	197010061996032002	MELIA AZANY, AMAK
1678	7745	196803201993021002	MOHAMAD TITOHARJO, S.Pd. MM
1693	7746	196803201997031005	JOHAN ANGGANA SEKAR, S.Pd
1709	7747	196803242005011003	MOHAMAD FARHI, S.Pd.I
1725	7748	196803262007012007	CARMI, S.Pd.SD
6662	1536	197010101991032016	NURHAYANI, A.Md.Keb
6591	1537	197010131995032003	Ns. IDA FARIDAH, S.Kep
6669	1538	197010131998032007	ARTI SITI MARIAM, S.Si
1737	7749	196803271990031004	MOHAMAD ASMAR, S.Pd
1753	7750	196803282008012008	NINING KURNIANINGSIH, S.Pd.SD
1768	7751	196803302008012003	Hj. KUKUN KURNIA, S.Pd.SD
1782	7752	196803311998022002	SARMARIA TAMBUNAN, S.Pd
6673	1539	197010141991032013	SASTRI, A.Md.Keb
6678	1540	197010142001122001	dr. RIKA OKTARINA RONY, Sp.A.MARS
6682	1541	197011141991032004	TUMINI, A.Md.Keb
7736	1542	197011142007012006	DINI SAFITRI, S.IP
6688	1543	197011242006042005	HUSNUL KHOTIMAH, A.Md.Keb
1812	7754	196804012007012017	ROHATIN, S.Pd
1824	7755	196804012007012018	YUNI ROHYANI, S.Pd.SD
1840	7756	196804012008012009	HALIMATUSSADIYAH, S.Pd
1856	7757	196804012008012011	AI IRMA NURHAYATI, S.Pd.SD
6691	1544	197012151991032008	DEVIYANI ISHAK PAUDI, AMKL
6700	1546	197012221991032004	NURBAETI, SST
1871	7758	196804012014061001	NASRULLAH, S.Pd.I
1886	7759	196804021991032012	NAYI MUNARI, S.Pd.SD
1901	7760	196804032008011010	RIMIN, S.Pd
1917	7761	196804041992022001	SARPIYAH, S.Pd
6712	1549	197101091993032008	PURNAMAWATI HASUGIAN, AMKeb
6717	1550	197101101993022002	MARSUNAH, SST
6726	1552	197101112000121001	Dr. SAHAT ARITONANG, Sp.S
11808	6022	196304181983052005	ROSMANAH, S.Pd
6593	1553	197101172006042001	YANUASTUTI SURTININGTYAS, S KES
6596	1556	197101271992032005	EVI RUFAIDA, S.S.T, M.Kes
1932	7762	196804041998022003	ELLY SULISTIAWATY, S.PD
1965	7764	196804051988092001	MAKIYAH, S.Pd.SD
11809	7765	196804052007011022	WALUYO, S.Pd
11810	14756	199307292025211070	RIANSYAH PUTRA
6748	1557	197101311992032006	HANDAYANI, AMK
6751	1558	197102031992032004	FARIDA HARIATI, SKM
6754	1559	197102041991032004	Hj. ATMI, S.S.T
6756	1560	197102101991032005	DEDEH RUMAESIH, AM.Keb
6947	1607	197111032003121004	YUDI MURDIANTO, S.Si, MM. Apt
6761	1561	197102152009022001	dr. ARIANI INTAN WARDHANI, SP.PD
6765	1562	197102252014111001	dr. FAJAR BUDIONO, Sp.P.
6778	1565	197103172005012006	SUPIYAH, A.Md.Keb
1995	7766	196804052007012020	IDA FARIDA, S.Sos
2008	7767	196804071990031009	HADI MULYADI, S.Pd
2022	7768	196804072007012023	ROHANA, S.Pd SD
2038	7769	196804081990032003	AMSIAH, S.Pd
11828	14761	199411142025211062	SAEPUDIN
11811	7770	196804082008012004	SALEHA, S.Pd.SD
6787	1567	197103262007012006	IIS AISAH, S.S.T. Keb
6603	1568	197103271991032002	Hj. WIWIN WINDIANINGSIH, SH. M.Si
2068	7771	196804082008012005	SITI SURYANAH, S.Pd.SD
2083	7772	196804082008012006	ROHANAH, S.Pd
3237	8359	196911082008011005	Drs. ENCEP SAEPUDIN, MM
6808	1572	197104131992032007	ANSORIYAH, A.Md. Keb
6812	1573	197104201993012002	MAMAY SUMARNI, AM.Keb
11812	1574	197104211992032007	SULASTRI, AMG
6819	1575	197104271995032004	Ns. NI NYOMAN SARIYANI, S.Kep
2522	7800	196805052014062001	MUZANAH, S.Pd
2538	7801	196805062014062001	IDA FARIDA, A.Ma.Pd.SD
6822	1576	197104281995031002	Ns. JAJA ZARKASIH, S.Kep
6836	1579	197105221991032004	TRIMIYANTI, SST
7082	1892	197508272007012005	MASRIPAH, A.Md.Keb.
6841	1580	197105281991032006	MULYANAH SRI RAHAYU, S.Tr.Keb
6845	1581	197105291992032004	JUHRIAH, S.S.T
11813	1582	197105311992032003	Hj. RUSMIATI, A.Md.Keb
6852	1583	197106011993022001	HOTMARULI SARAGIH, SST
7061	1631	197202222002122003	ANCEU MINI SUNDARI, SST.Keb
6860	1585	197106131992031003	MUHAMMAD NUR, SGz
6607	1586	197106161991021001	KADARUSMAN, SKM,MM.KES
7784	1587	197106172010012003	SITI WAKHDAH, S.H.
6608	1588	197106252006041015	SAYUTI, SKM
2553	7802	196805082008012004	SARMANAH, S.Pd
2568	7803	196805091993012002	SUNAWIYAH, S.Pd.SD
2597	7805	196805101992032010	SAPNAH HENDRIYANTI, S.Pd.SD
6609	1589	197106301992031003	DEDEN SUHARYA, SKM.,M.Si
7786	1590	197106301994031004	DIDI AMRI, AMK.An
7787	1591	197107012014071001	KAMAL SAFARI, A.Md.Kep
6627	1655	197207041992031005	H. RASIDI, SKM, MM.Kes
7790	1593	197107052005011009	dr. MUHAMMAD YOSERIZAL, Sp. THT-KL
11814	1594	197107072003122005	TITIN SUPRIATIN, SST
7796	1596	197107241991032005	IMAS NAHDATUL MUSLIMALIA S, MMKes
3023	7833	196806082007012019	KUSTINI, S.Pd.SD
3038	7834	196806091994021003	EDI SUKANDI, S.Pd
3054	7835	196806102007011023	HOLIL, S.Pd.I
4695	7836	196806121992122002	CUCUM SUMAINAH, S.Pd.SD
6906	1597	197107281991032002	R TATI HARYATI, SKM, M.Si
6911	1598	197107291998032004	ENKARYA IKA, A.Md.Gizi
6922	1601	197108152003121002	MOHAMAD RIFKI MS, MARS
11815	1602	197108172014072001	AGUSTIAWATI
11816	7837	196806122007012031	HAYATI NUPUS, S.Pd
6615	1603	197108301991032005	ANI MULYANI MAHBUB, S.S.T.Keb, M.Si
6933	1604	197109232014122001	dr. MARTHA SAULINA, Sp.KK.
11817	7838	196806122007012032	SITI MAISAROH
3254	8360	196911101990031009	TITIB HATIB, S.Pd.SD
4372	8688	197010012008012011	RUSNANI, S.Pd SD
4384	8689	197010021990092001	SOPIAH, S.Pd
4399	8690	197010021997031005	SAMTO, A.Ma
6952	1608	197111051993012002	ELA SRI MULYANI, SST
6967	1611	197111272007012007	LUSIA NUNIK SRI WAHYUNI, AMd.Keb
6976	1613	197112032002122004	dr. RATNA ASIH SRI RAHAYU, M.Si
3548	7867	196807111991032007	TITIN SUHARTINI,  A.Ma.Pd
11818	14757	199312092025211062	DEPI HIMAWAN
6981	1614	197112081994032003	LISMARNY SINAGA, SKM
6992	1616	197112142014112001	dr. MELFA LAMRIA BERLIANA LUMBANTORUAN, Sp.S
7820	1617	197112192006042008	TITA MASITOH, A.Md
11819	1618	197112192014111001	dr. SYAFRIZAL ABUBAKAR, Sp.BS
11820	14758	199404042025211143	NURHANUDIN
7004	1619	197112281995031001	ASEP DADI, S.Kep
7010	1620	197201051995031002	MUHAMAD SUKRON, SST
7014	1621	197201082008012006	ZUCHRA ADIBA, S.S.T
7022	1623	197201171992021002	RUSBANDI, S.ST
6619	1624	197201302006041009	dr. ACHMAD MUCHLIS, MARS
7033	1625	197201311993012002	SARTIKA, AM.Keb
7164	1657	197207222014072001	SITI CHOLIFAH, A.Md.Keb
7041	1627	197202041992032006	ZULIS AINI, A.Md.Keb
7048	1628	197202072006042014	dr dr. SALMAWATI, M.K.M
7058	1630	197202221996032004	BETI PRIHANDINI, Am.Kep
3581	7869	196807112008011006	MULYONO, S.Pd
3597	7870	196807121992021001	LIMIN, S.Pd
3614	7871	196807131992122001	MUNSIPAH, S.Pd.SD
11821	14759	199406262025211102	ASEP ARIYANTO
11822	1632	197202262007011008	MUHAMAD SOBARI ADNAN, S.Sos. M.Si
7067	1633	197203052010012004	MARINI, AMd.AK
6621	1634	197203291992031003	MAD YUSUF, S.IP
11823	1706	197303181994032001	ERMAYANTI
7081	1636	197204042007012012	MASRIYAH, AMKeb
7085	1637	197204061992032006	HERNANI, SST
7090	1638	197204071994031004	NYOMAN SUDIANA, SKM
7095	1639	197204071998032003	NUR AFRIANTY MALA, AMK
7100	1640	197204111995032002	INDIRA WIETDATY, S.Farm., Apt
3628	7872	196807132005012009	SUMARMI, S.Pd.SD
3645	7873	196807142008012009	ANIS, S.Pd SD
7105	1641	197204152014071001	SUHADI, A.Md.Kep
6622	1644	197205062003121002	ADE DAHYANI, SKP
7854	1645	197205091995031003	ADE YUDI FIRMANSYAH, S.Kep, MH
11824	1646	197205101993012003	SANI
3660	7874	196807151991022001	SITI SAROH, S.Pd
3674	7875	196807151991031009	AKHMAD YANI, S.Pd.SD
3691	7876	196807152007012027	KOMARIAH, S.Pd.SD
3708	7877	196807152008012016	AI YUNAENI, S.Pd, M.Pd
11825	14760	199408172025211124	FAISAL BAEHAQY
7130	1648	197205242014111001	dr. NUGROHO, Sp.AN
11826	1649	197205261995031003	M A JUANDA
7138	1650	197206041998032005	ENDANG SRI SUGIYARTI, AMa.Kes
6624	1651	197206141994032002	DUROTULLAELIYAH, S.IP, M.Si
11827	1652	197206191995032003	SRI SUPIYATI, A.Md.Keb
6625	1653	197206291992031002	CECEP BUDIMAN, SKM, MMKes
7152	1654	197207031996032002	SITI HODIJAH, A.Md.Keb
7168	1658	197207222014111001	dr. KUKUH WIBOWO KUSTARTO, Sp.O.G
7876	1660	197207311997031004	DAPOTMAN SARAGIH, SST
7441	1721	197305192007012005	NENENG KUSNIAWATI, AMKeb
3723	7878	196807162008012007	JASMITA, S.Pd.SD
7183	1662	197208161991032002	SITI KHOTIMAH, AMKeb
7188	1663	197208191993012001	PARTINI, A.Md. Keb
7193	1664	197208212007012010	NINGRUM SOLIHATI, STr.Keb
7199	1665	197208241992032004	DARWATI, AMd.Keb
7204	1666	197208281994031010	AHMAD GOJAJIH, AMK
7481	1731	197307141993022003	SITI MARYAM MUAWANAH, SST
7217	1669	197209292007012007	SUZANNA, S.Tr.Keb
7220	1670	197210031992032006	EDOH HUMAEROH, AM.Keb
3740	7879	196807172008011007	JULI PRASETIYO, S.Pd
3710	8389	196912101990032007	TUTI ATIKAH, S.Pd
11829	14762	199505102025211091	AJIE TAUFIK ISMAIL
7231	1672	197210192014112001	dr. YANTI RIA, Sp.THT-KL
7234	1673	197210201993022003	SUMIYATI, SST,M.Kes
7238	1674	197211011991032001	YUNARNI, A.Md.Kep
7242	1675	197211041993012002	SITI AMINAH, A.Md.Keb
7600	1757	197402022002122002	dr. WIJAYANINGRUM, Sp.M
11830	14763	199508282025211097	ROMI FADZARIYANA BAHRI
7894	1676	197211062005012007	WIWI SUYANTI, SE
7252	1677	197211091993012001	NURIAH, A.Md.Keb
7259	1678	197211141992032001	SUSAN NILAWATI, SST
7621	1762	197402262005012007	FABRIAH EL QORI, AMd.Keb
7898	1680	197211232009122001	dr. VIVIEN MARYAM, Sp.PD
6634	1682	197212061997031003	HENDRO SUBROTO, SKP, M.A.R.S
11831	14764	199510282025211081	ANDRE PRIMA RAFSANJANI
7283	1684	197212101992032005	SITI JUBAEDAH, SST
7288	1685	197212162002122003	LELY LUSIANAWATI, SKM
7905	1687	197212231994032007	DEFFIE KOMALIG, S.IP
3725	8390	196912101991032010	NURMU`MINAH, S.Pd
3742	8391	196912102007012013	NURHAYATI, S.Pd
11832	8392	196912102008012013	SUWATI, S.Pd
7907	1688	197212262006041009	PIRMANSYAH, S.Kep
11833	1689	197212281992032005	RINI INDRIWIYATI
7304	1690	197212281992032006	HANI NUGRAHA, S.ST.Keb
7309	1691	197212312014072004	UMI ERIKA, AM.Keb
3773	8393	196912102014072001	RAUDLAH, S.Pd.I
3789	8394	196912112008012013	MARWIYAH, S.Ag
3805	8395	196912121998022002	UMARDIYAH, S.Pd
3821	8396	196912122008012011	Hj. IDA MULYANAH, S.Pd
7320	1693	197301141993012002	SITI KUSTIANAH, A.M.Keb
7920	1695	197302082014072002	EHA JULAEHA, A.Md.Kep
3835	8397	196912132002121003	SHOLIHIN, S.Pd.SD
3850	8398	196912132007012007	RINA MARDIYAH, S.Ag
3865	8399	196912152007012008	ENONG MUFTIAH FITHRIYANTI, S.Pd.I
7330	1696	197302112007012005	MASLIYAH, A.Md.Keb
7923	1697	197302131992032003	FERA YUHASNITA, A.M.Keb
7927	1698	197302162014072001	MASIH, A.Md.Kep
7340	1699	197302172014121001	dr. ILHAM AHMADI, Sp.PD
11834	14765	199511212025211070	IPEN ABDUL KHOLIK
7344	1700	197302181993012001	KOMARIAH, AMd.Keb
7347	1701	197303062003122003	EUIS SULASTRI, Am.Keb
7351	1702	197303101993012002	MARWATI RAHAYU, S.S.T
11835	1703	197303121993012002	MUSMIROH DIAH MUSSY RAHMAWATI, S.Tr.Keb
7360	1704	197303151992032006	PERISWATI, Am.Keb
7365	1705	197303171993012003	SUSILAWATI, A.Md.Keb
11836	14766	199512112025211072	AGUNG RIANTO
7379	1708	197303242006042003	DELISNA ROZA, S.Si., Apt
6641	1710	197304011994031005	SUPARMAN, SKM
7405	1713	197304161992032003	IYAM NURSYAMSIAH, SST.Keb
7409	1714	197304222014112001	dr. WIEKE FERRANIZA, Sp.M
7415	1715	197304252007012010	Hj. TINTIN SULISTIYOWATI, S.ST
7106	1897	197509252007012006	RUKIAH, A.Md.Keb
7423	1717	197305111997032004	ATEUNG, S.ST.
7427	1718	197305162007012005	YAYAH ROSIANA DEWI, S.S.T
7432	1719	197305171994031007	KHAERUDIN, S.Kep
3898	8401	196912162008012005	NURYANAWATI, S.Pd
3914	8402	196912172008012005	NGATINAH, S.Pd.
3930	8403	196912181991031003	YEDI SUCIADI, S.Pd
11837	1724	197306091997031002	YANTO, AMK
6646	1725	197306121993022005	JUNIARSIH, AMKeb
7459	1726	197306171993032001	ADE REZEKI, SST., M.Kes
3961	8405	196912222009022001	ZULWITRI, S.Pd
3992	8407	196912252007012011	KUSWINARNI, S.Pd.M.Pd
7464	1727	197306241992032003	KENYO AYU YUNIASTANTI, AM.Keb
7468	1728	197306261992032002	RINA RISTIYANI, S.Si.T
7472	1729	197307061993022004	NURHAYATI, A.Md.Keb
6648	1730	197307091994031004	GANI MUSLIM, SKM
7111	1898	197510052010012001	HIRA KUMALADEWI, A.Md.Keb
7490	1733	197307301993012001	Hj. IDA HUMAIDAH, SST.Keb
7495	1734	197308011998032007	HENNY, S.Kep.,Ns
7500	1735	197308101993022004	MAPRUDOH, S.SST
6649	1736	197308101997032002	SRI LESTARI, M.K.M
7510	1738	197308242007012003	ELIAH, S.S.T
7515	1739	197308242008012005	NURLAELA, SST
6752	1814	197410261993022001	RIKA ROSTIKA RAHAYU SYACHRONI, SKM
7519	1740	197309022003121004	NANDANG SUGIARTO, AMK
7982	1741	197309111997031004	NANA SURYANA, SKM
7528	1742	197310012014062003	NYI ASIH SULASTRI, A.Md.Rad
7533	1743	197310182014112001	dr. NILA AYU DELIANA FITRI, Sp.A
6817	2342	198012042011011002	DAMAN HURI, Am.Kep
7539	1744	197310252007012005	SUPRIHATIN, AMd.Keb
7544	1745	197311042008012003	HELMI MULIANI, SST
7548	1746	197311081993012001	NETI TIRIANA, AMd.Keb
7550	1747	197311281993022001	YULI HARIDA, AM.Keb
6820	2343	198012232010012008	KURNIA TRI APSARI, ST.FT
4008	8408	196912252008011005	AHMAD RIPAI, S..Pd.SD
4039	8410	196912272008012006	YUYUN YULIANTI, S.Pd
7560	1749	197312041997032004	RINA DIANA, SKM
7565	1750	197312051998032004	YANTI NURHAYATI SUSANTI, S.Kep
7569	1751	197312201993012001	NANA RAUDATUL JANAH, A.Md.Keb
4065	8412	196912301992122003	SITI RUMSIAH, S.Pd
4080	8413	197001012000122006	PATMAWATI, S.Pd
4095	8414	197001012007012036	CICIH MIHARSIH, S.Pd.I
7581	1753	197312271993012003	AAN HANDAYANI, Am.Keb
7998	1755	197401252014071001	HIDAYAT, A.Md.Kep
7594	1756	197401272001122002	DWI SETIA NINGRUM, AMPK
4111	8415	197001012008012039	IIN JANUARSIH, S.Pd.SD
4126	8416	197001021991031008	SUKARTA, S.Pd
11838	14767	199603082025211074	EGI NURAZMI RAHMAN
6656	1758	197402101996031007	TUBAGUS BISRIN NAZMUDIN, SKM. M.Kes
8001	1759	197402151994051001	ADE SAPUTRA, AMK
11839	1760	197402171993012001	DIAN NURYATIN, A.Md.Keb
8005	1761	197402202010012005	YAYAH NUR HUMAIROH, A.Md.Kep
4157	8418	197001022008012012	ELI PUSPA NINGSIH, S.Pd
4172	8419	197001032007012012	TUTI YANAH, S.Pd
4188	8420	197001032008011007	ASMAN, S.Pd
11840	1763	197403032006042027	drg. FARAH SEGEIR
7630	1764	197403042014071001	AHMAD GOJALI, A.Md.Kep
7634	1765	197403262007012008	Hj. YULYANI, S.Tr.Keb
7640	1766	197403271995032002	CICIH SETIASIH, SE
11841	3535	196401052003121002	Drs. IWAN YANUARSA
7643	1767	197403282007012007	DEWI KARTIKA, S.S.T
7655	1770	197404182003122005	Hj. ELIS SUNARTI, A.M.Keb,S.KM
9148	3717	198103172008011002	ARI MARGO PURNOMO, ST, M.Si
7658	1771	197404191995032001	ENDANG MULYANI, SKM
7665	1773	197404262009021002	INDUN HARYANTO, AMD.KL
7668	1774	197404271994032002	Ns. INING SUPRIHATINI, S.Kep
7672	1775	197405022009021002	EDI SUHAEDI, S.Kep
11842	14768	199603112025211070	REDHO ALFATHIRI
7675	1776	197405042002122003	WATI, S.S.T.Keb
7679	1777	197405081997032002	YENI MARYANI, AMK
7688	1780	197405142009121001	dr. MAKHMUD JUMHUR, Sp.OG
4203	8421	197001042008012011	RISMALAWATI, S.Pd. SD
4218	8422	197001042014072001	ERNIH, S.Pd.SD
4233	8423	197001052008012019	EPONG FATHONAH, S.Pd.
7695	1782	197405182006041009	AHMAD BADRI, A.Md,Kep
7698	1783	197405212009022001	SOBRIAH, AMK
7702	1784	197406032005012011	HENNY AMIRUDDIN, Am.Keb
7714	1787	197406101995032003	ENUNG HARYANI, SST
7717	1788	197406212002122002	BADRIAH SUSILAWATI, S.S.T
7719	1789	197406221995032002	Ns. SRI BAYUNINGSIH, S.Kep
7724	1790	197406242007012011	TATIK NURDIANINGSIH, A.Md.Keb
6679	1796	197407072014072001	YULIE YULIANTI, A.Md.Kep
6683	1797	197407142007012019	MULISDA MARDIANTINA, AM.Keb
7737	1798	197407172003122003	JUMIATI MARANNU, S.Kep
6689	1799	197407172007012013	TUTI KHOIRIAH, A.Md.Keb
6692	1800	197408021993032002	IDA EKA FARIDA, S.Kep.Ners
7743	1802	197408062014072001	RUSMINAH, A.Md.Kep
11843	14769	199603182025211053	CANDRA CAHYADI
6713	1805	197408212006042012	SITI CHOIRUL HIDAYAH, A.Md.Keb
6723	1807	197408272006042005	ARY DWI LESTARI, S Si, M.Farm
6727	1808	197409052002122001	LOMRAH, S.ST
4262	8425	197001072008011005	SUHERLAN, S.PD.I
4292	8427	197001092008012003	ROSMAWATI, S.Pd
4308	8428	197001102008011011	ANSORI SAPIAN ZENNUR, S.Pd
6594	1809	197409101995031003	MOCHAMAD BACHTIAR, SKM, M.Si
6735	1810	197410152008012015	FITRAWATI, A.Md.Keb
6740	1811	197410162009021001	HARIYADI EKO PUTRO, AMK
6749	1813	197410241994031003	ALDI TRIA SANDI, SKM
11844	14770	199605052025211101	AHMAD JALALUDIN
6598	1815	197410272007011007	dr. HENDRA TARMIZI, MARS
6757	1816	197410282008012005	DEWI WAHYU FITRIANY, A.Md.Keb
11845	3739	196107061982031010	KARNAYANA, S.Sos, MM
11846	1820	197411032002122003	RAHMIYATI THAMRIN YASIN, S.ST
6779	1821	197411032007012004	YULIYANTI, A.Md.Keb
6794	1825	197412102006042026	TETI IMPRESIA BANGUN, A.Md.Keb
6799	1826	197412182002122003	RAODATUL JANAH, A.Md Keb
6804	1827	197412232007012008	SARJIYATI, A.Md.Keb
4324	8429	197001121999031006	NURSAMSUDIN, S.Pd
4339	8430	197001132000031005	ADE MAHPUDIN, S.Pd
11847	8431	197001151996031003	DEDI SUHENDI
11848	14771	199605162025211080	INDRA RIAN SYAH
6809	1828	197412232014111001	dr. EDISON YANTJE PARULIAN SARAGIH, Sp.P.D.
6813	1829	197412302007012009	SRI KURNIASIH, AMdKeb
7766	1831	197501042014061002	ASSYRRI YAVIT, A.Md.Kep
4371	8432	197001152007012014	ARDIANI, S.Pd.SD
6823	1832	197501052002122011	EULIS IKEU HIKMAWATI, S.S.T
7771	1834	197501172003122003	YULIAN RAHMADINI, S.Si, Apt. M.Si
6842	1836	197501272009022001	YUNENGSIH, AM.Kep
8803	2892	197604242010011010	ARRY ARFIN, S.IP.
6853	1839	197503042005011008	UJANG SUPRIATNA, A.Md.Kep
7780	1840	197503042014072001	YATI MULYATI, A.Md.Kep
7782	1842	197503111998031008	KASMIR KASA KABOSU, A.MK
6868	1843	197503152006041005	DEDE, A.Md.Kep
11849	8433	197001152008011008	ASMARA, S.Pd.SD
4398	8434	197001162007011008	NURDIN, S. Pd.I
4413	8435	197001192014062001	ETI SUKMAWATI, S.Pd
4430	8436	197001202010012001	DIAH NURHAKMALIAH, S.Pd
6873	1844	197503152009022002	IYUS YUSIANA, AMK
6877	1845	197503202005012006	IDA FARIDA ARIANI, AMd.Keb
6882	1846	197503241997022001	MORIA RO HYMNE SARUMPAET, A.Ma.A.Kes
6887	1847	197503242007012005	ISNAWATI, SST
4445	8437	197001231999032003	BRANTI FAJARINI, S.PD
6894	1849	197504052007012005	BADRIAH, S.Tr.Keb
4460	8438	197001232003122004	SITI JULAELAH, S.Pd. SD
11850	8439	197001272008012005	SRI MAMI, S.Pd
4491	8440	197001302007011006	MOHAMAD LOMRI, S.Pd.I
12285	6582	196411301986101004	MADSURI
11851	14772	199607092025212076	YUANITA PURNAMA
6916	1855	197504192014071002	SALEH GUNAWAN, A.Md.Kep
6614	1857	197504281995031001	IYAN APRIYANTO, SKM
4508	8441	197001312014062001	ROSITA DALIMUNTHE, S.Pd
4524	8442	197002011994121002	YUDI RUDIANA, S.Pd
6934	1860	197505122007012014	BALGIS, Am.Keb
6943	1862	197505142007012007	HENALUSTI, S.Tr.Keb.
6616	1864	197505292002121005	dr. FERRY IRWANSYAH, MARS
11852	1867	197506012014112001	dr. FASTRALINA M, Sp.A
6982	1870	197506102014122001	dr. NIKEN WULANDARI, Sp.K.K.
6993	1872	197506172002122003	EPIH YUTILAWATI, A.Md.Keb
7823	1874	197507061997031001	JOHAN JOHARI, A.Md
7005	1875	197507062014082001	SRI RAHAYU, AMD.Keb
6879	2357	198103272010012005	LEDI DIANA LUMBAN GAOL, AMK
7023	1879	197507202009021001	MANOTAR PARHUSIP, AMK
7027	1880	197507212007011018	SURDIYAT, A.Md.KG
7034	1881	197508032006042003	MEMAS MASITOH, A.MAK
7037	1882	197508062009022001	MELLY GUSTIANTI, AMK
4539	8443	197002011994122004	NENGSIH, S.Pd
4554	8444	197002012007011017	UCUB SUBANI, S.Pd.
4570	8445	197002022008012014	LENI LISDIANI, S.Pd
4585	8446	197002031991031008	MULYADI, S.Pd
7042	1883	197508102010012003	ROSMAINI, AMG
7049	1884	197508112014072001	SUCI RAHAYU, A.Md.Kep
7054	1885	197508132014072001	FIRMAYANI, A.Md.Kep
6620	1886	197508152010012009	dr. UMIE KULSUM, MM
7062	1887	197508152014071001	MOHAMAD NURHAYADI, A.Md.Kep
7837	1888	197508171994031001	DWI AGUS SETIABUDI, SKM.,M.Epid
7068	1889	197508172009021004	AGUS TUSNA, AMF
11853	1891	197508262014072001	CARSITI
4599	8447	197002032007011012	DIBYO ANTORO, S.Pd
714	8448	197002041999031007	SAEPUL HADI, S.Pd.SD
730	8449	197002052007011015	NANDANG SULAEMAN, S.Pd
745	8450	197002052008012021	HAMIMAH, S.Pd.SD
11854	14773	199607202025211079	ARIP
7091	1894	197508311995032002	TATTY SETIAWATI, AM.Gz
7096	1895	197509012008012005	WIWIT PRIHARTINI, Am. Keb
7101	1896	197509172007012007	HERAWATI, A.Md.Keb
761	8451	197002072007012012	LELI MUTALALIAH, S.Pd.SD
777	8452	197002072008012007	RUSMINAH, S.Pd
792	8453	197002081990031003	TOYIB, S.Pd
809	8454	197002092014061001	ASEP MAHMUD, S.P
7850	1899	197510062010012004	NUR AIDA RIYANI, SE.AK
7851	1900	197510102014062002	DJUWARSIH, A.Md.Keb
7120	1901	197510122014121001	dr. OKTAVIAN IRAWADI PURBA, Sp.O.T.
7124	1902	197510312012122002	EFI TRISNOWATI, AmKeb
7128	1903	197511062006042012	ROMIDAWATI, A.Md.Keb
825	8455	197002102008012009	JAROH, S.Pd
7131	1904	197511102007012019	HENI NURHASANAH, SST.Keb
7139	1906	197511191997031001	ANDRI, S.Kep. Ners
7142	1907	197511282010012002	SRI MULYATI, A.Md.KI
840	8456	197002112008011007	AMIR SAPARI, S.PD.I, M.M
857	8457	197002122014061002	ABDUL MUHID, S.Pd
872	8458	197002132007011008	AMIAH, S.Ag
886	8459	197002132007012013	MAMAH, S.Pd
901	8460	197002132008012006	SIAM SUGIARTI, S.Pd
7868	1909	197512102014072001	HENI INDRIENI, A.Md.Kep
6626	1910	197512122007012019	A IDA WULANSARI, S.SOS
7157	1911	197512142009022001	KRISTINA SUPRIYATI, S.Kep.,Ners
7327	1951	197605252009021001	DEDI SUPRIADI, AMK
7162	1912	197512252009022002	RIMA YUNIARTI, AMK
7165	1913	197512302006041002	dr. ARIF SULISTIYO, Sp.OG
7331	1952	197606022008012011	HERLIYANTI, AMd.Keb
7179	1917	197601092008012005	SUTIANAH, A.Md.Keb
7189	1919	197601171997032002	MARTUTI RAHAYU, SST
7200	1921	197601202011011001	SYAEFUL BAHRI, A.Md.Kep
7881	1922	197601262009022002	ELITA SARI HUTAPEA, AMK
7883	1923	197601292014062004	SULASTRI, A.Md.Kep
7213	1924	197602062009021001	AHMADIYON, AMK
706	7880	196807211988032004	Dra. TINI WARTINI, M.Si
7226	1927	197602122010011009	MULYADI, A.Mk
11855	1928	197602192011011001	dr. TOMI RIDA KUNCORO
3787	7882	196807221993012002	LELI KOMALASARI, S.Pd.SD
3803	7883	196807222007012010	SITI NURAIDAH, S.Pd.SD
3819	7884	196807242005011007	EMBAK BAHROWI, S.Pd
7239	1930	197602262009022004	INDAH YUANNA, AMK
7247	1932	197603052010012006	Ns. ENI PRIHATI, S.Kep, Ners
7253	1933	197603072002122004	USNIAH, A,Md,Keb
6763	2073	197708032005012004	SENENG WAHYUTI, A.Md.Keb
7895	1934	197603082000031006	GUGUN GUMELAR, SKM
7264	1935	197603112005012006	RIRIN ARYATI, A.Md.Keb
7268	1936	197604062014072002	EUIS LAELA BADRIAH, A.Md.Kep
7272	1937	197604082009021001	MOH.ACHYAD, AMK
3833	7885	196807252008012005	WASMIYATI, S.Pd
3848	7886	196807262000122002	N SITI JUHAERIAH, S.Pd
3864	7887	196807262000122003	YAMTINI, S.Pd.SD
3880	7888	196807312007012006	MULYATI, S.Pd
11856	14774	199609012025211052	RAY ANUGRAH
7275	1938	197604152012122001	NENENG LATIFAH, Am.Keb
7284	1940	197604161997021001	SUGIO, SKM
7289	1941	197604232014071001	MOCH. CHOTIB, A.Md.Kep
11857	2991	196103132007011001	DASUKI
7294	1942	197605032009022003	SITI ZAKIYAH, AMK
11858	1943	197605042007012010	MARGARETA, AMd.Keb
7299	1944	197605072002122004	SUDARSIH, SST
7305	1946	197605132014072001	SAIDAH, A.Md.Kep
7316	1948	197605152010012005	DEWI RESTUNI, A.Md.Keb
7321	1949	197605192006042010	MURTAPIAH, A.Md.Keb
7918	1950	197605222003122004	GUN GUN GONIAH, S.IP
7974	1992	197609302014062001	ENDANG KRISTIANAWATI, AMK
7341	1955	197606072002122006	NS. SRI UMBARAWATI, S.Kep
7929	1956	197606082014062002	JAMANAH, A.Md.Kep
7348	1957	197606091997032003	Ns. TATI SAPITRI HANDAYANI, S.Kep,Ners
7352	1958	197606132006042005	SUSI WAHYUNI, AMK
3896	7889	196807312008012007	ROFIKOH, S.Pd.SD
3912	7890	196808012002122001	SITI NURLAELAH, S.Pd
3928	7891	196808012008011006	SUPIYANI, S.Pd.SD
3943	7892	196808012008011007	SIBLI, S.Pd.
11859	14775	199609222025211056	AHMAD
7356	1959	197606152000031004	JAENUDIN SAPUTRA, S.Kep.M.Kep.
7936	1961	197606212014072002	YUNI HUNAINI, A.Md.Kep
7370	1962	197606242008012011	CICIH YUNENGSIH, A.Md.Keb
7326	2462	198208012009022002	TITIK AGUSTIN, AMK
7374	1963	197607012011012001	SITI KUSMIATI, A.Md.Kep
7939	1964	197607012014072002	ENDANG SUBEKTI, A.Md.Kep
7384	1965	197607132007012014	AI RAHMAWATI, AMKeb
7388	1966	197607162007012009	TUTI SOBARIAH, AMd.Keb
3959	7893	196808031990031008	RUSNADI, S.Pd
3975	7894	196808032007012017	ROHIYAH, S.AG
3990	7895	196808042008012014	RUKIAH, S.Pd
4006	7896	196808051990031012	ILI, S.Pd
4020	7897	196808051991031010	SYAEPUDDIN, S.Pd
7393	1967	197607181998031007	PEPEN SUPENDI, S.Sos
7400	1968	197607182008012005	YULIANI, A.Md.Keb
7406	1969	197607232009022001	NINA ROHDIANA, S.Si, Apt
7410	1970	197607252002122003	RINENG GANINGSIH, AMKeb
6878	2101	197712032008012009	MULYANI, AMd.Keb
7421	1972	197607272014072003	YULIANA, A.Md.Keb
7424	1973	197607312009022002	INDARTI, AMK
6883	2102	197712042002122005	RULEM SAGITA, SST
4337	7918	196808172008011009	AGUS SUPRIATNA, S.Pd
7433	1975	197608072003122005	INE SUSILAWATI, AM.Kep
7437	1976	197608142009022002	SUYATMI, AMK
6644	1978	197608182010012003	dr. YEKTI WULANDARI AGUSTINI, M.A.R.S
4354	7919	196808182007011020	Drs. RIDWAN, S.Pd
4369	7920	196808182007012020	NANI, S.Pd
4382	7921	196808182007012021	NGATMINI, S.Pd.SD
4396	7922	196808182008012012	KOMINARI, S.Pd.SD
11860	14776	200310242025211009	BINTANG BATARA RAMA PUTRA
6645	1979	197608202006041012	H. SYAMSUL, SKM. MM.Kes
7957	1980	197608202014072001	TITIN SUPRIATINI, A.Md.Kep
7458	1981	197608232008012009	AI HERLIANTI, A.Md.Keb
7469	1984	197608312014072001	YEYEN PRIYANTI, AMK
7473	1985	197609042007012007	YAGRURIYAH, AMd.Keb
7476	1986	197609042008012012	HALIMAH, AM.Keb
4412	7923	196808191991031009	SUDARNO DUGUNG, A.Ma Pd
4428	7924	196808192008012007	DEWI SRI, S.Pd.SD
4443	7925	196808201994121001	AGUS SONI SOBARI, S.Pd
11861	14777	199610242025211067	PANGKY OCTAPRANATA
7482	1987	197609092008012007	SITI NUR`AENI, AMKeb
11862	1988	197609142005012008	drg. MISELIA ROSSA
7496	1990	197609162008012007	CICA NURHAYATI, S.S.T
4458	7926	196808201998021002	DUDUNG ARI SUSANTO, S.Pd
4475	7927	196808202007012016	RODIYAH, S,Pd
4489	7928	196808202014061002	AGUS HIKMAT, SE
4506	7929	196808202014062001	ATI NURHAYATI, S.Pd.SD
7976	1993	197610032014071001	SYARIEF OEMAR LUBIS, A.Md.Kep
7520	1996	197610152003122007	SITI ZAKIYAH, S.S.T
4522	7930	196808221998021003	MOHAMAD NGUMAR, S.Pd
4537	7931	196808222000031003	ENDAY HIDAYAT, S.Pd
4552	7932	196808241991032004	ELLA ROSTIKA, S.Pd.SD
4568	7933	196808241992022001	MARHAENI, S.Pd.SD
11863	14778	199701182025211065	ANDI RAMDHANI
6651	1998	197610202002121007	AGUN GUNTARA, SE, M.Ak.
7534	1999	197610202006042021	DIAH UNTARI, DIAH UNTARI
7540	2000	197610202007012009	YANI OKTAVIANI, SST.Keb
7984	2001	197610222014071001	ANDI SETIYAWAN, A.Mk
7429	2486	198301092008012004	DINI MARDIAH, A.MK
7990	2004	197611052014062003	IDA AYU NURAENI, A.Md.Kep
7570	2007	197611172007012007	INDAH YULIANA, AM.Keb
7586	2010	197612052008012009	DEASI SAGITA, A.Md.Keb
7589	2011	197612082005012007	DEDES HUSRIANI, S.Kep
4583	7934	196808252005012005	ATING APRIHATIN, S.Pd
11864	7935	196808261993012001	NENIH MIMIN MINANTI, S.Pd.SD
11865	14779	199702192025211043	FEBRIYANSYAH
7595	2012	197612112008012012	DEWI YAYAH KARYANI, SST
8000	2013	197612221997032002	RIDA DEMIATI, SKM
11866	7938	196808281991031017	MAREDI, S.Pd.SD
759	7939	196808282002122007	YEN YEN AGUSTIANI, S.Pd.SD
775	7940	196808291990031007	JAJAT NASRULOH, S.PD
8003	2016	197701042014062001	MELLIATI, AMK
7622	2018	197701102005012011	NURYATI, NURYATI
7625	2019	197701162010011003	SOLIHIN, Amd.Kep
790	7941	196808292007012011	ELYANA ROSWITA, S.PD.
807	7942	196808302007012007	EKO ISMIYATI, S.Pd.SD
11867	7943	196809022008011006	UKAR SUHARDI, S.Pd
915	8461	197002162000121003	AZHARI, S.Pd
929	8462	197002162007011014	UJANG, S.Pd
7631	2020	197701172014112001	dr. ENDAH PERMATASARI, Sp.An
7635	2021	197701192008012006	RENY MAYARETNA, S.S.T
1262	7973	196810162005012004	ETTI FATMAWATI, S.Pd
1277	7974	196810172007012005	MINTARSIH, S.Pd.I
11868	2025	197702182007012005	PEVI WINIMELATI
11869	2027	197703012009021001	SETIAWAN, A.Md.Kep
1304	7976	196810192014062001	NENENG DAHLIA, S.Ag
1318	7977	196810232008012010	YATMIHANI, S.Pd.I
11870	8463	197002162008011005	ABAS, S.Pd
958	8464	197002192008012006	TRI MURTINI, A.Md
7666	2029	197703052002122005	HETI SUHERTI, A.Md.Keb
7669	2030	197703052010011010	EDI SUPRIADI, A.Md.Kep
8022	2031	197703082009022003	YULIA HARTATI, SP, M.K.M
6760	2584	198407042009022009	JUHAERIYAH, AM.Keb
7680	2033	197703122011012001	SUHAEBAH, A.Md.Kep.
8026	2034	197703202005012003	NURLAELA SARI, AMK
7693	2037	197704212008012011	YULIANTI, S.S.T
1738	8005	196812101994022001	IDA DARMAWATI, S.Pd
7703	2040	197705032002122008	SOBRIYAH, AMK
8035	2043	197705042014072001	NURHASANAH, AMK
8037	2044	197705092008012009	RINAWATI, SST. Keb
7720	2045	197705122003122011	MAY HOLIDAH, S.S.T
7730	2047	197705152008012047	DEWI FORTUNA, SST
6663	2048	197705162008012007	MELY  YULIANAH, AMd.Keb
1769	8007	196812122008012015	NURUL HUSNA, S.Pd
11871	14780	199703102025211078	AHMAD RIZAL
6670	2050	197706012010011010	ENTUR SURIPTO, A.Md.KI
6675	2051	197706042011011001	DEDI SUPANDI, A.Md.Kep
6680	2052	197706052005012012	JUHAERIAH, A.Md.Kep
11872	2053	197706102011011003	YUDY SUPRAPTIYO, A.Md.F
8920	3365	197108271992032005	ISMIATI FATCHANI, SST.Keb
6690	2055	197706222006042011	SUCI HASIATI, A MK
6698	2057	197706302014072002	SRI SUHARTINI, A.Md
6701	2058	197707022011012003	DIYAH RAHAYU WIDIASTUTIN, A.Md
1798	8009	196812151991032009	SITI UMNIH, A.Ma.Pd
1813	8010	196812151992122002	IDA FARIDA, S.Pd
6710	2060	197707072002122010	VENTI HANDAYANI DEWI REJANG, AM.Keb
6714	2061	197707102014111001	dr. PATAR PARMONANGAN OPPUSUNGGU, Sp.O.T.
6719	2062	197707122008012015	ELA SULASTRI, SST
6724	2063	197707162008012009	ROSITA, A.Md.Keb
6928	2114	197801152011011001	MULYADI, A.Md.KL
6731	2065	197707222011012001	VIVI ZULFARIDAH, A.Md.Kep
6758	2072	197708022007011013	DULFITRI, A.Mk
7753	2074	197708052007012004	RUSTONIAH, SST
6770	2075	197708061997032002	SRI PUSPA WAHDIYANTI, S.Si
6774	2076	197708082008012014	NURHAYATI, A.Md.Keb
6780	2077	197708132009021003	HIDAYAT, AMK
1841	8012	196812171992122001	RAHARYATI, S.Pd
1857	8013	196812172000121002	EE CAHYANA, S.Pd
6784	2078	197708232010012001	SRI SULASTERI, Am.Kep
6789	2079	197708232014072001	EVA LATIFAH, Amk
6795	2081	197708291999032003	WIWIK PUJI RAHAYU, AMAK
6929	2115	197801232014112001	dr. CECILIA JANUETTE SETIAWAN, Sp.KJ
6800	2082	197708292005012013	dr. TRISMIYANTI, M.Gizi
6805	2083	197709052002122003	SRI PUJIASTUTI, SKM
7760	2084	197709092014072001	SITI NASYANI, A.Md.Kep
6814	2085	197709152009022001	DANIS PANORAMA, AMG
6816	2086	197709152011012002	NANI NURHANI, A.Md.Kep
1872	8014	196812212008011003	AMRULLAH HS, S.Pd.I
6829	2089	197709302008012009	YELI ANDRIANI, AMd.Keb
6837	2091	197710042011012001	FATKUL ALIYAH, A.Md
6935	2116	197801272010011006	SAEHUL ANWAR, A.Md.KL
11873	2092	197710062011012001	dr. JAHROH
7774	2093	197710242014072001	SITI ANISAH, Amd.Kep
7778	2094	197710252007012009	Dr. MADE RYAN KHARMAYANI G, Sp.An
7959	2748	198709022011012009	SUBURNIATI NDRURU, SKM
6857	2096	197710312008012008	SELVY OKTRIANA, AM.Keb
6861	2097	197711012007012004	LILIS SUMARWATI, S.S.T
6865	2098	197711082000032003	RESMI UTARI, S.KM
6869	2099	197711142008012008	ENI SUHAENI, AMKeb
1887	8015	196812222014062001	WINARTI, S.Pd
6891	2104	197712162005012010	IYOS ROSMAWATI, SST
6895	2105	197712172010012001	DWI WIJAYANTI RIFADINA, S.Si., Apt
6898	2106	197712182008012005	MARGARETA SUSILIA, AMd.Keb
1902	8016	196812242005012002	SITI SABARIAH, S.Pd
1918	8017	196812251998021003	PURWADI, S.Pd
1933	8018	196812252000122002	ADE TRESNASIH, S.Pd
1949	8019	196812252008011009	SUGIADI, S.Pd.SD
11874	8020	196812261992122001	N YATI
6908	2109	197801032006042008	MARDIANA, SST
6912	2110	197801102008012009	SITI AISAH, Amd.Keb
6917	2111	197801132009022002	FITRI AMALIAH, SKM
6923	2113	197801152010012004	LINDA AMIYATI HASAN, A. Md. Kep
1979	8021	196812292008012011	DARMINI, S.Pd, MM
6940	2117	197802012010012008	YETI HERLIANAH, A.Md.Kep
11875	2119	197802072014121001	dr. ARI SIGIT DWI PUTRANTO, Sp.OT.
6953	2120	197802092009022002	NANIK UTAMI, SKM
6959	2121	197802102003122008	DEWI FATMAWATI, SF.Apt
6964	2122	197802102008012011	Hj. SUMIATI, Amd.Keb
2009	8023	196812312007012100	SAIDAH, S.Pd.I
2023	8024	196812312008012045	SUNARYATI, S.Pd.SD
6968	2123	197802142009022003	SETYOWATI, AMK
6974	2124	197802142014071002	MUHAMAD, AMK
6978	2125	197803032009022001	AMRIYAH, AMK
6983	2126	197803072008012002	IPIH, Am.Keb
6994	2128	197803092014111001	dr. WISNU SETYAWAN, Sp.O.G
7001	2130	197803132002122005	SITI HAYATUN NUPUS, AMKeb
7055	2141	197805202008011007	MUHAMAD SYATIBI, S.Si
11876	14781	199708032025212072	SITI MAULDI NURASHARRINI KURNIADI
7012	2132	197803312009022002	EFA FARAH DIBA, AM.Kep
7826	2133	197804121998032002	SITI AISYAH, SKM
7018	2134	197804152008012014	MASTIKA, S.S.T
2055	8026	196901012007012035	SRI MURYANI, S.Pd
2069	8027	196901012008011020	MUKAMAD, S.Pd
7035	2137	197805092009021003	PUJI WIDIANTORO, AMK
7038	2138	197805092009022003	TITIN SUPARTINI, S.KEP
7043	2139	197805112009021001	MUHAMAD KURNIA RAHMAN, S.Kep
7050	2140	197805142009022002	TITIK KHOMSIYATUN, AMK
2084	8028	196901012008012025	N SUKARSIH, S.Pd.SD
985	8466	197002252008012021	ASMAWATI, S.Pd.SD
1000	8467	197002262007011005	SAPRI EPENDI, A.Mg.Pd
1016	8468	197002281991102001	KHAIRONI, S.Pd
11877	14782	199708142025211042	MOCHAMAD RIZKY KURNIA
7059	2142	197805222012122001	NENENG HASANAH, A.Md.Keb
7069	2145	197805282009022002	DIAN SARAHWATI, AMK
7092	2150	197806092007012007	IDA LAELAH, SKM
7078	2147	197806012011011004	YUNIYANTO WIBOWO, A.Md.Kep
13014	4277	196208132007011005	WAHDI, SE
7087	2149	197806042003122007	DIANA EKA JUNIARTI, SST
11878	8469	197002282000031006	ARIF FAHRUDDIN, S.Ag
1040	8470	197002282007012007	SARIDAH, S.Pd.SD
1056	8471	197002282007012008	ZULAEHAH, S.Pd.I
11879	14783	199802032025211055	YOGI SAPUTRA
11880	2152	197806122009022004	DEVI ROSITA, A.Md.AK
7112	2154	197806142006042017	SITI ROKAYAH, A.Md
1087	8473	197003042007012015	SUMINI, S.Pd.SD
11881	14784	199803262025211058	AHMAD MUHTADI
7118	2156	197806272010012007	MASDIANA PURBA, AM.Keb
7855	2157	197806282006042006	YEYEN IRAWATI, SKM
7132	2160	197807212006041005	dr. MUHAMMAD GAFUR, Sp.An. M.Kes
7140	2162	197807212008012010	LITA YULIATI, A.Md.Keb
7143	2163	197807242008012006	SITI KHOTIMAH, A.Md.Keb
7146	2164	197807282009022002	YULI PURNAMASARI, AMK
11882	14785	199807172025211059	BAYU ABRIYANSA
7149	2165	197807282010011004	DWI SUPRIYO. H, A.Md.Kep
7153	2166	197807312008012008	YENNY SOPHIASARI, AMKeb
11883	2168	197808032006041006	Dr. HUSNUL MUTMAINNAH, S KED
11884	8030	196901042014061001	SAHRUL BAYUMI, A.Ma.Pd
2129	8031	196901052008012011	RANTINEM, S.Pd.SD
2145	8032	196901082007011035	SUKARNA, S.Pd
2161	8033	196901082008012004	HALIMATU SADIAH, S.Pd.SD.
7173	2171	197808172006042045	Hj. YASMARLIS, A.Md.Kep
7201	2177	197808292014072001	LIA DAHLIANI, A,Md.Kep
11885	2173	197808222000032002	NINING MULARSIH, S.K.M,M.Epid
7190	2175	197808262010011008	ABDUL QOHAR, AMK
7195	2176	197808292007011012	UDI SUHENDI, AMK
2176	8034	196901092007012008	PARTINI, S.Pd.SD
2193	8035	196901102003122004	TUTI MUFTIHAH, S.Pd.SD
2209	8036	196901102007011018	ACHMAD KOESAIRI, S.Pd
11886	14786	199809272025211047	AHMAD PIRDAUS
7208	2179	197809032005012009	IMELDA AMELIA, SKM
7884	2180	197809082014072003	PARIYEM, A.Md
7219	2181	197809092008012008	ANI HAYANI, S.S.T
11887	14787	199810032025211049	TOMY AGUNG
7222	2182	197809092014121001	dr. PRASETYO HARIADI, Sp.P.
7227	2183	197809262009022002	ISNA MARYATI, A.Md.Keb.
2225	8037	196901102008011019	SUHAEDI, S.Pd.SD
2239	8038	196901112002122002	ROPIAH, S.Pd.SD
2270	8040	196901121998022004	HENDRIYENI, S.Pd
2286	8041	196901122008012011	GINAWATI, S.Pd.SD
7240	2186	197810042011012001	NILA MUTIARAWATI, AMKL
7244	2187	197810062007012005	RIZA UMAMAH, A.Md.Kep
7248	2188	197810082009022001	JURIAH, A.Mk
7254	2189	197810092008012008	AMBAR SETYO WATI, SST
2302	8042	196901151999032004	LASMI, S.Pd.PGSD
2317	8043	196901152007012013	YOYOH NUROHMAH, S.Pd.SD
11888	14788	199905142025211045	MOHAMMAD HARIS RIZALDI
7276	2194	197811252009021001	IMAM LUKITO, AMK
11889	14789	200311042025211010	MUHAMAD RAFLY ALAMSAH
7280	2195	197812022009022002	NUR KASANAH, AMK
7285	2196	197812032010011009	MAD YUSA, AMF
7290	2197	197812052005012010	Hj. SITI NURFAH, AMKeb
7295	2198	197812062008012007	SITI ATIKAH, A.Md.Keb
7906	2199	197812202010012005	SRI SURYANI, S.Kep
7970	2245	197907172008012017	Dr. RADEN ADJENG DEWI MARIA YULIANI, M.Kes
7911	2201	197901012014111001	dr. IWAN KURNIA EFFENDI, Sp.O.G.
7913	2202	197901072014072004	HADIJAH, Amd.Kep
7317	2204	197901222007011006	CECEP SAEPULLOH, AM.Kep.
7322	2205	197901252009022003	IDHA ROSIDA, AMK
6637	2206	197901282002121004	DADANG KUSNANDAR, SE
7328	2207	197901282009022002	DYANA WIJAWATI, A.MK
7332	2208	197902022003121009	MUSTARI, A.Md.Kep
7925	2209	197902032006042008	SARI MULYANTI, S.Kep
7337	2210	197902072002122007	MULYATI, AMK
7345	2212	197902172009012005	YENI HERYANI, A.Md.PIK
7349	2213	197903032011012005	EEM MAGHFIROH, SKM
11890	8044	196901162007012010	ETI RAHMAWATI, S.Pd.I
2350	8045	196901172007012013	IDA SUHARYANTI, S.Pd
2382	8047	196901241999031003	SAPTO YOGA YUWONO, S Pd
7357	2215	197903142011012002	ASWAROH, A.Md.Kep
2732	8070	196902091992032008	SUMARNI, S.Pd.AUD
7385	2221	197904122009022003	MASFIATI, A.Md.Rad
7394	2223	197904172008012034	NIA HERLIANI, SST
7401	2224	197905032011011002	RAHMAN UKI WIJAYA, A.Md
11891	14790	199905272025211041	SUYATNA
7416	2227	197905172009022004	WAWAT ROHMAWATI, A.Md
7947	2229	197905202009032001	WISMAH, AMK
2747	8071	196902092000122002	ROHENI, S.Pd.SD
2762	8072	196902101993012003	NURAENI, S.Pd.SD
2777	8073	196902102008012011	HAYATI, S.Pd
11892	14791	199906172025211050	BAGAS MAULANA ASYKIN
7446	2234	197906252009021004	SUTANTO, AM.Kep.Anestesi
7452	2235	197906272008022001	LINDA SILITONGA, A.Md.Kep
7455	2236	197907032009022003	ENDANG SULASTRI, AMK
7511	2250	197908182014121001	dr. ADIMAS HARYANAPUTRA TJINDARBUMI, Sp.B.
11893	14792	199907012025211047	HAERUL IMAM
7466	2239	197907062010012003	ERNA YULIANA, AMK
2793	8074	196902112014062001	RUSMIATI, A.Ma
2824	8076	196902171991031006	SUHERMAN, S.Pd, MM
7474	2241	197907092008012013	NURIKA HANDAYANI, AMd.Keb
7477	2242	197907152010012007	MIMI MASRIYAH, AMd.Keb
7483	2243	197907162003122008	ETI SUHAETI, S.S.T
2854	8078	196902192008011004	AYUB, S.Pd
2871	8079	196902202000122002	ASIDAH, S.Pd.SD
2887	8080	196902212000031003	MARYAT, S.Pd, MM
2904	8081	196902251991031006	SOLIH, S.Pd.SD
11894	14793	199907082025211041	MUHAMAD ADI GUNAWAN
7497	2246	197907282002122005	Ns. ELLA HAYATI, S.Kep
7504	2248	197908062002122003	ASTI JUANDANI, SKM
13507	4941	195906251981092001	SARJIYATI
11895	8082	196902251992121002	ENDANG KUSNADI, S.Pd.SD
2934	8083	196902252007011011	AHMAD HAYANI, S.Pd.SD
2948	8084	196902262007012006	PUDLIAH, S.Pd.SD
2965	8085	196902281992031005	DJUNAIDI, S.Pd, M.Pd
11896	14794	199909042025211049	AHMAD MUBAROK
7521	2252	197908272009032003	dr. CUT ZAMANIA FITRIA AMIN, Sp.M
7524	2253	197909022003122006	ANGGRAINI SASUATI, A.Md.Kep
7529	2254	197909042009022003	NURASIAH, AMK
2981	8086	196902282008012011	NIAWATY, S.Pd SD
11897	14795	199911102025211060	DIKRIL AKBAR
7541	2256	197909132010011007	AS`AD, AMK
7545	2257	197909162002122006	HESTI WIDIASTUTI DEWI, S.ST.Keb
11898	2258	197909212008012022	drg. EKO NUR INDRI ASTUTI
7989	2259	197909272009021004	AKHMAD SYAHWANI, SKM
2995	8087	196903042003122004	MARIYAH, S.Pd.SD
11899	8088	196903042003122010	RUKMINI, S.Pd.I
3024	8089	196903061991032011	ROKIYAH SUSILAWATI, S.Pd
3039	8090	196903062008011008	MAHMUD FASA, S.Pd.SD
3055	8091	196903071990031005	MAD SARIP, S.Pd. SD
7566	2262	197910152012122004	MUTIA FAZILLA, S.S.T
7571	2263	197910202008012013	IDA ROSIDAH, S.S.T
7577	2264	197910212008012005	TITI ATIAH, S.S.T
7582	2265	197910232006042005	CAHYANI, S.Tr.Keb
7997	2266	197910232009022001	OKSALENI, SST.Keb
3071	8092	196903082008012008	SUAYAH, S.Pd.SD
3084	8093	196903082014061001	DHANANG REMASASKI RS, SE
3097	8094	196903101993012003	NINA, S.Pd.SD
11900	14796	200002042025211027	MUHAMMAD AQIL
11901	2268	197910282011012002	dr. RINCE DINARTI HARAHAP
7601	2269	197911042011012001	NURAIDA, A.Md.PK
7606	2270	197911232008012009	NETTI NOVIANTI, SST.Keb
3112	8095	196903102008012013	ZETRIYESI, S.Pd
3128	8096	196903112008011006	H. HIDAYAT, S.Pd.I
11902	14797	200008232025211033	FADILLAH ADAM
7617	2273	197912022009022007	DETTY HERAWATI, S.ST.Keb. M.Kes
7649	2280	198001112010012008	JASMA ELITA, A.Md.Kep
7626	2275	197912202007012007	IRA SULISTYANINGSIH, S.Kep
8009	2276	197912222008012002	RENI KUSTIYANTINI, A.Md.Keb
11903	2278	198001032006042017	AAM ASMAWATI, Am.keb
7644	2279	198001082008012007	IMELDA, A.Md.Keb
6658	2281	198001152002122005	HILATUNNISA, SKM, MM
3173	8099	196903122007012011	MARIYANAH, S.Pd.SD
7662	2284	198001291999032001	NURDIANA YANUARTI, AMK
7667	2285	198002042008012007	SANAH SUSILAWATI, Am.Keb
7670	2286	198002122008012012	ROHIMATUL ASLAMIAH, Am.Keb
7673	2287	198003032008012013	FITRA YANTI, Amd.Keb
7677	2288	198003242008012006	RHIMA IMAWATI, A.Md.Keb
7684	2290	198003292014072002	DINI PUSPITA, A.Md.Keb
11904	2291	198004022010012007	dr. IMELDA BAHAR
7689	2292	198004092011012002	ROSIDAH, A.Md.Keb
8029	2293	198004102008012010	ERINA NUR`AFNI, S.Tr.Keb
11905	2296	198004192009022002	drg. SYAHDINI MERIANA, Sp.KG
8033	2297	198004202008011007	H. RAHMAT GUNAWAN, S.Kep.
7711	2298	198005052002122010	EPA YOHANTI, Amd.Kep
7715	2299	198005052005011013	KURNIAWAN, A.Md.Kep
6815	2341	198011232006042009	EMI NOVIANI, SKM
7721	2301	198005102009022002	HUSNUL MUAWANAH, AM.Keb
7726	2302	198005182010012008	RIKA SULISTIANTI, A.Md.PK
8041	2303	198005222010011007	ANDRA SURYADIANTO, SE, MM
6664	2304	198005232009022003	DIAN FAUZIAH, A.Md.
3204	8101	196903152008011004	ASMEDI, S.Pd
3219	8102	196903182007011007	SARTONO, S.Pd
6671	2306	198006202009022005	TUTI NURWIDIASTUTI, AMK
6681	2308	198007062009021001	JOHANI, Am.TG
11906	2309	198007072011012002	YOSITA MAZALIANTI, AMG
3236	8103	196903182007011008	ENGKOS KOSASIH, S.Pd.I
3253	8104	196903182008012007	THERESIA AMBAR DWI SISWATI, S.Pd
6592	2311	198007082010012009	DWI NURANI ROSDIANA SUKARNIA, SKM
6694	2312	198007112009022002	SITI NUR`AZIZAH, S.Tr.Keb
7741	2313	198007152006042021	DINI ISHFAHANI, SE
6702	2314	198007192008012009	HENDIN SUSAN YULIANTI, A.Md.Keb
3269	8105	196903202007012004	Hj. NURMALA, S.Pd
3286	8106	196903272008011007	IMRON ROSYADI, S.Pd
3301	8107	196903291992032008	MURNIATININGSIH, S.Pd.SD
3317	8108	196903291997031004	AMSIR, S.Pd
11907	14798	200012142025211026	MAULANA FAZRI SETIAWAN
6708	2315	198007222009022006	IKA YULIAWATI, S.Kep
6711	2316	198007252009022005	YULI PUSPA DEWI, S.Kep.,Ners
6715	2317	198007262009022001	SITI SOPIAH UMAR, A.Md.Kep
6720	2318	198008062008012015	IDA ROSMITA, Am.Keb
6725	2319	198008262011012003	SITI ASMINAH, A.Md.PIK
3331	8109	196903292005012006	MULIA WIJAYANINGSIH, S.Pd
3347	8110	196904012000032004	KURNIASIH, S.Pd.SD
3362	8111	196904012003122006	DEWI WULANINGSIH, S.Pd. SD
3376	8112	196904012008011012	UJANG SULAEMAN, S.Pd.SD
3391	8113	196904012014061001	DULMANAP, S.Pd
6737	2322	198008292009022005	NURUL HUDA, AMK
3407	8114	196904022003122004	YATI BUDIHARYATI, S.Pd.SD
3424	8115	196904032007011020	ABDUL MALIK, S.Pd.I
3441	8116	196904041995122003	PUJI HASTUTI, SPd
11908	14799	200105012025211020	AHMAD SUPRIYADI
6750	2325	198009242010012012	JOICE SURYA, A.Md.Keb
7750	2326	198009292014072001	DIAN PAHLUPI, A.Md.Kep
11909	2327	198010052011012002	TITIN SUPARTINI, A.Md.Kep
6759	2328	198010092009022003	SITI ISNAWATI, AMK
6764	2329	198010092010012008	drg. DEVI OKTORA, MKM
11910	2331	198010142009022002	IRMA PUSPITA PUJI ASTUTI, AMK
6775	2332	198010162014071002	SAMSUL HAKIM, A.Md.Kep
3471	8118	196904072007012019	MAEMANAH, S.Pd
3485	8119	196904072008012012	MURTAFIAH, S.Pd.I
3500	8120	196904081992011001	MUTAKIN, S.Pd, MM
11911	14800	200105092025211029	MUHAMAD FUAD HALIMI
6600	2333	198010192006042012	DESI TIRTAWATI, S.Farm
6785	2334	198010252009022004	SUMARTINI, AM.Kep
6790	2335	198010272005011005	dr. ARIF BUDIMAN, Sp.A.
6793	2336	198010302011012004	ARYANI IKA DEWI, S.Si
3516	8121	196904081992031007	ROMLI SAHIB, S.Pd
3532	8122	196904092008012007	DADAH ROSADAH, S.Pd.SD
3549	8123	196904101993012001	SRI UMAYAH, S.Pd.SD
3566	8124	196904102007011022	HALIMI, S.Pd.SD
11912	2337	198011082014112001	drg. NOVA WIDASARI
7759	2338	198011112008122002	ASRINA NOVIANTI, S.I.Kom
6810	2340	198011212010012004	EVA SURYANIH, AMF
3582	8125	196904121990031009	SARNA, S.Pd
3598	8126	196904122007012020	SUTAMI, S.Pd
3629	8128	196904131992032005	Hj. SUPRIYAH, S.Pd.SD
6830	2345	198012272014072003	UUM ROHMAWATI, A.Md. Keb
6838	2347	198102032009022001	HAIRIYAH, A.Md.Kep
6884	2358	198104052008012010	DEWI APRIANI, AM.Keb
6843	2348	198102032010011005	ABDUL AZIS, AMK
7775	2349	198102042005011006	ADE ATIK, SKM
6855	2351	198102262009022003	SITI SUHAEBAH, S.Kep
6858	2352	198103062007012010	IDA HERAWATI, S.Tr.Keb.
6862	2353	198103082009022004	RENTINA SUMIHAR, AM.Kep
6866	2354	198103102008012008	NURAINI, A,Md.Kep
6870	2355	198103112009021001	ACEP SAEFUNIZAR, AMK
6874	2356	198103192003122005	SETYO MAWARSIH, A.MK
3646	8129	196904131997031006	DULHADI, S.Pd
3661	8130	196904132007012015	JUNARIYAH, S.Pd
3675	8131	196904141993012003	IIS MULYANA, S.Pd.SD
3692	8132	196904141998022002	HARTINI, S.Pd
3709	8133	196904142008012015	SITI ROMLAH, S.Pd
6888	2359	198104112008012010	ANDRIYANI SETIANINGSIH, SST
6892	2360	198104152010011010	KUSNI, A.Md.Kep
6896	2361	198104212012122002	IRAWATI, A.Md
6902	2363	198104272011012002	YAMTI KURNIANING WIDIYATNI, A.Md.AK
6904	2364	198104292009022004	LYTA WULANDARI, AMK
6909	2365	198105072010011007	ANTON TIMUR JAELANI, S.SI.APT
3741	8135	196904161992021001	MARSAHID, S.Pd
11913	14801	200105172025211030	MUHAMMAD FARIZ ASYIDIL SYIFAA
6919	2368	198105132009022005	RINI HARIYANTI, AMK
6924	2369	198105152005012013	SUPRIYATIN, A.Md.Kep
7808	2370	198105202014072003	DWI ENDAH LESTARI NINGSIH, A.Mk
7856	2414	198112052017042001	TETRI SETIANINGSIH, A.Md.Keb
6930	2371	198105262009022002	SUSETYOWATI, AMK
6936	2372	198106012009022003	SITI YUNIAIMANI KIRANAWATI, S.GZ
6944	2374	198106072008011009	PAYUMI, AMK
3772	8137	196904181997021002	ENDIN SUHERMAN, S.Pd
3804	8139	196904192007011009	AHYANI, S.Ag
3820	8140	196904192007012009	ENI SUPARTINI, S.Pd
3834	8141	196904212007012014	NADIAH, S.Pd.SD
6949	2375	198106072009022005	PURNAMA CHRISTINA SIMAMORA, S.KEP
6954	2376	198106112009022001	EVIE YUNIA, A.Md.Kep
6960	2377	198106132010012012	YUNI WIRASATI, Amd.Rad
6965	2378	198106152002122001	YUNIATI, AMK
3849	8142	196904222007012005	NYAI ISNAWATI, S.Pd
3881	8144	196904252002122004	UBEDAH,  S.Pd
3897	8145	196904252007012015	SITI NURIDAH, S.Pd
6969	2379	198106162008012007	YUNAENAH SETIAWATI, AMK
6975	2380	198106172002121003	ERIK ROMADONI, S.ST.
6979	2381	198106222010012007	YUNIORITA ZULAIKHA, A.Md
6990	2383	198107062014092001	MURNIMIN TARIGAN, AMK
6995	2384	198107072009022004	YULIA NOVIYANTI, AM.Kep
3913	8146	196904252014081001	ALIYUDIN, S.Ag
7822	2385	198107102017042004	YULIANAH, A.Md.Keb
7002	2386	198107132009022004	SITI ROBIAH, AMK
7824	2388	198107192014112001	dr. YELLY AMALIA, Sp.S
7663	2540	198312172009022004	DIAN AYU PUTRININGTYAS, AMK
11914	2389	198107282002122004	RETNO DAMARWATI, SKM.MKM
7019	2390	198107292009021003	MH.MUSLICHIN, S.Kep.Ners
7025	2391	198108152009021002	SULYANA, AMK
7029	2392	198108272005012013	Ns. DIAN GUSTIKA AINI, S.Kep
7036	2393	198108312007012002	NENENG ROHMAWATI, S.Kep
3929	8147	196904261991032004	ROHMAYATI, S.PD
3944	8148	196904262007011006	ROMLI AHMAD, S.Pd
7039	2394	198109042010012006	ADITYA TRI HAPSARI, A.Md.Rad
7044	2395	198109112017042001	TITIN, A.Md.Keb
7051	2396	198109132010012009	MUTTAQIAH, AMG
7056	2397	198109172008012005	RAHMAWATI, ST.FT
7835	2398	198109222014072002	TRIYANA INDAHYANTI, A.Md.Kep
11915	14802	200108032025211021	DEARMON HARIANJA
7838	2400	198109302011012001	YUYUN NURLENA, SKM
7070	2401	198110012005012010	AAL LAELA NUR ALIYAH, SKM
7074	2402	198110122009021004	IKHSAN TAMLIHA, AMK
7079	2403	198110132010012008	RENY ALAWIYAH TACHRIL, A.MAK
3960	8149	196904272007012005	JUAENAH, S.Pd.SD
3976	8150	196904281995122001	SUPARTI, S.Pd, M.Pd
7842	2404	198110172017042001	MASRIYAH, A.Md.Keb
7844	2405	198110202017042002	FITRIAWATI, A.Md.Keb
7093	2406	198110212009022001	IHA ROFI`AH, AMK
7098	2407	198111042009022004	WIDHA NURIKA, S.Si
7102	2408	198111072014111001	dr. DHIKA PRABU ARMADHANU, Sp.O.G.
7196	2432	198203042009022003	EKA NURMAWATI, AMK
7108	2409	198111102011012002	NOVITA RAHAYU, A.Md.Kep
7113	2410	198111132010012005	CUCI DARNINGSIH, SST
7119	2412	198111202005012014	LILIS SURYANI, A.Md.Kep
3991	8151	196904282007012010	NENENG SUMIATI, S.Pd
7141	2418	198201012010012009	NISWATI, A.Md.Ak
11916	3780	196112311989032055	Drs. SRI YANI SAPTO HANDAYANI
7865	2419	198201052008032001	LYLY YANI, SE, M.A.P
7147	2420	198201092014072002	YUSNANI, A.Md.Kep
6931	2627	198504212010012015	ROSAYENFINA SIMARMATA, A.M.Ak
7159	2423	198201192006042029	YENY  FAJRIANI, S.Kep
7163	2424	198201222009022003	YUNESTRI HANDAYANI, AMK
6628	2425	198202022010011019	MUJI HARJA, S.Farm, Apt
7813	2628	198504272017042002	SITI DINA FAUZIAH, A.Md.Keb
11917	3786	196302141993112001	Hj. NANY ERNAWATY, SH, MM
4021	8153	196904302008012006	MURIYAH, S.Pd
7175	2428	198202212017042003	SRI HARTINI, A.Md.Keb
7180	2429	198202222008012013	VERAWATI, Am.Keb.
7185	2430	198203022009022004	RIKA EMAWATI, AMK
7191	2431	198203022011012002	NITA SARI SETYOWATI, A.Md.A.K
4038	8154	196905012008011009	ARIS HERMAWAN, S.Pd.SD
4050	8155	196905012014062001	SOEMARNI, S.Pd.SD
4064	8156	196905022007012016	TUTI MARLINA, S.Pd.SD
4079	8157	196905022008012014	ROHAMAH, A.Ma
7880	2433	198203062017042004	SRI YOHANA ANDRIYANI, A.Md.Keb
7882	2434	198203132017042005	SITI AISYAH, A.Md.Keb
7209	2435	198203152005022003	RIA ANDRIANI, SST
7214	2436	198203152011012007	SRI WULANDARI, A.Md.Keb
7885	2437	198203152017042003	MUAYANAH, A.Md.Keb
4094	8158	196905022012122001	WAHIDAH, S.Pd
4110	8159	196905041993072002	I ROSMIA DARMAYANTI, S.Pd
4125	8160	196905052007011026	CECEP SAEPUDIN, S.Pd SD
4142	8161	196905052008011010	KASIDIN, S.Pd
4156	8162	196905062007012023	JUBAEDAH, SH.I
7223	2438	198203232008012008	EUIS KURNIASIH, A.Md.Keb
7228	2439	198204022011012001	YUNISKA ACHMAD, A.Md
7889	2440	198204042017042002	WIWIN WIDIAWATI, A.Md.Keb
7236	2441	198204152010012012	HAERIAH, A.Md.Kep
6632	2442	198204182009011004	RISKY APRILIANSYAH, SH
4171	8163	196905062008012017	MISNAH RISMAYANTI, S.Pd.SD
4202	8165	196905072008012020	ROMLAH HIDAYAH, S.Pd.SD
11918	14803	200108242025211015	MUHAMMAD IRFAN MAULANA
7245	2443	198204202009022003	YOPIE APRILIA, AMF
7249	2444	198204262011012003	RINI LESTARI, A.Md.Kep
7261	2446	198204292010012006	RISA APRIANA, AMF
4217	8166	196905082002122004	PENIAWATI, S.Pd
4232	8167	196905082008012007	SITI AMILAH, S.Pd
4247	8168	196905091991031008	ENOH MAULINA, S.Pd. MM
4261	8169	196905102010012002	YUYUM MULYANAH, S.Pd
7266	2447	198204302009022005	ITANIA, AMK
11919	2448	198205012007011004	SUTARNO
7273	2449	198205052005012016	IRINA ATIKA, SST.Keb
7277	2450	198205072014121002	dr. CAHYO PRADIPTO, Sp.U.
7281	2451	198205272009022004	KHULASHOH, S.Kep
7302	2457	198207022005012009	EKA RIA RAHMAWATI, A.md. Keb
7286	2452	198206032008012009	INDAH YUNI PARMAWATI, SST
7291	2453	198206032009022004	JUJU, Am.Kep
7903	2454	198206062017042001	SUMIYATI, A.Md.Keb
7296	2455	198206122009022007	PINA PUDIYANTI, S.Kep
7909	2456	198206242017042001	ARITA YUANITA MAMAN, A.Md.Keb
4291	8171	196905111993082002	SRI SUNARTI LESTARI, S.Pd.SD
4307	8172	196905132007012006	YATI ROHAYATI, S.Pd.SD.
4323	8173	196905151990031006	SUANDA, S.Pd
4338	8174	196905152000031008	NURSIN, S.Pd
11920	14804	200111192025211032	MOHAMAD REZKY AQILIN
7306	2458	198207062009022006	DYAH JULIASTUTI, S.Farm., Apt
7312	2459	198207232009022004	FITRIA DAMAYANTI, AMG
7914	2460	198207282017042001	VERA TRESNAWATI DEWI REJANG, A.Md.Keb
7916	2461	198207312010011006	YULIASTARI, S.SI
4355	8175	196905152007011020	AGUNG, S.Ag
4370	8176	196905161998022001	ANDRIATI KASAH, S.Pd
4383	8177	196905161998032003	ERNA MUHAINI, S PD
4397	8178	196905182008012012	YANTI, S.Pd
7333	2464	198208202009021002	BAEHAKI, A.Mk
7926	2465	198208212017042002	NINA TRIANA, A.Md.Keb
7338	2466	198208262009022002	VANTI KURNIANINGSIH, AMK
4429	8180	196905202007012017	N. NETI WIDAYANTI, S.Pd.SD
7928	2467	198208302017042002	MAYA DAMAYANTI, A.Md.Keb
11921	2468	198209032017042003	ROMLAH, A.Md.Keb
7931	2469	198209082009021003	SARIPUDIN, AMK
7354	2470	198209152011012003	LISDIYANTI, S.Farm., Apt
7358	2471	198209162010011008	CHARLES SEMBIRING, AMK
4444	8181	196905212007011008	PONILAN, S.Pd
4476	8183	196905232008012007	MAINIAR, S.Pd
11922	14805	200201112025212010	PIPIT SHOFIATUL HAYAT RACHMAN
7362	2472	198210222008012007	DEWI KUMALA PUTRI, S.Si.T
7367	2473	198210232009022002	IDA SUPRIAH, AMK
7371	2474	198210302009022002	MARDIANAH UPENDI, AM.AFMA
7376	2475	198211072006042007	PENI ROCHYATI NUFUS, A.MF
4490	8184	196905252008011009	AKHMAD FATHULLOH, S.Pd
4523	8186	196906022005012005	Hj. MUNIROH, S.PdI
4538	8187	196906022014061001	HAMBALI, S.Pd.I
7390	2478	198211172009022004	ENDANG LINA NOVIANI, AM.Keb
7395	2479	198211212009022005	DWIYANTI, AMF
7402	2480	198212042009021001	YUKI NASUKI, Dipl.Rad
4584	8190	196906032007011017	LADIM SUGIANTO, S.Pd
4598	8191	196906041990052001	NASIROH, S.Pd.SD
7942	2481	198212072017042001	NURHASANAH, A.Md.Keb
7412	2482	198212202008042002	dr. ISNADA  PUTRIANI SAID, M.Kes
7417	2483	198212262010012015	KHOMSATUN UMI MARFU`AH, A.M.Ak
7945	2484	198212262011012003	SITI MUTASYAROH, A.Md.Kep
1100	8218	196906172008012009	YUNISESVA HENDRA, S.Pd
1116	8219	196906181992122001	MULYANAH, S.Pd.SD
1117	8475	197003051997032005	EEN ERMAWATI, S.Pd
1130	8476	197003052008012011	MUNAWAROH, S.Pd.SD
11923	14806	200202242025211011	FEBY DARUS SALAM
7950	2487	198301222009022003	KURNIA TISNA IKANINGSIH, A.Md.PK
7951	2488	198301222017042008	SITI FATIMAH, A.Md.Keb
7443	2489	198301232009022006	NURIA FANTI, AMK
7447	2490	198302102011012002	INDAH PERMATA SARI, A.Md.G
1546	8248	196907071998022002	ENDANG ZAHARI, S.Pd
1144	8477	197003072000031003	DADEN KURNIA, S.Pd. SD
1159	8478	197003072002122002	MAESAROH, S.Pd.I
1175	8479	197003072008011009	MARTONO, S.Pd
7955	2491	198302102017042001	NIKLAH, A.Md.Keb
7958	2492	198303042010012004	RINI HANDAYANI, AMK
7961	2493	198303112017042001	ASNAWIYAH, A.Md.Keb
7461	2494	198303122009021001	BAIHAQI, S.Kep. Ners
1980	8277	196908031998022009	ENDANG TITISARI, S.Pd
1996	8278	196908032007012010	JAJILAH, S.Pd
11924	8279	196908042007012036	KASIAMMA NAINGGOLAN, S.Pd
2024	8280	196908072000032004	ECIH UNAESIH, S.Pd.SD
7965	2495	198303132017042001	JULAEHA, A.Md.Keb
7967	2496	198303152017042005	ADE TATI HERAWATI, A.Md.Keb
7475	2497	198303242008011003	HARRY FARDIANSYAH MUTIARAWAN, SKM
7478	2498	198303252006041007	SOPIAN SOLIHIN, A.MD. KEP
11925	2499	198303262010012004	MARGARETHA, S.TP
2040	8281	196908072007012018	NUNUNG NURANIYAH, S.Pd
11926	8282	196908072007012019	WARSINI, S.Pd
2070	8283	196908072014061001	RADEN MARSUDIYONO, S.Pd
7487	2500	198303292010012013	EMA MARIA ZULFAH MUSLIM, A.Md.AK
7492	2501	198304262011012002	MAETY AIRISKA, A.Md.Kep
7971	2502	198305022017042002	SITI ALIAH, A.Md.Keb
7502	2503	198305112008012005	ROUKMOWATI TYAS RAHAYU, A.Md.Keb
2085	8284	196908082000122003	SRI SUYATMI, S.PD
2101	8285	196908091998022003	SRI KODARIYAH, S.Pd.
2130	8287	196908102014071002	NASIB, S.Ag
11927	14807	200203172025211011	ADAM REZI SAPUTRA
7975	2504	198305112017042002	NURHASANAH, A.Md.Keb
11928	2505	198305132011012005	RATIH PRIDA ARINI, S.Farm
7512	2506	198305202009021005	ILHAM WAHYUDI NASUTION, AMK
7981	2508	198306012010012014	ATI SRI WAHYUNI, ST
2146	8288	196908121991032016	RATNASIH, S.Pd.SD
7525	2509	198306022009022004	DWIYANI NUR FATIMAH, A.Md.
7530	2510	198306022009022005	PRACETASARI YOKA MUNINGGAR, AMK
7536	2511	198306282006042010	FIRMANTI, S Si, Apt
7983	2512	198306292017042001	DEWI UTAMI HERLIYANI, A.Md.Keb
2162	8289	196908122007012018	MARYANI, S.Pd
2177	8290	196908152008012010	ADELLAH, S.Pd.I
2194	8291	196908191996011001	TETEN NURDIANSYAH, S.Pd
2210	8292	196908192008012006	DORMINA SIBURIAN, S.Pd.SD
7985	2513	198307052011012005	YULIA MINARTY, SKM
7986	2514	198307072017042001	MIYAH, A.Md.Keb
7551	2515	198307092006042006	ANI YULIANI, A.Md.Keb.
7991	2516	198307102017042004	FITRIYANTI, A.Md.Keb
7562	2517	198307272007011005	MUHAMAD RANDI JAENUDDIN, A.Md.Kep
7567	2518	198307302009022005	SITI NURJANAH, AMK
7578	2520	198308102008012007	Ns. NENENG HASANAH, S.Kep
7583	2521	198308222009022006	DINA BUDIASIH, AMK
7685	2546	198401112017042004	WIWIN, A.Md.Keb
11929	2522	198309022009022005	TRI ERNAWATI, AMK
7591	2523	198309072010012005	WAKHYU SETIYOWATI, A.Md.AK
7596	2524	198309082009022003	DWI HASTUTI, AMK
7602	2525	198309142011011001	DEDE KAMILUDIN, A.Md.Kep
2627	8319	196909122008012011	ENDANG NURLANAWATI, S.Pd
2640	8320	196909131999031003	BADRI, S.Pd
2671	8322	196909162003121001	SUPRIADI, S.Pd.SD
2687	8323	196909172008012009	SITI JUMROTI, S.Pd
7607	2526	198309182009022003	FENTI LOREN, AM.Kep
8004	2528	198309232017042001	DARA MURIANI, A.Md.Keb
7618	2529	198309262009022003	RINA NURHASANAH, AMK
7608	2782	198810132011012003	SUCIATI DWI HARINI, A.Md.KL
8007	2530	198309302007012006	SANTI SATRIAWATI SEPATONDU, SKM
7632	2532	198310102011012004	HETY OKTAVIANI DWI SAFITRI, AMd.KG
7637	2533	198311022014111001	dr. SANDHY PRAYUDHANA, Sp.O.G
2703	8324	196909202007012007	YOYOH KOMARIAH, S.Pd
2717	8325	196909232014071001	SUHENDI, S.Pd
2733	8326	196909252008012011	TITIN SUPRIJATIN, S.Pd
1189	8480	197003082007012015	NARWIAH, S.Pd.SD
1204	8481	197003092002122003	SRI HERYANINGSIH, S.Pd
8014	2535	198311152017042002	ASNAWATI, A.Md.Keb
8710	2536	198311162005012002	IMAS DARIAH PERMATASARI, SE
8016	2537	198312032017042003	ISNA RAHMAWATI, A.Md.Keb
11930	2538	198312062009022006	ERTINA NELLY EIRENE NAINGGOLAN, AMK
7660	2539	198312132006041008	WANDI MADI, AMK
11931	4162	196506071991031004	A SUSIONO
8020	2541	198312182017042002	SITI NURALIYAH, A.Md.Keb
7671	2542	198312202005011004	AYUP MILLADI, S.Farm.Apt
8023	2543	198312232017042003	ARNILIS SUGIARTI, A.Md.Keb
7678	2544	198312242008012002	DITAANDRIANI DAUD SUYADI, AMK
8025	2545	198401012017042005	IKA ARYANI, A.Md.Keb
11932	8349	196910242014072001	ZUHARTI, S.Pd.Sd
3098	8350	196910261993011001	JAYA, S.Pd.SD
3113	8351	196910291992122001	MUHADAH, S.Pd
4700	8352	196910302007012008	ROHANI MISMAWATI, S.Pd.SD
3144	8353	196911012002122002	MURNI ROTIYANI, S.Pd
8028	2547	198401132017042002	DEWI SUKMAWATI, A.Md.Keb
7690	2548	198401202011012004	UMI ANNURIA, A.Md
11933	2549	198401242009032008	SULY DEWI YANTIE, A.Md.Kep
8030	2550	198402022017042002	Hj. ENE KHOERIYAH, A.Md.Keb
3159	8354	196911012007011011	SUPARYANA, S.Pd
3189	8356	196911042002121003	SAPARHANAN, S.Pd
3205	8357	196911061999031007	ADI SETIADI, SPD
8031	2551	198402102017042001	SITI SULHAH, A.Md.Keb
7704	2552	198402112009021002	MUHAMMAD AWALUDIN, AMK
11934	2553	198403012009022005	DIAN RIRIS MARLINA, S.Kep. Ners
8034	2554	198403012017042001	IZA SITI AZIZAH, A.Md.Keb
6721	2574	198406102009022006	IKA SUCIANI, AMK
8036	2555	198403012017042011	YULIASIH, A.Md.Keb
8038	2556	198403072017042003	SITI YULIYAH, A.Md.Keb
7722	2557	198403112009022007	IIN INDRAYANI, AMK
7727	2558	198403162011011001	YAFISMAR, A.Md.Kep.
7731	2559	198403202008012002	FATHIA FATMASARI, A.Md.Keb
6665	2560	198403262009021002	IRWAN ABU DOWWI, AMK
11935	14808	200206162025211011	ALBI BANI KUSUMAH
7733	2561	198404012011012003	NURMALA, SKM
6677	2563	198404222009032002	Ns. YENNITA, S.Kep
7735	2564	198404232009022002	ASRI SAVITRI, A.Md. MPRS
11936	8482	197003102000032009	YAYAT OMYATI, S.Pd.SD
1233	8483	197003102007011044	SARIM, S.Pd
1249	8484	197003102014061002	AHMAD BAKRI, S.Ag
1264	8485	197003112008011004	ICHWAN NUR CHOLIS, S.Pd
1279	8486	197003121999032002	ROSIDAH, S.Pd
6684	2565	198404242010011019	AHMAD SURYANA, AMK
7738	2566	198404262017042004	NITA KARMILA, A.Md.Keb
7739	2567	198405062017042002	NUR AMAMAH, A.Md.Keb
7740	2568	198405112017042004	MAWADZAH MUHANI, A.Md.Keb
6699	2569	198405212009022004	MEGA MAHASTUTI, A.Md.Kep
1293	8487	197003122007011024	YUSMAN YAMIN, S.Pd
11937	8488	197003122014071001	IKIN SADIKIN, S.Ag
1320	8489	197003132008012011	IDA FARIDA, S.Pd.AUD
11938	8490	197003151997031005	MULYADI, S.Pd.I
6703	2570	198405282009021003	ROEMAN IRWANTO, AMK
7744	2571	198405282017042004	EUIS SUMIYATI, A.Md.Keb
11939	2572	198406012009021001	SIGIT RIYADI, AMK
7745	2573	198406012017042004	RENI SUSANTI, A.Md.Keb
11940	6023	196304181984121005	Drs. MAMAN
11941	2575	198406112011011001	dr. DEDI AGUS PERMANA
7747	2576	198406152017042004	MIMI BAHRIATUL KAMILAH, A.Md.Keb
6733	2577	198406172010012006	EKA YUNI ASTUTI, AMKL
6738	2578	198406192009022003	DIAN DWI RAHAYU, AMK
6743	2579	198406212011012006	MADE RATNA ARTIKA SARI, A.Md
11942	6024	196304191986102001	RINCE PARIDA
1350	8491	197003152007012010	SULASIH, S.Pd
6747	2580	198406222009022005	TRI WAHYU BUNGSUWATI, AMK
7749	2581	198406252017032001	SITI MUNAJAH, A.Md.Keb
6753	2582	198406282017042003	ELY CHANDRA S, A.Md.Keb
6755	2583	198407012009022003	ZAYYATI ETWINA MIRSAD, SST
11943	6107	196307091983052005	SUKIAH DARMAYATI, S.Pd
11944	6108	196307091998022001	Dra. YULITA WIDIASTARI
11945	6109	196307101984101009	FUAD, S.Pd.I
11946	6110	196307101984121006	MADNUR
11947	6111	196307111983052011	YULI YULIAH HENDIYANA, S.Pd.SD
7752	2585	198407102017042001	SITI PARIDAH, A.Md.Keb
6767	2586	198407112010011014	YUDI PERMADI, S.TP.
6771	2587	198407162010012009	ENENG IRMAWATI, A.Md.Keb
6776	2588	198407222009022002	ULYANAH, AMK
7755	2589	198407242017042003	MARIYAM, A.Md.Keb
6786	2590	198407272011012004	NUR ARIFAH LESTARI, S.Farm.APt
6791	2591	198408012009022003	LELY SUKARNO PUTRI, AMK
7756	2592	198408092017042003	SITI HORIAH, A.Md.Keb
6796	2593	198408172017042002	UUM UMAMAH, A.Md.Keb
6801	2594	198408252011012001	DAMAS SARI, S.Farm.Apt
11948	6112	196307111984102010	MASYITOH
6807	2595	198409072010012004	YANITA SAPTI, A.MF
7761	2596	198409082009022008	RIELA BRILLIANTIN, SE, M.Si
7762	2597	198409132017042003	MARYANAH, A.Md.Keb
6818	2598	198409172010011015	YUSHARDIAN, A.Md.AK
7768	2599	198409252017042004	ISMAWATI, A.Md.Keb
6825	2600	198410012009021003	DWI PRASETYO, AMF
7769	2601	198410012017042004	SITI TARMINIAWATI LIBRIYATI, A.Md.Keb
6834	2602	198410102009022005	TRI HANDAYANI, A.MK
6839	2603	198410112010011010	RAHAYU BUDI SANTOSO, A.MK
6844	2604	198410202010012013	RISMANIAR OKTAVIANI, S.Gz
11949	6113	196307121986031018	HAMBALI, S.Pd
11950	6114	196307131986101005	SAYADI, S.PD
11951	6115	196307131986101006	MAHYUDIN
11952	6116	196307131994022002	SANI
11953	14809	200211202025211015	MUHAMMAD WILDAN RAMADHAN
7776	2605	198410202017042002	ITA OKVIANAWATI, A.Md.Keb
6850	2606	198411192009022005	NORINA NOVIANTY, A.Md.Gizi
7779	2607	198411192017042002	HENI SRI PURWANTI, A.Md.Keb
7781	2608	198411282017042002	IDA FARIDAH, A.Md.Keb
11954	6140	196308071984102011	KOMARIAH
11955	6141	196308081984121002	AGUS KUSPERMANA, SPd
11956	6142	196308081988031007	AHMAD FAKHRUDIN
11957	6143	196308101983052007	NURHAYAH, S.Pd
6863	2609	198411292009022004	HOLILAH, AMK
6867	2610	198412062010012024	WINA DESTARI, A.Md.RAD
6875	2612	198501012017042002	NANA HASANAH, A.Md.Keb
6880	2613	198501022011012003	NI LUH ENIE MAYUNTARI, A.MF
6885	2614	198501122011012003	SITI HODIJAH, A.Md
7789	2615	198501162017042003	MARGARET LOUREN NAINGGOLAN PARHUSIP, A.Md.Keb
6893	2616	198501282009022004	AAN YUNIASIH, A.Md. Kep
6897	2617	198502042017042007	SITI ASTUTI RIANI, A.Md.Keb
8806	2899	197806112014071002	FERRY SETIAWAN, A.Md
11958	6144	196308101984101010	SAMSU
11959	6145	196308111989031005	MUHAMMAD YUSUF, S.Pd
11960	6146	196308121984121006	SUBHI
11961	14810	199205062025211100	DENI SETIA JATNIKA
7794	2619	198502172017042003	NURISA FEBRIANA, A.Md.Keb
7798	2620	198503082017042001	SITI NURHAYATI, A.Md.Keb
7799	2621	198503102017042012	UTAMI ADININGSIH, A.Md.Keb
7802	2622	198503112017042001	ELAH NURLAELAH, A.Md.Keb
11962	6147	196308131994032001	Dra. ROSLINA
11963	6148	196308141984101004	BENYAMIN
11964	6149	196308151984101011	MIRHAN
11965	6150	196308171983052013	IIN ROSTINI
7804	2623	198503112017042003	SRI SUKOWATI, A.Md.Keb
6920	2624	198503192017042004	DEWI ARISANDI, A.Md.Keb
13728	5316	196102101983051007	D WARNADI
6925	2625	198503222011012004	DINA NURDIANA, A.Md.Keb
7809	2626	198504192017042003	DIAN MAYASARI, A.Md.Keb
11966	6151	196308171984031011	TUJO NGADIMIN, S.Pd
11967	6152	196308171986101004	JAMSARI, S.Pd
11968	6153	196308181983052011	ESIH SUKAESIH
11969	14811	200212242025211014	MUHAMAD TAZRI
7814	2629	198504282017042002	KIKI EKA PRATIWI, A.Md.Keb
6945	2630	198504302011012003	LENA PRASASTI, A.Md.KG
6950	2631	198505072011012003	ARINI ERRIDHA, A.Md.A.K
6955	2632	198505102009022002	HAMIDAH, AM.Keb
7816	2633	198505222017042003	RINI AMALIA, A.Md.Keb
11970	14812	200302212025211007	APRIEN FEBRIAN
7817	2634	198505282017042003	SURYATI ATIYAH, A.Md.Keb
11971	2636	198506102017042005	ELIS PAJRIAH, A.Md.Keb
6985	2638	198506132009022001	FITRI YUNIAWATI, A.Md.Kep.
11972	6154	196308181984101010	WIJAYA, S.Pd.SD
11973	6155	196308182014061001	BASRIAN, S.Pd
11974	6156	196308202014062001	SITI MALIKATIN, S.Pd.SD
6991	2639	198506172010012007	FITRIYA NUR AZIZAH, S.Gz
6996	2640	198506202011012004	AIDA FITRIA, A.Md.Kep
6999	2641	198507012010012006	SAFIYYA, AMG
7003	2642	198507062010012021	ROSENDANG SITOMPUL, AMK
7008	2643	198507082010012015	NETTY SRI WARDANI, AMF
11975	6192	196310161984102004	ATIKAH
11976	6193	196310191987032006	HUSNIAWATI, S.Pd
11977	6194	196310201983052004	ELAH NURLAELAH
7825	2644	198507102017042011	AAN AZZIMAH, A.Md.Keb
7827	2645	198507202017042003	NURPADILAH, A.Md.Keb
7020	2646	198507272010012009	ANGELINA LINDAWATY NAIBAHO, A.MK
7829	2647	198507292011011001	DUDE SADWALUDIN, ST
7030	2648	198507302011012003	YULIANA, A.Md.A.K
11978	6195	196310221984102007	AYATI,  S.Pd
11979	6196	196310231984101006	DIDI SUKARDI, S.Pd
11980	6197	196310241984101003	IIS ISKANDAR, S.Pd. M.Pd
11981	6198	196310242007011003	SUTJIPTO, S.Pd
11982	14813	200304052025212009	NURUL AULIA AZZAHRA
7830	2649	198507312017042006	FARIDA, A.Md.Keb
7040	2650	198508032011012004	ANDRIYANI RAHAYU, SST
7052	2652	198508082009022001	ASTI UTARI, S.Kep
7834	2653	198508212017042008	RESI ROHIMAH, A.Md.Keb
11983	14814	200306032025211007	MUHAMAD RIDWAN
11984	2654	198508222011012006	WELLFA HESSY HAMER, A.MAK
7064	2655	198508252010012007	FIFI ARIFIYANTI, A.Md.Keb
7839	2656	198508312017042008	ESLI TRESIA SARAGIH, A.Md.Keb
7071	2657	198509202009022005	ARIEFYANI NURUL AZIZAH, Amd.Keb
11985	6199	196310251993032004	SRI ENDANG LESTARI, S.Pd.AUD
11986	6200	196310301986032015	JUHAENI
11987	6201	196311042000121002	NURHIDAYANTO, S.PD
11988	8492	197003162002122005	SRI SUPRAPTI, S.Pd
11989	8493	197003162007011012	TIMAN, A.Ma.Pd
7841	2659	198510102017042007	SITI MAEMUNAH, A.Md.Keb
7843	2660	198510142017042003	BAHRIYAH, A.Md.Keb
7088	2661	198510172011012006	SITI KODIYAH, SGz
7845	2662	198510252017042001	HAULAWATI, A,Md.Keb
11990	6273	196401271986032010	IKA SUPARTILAH
11991	6274	196401301984102002	SITI MARYAMAH
11992	6275	196401301986022001	SITI RIDA KARLINA, S.Pd
11993	6276	196401302007012002	NURHAYATI, S.Pd.SD
11994	14815	198212102025211079	MUHDI
7103	2664	198511032010012003	LULUK WIJAYANTI, A.Md
7847	2665	198511132017042002	IIP DALILAH, A.Md.Keb
7848	2666	198511142017042003	SITI KOMARIYAH, A.Md.Keb
11995	6277	196402011986032018	SUPARTINI
11996	6278	196402011986102005	JUHRO, S.AG
11997	6279	196402021983051001	SUBAGYA
11998	6280	196402021984101003	AULIA JAMALUDIN
11999	6281	196402021984102006	LENI NURZENI, S.Pd.
7116	2667	198511232009022004	MULIYANA, A.md.Keb
7852	2668	198511292011012002	RIZKI KHAIRI AMALIA, SKM
7122	2669	198512052009021001	NURDIN ARIFIN, AMK
7857	2670	198512162017042004	DESY ASTUTI PUTRI, A.Md.Keb
12000	6282	196402021986102004	SITI SUMIATI
12001	6283	196402061985092001	FRANCISCA PARINTEN, S.Pd.SD
12002	6284	196402071986031016	SARTANA, S.Pd
12003	6285	196402071986031017	ZAENAL ARIFIN
12004	14816	199601082025211065	MOCHAMAD RIZKY
7860	2671	198512162017042013	SIKTINA DESPIRANTI, A.Md.Keb
7134	2672	198512252010012010	SITI AMNAH, SST
7136	2673	198512272011012004	WIWIN NURFIKAYATI, A.Md.F
7863	2674	198512292017042004	DESI MEGAWATI, A.Md.Keb
7866	2675	198601012017042003	HUSNUL KHOTIMAH, A.Md.Keb
12005	6286	196402071998011001	USUP
12006	6287	196402091986101002	WINATA
12007	6288	196402091986101003	MAHFUDIN
12008	6289	196402092002122002	ECIN KURAESIN, S.Pd.SD
12009	6290	196402121986031018	ADI RUSYANA
7867	2676	198601082017042010	EKA WATI, A.Md.Keb
7151	2677	198601102011012005	DEWI TRISNAWATI, A.Md.Ft
7155	2678	198601222011011002	BINSAR LUMBAN GAOL, A.Md
7870	2679	198603032017042005	SUMIYATI, A.Md.Keb
12010	6291	196402121986032018	MUPLIPAH, S.Pd.SD
12011	6292	196402122007012008	N. UMDAH, S.Pd
12012	6293	196402122014061001	TAUFIK BUDIANA
12013	6294	196402141992021002	SUMAJAYA, A.Ma.Pd
12014	6295	196402151984102012	IPIT FITRIATNI
7871	2680	198603112017042002	SARTIKAH, A.Md.Keb
7872	2681	198603162017042004	IDA FARIDA, A.Md.Keb
7171	2682	198603242011012003	WIDYASTUTI, A.Md.Kep
7875	2683	198603242017042003	DEVI INGGERIANIE, A.Md.Keb
7176	2684	198603272009021002	CEPI FATAHILLAH, S.Kep, Ners
12015	6296	196402161984122002	ETI SUMIYATI, S.Pd
12016	6297	196402181984101007	AGUS SUSANTO, SPd
7186	2686	198604062009022001	EMY DWI ASTUTI, AMK
7192	2687	198604122011012003	EKA KURNIASIH, A.Md. Kep
7202	2689	198604152009022002	IRMA ALPINI, AMK
12017	2690	198604182009032007	APRILIA NUGRAHENI, A.Md.Keb
12018	6298	196402181986031007	MARJUKI, S.Pd.SD
12019	6299	196402192007011005	DIDI WAHYUDI, S.PD
7210	2691	198604212009022006	ITA PUSPITA, AMK
7215	2692	198605012011012003	WULAN DEWI SUKMAWATI AJIE, S.Farm.Apt
7886	2693	198605162017042006	PURBASARI, A.Md.Keb
7887	2694	198605212010012008	NURUL HUDA, SE
7229	2695	198606052009022006	YUNELIA, A.MD.KEP
8814	2913	198109302010012007	DAHLIA FITRI, SE
7890	2696	198606182017042004	ELY LAYINAH, A.Md.Keb
7892	2697	198606212011012006	NURUL YUNIATI, SKM
7241	2698	198606272011012003	RACHMAWATI UTAMI, A.Md.A.K
7246	2699	198607032010012009	NENENG SUHAERIYAH, A.Md.Keb
7912	2713	198609092017042004	SITI MUSLIHAH, A.Md.Keb
7250	2700	198607032011012018	NUR FAUZIAH, A.Md.Keb
7256	2701	198607152009021002	YAYAN SUPIAN, A.Md.Kep
7896	2702	198607172017042003	TATI SUSILAWATI, A.Md.Keb
7897	2703	198607202017042001	WINDA, A.Md.Keb
7899	2704	198607262017042005	FERA YULIANTI, A.Md.Keb
7274	2705	198608022011012001	CHAERUN NYSA, SST
7901	2706	198608022017042001	RUSNAH, A.Md.Keb
7282	2707	198608082011012005	SULASMI, AMd.G
7287	2708	198608102010011005	AGUS RIANTO, A.Mkg
12020	6300	196402211988032004	DAYATI, S.Pd
12021	6301	196402221992121001	SYARIF BUSTOMAN, A.Ma.Pd
12022	14817	199610152025212069	AYU OKTAVIA NITA
7292	2709	198609012009022005	ROMAULI MAGDALENA, AM.Kep
7904	2710	198609042017042001	WAHYUNI RAHAYU, A.Md.Keb
7297	2711	198609042017042002	NUR ENI WIHARYANI, A.Md.Keb
7300	2712	198609092011011003	ADITHYAR RACHMAN, ST
12023	6302	196402241999031002	WALSA RUSWANTO, S.Pd.
12024	6303	196402261984122003	SITI UMAYAH, S. Pd.I
12025	6304	196403011986031016	ACHMAD JAELANI, S.Pd
7307	2714	198610032009022003	SITI ZUBAIDAH, AMK
7313	2715	198610152009021003	HERU FIRMANSYAH, A.Md.Kep
7915	2716	198611242017042003	SITI WAHYUNI, A.Md.Keb
7323	2717	198611262011012004	IIM HARPAENI, A.Md.Keb
6638	2718	198611282009022004	RISMA NURMALAYANTI, SE
7921	2719	198611302017042002	IRMA NOVITA, A.Md.Keb
7922	2720	198612112017042002	SRI ASIH PURWASIH, A.Md.Keb
7335	2721	198612122009022003	ICE DIANASARI DAVISA, Am.KG
7339	2722	198612142009022005	NENENG MARFU`AH, S.Kep, Ners
7343	2723	198612232010012008	DEWI WAHYU KURNIAWATI, AMF
7391	2734	198703102009022002	LIA SETIAWATI, AMd.Keb
12026	14818	199405162025211090	MUHAMMAD SOPHIAN SETIAWAN
7930	2724	198612242017042001	NILA HERNIYANTI, A.Md.Keb
7932	2725	198701042017042004	DEWI RAHMAWATI, A.Md.Keb
7355	2726	198702062009022001	RUT HERMININGSIH, A.Md.KG
12027	14819	200006222025212041	SALSA YUNITA
7368	2729	198702122010012010	PERAWATI, A.Md.Kep
7372	2730	198702152010011005	MUHAMMAD HAEKAL, A.Md.Kep
7377	2731	198702162011011002	ASRIYAN FASA, A.Md.F
7381	2732	198702202011012003	MUCHLISA, A.Md.Keb
12028	2733	198703082009022001	IKA SETIAWATI, AMD.KL
12029	6305	196403012008011003	ALAM, S.Pd.SD
12030	6306	196403021989042001	TUTI HERAWATI, S.Pd
12031	14820	199405082025211082	MUHAMMAD TRESNA MEITRIADI
7396	2735	198703132010012012	ENDAH SRI PURNAMASARI, A.Md.Keb
7403	2736	198703192009021001	DEDI TRISUTRISNO, A.Md.Kep
7407	2737	198704272010012002	FITRIA ENDAH UTAMI, SST
7413	2738	198705212009022004	IKA YUNITA, AMd.Kep
12032	6307	196403021993032005	SUTARNI, S.Pd.SD
12033	6308	196403022014062001	NAWIAH, S.Pd
12034	6309	196403041986032011	SUHAESIH, S.Pd.SD
7418	2739	198706072010012007	SITI NURLAELA, A.Md.Keb
7946	2740	198706092017042001	LIA ANGGRAENI, A.Md.Keb
7948	2741	198706122010012013	ASTRI WIDYA NINGSIH, S.KEP
7430	2742	198706132010012005	RAMONA IFTIDA ARIEF, SKM
7435	2743	198707092010012003	YUYUN LISANTI, SKM
12035	6310	196403051986102004	JUMROH, S.Pd
12036	6311	196403051988031011	BUCHORI, S.PD
12037	6312	196403051988032009	ROCHAMAH
1395	8494	197003162014061001	BUDI MULYADI, A.Ma. Pd. SD
12038	14821	198810232025211083	DIMAS BRAHMANTYA DANANJAYA
7952	2744	198707232017042003	EKA ARISANDI, A.Md.Keb
7444	2745	198707292010012007	GINA NUR ANGGIANA, SGz
7448	2746	198708162009021002	YUDHA PURWANTO, A.Md.Kep
7453	2747	198708242010012013	ELVINA SIREGAR, AM.Keb,SST
9387	2932	196708221987091001	Dr. AZIZ GUNAWAN, MM
12039	2749	198709062010012003	SANTY NENCY SIBUEA, AMF
7964	2750	198709232017042004	SRI AYU WULANDARI, A.Md.Keb
12040	2751	198710042017042002	RISKA DWIASTI PUTRI, A.Md.Keb
7471	2752	198710102011012005	DEKALYA DEVITA, A.Md
7968	2753	198711082011011001	IRWAN NOVENDRA, A.Md.Kep
9479	2821	198211282006042013	RIZKY MARIA PUSPITA GIRSANG, SE
7479	2754	198711212009022002	VICCA FRIPIYANTI, AM.Keb
7484	2755	198712062011011003	MOHAMAD NURHABIBI, A.Md.Kep
7488	2756	198712102011012003	EVY ARIYANTI, A.Md.Kep
7493	2757	198712272009022001	ANITA TRISNAWATI AS`YAT, S.Kep
7498	2758	198801082011011002	WAWAN SETIAWAN, A.Md.Kep
3436	6324	196403152007011014	Drs. DEDE SAEPUDIN, M.Pd
12041	6325	196403161986032007	ARSIAH, S. Pd. SD
7973	2759	198801192017042001	NIA PRAMAYANTI, A.Md.Keb
7505	2760	198801222011012001	ANNIKE EFNITA, SGz
7977	2761	198802172010012007	TITIK PEBRIYANTI, S.Tp
7513	2762	198802212011011004	AMRAN SEBAYANG, A.Md.Kep
12042	6326	196403171986101005	SARJAYA WISESA
14723	16091	198408092025211067	DAELANI
12043	6327	196403172007012004	EMI SUHAEMI, S.Pd.
12044	6328	196403182007011005	WARTIM, S.Pd.SD
12045	6329	196403191984102009	NURFAIZAH
7518	2763	198803182010012004	INDAH LUSITASARI, AMKL
12046	2764	198803202011012003	TUTI RETNO ASIH, A.Md.Ft
7526	2765	198803212009022002	GELAR RAHAYUNINGSIH, AMK
7531	2766	198803292010012004	PANDE KADEK ARIESKA WIRA BUANA, A.Md.Keb
8762	2860	196807011989031006	SUPIYANI, S.Pd. MM
7537	2767	198804102010012003	HELDA APRIYANA, AMK
7542	2768	198804122011012009	RIZKHA ROSDIANA, A.Md.Keb
7546	2769	198805042011012001	NENENG FAUZIAH, A.Md.Keb
7987	2770	198805112017042002	TRI WAHYUNINGSIH, A.Md.Keb
12047	6330	196403191984122001	RAJIYEM
12048	6331	196403211984102007	ICIH SUTIATI,  A.Ma.Pd
12049	6332	196403211987022001	RUNASIH
12050	14822	198103122025211072	BASUNI
7552	2771	198805132011012006	SANI IMMA MEI SAFITRI, A.Md
7557	2772	198806182011012005	NUR KHALINI, A.Md.KG
7992	2773	198807062011012005	PRIMA YUNITA WAHYUNINGTIAS, S.KM
7568	2774	198807172010012004	PUSPITA GAHARU NISAA, A.Md
7995	2775	198807252017042001	NENG NITA ROSITA, A.Md.Keb
12051	6333	196403231986031009	AHMAD SUGIRO
1411	8495	197003171999031006	DULENDA, S.Pd.SD
7579	2776	198807292010012004	PRADINA YUSTISIA IMAN, AMK
7584	2777	198807302010012002	FITRI HIDAYAH, AMKL
7587	2778	198808112010012004	GIANNA SRI HARDIKA, AMF
7592	2779	198809252010012004	NUR HANI DWI SETIADINI, A.Md,SKM
7999	2780	198809262017042002	SITI FATIMAH, A.Md.Keb
7603	2781	198809302011012006	DWI SEPTIYANI, SST
12052	6413	196405231994052002	ROHILAH
12053	6414	196405232008012001	WARICIH, S.Pd.SD
12054	6415	196405241983082001	SURATMIYATI
12055	14823	198606042025211095	ROMI ALPANSYAH
7611	2783	198810292011012003	VARA OKTASANI, A.Md.Gz
7614	2784	198812192009022001	WITA WIDYAWATI, AM.Kep
7619	2785	198812222011012002	RACHMANIA CHAERANI, A.Md.Keb.
8008	2786	198812302017042006	SRI CITRA AYU LESTARI, A.Md.Keb
12056	6416	196405241986032005	Hj. SUHARTINI, SE
12057	6417	196405242014062001	AMINAH
12058	6418	196405251986101007	AHYADI
12059	6419	196405281986101001	INDAJAYA
12060	6420	196405291986032008	AAT AMALIAH, A.Ma.PD
7628	2787	198904182011011003	TEDI KUSTIADI, A.Md.G
7633	2788	198905162011012003	ANGGITA MEILIA ASRIANI, A.Md.KG
7638	2789	198908012011012005	KARTIKA ASTRI  FAJRI AGUSTINI, A.Md.A.K
8012	2790	198908212011011001	MOHAMMAD HASAN SYARIFUDIN, A.Md.Kl
12061	6421	196405301986031006	DEDI HUMAEDI
12062	6422	196405301986032009	ROHMAH
12063	6423	196406011986101005	SAEFUL BAHRI, S.Pd.I
12064	6424	196406032002122002	NENIH HERNIH, S.Pd
12065	6425	196406032008011005	AKHMAD HIDAYAT, S.Pd
7645	2791	198910192011012007	EGA SYASTI PUSPASARI, Amd.Farm
7650	2792	199002112011011001	ZAINUL ARIFIN, A.Md
7653	2793	199204032015032001	NURUL APRILIA FITRIANI, Amd.Keb
12066	2794	196104151982031009	H. EDI MURPIK, S.Pd
12067	2795	196104271982032003	Hj. CUCU KOMARIAH, SE
12068	6426	196406041986101007	SABAT
12069	2796	196110151982111001	PURYADI, S SOS
12070	2797	196111201983032010	APONG KUSMIYATI
12071	2798	196206121986032011	IDA FARIDA
12072	2799	196210222007011003	ISKANDAR
9481	2805	196811011993122003	DEWI YANTI, SE, M.Si
12073	14824	198707052025211126	SUDARJAH
12074	2800	196408121985032012	Hj. N ETI SISWIATI RAHAYU, S.Sos
12075	2801	196409072010011003	SUHANDA, SE
12076	2802	196508011986031022	DAHLAN
12077	2803	196607051990032003	RATNAWATI, S.Pd, MM
12078	6427	196406051983052002	SITI AMINAH, SPd,
12079	6428	196406051984101006	ROHMAN
12080	6429	196406061988082002	HARTATI, S.Pd
1426	8496	197003172008012009	MASIAH, S.Pd.SD
9482	2806	196902052002122004	Dra. ELIN HERLINA ROSMAYATI, M.Si
9484	2808	197005091990031002	BAMBANG SUSETYO, SE
9495	2809	197104022010012002	FRIMADONNA SIAGIAN, SH
9485	2810	197104061998032005	ASMAH, SKM, MKM
12081	2812	197201012007011031	JAJA TEJA SULAKSANA, SE
12082	2813	197206012014062001	YUYU PURNAMA
12083	2814	197302021994032003	SURATIN
9486	2815	197412052008012012	ERLINA KORTIKAR, SH.,M.Si
12084	6447	196406171988031010	DEDEH HUDAEDAH
12085	6448	196406181993011002	MUHAMMAD YUNUS, SE
12086	14825	199408132025211063	FAUZAN SADIEDA
9478	2816	197502032007012014	DEVI FIBRIYANTI HAS, S.IP, M.Si
9488	2818	197907072008011010	SUKRON, SH
9480	2822	198402182011011001	TRI SAMIHARTO, SE, MM
9491	2823	198503062010011015	ABDUL RAHMAN SYAFEI, SE
9493	2825	198804172011012005	RIDA AFRIYANI UTAMI, SE
8768	2870	197108272002121004	JAINUDIN, ST, MM
12087	2826	196111191986031010	DIDI RUSDI
12088	2827	196112241989031005	EDI SUPRIADI, BA
12089	2828	196203241982061001	JANUDIN, S.Pd
12090	2829	196205152006041006	HERNAWAN, S.Sos
12091	2830	196210081985031005	Drs. SUDARMAN
12092	6449	196406181994052001	ENGKAR KARYANAH, S.Pd.SD
12093	2831	196211241984091001	SUPRIYATNA
12094	2832	196303021988031008	NUMAN SURAHMAN
12095	2833	196303081991031006	SUYANTO, S.Pd
12096	2834	196306181993031004	NANA NIRWANA
12097	6450	196406201991032004	SUPRIYATI, S.Pd.SD
12098	6451	196406211989021001	TRIYANA, S.PD
12099	6452	196406222014061001	Drs. SUTEJO
12100	6453	196406241983081001	SUHERMAN
12101	6454	196406241993012002	DEDEH RIDAWATI, A.Ma.Pd
12102	2835	196306291992021001	KUSWANDI, S.Sos
12103	2836	196307231990031006	DERMAWAN, SE
12104	2837	196308022007011006	SUHERMAN
12105	2838	196312031995031003	DEDI SADIKIN, SE
12106	2839	196402052010011003	SUBYANI, S.Pd.I.MM
12107	6455	196406242007012006	NARTINI, S.Pd
12108	2840	196403022012121001	WARTA
12109	2841	196407042007011022	SUHENDI
12110	2842	196409012007011006	SARYONO
12111	2843	196409201993031007	NANO KUSNENDAR, BE
12112	2844	196411022010011001	SOLEH
12113	6456	196406251983052001	JAHARA MARDIYAH, S.Pd.SD
12114	6457	196406261986102004	PADILAH, S.Pd,SD
12115	2845	196412202007011006	TUKIRAN
12116	2846	196501012012121001	MUHAMMAD NASIR
12117	2847	196507252005011006	RUMDANA, SE
12118	2849	196508282010011003	MUHAMAD SUPENDI, S.IP
12119	6458	196406261994022002	EMI SULASMI, S.Pd.SD
12120	6459	196406292008012002	EEN SUHENAH, S.Pd.I
12121	6460	196407011989022002	SRI HARYATI, S.Pd
12122	14826	199412062025211078	MUHAMMAD FAIZAL FAROZI
12123	2850	196606062007011024	MOHAMAD IRWANSYAH
12124	2851	196607041992031013	SOFIAN SONTANI, SE
12125	2852	196609011991031011	ABDUL RAUF, S.Sos, MM
12126	2853	196611012007011005	NANANG MULYANA SIKNUN, SE
12127	2854	196612241991031010	ACHMAD SUGANDI, S.Pd, M.Pd
12128	2855	196701091990031004	SOBARI, S.IP
8759	2856	196706171992031008	Drs. MUHAMAD ILYAS, M.Si
8760	2858	196710191997031002	DANI HASAN SANUSI, STP,M.Si
8761	2859	196804021990032001	TETI HARTATI, S.Pd, M.Si
12129	6461	196407021990031007	M JAENUDIN
12130	14827	199502162025212064	DESI SRI PURNAMI
8763	2862	196905021991031003	ABDUL ROSMAN, A.Md
8764	2863	196905201989031008	Drs. SYAIFULLAH, MM
8765	2864	196908112007012016	RENI FARIDA, S.Sos
12131	2866	196911182007011024	MUSLIMIN
8766	2867	197001082008011004	NASELI, SH
8767	2869	197106232008011003	ENDANG SETIAWAN, SP
12132	6462	196407031984102010	MULYANI, S. Pd.SD
8769	2877	197211091997031003	H. BUDI KHUMAEDI, SKM, MM
8770	2879	197307241994031005	MUHAMAD ROMLI, M.SI
8798	2880	197308102008011006	SUHENDRA, A.Md
8771	2881	197310212010011002	MUHAMAD TAUFIK, S.Kom
12133	6463	196407042002122001	WINARTI
12134	6464	196407051986031023	ABDUL KOHAR, S.PD
12135	6465	196407061991032006	HANIPAH, S.Pd.SD
12136	6466	196407062007012007	Dra. N. IDA KADARWATI
12137	14828	199607242025212080	DITA INDAHSARI
8772	2883	197312212000032003	DWI ERAWANTI, ST
8773	2884	197403022008011014	AKHMAD SYARIF, S.Pd, M.SI
8774	2886	197408182009022002	DIAH MARLIANA, S.Si,
12138	6489	196408011986101002	HOLIS RAMA PRIHATIN,  S.Pd
12139	6490	196408021988031013	SUHERMAN
12140	6491	196408021991032002	LILI HAERIAH, S.Pd
12141	6492	196408021994032002	MUALIA, S.Pd
12142	6493	196408021997032002	NURHAYATI
8775	2887	197411242006042007	NESTRI ISTANTI, ST,M.Si
8776	2890	197512032002122005	YULIA RAHMAYANTI, ST
12143	2891	197512042010011007	GITA ARYANTINO, S.Sos
12144	14829	199008202025212087	NINE GUSTRIANI
8777	2893	197606282010012002	ATI RUBIANTI, S.Hut,MM
8778	2895	197612312006041010	SANDY NUGRAHA, ST, MT
8779	2896	197701192008011004	HERI SUCIPTO, SE
8785	2897	197702102011011003	EDDY CHANDRA WIJAYA, S.T, MT
12145	14830	199305032025211108	BUCHORI ANWAR
8780	2900	197806262002121008	AHMAD RUSLAN NULAJIZ, M.Si
8807	2901	197807012007011007	YATNO, S.IP
8781	2902	197812182010011007	BUBUNG BARKAH, S.Pd.I
12146	2903	197901262005022002	Hj. ANDI NILAWATI SYAM, S. Sos
12147	6494	196408041989041001	SUKAYAT
12148	6495	196408051986102012	MAESAROH, S.Pd.SD
12149	6496	196408051993011004	MARIP HERIYANTO, S.Pd
8808	2904	197901312010011012	Ir. RENDRA GANDHI SINGGIH YUHADI, S.IP
8809	2905	197903312008012007	ARUM DAMAYANTININGSIH, S.Kom
8782	2906	197906112006042006	MELANY WIDYASARI, ST
8783	2907	197907212008012007	RINA MEGASARI, ST, M.I.L
8810	2908	198004222005012012	REVVI HERLIEND, S.Si, MM
12150	6497	196408061986032013	Dra. HENI AGUSTINI
12151	14831	199111062025212092	TETI NOVIYANTI
8784	2910	198009112006042006	SUSANNA ENDY KURNIAWATI, S.Sos
8812	2911	198010212011012003	KUS INDRIYANI, ST
8813	2912	198101182010011003	M ARIF FADHILLAH, SE
12152	6498	196408062007012007	ROSALIA SUKARMI, S.Pd.
12153	6499	196408071984102012	SUKAESIH
12154	6500	196408081986032019	SRI FATIMAH, S.Pd
12155	6501	196408081994032006	H SITI ROHASAH, S.Pd
12156	6502	196408101984121001	ANTAJAYA
8815	2914	198110142010012009	SURYANI BUDI ASIH, ST
8816	2915	198308252010012011	DENA ALFIANI , S.Hut, M.Si
8786	2916	198312302010012011	SANDRA DWI SARI, ST
12157	6503	196408101986101010	MOHAMAD YAHYA
12158	6504	196408101991032006	RINTA ITA SETIA
12159	6505	196408102007012012	SUPARMI, S.Pd
12160	6506	196408121986032017	E JUBDAH TUNAH DIAH, S.Pd
12161	6507	196408131991032003	MAESIAH, S.Pd
8818	2918	198501072011012004	SINDHY YANUAR LESTARI, S.T
8819	2919	198705292011012009	FITRIANI ASNAWI, ST
12162	2920	195906271988101001	H. BANTENG IDARTO, SH. M.Si
12163	2921	196101191993032001	RT TATI HERAWATI
12164	2922	196110131983032006	DIYAH ERAWATI
12165	2923	196208141992032004	HJ. YETTY HARYATI, SH.M.Si
12166	6508	196408152012122001	SRI LESTARI
12167	6509	196408161985032009	KEMALA DEWI
12168	6510	196408161993012001	NING LESTARI, S.Pd.SD
12169	6511	196408171986102007	TRI AGUSTINI, S.Pd.SD
12170	6512	196408171994052002	HUNAENAH, S.Pd.SD
12171	14832	199310052025211090	MOH RIDWAN LUKMANUL HAKIM
12172	2924	196209041989011005	AHMAD HASTOMI ARSAD, S.Pd
12173	2925	196311082002121003	EDI SUMANTRI
12174	2926	196407051993122002	Dra. S. FATIMAH, M.Si
12175	2927	196503192005011004	ABDUL HALIM, SE
9395	2933	196711182007011006	HARTA JAYA, SE
12176	2928	196503272007011006	ENTIS SUTISNA
12177	2929	196601241993031005	RD SOPIAN, SE
12178	2930	196607042007011023	NURJAYA
12179	2931	196607062007011021	SATIBI
12180	6513	196408171996011002	Drs. WAWAN
12181	6514	196408191983051001	TANU, S.Pd
12182	6515	196408221984102004	TITIN SURTINI, S.Pd
12183	6516	196408271988031003	JAHALIM
12184	14833	198307052025212067	SUMARNI
9388	2934	196802151988031002	H. ELIH KHAERONA, S.PD, M.SI
9396	2935	196804102007011018	MUHAMMAD ARSAN, SE
12185	6517	196408271991031007	JUHRIAT, S.Pd.SD
12186	6518	196408281986102006	SITI MAMAH SURYAMAH
9391	2939	197104012007011012	UDIN, S.Ag.,M.Si
9399	2941	197204042007011029	SOPIYAN SORI, S.Kom
12187	2958	199301022016092002	LISA DWIARI ASTUTI, ,S.STP
12188	6519	196408282009012001	SRI YUNIATI PRIYATNA
9392	2944	197312191994031003	ACHMAD HAFID, M.Si
9402	2945	197501262009012003	YENNI, S.IP.
9403	2946	197503032014061001	SADUNI, SP
9406	2949	197805282010012005	ATIN HARMIASIH, S.E.
9393	2950	197902072008012008	SITI ROHMAH, SE, MM
9394	2951	197909092008011010	DENI SEPTIAWAN, S.Sos, M.Si
9407	2952	197911192010012009	RATIH HADIYATI SUNINGSIH, SE
12189	2959	195908151986031013	Ir. DEDEN SOMANTRI, MSI
12190	6520	196408291984102004	HOLILAH, S.Pd.SD
9408	2953	198010282006042014	NOOR AINUN, SKM
9410	2955	198204242008011005	DIKDIK SODIKIN, S.E
9411	2956	198710062010012006	DEWI OKTAVIANI, SE
9412	2957	199203212015071001	RAHMATULLAH AZIZ, S.STP
12191	6521	196408302007011003	SUPARTA JUNAEDI
12192	6522	196409021994022001	SRI SUMIATI
1458	8498	197003201998022002	SRI UTAMI, S.PD
12193	14834	198807122025211116	MUHAMAD ARIEF
12194	2960	196103201986031012	H. SUROJUDIN, SH,MM
12195	2961	196104101983032010	JOHAR WINDARSIH
12196	2962	196202191986112001	Dra. Hj. TUTI SUJANA, M.Si
12197	2963	196210011994031004	Drs. MUKHAMAD HIDAYAT, MM
12198	2997	196502101984101001	DONA RAMDHON
12199	2964	196210071985032010	Hj. AAN WIDARIASIH, S.Pd, M.Si
12200	2965	196301251982061001	BASRI
12201	2966	196311101986031023	ALCAF MAHAJAYA
12202	2967	196403032003122003	ROYETI, S.E
12203	2968	196403121993112001	Dra. SUMARTI KUSTINA
12204	3011	197008242005011003	ENCU, SE
12205	6544	196409241986072001	NAPSIAH
12206	6545	196409281986101001	SUBANDI, A.Ma.PD
12207	6546	196410011984122003	JUJU, S.Pd.I
12208	2969	196407261986022001	Hj. INDAH PUSPITA
12209	2970	196409111984101002	SARIPUDIN JUHRI, S.Pd, M.Si
12210	2971	196409151986032021	SUSILOWATI LESTARI, SH
12211	2972	196411081992021001	DARMUJI, SH
12212	2973	196502261986032009	Dra. SITI ZAHRO, M.Si
12213	6547	196410022007012002	MARYATI, S.Pd.SD
12214	6548	196410052014062001	KUSMIATI
9353	2976	196802231994012002	NURJANNAH ENDAH RAHAYU, SE
9357	2977	196804132007012020	ATIKAH, S.Pd
9362	2984	197208032008011003	ROBIUL BAIDILLAH, SE
9354	2979	196903031990122001	MURWANI, S.SIT
12215	2981	197102112008011003	WAHYUDIN, SE
9361	2983	197111292003122002	TITIN, SE
12216	6549	196410071991111001	Drs. ROCHMAN DARJA PUTRA
9363	2985	197501112010011003	ERWIN KURNIAWAN, SE,MM
9364	2987	197603262006042013	RIRIES LUCKY SOFIENDA, A.Md
9365	2988	197705102008012012	NENENG SALBIYAH, S.PD
12217	2990	198711202011011004	ANDI SETIAWAN, SE
12218	6550	196410101994031006	Drs. ABD AZIZ
12219	6551	196410111984102004	NEKA IRANA, S.Pd.SD
12220	6552	196410121984102004	NINA MULYANAH
12221	2992	196202031992031005	ACHMAD SYAFEI, .S.IP
12222	2993	196206031989031010	SARJAYA, S.Sos
12223	2994	196402041986021004	MUJIYANTO, S.Pd, M.Si
12224	2995	196406011991031006	A SUHERMAN
12225	2996	196408201986032013	Hj. MURTASIAH, S.Sos M.SI
12226	14835	198711192025212063	DENOK SRI WAHYUNI
12227	2998	196504172007011025	RUHIYAT
12228	2999	196505062007011014	ANTO SUWANTO
12229	3000	196605091989031006	WIDODO MEI SETYAWANTO
12230	3001	196606271994031003	H. WAHYU SURYANA, S.Sos, M.Si
12231	3606	196307071989011003	Drs. MOHAMAD ARSAD, MM
12232	3002	196610242007011007	EDY KURNIADY
9519	3003	196703121993012003	Dra. RATIH RAHMAWATI, MM
9520	3004	196703151986031003	Drs. H. ACHMAD TAUFIK, M.Si
12233	3005	196708202007011012	NASIP
12234	6553	196410131986032008	JUMAENAH, S.Pd.SD
12235	6554	196410141986102005	SUMARNI, S.Pd.SD
12236	6555	196410151983051001	MUHTAR, S.Pd
12237	6556	196410161986102004	LELY SUHERYATI, S.Pd, M.Pd
9521	3006	196804162008011012	MOHAMAD TARLAN, S.Sos
9522	3012	197010182006041004	WAWAN HERMAWAN, S.Pd
8266	3013	197205162005011013	WISNU WARDHANA, SE., M.Si
9523	3014	197206141998031011	RD MAFTUH HASAN HARKONI, SP, M.Si
9529	3015	197506062007011012	AHMAD WAHYUDI, S.IP
12238	6557	196410161994031002	Drs. SLAMET
12239	6558	196410201994022002	ROJANAH, A.Ma.Pd
12240	6559	196410221986032005	RUMSAH, S.Pd.MM
15169	14709	199112032025211066	BUNYAMIN
12241	6560	196410241994052001	DEDAH, A.Ma.Pd
12242	14836	197803242025211031	RAHMAT
9530	3016	197509282008011005	NANANG CHAERONI, S.Pd M.Pd
8654	3047	196808101999011003	AGUS SUPRIATNA, S.Sos. M.Si
9524	3021	198109172000121001	ANDI SULAEMAN, S.STP
9536	3023	198212202009012003	DAHLIYANTI, S.IP
9537	3024	198404142010012029	NITA SETIAWATI, S.IP
8711	3048	196808172007011025	AGUS TAHYANI, S.IP, M.Si
12243	3025	196201121994031004	AGUS DJAMILI
12244	3026	196208272008011001	SURYATIN
12245	3028	196312231983031005	NONO SUDARNO, ST., M.Si.
12246	3029	196405181992101001	JAKA
12247	3030	196412302008011001	TATANG SUTARYA
12248	3031	196503161985031005	Drs. UNDAGI UNGGUL WIBOWO
12249	3032	196504121987031028	DIDI ROSIDI, SKM, M.Si
12250	3033	196506261992121002	Drs. BAMBANG HARIS KAMAJAYA, MPD
12251	14837	198105012025211091	JAENUDIN
12252	3034	196507252002121002	DADANG SANJAYA, SE
12253	3035	196512021992032005	ERNA RESTIYOWATI, SE
12254	3036	196512022005011004	SUHANDA, S.IP
12255	3037	196601282003121002	KAMALUDIN, SE
12256	3038	196610061990031006	AGUS SUPARMAN, SE
12257	3039	196704122005011009	JAJANG TEJA PERMANA
8652	3042	196803202008011004	ERRY KADNAN KURNIADI, ST
8708	3043	196804132005011004	MOHAMAD SABARUDIN, S.IP
8653	3045	196805252002121009	DANANG EKA HANDAYANI, S.Sos
10197	3049	196809212002122003	SAPTA LAELANI, SH, MM
8655	3050	196809271994031002	Drs. TJETJEP HINDARYANTO, M.M
8712	3051	196906082007011024	HARYADI WAHYUDI, S.IP
8656	3053	196908252002121001	HEDI MOCHAMAD HERTADI, SE
10496	4340	197402122003122003	ACI SULASTRIYANA, S.Pd
8713	3054	196911202007012013	HENY INDARTY, S.IP
8657	3056	197006151991032004	Hj. NURBAETI, SE
8715	3057	197010142007011011	MOHAMMAD SOLIHIN, SE
8658	3058	197012071998031005	BENI RACHMAT, SH
8717	3060	197012092008011004	DAMAN HURI, ST
8659	3062	197103142002122009	ANA SHOBA, ST.,M.Si
8660	3064	197202082008012008	ANITA SUNIATI, SH
8720	3065	197205112007011012	RONNY, S.IP
8661	3066	197301291999011001	AJI JANUARDHI NUROGO, SE.,MM
12258	6561	196410281989021002	ADE SUMARNA, S.Pd
12259	14838	198906222025212081	AISYAH AMALIAH
8665	3068	197303202002121007	ABDUL FATTAH DANIKAWAN, SE
8666	3070	197307192005011005	ABDUL MUNIR, SP.,M.Si
8668	3072	197310212002121005	FAJAR BUDI PRIYADI, S.AP, M.Si
12260	6562	196410301988032003	SUGIYEM, S.Pd
12261	6563	196411011986022005	MASNELLI, S.Pd
8633	3074	197404172005012010	RUSMIYATI ARIESTIA MUHTAR, SE
8634	3075	197406091999011001	HADIYANTO, S.IP,MM
8670	3077	197409032005012010	ETI KUSNAWATI, S.E.,M.Si
8635	3078	197410182008011003	OKI FITRIYADI, ST
8671	3079	197411262002122004	ADE EVA SURYANI, SE
12262	3080	197505061996021002	ELY SUHERLY, S.Pd
8672	3081	197506022007011012	ROSID, S.IP
8673	3082	197507272002121006	M SAEPUL ROHIM, ST
12263	6564	196411011986101002	AE NURYANDI, S.Pd
12264	6565	196411041986102011	KOKOM MARKOMAH
12265	6566	196411061986032011	ENTIN MARTINI, S.Pd.SD
12266	6567	196411071984122002	SURIAH
12267	6568	196411082000121001	Drs. ERWAN
8637	3083	197508291995031001	AGUSTIN RIZAL, SAP
8638	3084	197511252006042019	ANNA NOVIANTI, SE., MM
8675	3086	197611082010011005	MUHAMMAD IQBAL, S.IP
8676	3087	197703152003121004	DEDY, S.IP
12268	6569	196411092007012009	LINAH SUMARLINAH, S.Pd.
12269	6570	196411102014061001	MULHAT
12270	6571	196411121986102004	NENENG YUNARSIH
12271	6572	196411141988032005	MUYASAROH, S.Pd
12272	6573	196411162007012003	SRI SUSILOWATI, SE
8639	3088	197705272006041021	HAERUDIN SETIAWAN SETIA, ST ,M.Si
8677	3089	197803012008011005	SUNARDI, ST
8678	3090	197805182010011007	NANDANG SUMIRAT, S.IP
12273	3091	197808122006041020	M AGUS RAMDHAN, ST, MT
10214	3111	198312042009021004	MUHAMMAD IQBAL BELLAMY S. SUME, SE
8680	3093	197902172005011009	HENDAR, S.IP
8681	3094	197903092008011002	RIDWAN FARID, SE
8682	3095	197904062010011010	BAMBANG ANDRIE SOFYANTO, SE
8683	3096	197907292010011011	LEO LENTANA, SE, M.Si
8684	3097	198006302008011006	ASEP SUANDI, SH
12274	3190	196201181992021001	R E WATIMENA
8687	3099	198009212014061004	DEDE PAHMI ROSID, S.Sos
8688	3100	198104292010011008	H. INDRA KURNIAWAN, ST
8640	3101	198106042008012009	BAHIAH, ST
12275	6574	196411221984102003	ENTIN NURFAYATIN
12276	6575	196411241986022005	Hj. EUIS ENDANG, S.Sos
12277	14839	198410202025211084	ARIF FIRMANSYAH
8689	3102	198107142010011024	DAMIANUS HENGKY GUIDO, ST
8690	3103	198107262005011006	ANDHONO SETO TASDIK, SH
8691	3104	198110212002121006	H HASBULLAH, S.Sos,.M.Si
8692	3105	198111302008011002	FAKHRUROJI, SE
8667	3106	198112142010011010	SAIFUL AZIS NURI, ST
12278	6576	196411271992122001	Hj. SUSI HANDINI
12279	6577	196411271993011001	MUHADI, S.Pd.SD
12280	6578	196411281988031010	JARKASIH, S.Pd
12281	6579	196411291986022001	TITIN SUPRIHATIN HADIANI, S.Pd
8693	3107	198206182010012008	NUR SYA`BANIATI, ST
8695	3109	198307092010012006	ULFAH HASANAH, SE
12282	4354	196402121986031017	TARMA, SE
8697	3112	198401072003121007	APDIANSYAH, SE.,M.Si.
8698	3113	198402012010011016	MOCH ADITYA SUDRAJAT, SH
8700	3115	198506082011011005	RULLY RAMADHAN, SE
12283	6580	196411292007012007	Dra. SITI MARIAM ENDRI PRASETYORINI
12284	6581	196411301986022003	KASMIATI
1472	8499	197003202005012012	NURLAELAH, S.Pd
8701	3116	198509172011012005	NENI DWI HANDAYANI, SE
8703	3118	198607142011011003	ANGGI KUSUMA, SE
8704	3119	198710202010012003	PUTRI RAHMAWATI, SE
12286	4355	196404171985032012	MARYAMAH, S.IP
12287	3120	195903111983021004	Drs. H. TETENG JUMARA, MM
12288	3121	195907171978031002	M Z MUTTAQIN, S.Ag
12289	3122	196010271987012001	ETI KARYATI, SH
12290	3123	196104171983081002	MARIN
12291	3124	196106201982102002	SOFI INDRIATI
12292	3125	196106251982111001	KOMAR HIDAYAT, SKM, M.MKes
12293	6610	196501061983081001	HERMAJAYA
12294	6611	196501062007012004	TETI LESMANAWATI, S.Pd.I
12295	6612	196501101988102001	N WASRIAH
12296	14840	198703132025211088	SAEPUDIN
12297	3126	196110061986032005	YAYAH AMALIAH
12298	3127	196201261989012001	drg. UMAMI ULFAH
12299	3128	196201291983032010	ENI SUDARYATI
12300	3129	196205051992011003	Drs. EDI KUSMAYA, M.Pd
12301	3130	196205101986031026	HAERUDIN, S SOS
12302	6613	196501111986101005	ISHAK
12303	6614	196501111988031009	MANSUR
12304	6615	196501111990031006	MOHAMAD SYARIFUDIN, S.Pd
12305	3131	196206241989032001	YANTI DIAH IRIANTI
12306	3132	196210051984101013	SAMIJAN
12307	3133	196212261994031006	CHRISYANTO HUTABARAT, SE
12308	3134	196303101989031013	MAAT
12309	3135	196305011989022001	SITI MAEMUNAH
12310	14841	199305032025211105	AHMAD SUHAERI
12311	3136	196306172002121002	ATMAJA
12312	3137	196307101985032005	YULIANTI
12313	3138	196308071983051006	ASMAYADI, S.Pd
12314	3139	196311221993032004	YENNY M ZEIN, SH
12315	3140	196312261984032002	YENI MULYANI, S.Sos.M.Si
12316	6616	196501112014061001	SUHERMAN, S.Pd
12317	6617	196501122007012003	NURHARYATI, S.Pd I
12318	6618	196501122008011002	MUHIMIN, S.Pd
12319	6619	196501131988031009	SUEB
12320	6620	196501131998021002	JAPON RIYANTA, S.Pd
12321	14842	199604152025211077	MUHAMAD SYUKRON MAKMUN
12322	3141	196401181988032004	HAYUNIH
12323	3142	196404031986031025	AHMAD
12324	3143	196405121989032008	NINING SUHAETI
12325	3144	196410201992031006	Drs. TUGIMIN
12326	6621	196501181988031011	H. MOHAMAD AAN SYAHRUDIN, S.Pd.SD
12327	6622	196501181998022002	KHOLILA, S.Pd.I
12328	6623	196501201986101003	PENGKI
12329	6624	196501211994032002	KUSNIATI, S.Pd.SD
12330	3145	196412041983122001	IDE CHANDRA HERLIA, SKp, MM
12331	3146	196412212001121002	dr. DAUD PARLAGUTAN HARAHAP
12332	3147	196504081986101010	MADRAUP, S.Pd.
12333	3148	196506101986101009	LEPAI
12334	3149	196603041988031020	EDEN SUPARMAN
12335	3150	196607292005012001	LILIS YULIASIH
12336	6625	196501241986102004	ALIMAH GUNAWATI
12337	6626	196501271986102003	DEDE RUKIATI, S.Pd
12338	6627	196501302007011008	SUWARMAN, S.Pd.I
12339	6628	196501311986102002	NYI PATIMAH, S.Pd. SD
12340	3151	196611281993012001	SITI AISAH, S.Si.T.Keb
12341	3152	196703152008011006	DENI, SE, M.Si
8331	3153	196708081990032006	MARINAH, SE
8332	3154	196708191992121001	SUKANTA, S.Pd
8333	3155	196710221991031006	KUSNAEFI, S.Pd, M.Si
8334	3156	196712161990031008	SUMANTA, SKM, M.Si
12342	14843	199607082025212082	ASSYIFA FATIRAHMA
8335	3157	196802041992021001	BASRI, SE
8355	3158	196809232003121002	SURYADI, SE., M.Si
8336	3159	196809281994032009	FITRIANA WAHYUNI, Am,Keb
12343	6629	196502012007011013	NAWAWI, S.Pd.SD
1487	8500	197003232002122007	SRI EKA BUDIATI, S.Pd
1501	8501	197004012008012015	N. JUHARAH, S.PD.I
1517	8502	197004022007012014	IAH MISKIAH, S.Pd
8337	3161	196903091992031004	MANGEMBANG MARBUN, SAP
8338	3162	197004292007012006	SITI MULYANAH, S.Ag. M.Si
8339	3164	197008301990032001	MURNALISA DANI, SAP, M.Si
8513	3221	196805202006041017	ALEXANDER PUTTILEIHALAT, A.Md
8340	3165	197107101991022001	LASMIATI, SST
8341	3166	197108161992032004	ALPULAELAH, SKM
8342	3167	197206302002122002	SRI WAHYUNI ST, ST
8343	3168	197208292006041010	dr. AGUS HUSEN SETIAWAN, M.MKes
12344	6673	196503091986032012	NARYATI
12345	6674	196503091988031009	MUHYAR RIVAI
8344	3169	197210311998032004	ELFERIDA PANJAITAN, SH
8345	3170	197303162007012005	ETI ARIYATI, S.Sos
8346	3171	197305112006042003	SAINI, S.Pd.,MM
8358	3172	197310061998032005	SUNARNI, SE
12346	14844	199703272025211066	IMAM KAMARULLAH
8347	3173	197312112009021002	HANANTO PUTRO SEMBODO KUSUMA W, ST, MM
8348	3174	197406121993122001	Dra. RD ANNA RATNA MAEMUNAH, M.Si
8349	3175	197503022008011001	ADE HUTAMI, S.Ip
8359	3176	197504222010011011	BAMBANG SIGIT MARYANTO, SE
12347	6675	196503101988031011	SUPANDI SAPUTRA, A.Ma.Pd
12348	6676	196503101992032008	ETI SULASTRI, S.Pd
12349	6677	196503111992122001	RODIYAH, S.Pd.SD
12350	6678	196503112002121004	MUSLIM, S.Pd.SD
1049	6679	196503121988031009	JOHARI, S.Pd.SD
8360	3177	197508152010012010	IIN HARYANTI, A.Md
8361	3178	197609122008012013	NUNUNG NURJANAH, S.E
8362	3179	197701052010012005	DWI ROHAYANTI, S.K.M
8350	3180	197703121998031001	NURHADI, SE
8351	3181	197810152003122005	LILIS HIAROH, AM.Keb
12351	6680	196503122014061002	RAHMAN
12352	6681	196503131988031014	BASONI
8352	3182	198003062006041013	H. SUDIN WAHYUDIN, SKM
8363	3183	198107152010012005	NIA KURNIA, A.Md
15601	15348	198411102025211111	ALEK
8353	3184	198203242005011006	MUHAMAD RIDWAN FIRDAUS, SST
8354	3185	198210232006042009	DUMA EVA MAGDALENA SIMANJUNTAK, S.Psi
8528	3247	198011292005011006	HARI SUPRIONO, A.Md Tek.Mesin
8364	3186	198512312010012009	RATNA MUTIARA, A.Md
12353	3187	196103111985121001	AZHARI, SAP
12354	3188	196106012007011004	MAT NUR
12355	3189	196106261986031018	Drs. BAMBANG MARDI SENTOSA, MM
12356	3253	195811251986031009	Ir. H. HERRY WIBOWO BUDHI RAHARDJO, MM
12357	6682	196503131991031010	UBAEDULLAH, S.PD.SD
12358	6683	196503141992122001	Hj. NAJWAH
12359	6684	196503142007012007	HASANAH, S.AG
12360	6685	196503142014072001	SITI MARHAWAH, A.Ma.Pd.SD
12361	14845	199712092025212064	IMAS ASTATI
12362	3191	196201212008011002	HALIMI
12363	3192	196202071993031006	KAMIDI
12364	3193	196202171985021001	MULYANA
12365	3194	196203152006041003	UBAEDI
12366	3195	196207111983081001	A JUMENA
12367	3196	196212051990111003	SUMARTO
12368	6686	196503151986031013	WAHIDIN
12369	6687	196503151989012005	NUR SITI HAWAROH, S.Pd.SD
12370	6688	196503171986102003	NURMAWATI
1533	8503	197004022007012015	MURNI MAESYARAH, S.Pd.SD
12371	14846	200010112025211030	DAUTAMA RYZZA PUTRA
12372	3197	196212221992031009	HUMPHREY REINTZEL LEWAKABESSY, SE. MM
12373	3198	196304052007011015	M. ROHIN
12374	3199	196306092007011008	M. SAKUM
12375	3200	196312012007011007	MUKATAB
12376	3201	196401151993101001	DEDI JUMHANA, S.Pd
12377	6710	196504061986031011	SANUSI
12378	6711	196504061992121002	UJAR, S.Pd
12379	6712	196504061994021002	M SUPYANI, A.Ma.Pd
12380	3202	196403231995031003	EDWART PASARIBU, SE
12381	3203	196405021984101008	ASMUNI
12382	3204	196405181984101004	RAKINAN, S.Pd, M.Pd.
12383	3205	196408171994031004	TUSYANI
12384	6713	196504071986032024	EEN HERLINA
12385	6714	196504071992122002	SUSI AFRIASIH
12386	6715	196504091986102006	Hj. MURSILAH, S.Pd
12387	3206	196409141997031004	BUDIMAN, ST
12388	3207	196506111992031010	Drs. SLAMET SANTOSO, MPD
12389	3208	196508141986031010	TOTO SRI HARYANTO, S IP
12390	3209	196510152002121001	NURHADI, S.IP
12391	3210	196511072008011001	UDING EFENDI
12392	14847	199008112025212082	JUWITA ADELINE ILHAM
12393	3211	196512141994021001	BAMBANG SUHARTADI, SH
8509	3214	196708142007011013	UDIN, S.IP
8510	3215	196711032010011001	CECEP SLAMET SETIADI, ST.
12394	6716	196504091989021001	KOHARUDIN, S.Pd
12395	6717	196504101986102008	ASNI RINAWATI, S.Pd
8500	3218	196802222002121005	IMAN KURNIAWAN, SE
8512	3219	196802222002122001	ALMIYATUN, S.H.
8501	3220	196802291990061001	Drs. H. SAMSUDIN, MM
12396	14848	199008262025212060	VINA AGNESTYANTI
8502	3222	196905032002121002	DANY WIRADANA, S.Sos.,MM
8503	3223	196910212005011003	NORMAN DAVIQ, SE.,M.Si
8504	3224	196911242008011009	YOSEP NURHIKMAT, S.Sos
8505	3225	197001042006041011	SUKRI, SE
12397	3226	197011242007011005	HIKMAT RAMDHANI
12398	6718	196504101988031014	WAHYU, S.Pd. MM
12399	6719	196504111990031009	ZARKASIH, S.Pd
12400	6720	196504121986101007	SURIYATMO
12401	3231	197306101995031007	DARJU, S.Sos., M.M.
12402	6721	196504122008011004	BUSTOMI, S.Pd.I
12403	6722	196504132007011015	DODO SUHENDRA, S.PD
12404	6723	196504151986031014	ENJANG SUHERMAN
1547	8504	197004022007012016	NURLAELA, S.Pd SD
8506	3233	197312172010011004	BAMBANG DWI PURWANTO, SE
8519	3234	197401012007011028	WAWAN SETIAWAN ER, SE
12405	3236	197405082007011007	SUTRISNO
8521	3237	197408022007011008	ACHMAD BUNI, S.Sos
1561	8505	197004022014062001	SITI HAERONI, S.Pd
12406	14849	197303152025212021	ENDANG HANDAYANI
8523	3239	197506122008011011	CECEP MULYADI, SE
12407	3240	197605042007011008	MACHYUDI
1575	8506	197004032007012009	MIMIN SUHERMIN, S.Pd
8526	3244	197801272009021002	ZAENAL ARIFIN, SST
8507	3245	197807052006041032	TOPIK, S.Kom
8527	3246	197911092010011005	BAESUDIN, SE
12408	6752	196505071994121002	IRATMOKO
8529	3248	198105042008011010	SUTINO, S.IP
8530	3249	198205072010012012	MERLIN FAMELA SIREGAR, SE
8531	3250	198404192009021002	PUNA ADRIANA PRAJA, S.Si.T,MM.
8532	3251	198511072010012008	NURUL DIJAYANTI, SE,MM
8533	3252	198702222009021002	RONALD MURDENY SITEPU, S.SI.T
12409	3254	196012142006042001	M BETTY NURBAITY, Sm.Hk
12410	3255	196102241986031008	MOHAMMAD SOBARI, A.Md
12411	3256	196108151986031014	EEP SUTARMAN
12412	3257	196110281985032009	Hj. TAMIMAH, A PI
12413	3258	196204102007011006	MAJINUL
2156	6753	196505072000121002	RASUDIN, S.Pd
12414	15144	199807012025211084	FAHRUS SAKIRIN FARDURROHMAN
12415	3259	196206061989031023	DJUDJUN SOFYAN, API
12416	3260	196210052007011005	R DEDEN JAYANEGARA HS
12417	3261	196303192007011003	SURYADI, A.Md
12418	3262	196308132000031003	SUWARNO, S.ST
12419	3263	196308151987032004	DWI RETNO SUSILANINGSIH, A.Pi
2171	6754	196505072002122003	Hj. YUMIATI, S.Pd
12420	3264	196405041989031011	DIDI SUTARDI, A.MD
12421	3265	196405121993031006	ENDANG SUTISNA, S.Sos
12422	3266	196407081984021001	MULYANA
12423	3267	196408202007011005	MULYADI
12424	3268	196409272007012004	SRIYANI
2188	6755	196505072007011009	PARID, S.Pd.I
12425	3269	196509091989031010	HAIRUL LATIF, API
17009	16937	199301202025211111	JAELANI
12426	3270	196512281994031005	I KOMANG BUDAYANA
12427	3271	196606212007011010	YUKANDI
12428	3272	196612252007011013	BUDI RAKHMAT
12429	3273	196612302007011009	ADE HERMANA
12430	3275	196904162007011008	MUJIONO
9437	3277	196909062007011018	SURIATMO, S.IP
2220	6757	196505092007011019	ENDIN SAHIDIN, S.Pd
12431	15145	199807302025212055	MUTIARA NABILA RIZQI
9448	3279	197310121994032002	MUTIARA SILAEN, SE
9439	3280	197310312006042003	LILI ARIYANTI, S. Pi, M.E.
9440	3282	197603132006041015	AHMAD RASIDI POHAN, S.ST.Pi
12432	3307	196610121993031013	ARBAI
9450	3283	197702122010012006	WARKINI, S.St.PI, M.Tr.P
9443	3284	197703032011012003	ENDAH TRI WAHYUNI, S.Pi
9452	3286	197808022009011005	RAPIK HIDAYAT, S.H
12433	3287	198006042011011002	TUT SANJAYA, S.ST.Pi
12434	15146	199808192025211064	SUMADI
9444	3288	198008272011011002	FIRMAN NUGRAHA, S.Pi
9441	3289	198108172011011004	SM.AGUSTIN HARI MAHARDIKA, S.Pi,M.Si
9442	3290	198301162009021001	SUGIH SURYAGALIH, S.Pi.,M.Si
9445	3291	198308272011012004	NUR FAUZIYAH, S.Pi
12435	3346	196401012002121010	DARSIM, SE
12436	15147	199901242025212047	SINTIYA DEWI
12437	3292	196103011985031013	BASRI A
12438	3293	196104031982032006	APRIYANTI MAGDALENA, SE
12439	3294	196106202007011003	DJONI MARSAI PUTRA
12440	3295	196204091985031014	Drs. TEDDI SUWARDI
12441	3296	196206051989021003	Drs. JAN PITER SITUMORANG
2251	6759	196505102007011014	GOZALI, S.PD.I. MM
12442	3297	196207141989031014	JANWAR IRIANDI
12443	3298	196310031983031002	KISNO
12444	3299	196404211989032009	DWI EKA APRILLIA PUTRI, SAP, M.Si
12445	3300	196407231990011002	HASANUDIN, S.Sos
12446	3301	196411152006041005	SYARIF HIDAYAT,  SH, M.Si
12447	3302	196504151994091001	SYARIPUDIN, SE
12448	3303	196510152005011005	SUMARDI
12449	3304	196601011986031019	HASANUDIN, SE
12450	3305	196601051989031014	UNANG SAEDI, SE
12451	3306	196607292001121001	Drs. ABDUL SYUKUR
12452	3308	196702151994031007	APIT ROSADI, SH
12453	3309	196704232005011004	WAWAN SAYUDI
8863	3310	196705182007011008	JUNAEDI, S.IP
8843	3312	196804061998031001	ENDRO SABTATRININGHARDJO, SH
2608	6782	196506041988031021	YEYEN, S.Pd.MM
2651	6785	196506051989021002	MAHMUD YUNUS, S.Pd
8844	3313	196908072008011009	ZAENUDIN, S.Sos, M.Si
8864	3314	197010032007012009	SRI HENDRAYANI, SP
8845	3315	197011192002121003	ISLAHUDIN, S.Sos
8846	3316	197201101995032002	MASTUROH, S.Kom, M.Si
12454	6787	196506061987021001	ROMAWIJAYA
2697	6788	196506071986101009	SUMANTA, S.Pd
2711	6789	196506072007012008	ROHATI, S.Pd.I
8867	3319	197308162010011005	AHMAD FIKRI, S.E.
8868	3320	197310062007012007	ROHMAH WASTUTIE, S.IP
8869	3321	197402162010012004	RAODLATUL JANNAH, S.IP
12455	3648	196211111988121001	MOHAMAD SAYUTI
8662	3322	197503082008011002	ACEP VICKY VISKA, S.Sos
8847	3323	197602122005011009	ABDUL MUIEZ, S.Ag
8871	3325	197701082010011004	DEDEN YAYA ROSANDI, S.Sos
8852	3326	197704022010011004	WAHIB WAHAB, ST
8848	3327	197704202002121007	ISWARA, ST.,MM
8841	3328	197706112006042019	NENI INDRIYANI, ST, MT
8853	3329	197711252010011008	ADE WITYANARKO, S.IP
8854	3330	197811102008011008	M. ROQIB, S.IP
8849	3331	197812092010011006	MUCHAMAD MUCHAMADUN, ST
8200	3441	196707212007012008	ETI SUHARYATI, A.Md
8856	3333	198106102010011006	AKHMAD TITO GIARTHO, SI.P
8857	3334	198111112014071001	ROBY CANDRA, ST
8850	3335	198212302008011005	ANA SURYANA, S.T
8851	3336	198305012009021002	MARTONI, A.Md
12456	6791	196506081986102012	SUMYATI, A.Ma
8858	3337	198309012010012005	ETI SULASTINI, S.IP
8859	3338	198310132010011008	OKY DWI PRASETYO, SE
8860	3339	198502042010011011	SYAMSUL ARIF HIDAYAT, ST
8861	3340	198507062010012011	FITRI WAHYUNINGSIH, ST
12457	15148	199810242025211059	ADITIA AL FAJAR
12458	3342	196010221986032005	Dra. SRI WIDAYATI SARWAN
12459	3343	196102021986031016	YUSRIZAL, S.H.
12460	3344	196305111989021002	TUBAGUS BUKHORI, S.Pd
12461	3345	196309011986031018	ABD TOLIB
2757	6792	196506091986101004	DEDI SUHENDI, S.Pd
1589	8507	197004032014062001	NURBARIAH, S.Pd.I
1605	8508	197004032014071001	HERIYANTO, A.Ma
1619	8509	197004052007011028	HADI, A.Ma.Pd.SD
12462	3347	196405151986031027	R. ASEP MUSA PERMANA, S.IP
12463	3348	196408151996011002	H. MUNAWIR, S.Pd
12464	3349	196509101993031009	Drs. MOCHAMAD ILJAS
12465	3350	196604091991031006	MUHIDIN
12466	3649	196306121992021002	SYAMSUDDIN
12467	3351	196607262005011004	M.SADUNI
12468	3353	196612101993032006	Dra. MASDIANA
8913	3354	196705182007011026	USDI SUPRIANA, S.Sos
8914	3355	196807102008011006	ENJAT SUDRAJAT, S.IP
8915	3356	196809102007012014	AI NURMAYATI, S.IP
8916	3357	196809221999012001	HAIRUNISA, SH,M.Si
12469	3358	196901091990031003	JOKO IRWANTO, S.Pd
3093	6814	196507032007012002	NURJANAH, S.Pd
12470	3361	197006082000121001	ACHMAD IRWAN KURNIAWAN, A.Md
8917	3362	197008172005012010	IMAS MU`MINAH, S.AP
8919	3364	197107142008011004	AMIN MUMIN, S.IP
3109	6815	196507041992021001	SUKANDI, S.Pd
3138	6817	196507051998032001	ELIYARNI, S.Pd
8908	3366	197108291997122001	GITA GAYATRI FATHANAH THAHARAH, S Sos., M.Si
8909	3368	197212151992032007	EKA SRI YUKAENI, SKM, M.Si
3154	6818	196507052007011020	DEDI MULYADI, S.Pd
3168	6819	196507071994052003	ANIH, S.Pd.SD
12471	6822	196507111988031013	RUHYATNA
12472	15149	199906142025211039	ADI ADRIYAN
8910	3371	197308162008012007	UCU HUSNIAH, S.Ag
8930	3372	197504252007012013	SURYATIN, SE
8931	3373	197505022007012021	SANTY KUMALA, SE
12473	3374	197509272005011009	ANDRY, ST
3231	6823	196507111988032012	AMINAH, S.Pd
8921	3375	197603152009012002	ELI ELIAH, S.AG
12474	3376	197605081996032004	RIANA SARI
8911	3379	197712152005012009	DERI TUTINURHAYATI, S Sos, M.Si
8934	3380	197903202009011004	MUHAMAD MUHDI, SE
8922	3382	198005172010012010	ENDANG SETYAWATI, A.Md
8923	3384	198008102006042029	BINTIKUN AFIFAH, A.Md
8937	3385	198106082011012003	LILIS HERYAWATI, A.Md
8924	3386	198203032009021002	ARIF RUHIYAT, A.Md.Kep
3248	6824	196507122007011012	BAEZURI, M.Pd
1635	8510	197004062003122001	SU`AMI, S.Pd
8925	3387	198205132005012012	EVAH HARTATI, SE
8939	3389	198609072011011003	DIYAS PUTRA PRATAMA, S.Sos
8940	3390	198702252010012004	FITRIA AL ATAS, A.Md.Keb.
12475	3391	195904141986031022	AMAN HERMANSAH, SP
12476	3392	195908181986031017	ELI SOMANTRI, SP
1650	8511	197004062014061002	ALIMUDIN, S.S.
12477	3393	196004241987081001	SUTRISNO, SP
12478	3394	196012101986031012	ANWAR
12479	3395	196102031981091004	MAKTAL
12480	3396	196108281992031006	drh. MAWARDI NASUTION
12481	3397	196109211993032004	Ir. ERNI IRIANTI
12482	3398	196201112000031001	EMPUD MAHPUDIN, A.Md
1665	8512	197004071995122003	NASYIATUL AMNIYAH, S.Ag
12483	3399	196201201983031011	EDY KARTA, S.IP
12484	3400	196203241987081001	H. DEDE SUTARYO, S.PKP
12485	3401	196205101984021002	AGUS DEDE HADI, SE
12486	3402	196205182000031002	ASIATA, SP
9138	3671	196810111999011001	Ir. BAMBANG SAPTHO NURTJAHJA, MM, MT
12487	3403	196208071989031013	AGUS RUSLIANA
12488	3404	196208171986031025	ZAIFIWAR, A.Md
12489	3405	196210052008011003	AHMAD SALABI
12490	3406	196210081988031009	AGUS SOLEH, SP
12491	3407	196210122007012003	UPIK MAEMUNAH, SH
1681	8513	197004091997031007	ROHMAT, S.Pd.SD
12492	3408	196302251989031005	DADANG, SP
12493	3409	196305071987111001	DULHAIM, SST
12494	3410	196306031987111001	GUNAWAN
12495	3411	196306052007011010	ATENG SUWADI
12496	3412	196307051991031021	DEDI YULIADI
12497	3413	196307251994031003	DADANG KOSWARA, A.Md
12498	15150	199811292025211035	JONATHAN PARDAMEAN MARBUN
12499	3414	196309032007011005	YAYA SUNARYA
12500	3415	196310062000031001	SAEH, S.E
12501	3416	196311251999031003	SUTOMO, SP
12502	3417	196311261986032006	ENDANG RETNOWATI WAHYUNINGSIH, A.Md
12503	3418	196403142007011007	SUHAIDI
1696	8514	197004092008011005	MOHAMAD SUDI, S.PD.
1712	8515	197004102007012017	SITI HALIMAH, S.Pd
12504	15151	199909152025211035	DJATI KUSUMAH
12505	3419	196403162007011002	KHAERUDDIN
12506	3420	196404032007011029	SUTISNA
12507	3421	196404291992032006	drh. ASMIATY
12508	3422	196407071989031008	DEDY ALAMSYAH
12509	3423	196407231989032003	N NURHIYATI, A.Md
12510	3424	196410111990122001	Dra. SUNARYATI, M.SI
12511	8516	197004112007011012	MOHAMAD SANWANI Z A, S.Pd
1740	8517	197004132007012018	NURSIATIMAH, S.Ag
12512	3425	196410201992022001	IIS AZIZAH, SE
12513	3426	196411191992032002	drh. KUSTRI WINDAYANI
12514	3427	196501011989031018	SUHAYAR, SP
12515	3428	196501052002011001	SYAMSUL HUDA, S.Pt
12516	3429	196502241993031002	DUDI RIYADI
1756	8518	197004132008012007	TUPAH NURYATI, S.Ag
12517	3430	196503041989031012	ABDUL GAFAR, SP
12518	3431	196506181987031013	H. MAKMUR RACHMANTO
12519	3432	196507072007011017	SUHARI
12520	3433	196507182007011008	SUHERMAN
12521	3434	196508151994031013	DULANI, S.ST
1771	8519	197004141993071001	HASANUDIN, S.Pd
1785	8520	197004142005011007	SURYANA, S.Pd.
12522	3435	196605082005011003	DEDI SUPRIADI, S.PKP
12523	3436	196608021988031006	SUKDI, S.Pd
12524	3437	196609282007011003	A JAMALUDIN
12525	3438	196612241990022003	ROSMALA DEWI, S.TP
12526	3439	196703092007011009	ODIH NURHADI, SE
1800	8521	197004142007012015	INTAN YULIANINGSIH, S.Pd.I
8168	3442	196707271992031011	YULIANTO, SP
8169	3443	196708112000032001	Ir. RINI DWI ARI HAYATI, MM
8170	3444	196709301998031003	SUPRIYADI, SP.,M.Si
8171	3445	196711142000032003	drh. MARTALENI, M.Si
8172	3446	196711281996031001	PARIKIN, S.PT
12527	8522	197004142008012013	YUSWATI, S.Pd.SD
1827	8523	197004151999031009	SYAIFULLAH, S.Pd
1843	8524	197004152000032006	WASITAH, S.Pd
8173	3448	196803112000031003	BANGBANG PURNAMA, SP
1859	8525	197004152008011008	TOHA A. SAFUTRA, S.Pd.SD
1874	8526	197004152010012002	SITI MULYANIH, S.Pd.SD
12528	3453	196912152007012007	JAAH SAJAAH, S.IP
8205	3454	196912162007011011	PITRIYONO, SE
8207	3456	197008152007011020	SARIPUDIN, SP
8208	3457	197009062007012019	ANANTI WIJIASTUTI, S.IP
9163	3684	197205142002121006	EDY JON, SE
8175	3460	197101112007011008	INDRA KURNIAWAN, S.SOS
8211	3461	197102212008011004	drh. JOKO ISMADI, M.Sc
8212	3462	197104142007011006	SUJONO, A.Md
8213	3463	197105141996021002	AHMAD SUHENDI, SST
8214	3464	197106062008011007	SADELI, S.IP
8176	3465	197109041995032003	YATEMI, S.Sos
8177	3467	197201062010011003	HARRY HOERUMAN, S.P
12529	15152	200006112025211056	MUHAMAD SAMSUL MAULANA
8217	3469	197205152008011007	BASUNI, S.IP
8178	3471	197305242006042005	YANTI DAMAIYANTI, S PI
8190	3493	198201092009021002	IRFAN AFANDI, SP
8179	3472	197405161995032003	PARYATI, SE
8219	3473	197410302010012003	TRI UTAMI, A.Md
8180	3475	197504072000032003	WAHYU WIDAYATI, SP, M.Si
1889	8527	197004161998031008	MADRASA, A.Ma
1904	8528	197004162007012007	YUYUN, S.Pd.SD
1920	8529	197004162007012009	IDA LAILAH, S.Pd.SD
1935	8530	197004172008012006	MARTINI, S.Pd
8181	3476	197504302006041008	YUDI ASMANA, S.Pt
8221	3477	197507132007011008	SAHRI, SP
8182	3478	197603212006042006	LENI WURI WIDIYANTI, S.Pt
12530	3479	197606152011011003	TOBI`IN, A.Md
8222	3480	197701192010012002	ELLA SITI ROHILAWATI, S.Pt
8184	3482	197809302011012004	THUTHUT MARTININGSIH, SP, M.P
8223	3483	197904092011011001	I NYOMAN WIKRANA, S.Pt
8185	3484	197908162011012002	AAN NURAINI, SP
1951	8531	197004181990091001	HAERUNASIHIN, S.IP, MM
1966	8532	197004191996031002	AHMADI, S.Pd
8224	3485	197910242011012005	SRI HARYATI, A.Md
8225	3486	197911182010011007	EMAN SUMARNA, S.Pt.
8186	3487	197912242011012001	EVA HELMY, SP
8187	3488	198001172011012001	FETTY RATU PERMATA, SP
12531	3524	196112071992031001	Ir. BAHAGIA SEMBIRING
1981	8533	197004192007011007	JOKO SUBIANTO, S.Pd
8226	3489	198011242005012012	YUKI YUSUF, SP
8188	3490	198101162009022003	WIWIN WIDHAYANI, SP
8227	3491	198102182011011001	ARDIYANSYAH, S.Pt
8189	3492	198112042011011003	ANJUNG WIBIKSANA, S.TP
2010	8535	197004241990031002	CUCU RUSTIANDI, S.Pd
2025	8536	197004241992122001	SITI ELIN MARLIANA, S.Pd
2041	8537	197004242007012015	LILIYANAH, S.Pd.I
2056	8538	197004252008012004	SUMIYATI, S.Pd
8229	3499	198208072011011002	FIRDAUS SINULINGGA, A.Md
2071	8539	197005011993072003	JAJA SAJA`AH, S.Pd.SD
2086	8540	197005012007012016	KARLINA, S.Pd
8230	3500	198208162017062002	AVI DANARTI, S.P
8195	3501	198211302011012004	AJENG MAHARANI, S.TP
8231	3502	198212172017062001	TIKA INGGRIANI, A.Md
12532	15153	200010172025211020	MUHAMMAD HILMAN MAULANA
8232	3505	198303162010011011	HULWANI GUNAWAN, SP
8234	3507	198304092017062001	NUR DINI LESTARI, S.P
8235	3508	198311092011012002	LIDIA SINABANG, A.Md
8236	3509	198402192017062001	DAMERIA, A.Md
8237	3510	198404302017062001	SILVIA DIAH ARUMSARI, SP
8238	3511	198409062017062001	APSARI IDHA HAYUNINGTYAS, S.Pt
8239	3512	198411112017062002	WINDA PURNAMASARI, S.Pt
8240	3513	198412292017061003	LISWAN NURJAMAN, SST
8241	3514	198501232017061002	WISNU BIRAHMA PUTRA, SP
2102	8541	197005022003122005	NENI SUMARNI, S.Pd
12533	15154	199908062025212039	SITI NUR AFIFAH RIYADI
8243	3516	198507312011011003	JIMNY ADI ANGGORO, S.Pt
8244	3518	198510162017061001	MOHAMAD IRHAM SYAH, S.Pt
12534	3534	196305122007011012	SUMA ATMADJA
8245	3519	198606062017062001	AZARIA YUNIARLI DWI UTAMI, A.Md
12535	3523	196101072006041007	RUSTAM
12536	3525	196202032007011015	M SUGIARTO
12537	3526	196202102007011005	E SUBARI
12538	3527	196204181992021001	M FAHRUDDIN
12539	3528	196204211988031009	M RAFIUDDIN
2115	8542	197005032005011007	EDI CAHYADINATA, S.Pd.SD
2131	8543	197005041998021003	ABDUL HARIS, S.Pd
2147	8544	197005042000031006	EMBAY BAEHAKI, S.Pd
2178	8546	197005052005012015	OTI HOTIMAH, S.Pd
12540	3529	196209112008011002	H. MOHAMAD SYAFEI, SE
12541	3530	196210211986031013	DAOH AL BASRI
12542	3531	196303311989031006	HERMAN, S.IP
12543	3532	196304061993031004	Ir. ARIFUDDIN
12544	3533	196304091992032003	Ir. FACHMI ANIZA
2195	8547	197005062007011009	NADI, S.Pd.SD
2211	8548	197005072007012014	SAYARAH, S.Pd.SD
2226	8549	197005102007011019	TARMIDI, S.Pd
12545	3536	196404151994011001	Ir. UBEIDULLAH
12546	3537	196407012007011008	SAMBAS, S.IP
12547	3538	196407102007011012	AMIN
12548	3539	196408011992021003	JAYADI
12549	3540	196409202009011001	AYI NANDANG TARUNA
2241	8550	197005102008012010	LINDAYANTI, S.Pd.SD
12550	3541	196410032003121001	DEDI SUPRIATNA, S.SOS
12551	3542	196411041993111001	Drs. DWI GAMA EDIYANTO
12552	3543	196508132007011010	MAMAN SURATMAN
12553	3544	196508311990092001	NURHAYATI, SE
12554	8551	197005112007012006	YULYANAH, S.Pd.SD
2272	8552	197005122000032005	RUMAENAH, S.Pd
2303	8554	197005132008011004	HERDIYANTO, S.PD.SD
2319	8555	197005141991031002	ARIF BUDIMAN, S.Pd.SD
12555	3545	196510032005011003	HENDA ROSANDA, SE
12556	3546	196511012002121001	BUNYAMIN
12557	3547	196703182007011008	SURDI
2335	8556	197005142002122001	MAMAH MUSTAKIMAH, S.Pd
12558	8557	197005151998032011	RATNA ROHANINGSIH, S.PD
9232	3550	196805312005011004	TIRTA JAYA LAKSANA, SH
9257	3551	196806222007011013	HIFNI HOURMAEN, S.IP
9259	3553	196808162007011025	JAYA SUTISNA, S.IP
12559	15155	200106062025211031	ICHWAN RIZKY RIYADI
9261	3555	196901052007012015	TETI TISNAWATI, S.IP
9262	3556	196904161992032005	PARMIATI, SE
9263	3557	196906192007012009	ADRIYANTINI, S.IP
9236	3563	197101282005012005	JAELINAH, S.Sos,MM
9233	3559	196911261998031006	MOCHAMAD YUSUF, S.ST
9234	3560	197003292005011005	KISWANTO, ST
9235	3561	197005142007011007	M ARDANI HUSAINI, S.Ag
9265	3562	197009212007011004	DHARMAWAN, S.IP
2368	8558	197005152008012011	NUNUNG NURLAELASARI, S.Pd.I
2384	8559	197005162014062002	JUHAEROH, S.Pd.I
2400	8560	197005201990032008	CICIH KURNIASIH, S.PD.MM
9237	3564	197106062008011006	NURSYAMSU, S.SOS.,M.Si
9238	3565	197107201993031008	DADAN DARMAWAN, S.Sos, SE, M.Si
9239	3567	197205161995031001	ABDUL GONI SOFIAN, S.Sos, M.Si
2415	8561	197005202014061001	UJANG EMAN SUHERMAN, S.Ag, M.Pd.
12560	15156	200004112025211039	REYKA APRILLIAND NUR
9268	3569	197207072008011005	MASHURI, S.IP
9269	3570	197304162009012002	NINING YULIANINGSIH, SE.
12561	3571	197401122008011003	A. BACHTIAR
12562	3572	197403122002121009	ANTON TEGUH PRIYANTO, ST
9271	3574	197605072006042007	WINNY WIDYASARI, S.IP
2431	8562	197005212000032003	SRI KUNTARI, S.Pd
9240	3575	197608252003121007	AHMAD NURKHOLIS, ST.,M.Si
9272	3576	197609212008011006	ASEP MUHAMAD FITRI, S, Sos
2446	8563	197005232002122002	NUNUNG NURHAYATI, S.Pd.SD
2462	8564	197005251999032007	WAHDATUS SOFARIYAH, S.Pd
2479	8565	197005252008012015	SUMARTI, S.Pd
2495	8566	197005262008011002	RACHMAT ARIEF, M.Pd
12563	15157	200005122025212046	ADELA RACHMA WATI
8664	3579	197707282002121005	IMAM SOFWAN, ST.,M.Si
9241	3582	197803302008011004	M. HERU HENDRIANSYAH, ST, MAP
12564	15158	200112192025211024	MUHAMAD AKBAR
9242	3584	197811012014061001	CECEP WAHYU KURNIA, A.Md
12565	3585	197905052007011026	MUHAMMAD USMAN
9244	3586	197905172009011003	NASRUN JEPRUDIN, S.IP
9231	3587	197909172008011005	DENI RUSDIANSYAH, ST
9245	3588	198008102010011011	H. DEDEN HADI PERMANA, .SE
12566	15159	200011032025211024	R. RIFKY FALDI ARMANSYAH BRATA
8636	3591	198201132009022004	ANGREYNI BAHAR, S.Si,M.T
9253	3597	198505202008011003	AJAT SUDRAJAT, SH
9249	3593	198302032010012008	FIELDA ERMAFHIARANNY, ST
9250	3594	198302042009011005	ASEP JAUHARI, SE
9251	3595	198309162010011007	WIN MUDE MELALA, S.T
12567	3605	196304121985031015	Drs. ACHMAD, M.Si
2509	8567	197005281997031005	DJODJO SUHARDJO, S.Pd, M.Pd
2525	8568	197005282007011008	AKHMAD SAMSU, S.Pd
2541	8569	197005282007012011	TRI PURWANTI, S.Pd.SD
2556	8570	197005292008012005	PUJI DWI HANDAYANI, S.Pd
2571	8571	197006012008012020	MUZAYANAH, S.Pd
9254	3598	199105292015012001	RELIA RIZKA JAYA, S.T.
12568	3599	196011261985021001	MOHAMMAD SADELI, S.SOS, MM
12569	3600	196102081986112003	SITI CHADIDJAH, S.Sos
12570	3601	196104022006041004	HAMAMI
12571	3602	196105051986021005	ANTON ROHYANA
12572	3603	196111181985022001	ARSANI, SH
12573	3604	196210031986031022	Drs. NAMUN ALIYUDIN
12574	15160	200012122025212043	SITI ALIKA
12575	3607	196406021989081001	MA`RUFUL KAHPI, S.I.P
12576	3608	196511092003121001	IRBARSYAH SATRIA SISWARA, SE
12577	3609	196511161989121002	ROSIDIN, S.Sos, MM
12578	3610	196511191992032003	Dra. NENI NURAENI, M.Si
2600	8573	197006022000031005	NAZARUDIN, S.Pd
2613	8574	197006022014061001	TATA SUHENDI, S.Pd.SD
2628	8575	197006052007012020	NURJANNAH, S.Pd.I
12579	15161	200202072025211008	AHMAD ARIP
12580	3611	196601061988031011	SUGIYONO, A.Ks
12581	3612	196607121996012003	ENGKAR SUKARSIH
12582	3613	196607122012121001	KANEDI
8069	3616	196707291996031002	DINDIN AMINUDIN, SH
8070	3617	196711261991031008	JAYA SASMITA, S.Pd.SD.,M.Si
8071	3618	196801221991022001	LILI AMALIYAH, S.PD
8072	3620	196807071997031004	SAPTO JULIANTO, SP
3706	7365	196702151991032009	SRI SUSYATI, S.Pd
8073	3623	196906271991032008	EFFIE TRISTINAWATI, SE.,MM
12583	3624	196910012007011022	RIO ISKANDAR
8074	3625	197008301998032004	YANTI NURHAYATI, SE, M.Si
8083	3626	197107212007011010	MASDUKI, A.Md
12584	3642	196101312006041003	WAWAN SETIAWAN
12585	15162	200106142025211025	ABDURAHMAN SHOHIB
8075	3627	197208012003122005	EUIS GARTIKA SARI, S.Sos
8084	3628	197307142007011007	MAMAN FIRMANSYAH, SE
8076	3629	197409272008011005	ENDANG RAMDANI, A.KS
8077	3630	197503162003122002	SUSILAWATI, A.Ks
12586	3631	197506262008011008	ACHMAD IYANG, S.IP
12587	7366	196702161992122001	SONARIAH, S.Pd
3738	7367	196702162005011004	NAWAWI, S.Pd
3755	7368	196702171992121001	MUHAYAT, S.Pd.SD
8085	3632	197511262008011005	AHMAD HIDAYAT, SE
8086	3633	197706082006042002	ANTIN LESTARI, A MD
12588	3634	197709232006041005	RUDI GUNAWAN
3769	7369	196702171999032001	SUBEKTI PRAMAHWATI, S.Pd
3801	7371	196702172007012008	SRI LESTARI, S.Pd
3817	7372	196702172007012009	KRISTIAN DWI ARIYANTI, S.Pd.SD
8091	3639	198208142010011026	FERDIYAN IBNU, SE
8093	3641	198408262010012003	NITA HARTATI, SE
3831	7373	196702251991032005	SULIWATI, S.Pd.SD
12589	15163	200111132025211015	MOHAMAD HERUNAJA
12590	3644	196202082008011002	NENDY
12591	3645	196203201990031002	PUJONO, S.E
12592	3646	196207081996031002	Ir. TAUFIK EMIL
12593	3647	196210031997031002	AHMAD KOSIM, SH
3846	7374	196702272005011003	YANTO, S.Pd.SD
3862	7375	196703012000031004	SARTAYA WISASTRA, S.Pd
2641	8576	197006062005012010	AMINAH, S.Pd
2656	8577	197006062007012011	NOK MASTUROH, S.Pd
12594	3650	196309091993012001	PIPIH MURTAPIAH
12595	3651	196406182003121002	TUBAGUS MUHAMMAD SYAFARI, S.I.P
12596	3652	196407042002121002	ABDUL MANAP S
12597	3653	196407042008011002	ENDANG S
12598	3654	196408222003121002	M ROHANDI
12599	3655	196409041986032012	MARIA ULFAH
12600	3656	196410252003121001	ADENG ENGKUS SYUNANDAR, SH
12601	3657	196501012007011025	RADEN ASJIKIN
12602	3658	196503082002121003	MOH ISNAENI SUMARYANA, S.IP
12603	3659	196506201994031009	MULYADI
8649	3714	198006232005011006	HENDRA, SAP
12604	3660	196509161994031003	USMAN
12605	3661	196510052003121004	HOLID ISMAIL
12606	3662	196512282008011001	HERI PRAMONO
12607	3663	196610092008011007	BAZANOLO MARINUS HAREFA, ST, MSi
12608	3664	196610241997031004	Ir. INDRA SUHARDIMAN
12609	3665	196701082002121003	DINDIN MOHAMAD HERDIN, SE, MM
9186	3715	198007132009021001	RADEN ANTON MULYAWAN, ST
12610	3666	196702081994031014	DENI RAHMAT, ST. M.Si
9187	3716	198011092010012006	RIKA NOVIYANTI, S.E.
9155	3673	196903182005011004	ABDUL KADIR, S.IP
9139	3674	196908102003121006	WIEN MUSALLA, ST, M.Si
4289	7403	196703302008011001	ABDURAHMAN, S.Pd.I
4305	7404	196704011988032009	ASNAWATI, S.Pd.i
12611	7406	196704031988031018	JANUDIN
4352	7407	196704031994022001	NETY HERAWATI, A.Ma.Pd
9157	3676	197003072008011008	ENDANG DARMAWAN, ST
9158	3677	197005122008011012	NANDANG KOMARUDIN, S.IP
9140	3678	197008052006041010	SUJIONO, SE
9168	3690	197303042007011013	BUDIANTO, S.IP, M.Si
12612	15164	200204222025211015	ARIA FARELINO
9141	3681	197110151999021001	HENDRI HERMAWAN, SH
9162	3683	197204062003121004	FERRY ACHMAD EFFENDI, S.IP, M.Si
4367	7408	196704031994052001	TATI HARTATI, S.Pd
2672	8578	197006072008011006	JURJANI, S.Pd.I
9167	3688	197211052007011007	IWAN NURHUDA SUMANTRI, SE
9142	3689	197301162008031001	YAN EDRIAN YUSAPUTRA, ST
12613	15165	200208172025211011	FAJAR MERDEKA SUKARDI
9169	3691	197304142010011006	SAEPUL ROHMAN, A.Md
9171	3693	197307302008011002	DEDE RUDIANTO, ST
9172	3694	197311202008012005	PIPIH SOPIASTATI, S.IP
1529	7479	196706081992031010	H. ROSIDI, S.Pd.SD
9143	3695	197401042009021001	YUS AHMAD GOZALI, ST
9144	3696	197407062008011010	ATMAJA, S.Sos, M.Si
9173	3697	197407252008011006	ADE KUSWADI, SE
9145	3698	197506122002121004	ENGKUS KUSNADI, ST.,M.T
1543	7480	196706082008011008	DEDE KURNIADI, S.Pd.SD
1557	7481	196706082008011009	ROSID, S.Pd.SD
12614	7482	196706091988031007	EDI JAMALUDIN
1586	7483	196706101986102002	HADIJAH, S.Pd.SD
12615	15166	200212032025211011	SATRIA RAMADHANI
9174	3699	197506162010012009	ROSITAH, ST
9146	3700	197509092006042004	ERNI NURLAENI, ST
9175	3701	197605252009011007	DERAJAT, SE
9176	3702	197606062011011007	RATZEL BUMI BAHARI, S.T
9177	3703	197609092010012002	CUCU RUKMINI, SE
1601	7484	196706101993012004	N ANINGRAT, S.Pd
1631	7486	196706121989022002	TRI ISMIYATI, S.Pd
12616	15167	200312162025211003	MUHAMMAD RIDHO
9147	3707	197710162006041006	DEDY HARIYANTO, ST
1646	7487	196706121991032015	NURWIGATI, S.Pd
1661	7488	196706121992121003	SAMSUDIN, A.Ma.Pd
1677	7489	196706122008012007	SAIDAH, S.Ag
12617	15168	198004242025211077	ABDUROHMAN
9183	3710	197811252009021002	PUGUH WAHYU SADEWO, ST
9184	3711	197905162011011001	JULI NOVIANTO, ST
8648	3712	198002172010011005	GALIH GUMELAR, ST. M.Si
1692	7490	196706132007012011	ABIDAH KHOLISH, S.Pd.SD
1708	7491	196706132007012012	SITI WASILAH, S.Pd.SD
1724	7492	196706132008011005	ASHARI, S.Pd
1752	7494	196706142002122003	RETI, S.Pd SD
9188	3718	198105292008011005	HENDRACIPTA, SE
9189	3719	198106102010011004	TAUFIK JUNIUS, SH.
9190	3720	198109272010011009	NUKMAN APANDI, ST
9191	3721	198111052011011003	ENTIS SUTISNA, ST
9192	3722	198201212010011006	ROHANDI, ST
12618	15169	200302082025211007	MUHAMAD FAUZI
9193	3723	198204092010012007	HILDA SULIARTI NURJANNAH, SE
9194	3724	198208022010011010	BUDHI KUNCORO, ST
9195	3725	198209032010012004	NANIEK TRI WAHYUNINGSARI, ST
9196	3726	198312112009012003	SITI MASTHURROH, S.IP
1767	7495	196706142007011014	SABANA, S.PdI
12619	7496	196706151994052001	SUMIYATI, A.Ma.Pd
1796	7497	196706152005012007	NURIYAH, S.Pd.SD
12620	15170	198505052025211159	MUHAMMAD RAMDANI
9197	3727	198403242010011013	IDRUS KURNIA PRATAMA, S.Pd
9149	3728	198408062009022002	DILLI WINDU REZEKI SUGANDHI, ST.,MT
9198	3729	198502252008011002	ABDUL KHOHAR, S.IKOM
9199	3730	198507262011012002	LANY PERMATA SARI, ST., M.Si
9200	3731	198609302008011002	DITA NASEPTIAN, S.IP
1811	7498	196706152007012019	YUYUN SUNARI, S.Pd
1823	7499	196706161988122005	ROSMIATI, S.Pd.SD
1839	7500	196706161993021001	ASEP JAJA, S.Pd, MM
1855	7501	196706162008011002	MARGA SUTARNA, S.Pd
2704	8580	197006082007012007	YUYUN ROCHMAH, S.Pd
9201	3732	198712122011012007	DESTIANY ARUM LESTARI, S.T
12621	3733	196012021986032004	RINI SUGIARTINI
12622	3734	196012191982031007	MOH NASIR
12623	3735	196101011986031040	DARNO
12624	3736	196103241991091001	Ir. H. JARNAJI, MM
12625	3737	196105011985031011	EDY SURYADI, S.PdI
12626	3738	196105261993021002	Drs. UNDANG SAHRONI, MM
2207	7524	196707092007012013	SRI HARTATI, S.Pd.SD
2223	7525	196707092007012014	HAYATI, S.Pd.I
12627	3740	196205201985031010	DENI ROHDIANI, SE
12628	3741	196206041985031016	ROSID
12629	3742	196208261986082002	Hj. SAYATI, S.IP
12630	3743	196307031984092002	SUPARMI, S.IP
2654	7553	196708051992121002	MAD HOTIB, S.Pd
2669	7554	196708052005011007	AHMAD DIMYATI, S.Pd
2684	7555	196708052007012015	IIS MARHAENIS, S.Pd.I
12631	15171	199010012025211124	MAD SOLEH
12632	3744	196307302002121001	AYIP SOPYAN, S.H
12633	3745	196406151994031016	HUDNI, SKM, MM
12634	3746	196407172002121004	SURYADI
12635	3747	196409091986031019	ASEP BARMAWI
12636	3748	196504251994031006	Ir. TIFNA PURMANA, MM
12637	15172	200205122025211013	FARHAN AHMAD FACHREZI
12638	3749	196603311992031007	Drs. AKHMAD KHUDORI, MM
9312	3750	196710041988031003	AKHMAD ZAENAL ABIDIN, S.E
9313	3751	196710191993121003	ENDANG  SUPRIADI, SH.
2714	7557	196708082000122001	Hj. ROHILAH, S.Pd
2731	7558	196708082014072003	MARDIYATUN PUJIASTUTI, S.Pd.I
2760	7560	196708141992122001	JUMAROH, S.Pd,SD
2775	7561	196708162007011014	M ZAENUDDIN, S.Pd
9322	3753	197007102009012001	EEN HAERANI, S.IP
9316	3754	197102221998032004	NURJANAH, SE
12639	3755	197307041999031006	PRIYONO DWI YULIANTO, SE., MM
9317	3756	197312222010011003	MULYANA, SH, MH
2791	7562	196708181994121001	KOID MUNAJAT, S.Pd
2807	7563	196708231986101001	ADANG RUSTIANDI, S.Pd
2822	7564	196708262003122001	NENENG YUNINGSIH, S.Pd.SD
2836	7565	196708262008011002	SUKMAJAYA, S.Pd.I
9323	3757	197403122012121001	A. SYAHRONI, SE
9314	3758	197503282003122004	CUCU SULASMI, S.Sos, M.SI
9324	3759	197506142010011003	BAYU NUGROHO, S.E, M.AP
9325	3761	197805272014071001	EDI SUPRIADI, S.T
9326	3762	197906022009012002	LALA SUMIATI, SE
2869	7567	196708292007012004	SUHARSIH, S.Pd.SD
2902	7569	196709052003121001	SUPRIYATNA, S.Pd
12640	15173	197510032025212016	DESSY KUSUMAWARDHANI
9327	3763	198106092014061001	ANDI RAHMAPUTRA, SE
9328	3764	198108102010011018	ADE AGUS TRIYANA, A.Md
9315	3766	198212282010011007	FIENDRA BAGUS PRANA SETYA, ST.
2919	7570	196709052007012020	ATIQOH, S.Pd.I
2932	7571	196709061993021002	SAIMIN RUDIATNO, S.Pd
9319	3767	198311202010011011	WARGO HENDRO SANTOSO, SH
9330	3768	198408162010011006	ROHMAT SYAEFULLOH, S.IP
9331	3769	198505142010012017	ISTIARA MADYASARI, S.Kom, MM
9320	3770	198610232011012003	DANNY MASITA, S.Psi
12641	3771	195904031982031018	YEDI SUSIADI, SE
12642	7572	196709071988031010	AGUS CHANDRA DIWANGKARA
2963	7573	196709101993012002	ASTRI INDRIYANTI, S.Pd.SD
2979	7574	196709101993012003	MUNA`AMAH, A.Ma.Pd
12643	3772	195907271992031002	TRIAS HERDIAN, S.E.
12644	3773	196005221985031007	Drs. H. ABU NURDIN
12645	3774	196007271989122002	SITI HINDUN JUARIATUL FARIEDA, M.Si
12646	3775	196012221989031002	Drs. ENDANG HENDARTO, M.Kes
12647	3776	196101181986031006	AHMAD ROSIKIN, SE.
12648	3777	196103152007011006	TAHYA
12649	3778	196108011986031014	BUDI SANTOSO BA, S.Sos
12650	3779	196108042007011010	EDDY KASIM
12651	15174	199107102025211116	SUPRIADI
12652	3781	196202061992022001	SAADAH, S.Sos
12653	3782	196203181993031005	RUCHYADI INDRAYANA, SH. M.Si
12654	3783	196203221983011001	UGIN LUGINA, SE
12655	3784	196206051985031020	Drs. UYUNG MULYARDI, M.Si
12656	3785	196209031986031016	R DANI SETIAWAN, ST. M.Si
12657	3787	196302211989031005	RADEN DHENY IBRAHIM, API, MM
12658	3788	196304281993011001	Drs. ABDUL RAHMAN SABARA, MS.IS
12659	3789	196307072007011012	SUKATMAN
12660	3790	196405211996032001	Dra. Hj. IKRI NURLATI, M.Si
12661	3791	196408081990031010	Drs. ABDUL GANI, M.Si
12662	3792	196410261989032004	DANNY KUSUMAWARDHANI, S.Pd.,MM
343	3793	196506171992031006	DADANG BASRI, S.E., M.Si.
12663	3794	196507082002121004	ENDANG ZAENUDIN, S.IP
12664	3795	196603161992031009	HAERUL USTIN, SH
344	3796	196608111986032006	Hj. SADIAH, SE
12665	3797	196611171997031002	NANA SUMARNA
12666	3798	196703141993031005	ZAENAL MUTAKIN, SE
345	3799	196706081990091001	NURKHOLIS, S.Sos, M.Si
12667	15175	199105022025211112	AHMAD FACHROJI
346	3801	196805072002122005	CUCU SUNARSIH, S.IP
12668	3802	196806061992031009	ENDANG DEDIH, S.IP
347	3803	196808262002121006	DEDY HARYADI, SH
348	3804	196810012006041010	BUDI ALAMSYAH, SE
349	3805	196901102008011006	AHMAD SURYANTO, S.Pd., M.Si
12669	15176	198504062025211073	MARDI
350	3806	196905222000031002	ENDAY SUNARDI, S.Pd
351	3807	197001151994032009	LISLINA SURTINI, S.IP
375	3808	197011032007012007	SUHESTI, SE
376	3809	197101212007012007	SITI FARIDAH, S.PKP
352	3810	197104212005011010	HERRY JOEDHANTORO, SE., MM
353	3811	197107292003121002	R HERI DARU ISWANTO, S.IP
354	3812	197108011999011001	MAMAN AFANDI, ST
355	3813	197202142007012014	MIHARTI, S.SOS
356	3814	197204111992021001	H. SUMAWIHARJA, S.Sos, MM
12670	4825	195810081978032008	SUWARNI, A,Ma.Pd.
12671	4826	195810111986031009	Drs. H. EDY SUPRIATNA, M.Pd
12672	4827	195810121978032007	Hj. EMI SUPIATI, S.Pd.
12673	4828	195810141978032005	SRI SUGRIWATI
357	3815	197205201998031005	ARYO WIBOWO, SE
358	3816	197212161996011001	H. DEDI SUPRIADI, SE, MM
359	3818	197307072001121002	UKAR SUKARYATNA, S.Sos
360	3819	197308062002121005	ENCEP, SE
12674	4829	195810171979012001	SUHADIYAH, S.Pd.
12675	4830	195810231985112001	JUMINTEN
12676	4831	195810251978031002	JOKO MULYONO, S.Pd.
12677	4832	195811041984091002	SUGANI
12678	4833	195811071979031003	SAPTARI, A.Md.Pd
361	3820	197310202007012008	YAYAH ROHAYATI, SE
378	3821	197401122002121004	ARA SOMARA, S.IP
362	3822	197402121996032003	TRI SARIYANTI, SH
12679	3823	197409072002121002	M SUKRON, S.Sos
12680	4834	195811121979122005	RAHMAWATI, S.Pd.
12681	4835	195811131978031004	UDI HARTONO, A.Ma.Pd.
12682	4836	195811201981092001	SUPRAPTI, S.Pd
12683	4837	195811221982062001	ATIK KARTIKA
12684	4838	195811281978032006	SITI NURYATI
363	3824	197502092005012006	FIRDA FARIDA, S.Ikom
364	3825	197507132001122002	KOKOM KOMALASARI, S.IP
379	3826	197508152009012003	UUP MA`RUPAH, S.Ag,. M.Si
365	3827	197609012007011011	SARIFUDIN, S.Sos
366	3828	197711282005011003	DEXSI YUDO WIBOWO, SE
338	3840	198208122010011013	FAJRI DARMAWAN, SE
367	3829	197808172008011012	MUHAMAD RIZAL, ST
381	3831	197903062006041015	AGUS SETIAWAN, SE
368	3832	197908012002121003	ARIES SUNANDAR, SE, MM
369	3833	198006022010012005	YUNI PERMANASARI, SE
12685	15177	199303212025211083	BONDAN SAPUTRA MUSTOPA
370	3835	198008122010011009	JOHN ROBEN HOTMARTUA NAINGGOLAN, ST
371	3836	198105072014061002	NUR ANWAR JAMIL, S.Kom
12686	3837	198111172011012009	SITI HOFIDAH, SE
372	3838	198204102006042017	NADYA VILLANI, S.Kom
373	3839	198206302005022001	SRI YULIAWATI, S.Pi, M.S.E
12687	4839	195811281979122004	IYAY RUKIYAH
12688	4840	195811291978042001	HELAWATI
12689	4841	195811301984121001	SUKANDAR
12690	4842	195812041979121006	SUDARYONO, S.Pd
12691	4843	195812051978062001	SUMARSIH, S.Pd.I
12692	15178	199311202025211044	FAJRI NOPRIAN
339	3841	198208192010011008	CHAIRUL STIAWAN, SE
340	3842	198210052010011012	RIAN BRILYAN HUTABRIANSYAH, SE
341	3843	198308132009021002	ABDUL QADIR, SE, M.Si
374	3844	198403212008011001	KAELI, S.IP
12693	4844	195812101979121006	ROMLIH
12694	4845	195812131984121002	MIPTAHUDIN, S.Pd.I
12695	4846	195812151982102002	ELIARTI
12696	4847	195812201980111004	MUHAIMIN
12697	4848	195812221978032006	ASRI TITIN SUYANTI, S.Pd
12698	4849	195812221978032007	Hj. SUKARTINI, S.Pd.
342	3845	198603292011011005	HAFIDH HIKMAWAN FIRDAUS, S.Psi
12699	3846	196207152007012004	TETTY TRISNAWATI
12700	3847	196209092006041003	ASEP MULYADI
12701	3848	196301142002121003	AGUS SALIM, SH, M.Si
12702	3854	196511102006041006	BAMBANG LASTIONO, SE
12703	15179	198209042025211055	NASRULLAH
12704	3849	196304062008011002	TRISNA SETIAWAN, BA
12705	3850	196304122007012006	RATU ERNANINGSIH
12706	3851	196311021987032004	SRI GENETI, SE
12707	3852	196404242007011009	KARNAEDI SAMSIR KAMAL
12708	3853	196405161986031011	AHMAD HIDAYAT, S.Pd
12709	15180	197404202025211046	SUJAI
12710	3855	196601161988121001	ENDANG SUTISNA
10170	3856	197207252007011010	OON NURONI, S.SOS
10172	3858	197705182009011005	ISMAIL, SH
12711	3861	196012241984032005	NUR HUSNUL KHOTIMAH
12712	3862	196102152007011004	DADANG S
12713	3863	196106281994021001	Ir. BETA IRIAWAN
12714	3864	196107271992021002	KUSNAEDI
12715	4850	195812241979121001	AKHMAD SULAEMAN, S.Pd.SD
12716	4851	195812241981092001	MARNIS, S.Pd.SD
12717	4852	195812261982041001	NAHUDIN, S.Pd
12718	15181	199810242025211056	UPI PRIYANTO
12719	3865	196207151989021003	TEDI MEDIAHARJA
12720	3866	196301011990031013	SUHENDAR
12721	3867	196302031989031013	SAADUDIN, SE
12722	3868	196305311997031001	MAS YOYON SURYANA, SH, MM
12723	4853	195901011979121013	ADANG SURYANA, S.Pd
12724	4854	195901011979122012	MARIYANTI
12725	4855	195901011981092005	YUS MUNARTI, A.Ma.Pd
12726	4856	195901111984101004	NISAN, S.Pd
12727	3869	196306062007011016	AKHMAD NAWAWI, SH
12728	3870	196311042009012001	NENI SARIBANON
12729	3871	196406051986032022	ROSIDAH, S.Pd
12730	3872	196510101992031011	DULGANI
12731	3873	196604081989031012	SARWIDI, S.Ip
12732	4857	195901141983051002	MOHAMAD HASAN, S.Pd.I
12733	15182	199303082025211080	FERRY KURNIAWAN
12734	3874	196704011993121001	Drs. SLAMET RIYADI, M.Pd
10212	3875	196706092002121003	KUSNADI, SH
10213	3876	196707041988031011	SAHRUDIN, S.Pd
12735	3877	196803092009061001	SAID HALWANI
8696	3878	196902282008011011	EDDY MULYANA, S.Sos
10207	3880	197009222007011006	ACHMAD SUBAGJA, S.SOS
10217	3882	197312222007012007	MAESAROH, S.E
12736	3993	196404182008011001	M. ARIEF HASAN, S.IP
10208	3883	197410112003122001	MAWVITRI GAVRIANDINI, SH
10209	3885	197602102010012015	DIAN KHAMALIYAH, S.E.
10210	3886	198203232000121002	ARIF RAHMAN, S.STP, M.Si
10219	3887	198211182008011005	ANDI MAHARDIKA, SE
12737	4858	195901301979121002	AHMAD JAMHURI, a.ma
12738	4859	195902021986031018	SURTAMA, S.Ag
12739	4860	195902031980032004	N YAYAT SUTIJAH
12740	4861	195902031984101002	SALIHAN, S.Pd
10211	3888	198306072003121001	EKA FATHUSSIDKI, SSTP
12741	3889	196104132007011013	AGUS SUMANTO, S.IP
12742	3890	196104281983121001	MUHIDIN, S.PD
12743	3891	196106082007011012	ROMLI.S
12744	3892	196204061992031008	MAR`ALI, SH
12745	4862	195902041983051003	HIDAYAT, S.Pd.I
12746	3893	196207182007011007	SURADI
12747	3894	196309252007011018	AKMAD ARYANI
12748	3895	196404111993011002	NUSBI
12749	3896	196404112007011022	SURYANTO
12750	3897	196506182005011003	SUHENDI, S.Sos
12751	15183	199902282025211044	MOCHAMAD ALFHARIZY FIRDAUS
12752	3898	196506202007011018	HASAN BASRI
12753	3899	196604012007011022	ANIS
12754	3900	196610272008011001	ABDUL HARIS
12755	3901	196703132002121001	HAMDAN, SH, M.Si
12756	4863	195902051982042001	TUTI LESTARI, S.Pd
12757	4864	195902081983081006	ROHANI, A.Ma.Pd
12758	4866	195902101982041004	H. ENDI SUANDI, S.Pd
12759	4867	195902131986101002	HAMANI
12760	4868	195902141982041001	AHMAD SUHERMAN
12761	15184	198405012025211122	SUHENDI
10223	3904	196806152008012011	Dra. PITRIAH, M.Pd
12762	3905	196806152009061007	HASANUDIN
10410	4207	197007151990031005	AHMAD JAJULI, S.Pd, MM
10224	3907	197006092002121004	ENCEP, S.Pd,M.Pd
12763	3908	197007112007011009	H. MUHAMMAD ASKA, S.Sos
10225	3909	197209102009011002	WAJDI, SE
10226	3910	197308022008011007	SUTISNA, S.Pd, M.Si
12764	4869	195902141984121001	MARJUKI
12765	4870	195902201978031003	SURODJO, S.Pd
12766	4871	195902221981121001	PAIJO, A.Md.Pd
12767	15185	198912282025211090	SUKRONI
10227	3911	197310152008011005	BUDI MUHDINI, S.Sos
10238	3913	197412192007011006	OMA, SE
10228	3914	197505162010011006	JAMALUDIN, SE
12768	3915	197506052008121001	SAKI, S.IP
8643	3917	197509042009012002	SITI MASWAH, S.Sos.M.Si
10229	3919	197612222008011004	AHMAD SAEPUL ANWAR, S.Sos, M.Si
10230	3921	197705302009012003	SITI KHOFIYYA, SE
10242	3922	197708072008011008	MUCHAMMAD ARIEF SYAEFUDDIN, SE
12769	3923	197708152010011008	LOMRI
10231	3926	198009242010011005	SONI RAHMAT SONJAYA, S.IP
10232	3928	198302102005012008	RITA WULAN SARI, S.KM, M.Si
10233	3929	198408182010012017	NUR JIHAN, SH
12770	4872	195902241982042001	HASANAH, S,Pd
12771	4873	195902271978031002	SUHARTONO
12772	4874	195903031979121004	H. DAWAM, M.Si
12773	4875	195903031981091002	ANDI HAMIDI
12774	15186	199105202025211132	BAMBANG HERMANTO
10246	3930	198609042011012005	BETTY HERIA SATI, SE
10234	3931	198801252007011001	MOHAMAD YANUAR HARSEPA, S.IP
12775	3932	196104132007011014	ARTAWI, S.IP
12776	3933	196204051986031021	RUMDANI, BA
12777	3934	196208102008011002	AGUS HENDRA WIGUNA
12778	3935	196304081985012002	MASHABUL, S.Pd
12779	3936	196304081987031003	SALUWIH
12780	3937	196305141989121001	SARIPUDIN
12781	3938	196406061993031009	INDRA MULYADI
12782	3939	196409282007011012	M. PAHLEPI
12783	3940	196412032008012001	DWI ELOK SAYEKTI, S.Pd, M.Si
12784	3941	196501101987032004	SRI MULYATI
12785	3942	196506052012121002	ABDUL CHOIR
12786	3943	196601201999031002	Drs. SUWARTO, MM.
12787	3944	196611031991022001	SUYATI, S.IP
12788	4876	195903031982031012	SUPRIN, S.Pd
12789	4877	195903081982062003	SUMAEDAH
3690	7620	196711082007011011	RUDI HARTOYO, S.Pd
12790	15187	198210202025211113	AHMAD JAHARA
10256	3945	196809071993031007	IWAN SETIA, SE
10250	3946	196809161990081002	FACHRUL ROZI, S.Sos, M.Si
12791	4930	195906051983021007	SAMIN
10251	3950	197005101994031009	SUTIKNO, S.Sos.,M.Si
10252	3951	197107252008012005	LIA YULIANI, S.Sos
12792	3952	197206102010011004	WIRA
10253	3953	197212292009011002	HADI PALGUNADI, SE
10260	3954	197401292012121001	TAUFIK HIDAYAT, SH
12793	4931	195906061979122008	WAWAT SOPARWATI
12794	4932	195906071982041003	HANAPI
12795	3956	197609122008011009	MASPURI
10262	3957	197805202010011013	ALEK GUNAWAN, S.AP
10334	4071	198109282001121002	ASEP NURMAN JAENUDIN, S.STP, MAP
12796	15188	198401302025211045	SUPRENGKI
10254	3959	198202262001121006	MUHAMAD YUSUF FACHROJI, S.STP.,M.Si
10255	3960	198405122002121001	TATANG SURYANA, S.STP.,M.Si
12797	3961	196101041984021001	HENDRAJAT, SE
12798	3962	196104081993011001	BASUNI
12799	4077	196601171996011001	BEKTI RUHYANTO, SH
12800	3963	196104212010011001	M. SOLEH
12801	3964	196302211989031006	ALI UMAR
12802	3965	196406251993031011	ARKAT, S.Pd
12803	3966	196407061990031009	KUSNADI
12804	3967	196412121998031005	M SUHAEMI, SHi.,MM
12805	4933	195906081982032006	RR  ROCHMA MARJUNIATI, S.Pd
12806	4934	195906091979122008	SUAEDAH FARIDA H
12807	15189	197807172025211080	ABDUL MAZID
12808	3968	196510122007011020	T. MADSUPI
12809	3969	196601012007011086	MOH. ENOH
12810	3970	196604212009061001	SAMAN
12811	3971	196605052009061001	MUIS
12812	3972	196612021997021003	Drs. ARIEF RACHMAN TAUFICK
12813	3975	196901102010011002	NURHADI
10268	3976	196903011992032006	RANTINEM, S.Sos
10269	3978	197204132010012002	KIBTIAH HIROH, S.Sos
10270	3979	197206262008011009	ACHMAD NURYADI, S.Sos
10271	3981	197509192008011007	H. RAMAWINATA, S.Sos., M.Si
10272	3982	197612172009011006	NURYADI, SH
10278	3984	197712122007011008	JUNAEDI, SE
10279	3985	197808172009011007	AGUS CAHYONO, SE
12814	3987	196203141981031002	SUJA`I, SE
12815	3988	196206052007011027	SALIM
12816	4935	195906111983051001	SUPRIADI
12817	4936	195906111986031014	Drs. NANA SUJANA
3739	7623	196711101992032011	YAYAH MARYATI, S.Pd
12818	15422	199105282025212071	TITIN KOMALASARI
12819	3989	196208171986112001	ENUNG RATNANINGSIH
12820	3990	196211211986031009	DEDE RISMAN S
12821	3991	196302092007011010	MAD HASSAN, S.IP
12822	3992	196402151989021003	H. MADROJI, S.IP
12823	4959	195907151981091003	ARYAMAN, Am.Pd
12824	4960	195907151981091004	SAPRUDIN, S.Ag
12825	4961	195907151981122002	KHRISTINA SUMIYATUN
12826	4962	195907171979122005	TITIN ROSTINI, S.IP
12827	3994	196507051993031009	BISPO
12828	3995	196602121988031016	SURYANI, S.Sos
12829	3996	196602282007011030	ANHAR QURNI, S.IP
12830	3997	196605041986101007	HALIMI
12831	4963	195907201984121001	AKHMAD
12832	4964	195907221982042001	CHRISTINA RATNAWATI ANANINGSIH RAHAYU
12833	4965	195907231979122003	KARYATI
12834	4966	195907241983051005	ADE MUHAMAD
12835	15423	199107182025212101	BUNGA PERTIWI
12836	3998	196605162007011031	ANDI SUHAMDI, SH
12837	3999	196606212007011011	Drs. H. ACHMAD SUGIANTO ALI ANJAS SAPUTRA
12838	4000	196702282007011018	H. M. NUR
10301	4001	196708032007012033	MASITOH, S.IP
10287	4002	196708051996031005	LUKITO, SE
12839	4967	195907251978032004	SUPRIHATIN
10302	4004	196904212007012013	PATIMAH, S.IP
10303	4005	197002032007011013	ADIN, SE
10289	4006	197102252007012005	RIMA SUSANTI, S.Sos
10290	4007	197110162000121002	CUCU SUPRIADI, S.Sos, MM
12840	4008	197206141991012001	RAHYUNI, S.Sos.,M.Si
12841	4968	195907251982012015	ROSANTI GULTOM
12842	15424	199203272025212098	RAHMADIAH JUNIATI
10291	4011	197401242008011004	TITO ERNANDA HASIBUAN, SH
10292	4012	197412102007011007	HENDI HENDRAYANA, M.Si
10299	4023	198109242009021002	DICKY PURNAMA KOERNIAWAN, ST
12843	4013	197412121994122001	DESI HERAWATI
10293	4014	197510152010012011	EVA RIAN NOVITA, SE
10294	4015	197603272008012007	MASITOH, S.Ag.,M.Si
10306	4016	197606052001121004	AKHMAD FARHAN, S.Sos, MM
10307	4017	197606262010011008	MAMAN SUTIAMAN, S.IP
12844	4969	195908011981091005	APENDI, S. Pd
10295	4018	197609112003122005	DEWI DALIAH, S.IP
10296	4019	197703242010011001	MUHAMMAD MERZO IKBAL, SE
10297	4020	197707252009012001	DWI YULIANTI, S.PD
10298	4021	197803111997111001	SUMARTONO, S.STP, M.SI
10308	4022	198012012011012003	RACHMAWATI, SE
12845	4970	195908011984121002	M YUSUF
12846	4971	195908041981121002	SUYANTO, S.Pd
10300	4027	198505152011011004	PRIATIN SAPUTRA, S.Kom
12847	4972	195908041984121002	SYAMSU
12848	4973	195908071979121004	MUNADJIANTO, S.PD
12849	4974	195908071986101001	SANUSI, S.Ag
12850	4975	195908081979122010	Hj. IIS SUMIATI, S.Pd.
12851	4976	195908081980111002	A Z KURNI
12852	4029	196012101981091003	JENI, SE
12853	4030	196208101981091001	SUKEMI, S.Pd
12854	4031	196311141992031006	Drs. EKA NURJAMAN, M.Si
12855	4032	196407231984101003	Drs. NANA SUKARNA
12856	4977	195908081986021006	AHMAD SUKHAERI
12857	4978	195908121978032005	SUTIRAH
12858	4979	195908121979072001	SITI INATUN KHAFSAH
12859	4980	195908221984101001	SAHRUDIN
12860	4033	196510162007011021	NIMAN, SE
12861	4034	196605141988031012	HATIB
12862	4035	196607111994031007	H. TIBI, M.M.Pd, M.Si
12863	4036	196708111988031008	NURHAKIM
3756	7624	196711101994032008	MARLINA, S.Pd
3770	7625	196711101994032009	AMI SUPARMI, S.Pd.SD
3802	7627	196711141989042001	SUMARNI, S.Pd
3818	7628	196711142005012001	TINA SATYANINGSIH, S.Pd
10316	4038	196710081990031004	SUYATNO, SE
10320	4039	196806182009061001	ZAINI, SE
10317	4040	196902041994031008	SUSANTO, S.IP
3832	7629	196711162000121001	SANUDIN, S.Pd
3863	7631	196711171988032006	ROSMAWATI, S.Pd.SD
3879	7632	196711171993032004	YUYU YUANGSIH, S.Pd. M.Pd
3895	7633	196711191990032004	ROHIMAH, S.Pd
10323	4043	197310162010011002	MULYANA, SE.
10324	4044	197712082014071001	OTONG SUDERAJAT, SH.
10318	4045	197907312010011008	BUDI RISNANDAR, SE
12864	4046	198102152009011005	BAKHRUL ULUM, SE
3911	7634	196711232007012009	R.E KUSWIANTI, S.Pd., MM.
3927	7635	196711282000031003	Drs. PUJI HADI SUSILO, M.Pd
3942	7636	196712012003122003	Hj. ENOK UNAY, S.Pd
3958	7637	196712012007012016	IDES DESTIYATI, S.Pd.SD
10326	4048	198204132008012006	TRIYANAH, SE
12865	4049	196203081984101006	HASBULAH, SE
12866	4050	196207071982031004	ACEP KURNAEN, SE
10337	4056	196711072008011004	APANG, S.IP
12867	4051	196507201989032009	YULIATI, SE
12868	4052	196603122007011041	SURIYA
12869	4053	196609291989031009	SALIM
12870	7639	196712071991032006	SIYAMTINI, S.Pd.AUD
12871	15425	199204052025211111	KUSUMA WIJAYA
10331	4058	196808242002121003	ALFI MIFTAH, S.Sos
12872	4059	196808271991031013	AGUSNADI, SE
12873	4105	196302231987032006	FLORTJE TURANGAN, M.Si
4005	7640	196712081999032006	NURAENI, S.Pd.SD
4019	7641	196712082007012011	IRMA SURYANI, S.Pd.SD
4036	7642	196712082014062001	IIS AISAH, SE
4048	7643	196712101992032007	LIA MARLIANI, S.Pd.I
10332	4066	197404291994031005	OO SOMANTRI, S.Pd
10333	4067	197505061994031002	RUDI LESMANA, AP
12874	4068	197705182010011007	HAERUDIN
12875	7644	196712102014062001	BINTI ISNAENI, S.Pd
12876	4072	196108181981012003	NI MENDUNG IDA AYU M
12877	4073	196208061989031009	SARBINIH, SE,M.Si
12878	4074	196212102007011022	ROMLI
12879	4075	196407052007011028	M. NURJANAH
12880	4076	196505072007011031	AH. HUJAENI
4092	7646	196712111992122001	RATNENGSIH, S.Pd
4108	7647	196712121992121001	ENCUN SUNAJI, A.Ma.Pd
4123	7648	196712141992092001	NONOH NURHAYATI, S.Pd
12881	4078	196605202010011002	SAYUTI
12882	4079	196606062008011003	ENCEP MOCH SULAEMI, S.E.
12883	4080	196610222007011005	Drs. KURNIA, SE, M.Si
12884	4081	196610272003121002	MADSURI, SH,M.Si
10373	4127	197007272009012002	HAMDAH, S.IP
12885	4082	196702122007011035	PAYUMI
12886	4084	196807141992031008	SYAHRIZAL, S SOS
10349	4085	197107041992021001	CHAIDIR, Sos, M.Si
4140	7649	196712141998031008	SUDARSANA, S.Pd
4154	7650	196712171997031004	ENDARYANTO, S.PD, M. Si
2718	8581	197006092008012008	ANTISAH, S.Pd.SD
2734	8582	197006102002121003	ADE RAHMANA, S.Pd
12887	15426	199205302025212082	CHINTIA HANDAYANI
10350	4086	197204122009011003	SUBHAN, S.IP, M.Si
10351	4088	197207252008011004	BAYU ADHIYAKSA, S.Sos.,M.Si
8663	4090	197509052009011004	INDRA IRAWAN, SH, M.Si
12888	7698	196802141991031010	SANAN SUNJANA, SE
12889	4092	196009261986031004	Drs. SYARIF USMAN, MM
12890	4093	196011102007011004	SYAMSUDIN BAHRI
12891	4094	196101021986031011	AEN KARNAEN, SE
12892	4095	196102061991012001	SULASMI, SE
12893	4096	196103191994031003	SAMSUL MAARIFIN
12894	4097	196106041989032004	ROKHMATINI
12895	4098	196202071983011001	SUGANI, M.M
12896	4099	196203251986032010	TITIN TURSINAH
12897	4100	196204011987031010	ISMAILDIN
12898	4101	196205121986031021	HAPID KUSBIYANA
12899	4102	196208171992021002	AGUS SUPRIATNA
12900	4103	196302022006041004	SUKRI, S.IP, M.Si
12901	4104	196302111985112001	RIKA MELANIA NURHIDAYATI, S.Sos
12902	4106	196303021989032004	SRI KENANGA, S.Sos
12903	4107	196303111993011001	ALIUS EFFENDI
12904	4108	196304231993032002	ADE NURYANI
12905	4109	196309061994011001	SUKANDAR
12906	4110	196311171992021002	HASAN BASRI, S.Sos
10361	4126	196908192008011005	H. JAMAL, SE, M.Si
12907	4111	196401041986031005	BUDI MULYONO
12908	4112	196406012007011010	SAEPUDIN
12909	4113	196409071989102001	MARSAULINA PURBA, SE
12910	4114	196411152007011017	ARYANI
12911	4115	196412311993031090	Drs. YUSAR ALI
997	7699	196802141992122002	MUMUN, S.Pd
1013	7700	196802142007012014	ASNIATI, S.Pd.SD
12912	15427	199209042025212080	PRATIWI SUNARYATI
12913	4116	196504051986031020	MAHMUD, S.Sos
12914	4117	196505062007011030	MAD SOLEH, SE
12915	4118	196505281993031007	JUHRO, SE
12916	4119	196506101987032015	TATI MULYATI, S.IP., MM
12917	4120	196507052007011049	MUSTOPA, S.Sos
1037	7702	196802162008011005	SUWANDI, S.Pd.SD
1068	7704	196802181992121001	HERU SUGITO, S.Pd
1084	7705	196802182000122002	SITI AISAH, S.Pd
12918	15428	199209262025212075	SUNARSIH
12919	4121	196602171994031004	ALIP,  SE
12920	4122	196704292009061001	ABIDIN, S.Sos
10359	4123	196707061988031009	LUKMAN HAKIM, SE
12921	4124	196806172007011012	ANWAR AMARULOH
10360	4125	196808222006042005	NANI MULYANI, S SN
1098	7706	196802182007011007	EDY ALIP SANTOSO, S.Pd
1114	7707	196802192002122001	N KOMARIAH, S.Pd
1128	7708	196802202007012011	ASNI NUR AZMAH, S.Pd.SD
12922	15429	199301102025212089	CUCU SUKMARIYAH
10362	4129	197202032008011008	SUDRAJAT, SH
10363	4130	197207162008011011	DANI HERDANI, S.Sos
10375	4131	197301112007012003	SUNARTI, SE
12923	15430	199303122025212109	DEDE ROUDOH
10364	4133	197305221997032003	MERY SUKMAWATI LUBIS, SST,M.Si
10377	4134	197307152010011014	LILI  S, S.IP
10365	4136	197506042007011007	ASRORI, S.Sos.,M.Si
10366	4137	197701211996121001	H. DADAN GANDANA, S.STP. M.Si
10380	4139	197708282007011009	EDI MULYADI, SE, M.Si
10367	4140	197802052010011008	JAYA GEMI, SE
10383	4143	197905172014061001	ALIH, SHI
10384	4144	197911052010011009	DARMAWAN, S.IP
10386	4146	198106042002122004	JUNAINI, S.KM
12924	7709	196802202007012012	IKA IFAHINAYAT, S.Pd SD
1156	7710	196802221997021001	Drs. MUJIONO, M.Pd
1172	7711	196802242008011004	EBRISON, S.Pd
1186	7712	196802252007012007	N SURYATI, S.Pd.I
10368	4147	198207092006042012	ROSITA KARISMA PUTRI, S.Psi
10387	4148	198211162008012006	EVA FRANCISKA LEO SARI, A.Md
10369	4149	198305052010012018	MAYA NURMEIDHA, SE
10388	4150	198306242011012006	SUSI SRI WAHYUNI, SE
1201	7713	196802252008011006	RAHMAT, S.Pd.I
1215	7714	196803011998022003	SISMINARWATI, S.PD
1246	7716	196803012014061001	ABDUL KARIM, S.Pd.I
1261	7717	196803021991031008	ARIF ROPII, S.Pd
10370	4151	198402192011011002	FEBI FEBIANSYAH YUSUF, S.Ikom., M.Si
10389	4152	198406082010011009	MOCHAMAD REZA FAHLEFI, S.E.
10371	4153	198707092006021003	KURNIA, SSTP
10372	4154	198707152007011001	ANGGA YULYANTONO, S.IP
10390	4155	199102152012062001	RIKA PERMATA SARI, S.STP
12925	4156	196010171982032008	HERIYAH, SE
12926	4157	196102142009061001	MULHAT
12927	4158	196207042007011004	YAYAT SURYATNA, S.Sos
12928	4159	196207192007011005	SYARIFUDIN
12929	4160	196504112008011003	SUKANDI
12930	4161	196504222005011002	A.TUNI, SE
12931	7718	196803021992032005	IIN ROHAENAH
1290	7719	196803022008012008	HALIMAH, S.Pd.I
1303	7720	196803031989021002	SUTARDI, S.Pd
1317	7721	196803032008012008	MARDIANA MAULANI, S.Pd.SD
1332	7722	196803041986102001	FAUZIAH, S.Pd
12932	4163	196508051999012001	Dra. YATI NURULHAYAT, M.Si
12933	4164	196603031988031012	AHMAD FAUZI
10393	4166	197005042008011010	MAKMUN, SP, M.Si
10395	4167	197208032007011013	SAPEI, S.IP
1347	7723	196803042007011022	ABIDIN, S.Pd.I
12934	4168	197301052002121004	DIKDIK MULYADI, SE
10399	4172	197505012010011005	SUKRI, S.IP.
10401	4174	197802012014071002	RIZAL HAKIM, S.Sos
10402	4175	197804052000031008	SULAEMAN EFFENDI, S.IP
12935	4179	196012121986031032	SUHANDI
12936	4180	196111041982021004	H. MUROD, S.Pd
12937	4181	196111041992021002	MEGATONI, S.Sos
12938	4182	196201031982042006	ENTIN SETIATI, S.Pd,M.M.Pd
12939	4183	196202121986031023	Drs. TONI RUSTONI
12940	4184	196208081994021002	AMIRUDIN
12941	4185	196303051993032004	KOMARIAH
12942	4186	196307041986031034	JAKA
12943	4187	196502062005011002	ARIP SUHERMAN, S.IP
12944	4188	196503062007011011	SUGIYARTO, S,SOS
12945	4189	196512102007011033	BAJURI
3085	8605	197006282007012012	YUNI MARYANI, S.Pd.I
12946	4190	196604101990031011	SUNARTIM, S.Pd
12947	4191	196605291990031005	H. JAMALULAIL
12948	4192	196610022008011003	JAMASARI, S.Pd, M.SI
12949	4193	196611082008012002	ENI SUMARTINI
12950	4194	196701311986032006	NUR`AINI
12951	5000	195910101981092006	IDA SUPIANAH, S.PD
12952	4196	196806122007011074	AMAT SAHURI
10411	4208	197008172008011006	SADUNI, S.Sos
12953	4199	196810061995031005	FAUZI, SE, MM
12954	4200	196811142002121004	ACHMAD YASIN, S.Sos. M.Si
10422	4202	196906022010011005	EFENDI, SH
10412	4214	197203212009011004	TAJUDIN, SE
12955	5001	195910101983051002	TAUFIK ALAMSYAH
12956	4203	196910252006042006	TETI MULYATI, SE
10423	4204	197002072007011028	MUHAMAD MITANG, S,Ag,MM
10409	4205	197002232005011008	FERRY ZULFIAN, SH
12957	5002	195910121983051001	NANA SUMARNA
12958	5003	195910151984102002	N KONAAH
12959	5004	195910161978031001	DJUHARDI
12960	5005	195910181984121003	SANUSI
12961	5006	195910191979122003	IKOH KOMALAWATI
12962	15431	199303172025211067	ARIA HIDAYA PUTRA
10426	4210	197104262007011004	SUHERMAN, S.IP
12963	4212	197108121999031007	ADE UMAR SONJAYA, S.Pd
12964	5007	195910201978031001	WIYONO, S.Pdl.MM
12965	5008	195910201979122008	ETI HENDRIAWATI
12966	5009	195910201984121003	HERI SUPRIATNA, S.Pd
12967	5010	195910251978032004	MIMI RUMIATI
10413	4215	197208021994031007	BAMBANG SUJANA, SKM, M.M
10414	4216	197209071996031002	JAENUDIN, S.Pd, M.Si
12968	4217	197407292014081001	SUTABAR, S.Ag.
10417	4218	197509072010011004	DERRY PRIBADI, ST
10429	4219	197512112014081001	SAMSUDIN, ST
10415	4224	198106151999121001	ZAM ZAM MANOHARA, S.STP
12969	15432	199304152025211091	ARDANI
10416	4225	198306112009021003	INDRA NAZAR NUGRAHA, S.Kom
12970	4226	196201041989031004	KARYADI
12971	4227	196202071986031024	ENDANG SUYAMAN, SE
12972	4228	196202141986081001	SUHERNA, BA
12973	4234	196605061986011001	SUTARDI
12974	15433	199304152025212097	SITI JULAEHA
12975	4229	196305041984101014	WAHLI WARDHANA, M.Pd
12976	4230	196312022003121001	MUNAWAR, SE
12977	4231	196503131986031011	MUHTAR, S.Pd., MM
10437	4232	196505141993031005	CIKWI R INTON, S.IP, M.Si
12978	4233	196604072009011002	SUEL
12979	4235	196607152010011001	UBAYUDIN
12980	4236	196704162005012005	ANI SUMARNI, SE
12981	4239	197005162009061004	A.SUHADA
12982	5011	195910271982042001	DEDEH CAHYANINGSIH
12983	4240	197104042010011005	SARBI
12984	5012	195910291979072001	SUPRIYATI
12985	5013	195910301979122005	KOKOM KOMARIAH
12986	5014	195911051981091005	SUPARDI
10438	4247	198401062009021002	YUDHA FAJAR RAHARGO, SE, M.Ak
12987	4347	196105041979121002	SAYUBI
12988	4249	196208021988031004	JUHRI, S.Sos
12989	4250	196209121990031005	SUKIAR
12990	4251	196408261990081001	H. SUPRIYADI, SE
12991	4252	196505102007011044	A. LUKMAN
12992	4253	196511221992111001	SUKMAYANAH
12993	5015	195911051984101002	SUPIANDI
12994	5016	195911091981121002	ABDUL HANAN, S.Pd
12995	4254	196605202008012002	JUARSIH, S.Sos
12996	4255	196606132007011011	ABDUL MUIS
12997	4256	196608292007011011	SLAMET, S.IP
12998	4257	196704191994031009	Drs. ASEP ROHIMAT
10452	4258	196803272007011006	RUSLAN, SP
12999	15434	199305152025211098	MUHAMAD FADHLI DZIL IKRAM
10453	4259	196807201990031008	H. ASMAWI, S.IP, MM
10454	4260	196807201990031011	SALWANI, S.Pd, M.Si
10456	4261	196911212005012006	NURHAYATI, S.IP
10457	4262	197102032008011006	SUPRIYATNO, S.IP
13000	5017	195911091982041004	BUDIYANA
13001	5018	195911111983051001	SARIPUDIN
13002	5019	195911151978031001	EDI MARYADI
13003	5020	195911181979121004	YUHANA, S.PD
13004	5021	195911211978032002	SITI AMRONAH
13005	5022	195911221982031013	KAMAN PERMANA, S.Pd
13006	15435	199704012025211074	TOYARRUDIN ALA
10455	4271	197912152009011006	AKHMAD PATIK, S.HI
10466	4272	198006112010011006	IIS ISWADI, S.E
10467	4273	198611052010011005	WAHID ZULFIKAR, S.Sos
13007	5023	195911251981091004	JUHANA MURJAYA, A.Ma.PD
13008	5024	195911271978032004	Hj. SUSAMTI, S.Pd,
13009	5025	195912011987032005	Dra. Hj. DALILAH
13010	15436	199305252025211113	WAHYONO
13011	4274	196107071986031010	NURHALIM, S.Sos
13012	4275	196204171984031006	M WARDJONO, SE
13013	4276	196207081994011001	YULI ZALALUDIN
13015	4278	196303271993011001	ASEP DAMIRI, SH
13016	5026	195912031980112001	JASMIATI, S.Pd
13017	4279	196306071993031007	ANDI DJUNAIDI
13018	4280	196307252007011013	TAUHID
13019	4281	196311131990031004	MARSUNI
13020	4282	196404221984121002	DADANG HERIYANTO, A.Md.Kes.Ling
13021	4283	196406051989031017	RAHMAT HIDAYAT, S.Ikom.,M.Si
13022	15437	199307162025211110	JUMSARI
13023	4285	196506132008011003	SUMATRA
13024	4286	196511192005011002	ATEK ROHMANU, SE
13025	4287	196609102008011004	AHMAD JANANI, S.Sos
13026	4288	196703162005011005	KOMARUDIN, SH, M.Si
13027	15438	199410182025211076	MOCH. NURFAJRIYANSYAH
10475	4289	196705232007011014	H. ENDANG SUTRISNA, SE
10477	4291	196802062007011013	HIDAYAT, S.IP
10478	4292	196806062007011067	ACENG, S.IP
13028	4293	196808182009061004	SUPARDI
10472	4296	197003202008012006	MILAWATI, S.Pd
8607	4297	197110111997031007	HERU SUSANTO, S.KOM, MM
13029	15439	199309082025212082	SITI ROKHMAH
13030	4300	197209032009012002	HETI DAMAYANTI, S.IP
10483	4301	197406082009011003	ADHI RADITYO, S.Sos
13031	4303	197512062008011005	ALIYUDIN
10473	4304	197706032008012010	EUIS SITI KOMALA, S.Pd
10474	4306	197903152005011003	HENDRO PRABOWO, S.Kom, M.Si
10486	4307	197911302010011005	ANDRIANA, S.IP
10487	4308	197912162010012005	YULIYAH, SE
13032	5027	195912091984032006	Dra. TATI LIES SAVITRI
13033	5028	195912101980031006	TARSO APEP CAHYANTO, S.Pd.
13034	4312	196203101987031011	GOZALI, S.Pd
13035	4313	196210301982031001	DIDIN KARMUDIN, SE
13036	4314	196306171985032008	NINA HERLINA, S.Sos
13037	4315	196308091993032003	DWI YUSDINAR
13038	5029	195912101983082001	AMSIAH
13039	5030	195912181982061002	AKHMAD TOHA, S.Pd
13040	5031	195912211981092002	MASTIUR PAKPAHAN
13041	5032	195912221979121001	AKHMAD TAUFIK
13042	4316	196404132007011030	MASKU
13043	4317	196407042007011019	SHIHABUDIN
13044	4318	196408162007011022	KHAERUDIN
13045	4319	196410282009061001	BABAN BANHAWI. OS
13046	4320	196501022005011002	DADANG
13047	4322	196609231990031008	EMAN SUMARWO
13048	4323	196612172009061001	MAHSUMI SUKI
13049	4353	196401022007011021	JAMI
13050	15440	199310082025211105	RIAN ANDRIANSYAH
13051	4327	196810081990031008	ATIK SUHARLI, S.I.P
10502	4328	196810122010011003	BALAP, S.IP
10503	4329	196907062007011029	ADI SURYADI LAZUARDI, S.Sos
13052	5033	195912221979121002	SUHERMAN, S.Pd
13053	5034	195912241979122006	SUMENAH
13054	5035	195912241982041003	SUHERMAN
13055	5036	196001011982042010	ECIN KURNIANINGSIH, S.Pd
13056	5037	196001011984101007	MADANI
10504	4330	196907152007012018	FARIDAH, S.IP
13057	4331	196909162007011010	AGUS AMIRUDIN
13058	4333	197005151992021003	KOMARUDIN
13059	5038	196001031984102002	SAHEWI, S.Pd.SD
13060	5039	196001061983082001	E MARYATI, S.Pd
13061	5040	196001071982041008	KASMAN
13062	5041	196001091982041003	ALWARDY HZ, S.Pd.SD
13063	5042	196001111981091004	SUKARTEDI
13064	4335	197104031994031005	SUPRIYATNO
10495	4337	197206231999031005	ENTIS SUTISNA, S.IP., M.Si
10508	4338	197207142008011004	IWAN, S.IP
13065	5043	196001111981122002	JUHAENI
13066	5044	196001111984122002	NURHAYATI
13067	5045	196001131983051006	MUTAR, BA
13068	5046	196001171981121002	BAHRUDIN
10497	4342	197706242003121002	CUCU ABDURROSYIED, SH, M.Si
10498	4344	198003252008011004	KHALID MAWARDI, S.Sos, MM
10499	4345	198410212008011001	RUDI HADIKARSONO, SH
13069	4346	196103161986031014	WINARNO
13070	5047	196001191982042003	SARNIMAH, S.Pd.MM
13071	5048	196001191982042004	JUMAROH
13072	5049	196001221982041004	ATMAWIJAYA
13073	15441	199403112025211075	KHAERUL LUTFI
13074	4348	196105241981091001	SANDARI, S.Pd. M.MPd
13075	4349	196208131986021002	TB ANJAR AZIZI DMS, S.Sos.,M.Si
13076	4350	196301122007011008	AHMAD SYAFIIH
13077	4351	196308171991121002	AGUS SAPARUDIN, S.Pd.
13078	4352	196311261992021001	EDY SUHAEDI
13079	4356	196509221996012001	MISYANAH, SE
13080	4357	196604082007011033	SUNTARA
13081	4358	196611011986031004	JAYANUDIN, SE
10516	4359	196706051998031019	SYAIRAJI, S SOS
10518	4360	196706062007011053	JENI, SE
10517	4361	196707042007011013	CECEP SUMANTRI, SH.,MM
13082	4366	197607042009011004	UJANG KUSWONO
10525	4369	198109272008011004	DEDI RUHYADI ABDUL GANI, S.IP
13083	4370	196105151985011004	H. SAMSUDIN, S.Pd, M.Si
13084	4371	196107181983032006	MASITOH
13085	4372	196212091990032003	RD SUKISMIWATI, S.Sos
13086	5050	196001261982032003	ICIH KURNIASIH, S.Pd, M.Pd
13087	5051	196001311984101001	SUBANDIYANA, A.Ma.Pd
13088	5052	196002011981091006	SURMAN
13089	5053	196002011986031015	UJAJI
13090	4373	196308272007011009	UPUROHIM, S.Sos
13091	4374	196508161986031015	BADRUL MUNIR, SKM, M.Si
13092	4375	196510052007011050	M. YUSUF
13093	4376	196512312005011074	DADANG
13094	4377	196606271992031010	YUDI ZAIN, SH
13095	5054	196002041979122007	SITI MARYAM, SPD
13096	4378	196704062007011024	ABDUL HARIS, S.Sos
10534	4380	196801122007011045	ABDUL ROHIM, S.AP
13097	4382	196809091991031009	SUPRIADI, SE
10537	4385	197106052008012006	TARMINAH, S.IP
10529	4389	197209021992032004	IDA SURIYANI, SE
10541	4390	197404062009061002	HAERUDIN, S.Kom.
13098	5055	196002042006042003	SRI KUSWANTI, S.Pd.SD
13099	5056	196002051983031020	WAWAN JUANDA
13100	5057	196002051983052001	SUNENGSIH
13101	5058	196002061987031006	MUSRI, A.Ma.Pd
13102	5059	196002071983051005	SUPENDI
10545	4394	197609202012121001	BUDI PRIHATIN, S.Si
10530	4395	197705102007011015	HERMAN, SH, M.Si
10531	4396	197709052008012008	RENI MARDIAWATI, S.SOS
10582	4451	196901121994032013	YANTI REVIANY, SE
10547	4398	198104292009012007	LINA NURAENI, S.Sos.
10549	4400	198210282010011012	SUGENG HARYANTO, S.IP
13103	5060	196002091984101003	DULMUKRIM
13104	5061	196002101984101003	DADANG RUSTANDI
3114	8607	197006301997032005	SRI ENDAH HARTATI, S.Pd
10532	4404	198704242007011001	RIZKI RIZANI FACHZI, S.IP., M.Si
13105	4405	196112121990031003	USUP A
13106	5133	196005021979121006	SUPRIADI
13107	5134	196005041982041006	MOHAMAD SAMSURIZAL, A.Ma.Pd
13108	5135	196005051981091003	ANDI RIVAI, S.Pd.I
13109	4406	196201122009061001	MOCH. KUKUN, S.IP
13110	4407	196204271992022001	KOKOM KOMARIAH, SE
13111	4408	196207111985031013	SILMI
13112	4409	196308042007011009	TALSAN, SE
10589	4456	197212292010011002	HERMAN SUSANTO, A.Md
13113	15442	199403132025211088	AHMAD GHANAUL FIKRI
13114	4410	196406042006041005	MOHAMAD OOM YUNUS
13115	4411	196412202005011001	ENCUN SUNTANA
13116	4412	196505042010011003	RISAN
13117	4413	196508071989011003	USEN, SKM, M.Si
13118	4414	196508122009061002	AHMAD SOPIYAN
13119	5136	196005051981122005	IIN ARINTI
13120	15443	199501182025211074	ROMANSYAH
13121	4415	196511291993011001	HERTONO, S.I.P
13122	4416	196603151986032009	CATHARINA TRI RAHAYU, SE
13123	4417	196704132003121004	AHMAD SYAIKHU, S.SOS
13124	4418	196704201991031003	NUKOIH, S.Sos.,M.Si
10560	4419	196709102009061003	ROMLI GUNAWAN, SE.
13125	5137	196005051983051005	AHMAD JUENI
13126	4420	196808251991031009	LUSY LESTYAWAN, S.Sos
10562	4422	197102072007011010	AHMAD MULYADI, S.E.
10556	4424	197301201993121001	UJAT SUDRAJAT, S.Sos. MT
13127	5183	196007081983081002	BALDI
13128	5184	196007101981092002	TITIN SUMARNI
13129	4425	197303132009061001	YUSIN
10564	4426	197403142008012005	ENTIN KARTINI, SE
13130	5185	196007101982042002	EDAH
13131	5186	196007111982042005	JUMIYATI
13132	5187	196007111984121001	ARIFUDIN
13133	15444	199404232025211065	ALIYUDIN
10570	4432	197808102007011009	ABDUL WAHAB, SE, MSi
10557	4434	197912222010011008	ASEP ANTON RIDWAN, S.IP
10558	4435	198007072009011012	FAISAL YUSUF MS, SE
13134	5188	196007121982042011	JURAEDAH, S.Pd
13135	15445	199406132025211102	ROBY PRAYOGA
10559	4436	198301082001121001	YANDRI PERMANA, SSTP
13136	4439	196107071993011001	SUYANTO SUMARGANI, SE
13137	4440	196110211985021002	SAMSU
13138	4441	196111242009061001	AHMAD MULYADI
13139	15446	199407192025211065	AEIP MUHAEMIN
13140	4442	196203011980032001	IIS SURYATI, S.Pd
13141	4443	196210281985031009	UNDANG JUNAEDI
13142	4444	196402092002121004	PENDI
13143	4445	196403022007011008	SARUDIN
13144	4446	196503132007011013	ZAENAL ARIFIN
13145	5189	196007121984101003	TATANG EFFENDI
13146	5190	196007151980111001	SATIA
13147	15447	199408182025211091	DIDIN SAHRUDIN
13148	4447	196508281986031011	HERMAN, B.A
13149	4448	196511201993121001	Drs. ABD. KHAIR
13150	4449	196605052008011004	TATANG HERMAWAN
10581	4450	196810221993032003	PRIMA SARAS PUSPA, SH. MM
13151	5191	196007191984121002	M AMINUDIN, A.Ma.PD
13152	5192	196007201984041002	YULIZAR MAHMUD
13153	5193	196007221982042003	WARDLIYAH, S.Pd
13154	5194	196007231981092001	ATUPAH
13155	5195	196007271983082002	MARLINAH
13156	4452	196906132007012008	NANI YUANA, SE
10583	4453	196912162008011007	MULYADI, SH
10588	4455	197005122007012018	TUTI SUKMAWATI, S.IP
13157	5196	196008021983051002	GOJALI
13158	5197	196008031981091006	USMAN
13159	5198	196008041984122001	SUHAEDAH
13160	5199	196008051979122004	DAMILAH
13161	15448	199408272025212083	AYU SUHANDINI
10584	4458	197406022008011007	MAHFUD KUZAENI, S.AG, M.Si
10585	4459	197501012002121008	DADANG SUDRAJAT, S.Sos, MM, M.Si
13162	5200	196008051983051004	MAHROJ, S. Pd.I
13163	5201	196008081982022013	EROH MUFKHIROH, S.Pd.SD
10594	4463	198202262002121002	NUGROHO HENDRA GIRI, SE
10586	4464	198508242011012008	DWIYANTI IRIANI RAHAYU, S.Pi
13164	4465	196012011989021002	MUCHTAR
13165	4466	196109211986031012	MURTAS, SH
13166	5202	196008091981122003	NURAENIAH, A.Ma.Pd
13167	5203	196008091984121004	BADRI M, S.AG
13168	5204	196008101984121002	KARYADI
13169	5205	196008111982042005	MURLAN SIREGAR
13170	5206	196008111985031014	AGUS WIHARYADI, S.Pd
13171	4467	196208171992021001	AGUS SALAM, S.Sos
13172	4468	196208182007011007	JAYA
13173	4469	196210151992031010	Drs. DAWUD HUSNANI, M.Si
13174	4470	196211191985032004	MIRA ANGGAWATI, SE
13175	4471	196303041989032004	TITI SETIAWATI, S.E
13176	5207	196008121981091002	NANANG
13177	15449	199409182025211075	ARADEA ARJANGGI
13178	4472	196306221989031008	JUNIARTO, SE
13179	4473	196306232007011012	MAD TASIH
13180	4474	196310281993031006	Drs. SUTARMAN
13181	4475	196407171993031008	RUSDI EFFENDI, S.Sos
13182	4476	196407211990031007	SAYADI
13183	5208	196008141981122002	MUAYAH
13184	5209	196008151982041009	MUGIONO, S.Pd
13185	4477	196504141991031009	ABDUL RAHMAN, S.IP
13186	4478	196606141991031004	SUPARNO, S.IP
13187	4479	196607121993031009	IDRUS, SE
13188	4480	196609301987102001	SRI KUSUMASTUTI, SE
13189	4481	196704041989011001	IIP SUPRAYITNO, SE, M.Si
13190	4482	196709092002121003	MUHAMMAD HAERUL ABIDIN SH, M.Si
13191	5210	196008171981092007	RATNANINGSIH, S.Pd
13192	5211	196008171983081005	Drs. NABHANI
13193	4483	196710132009011002	MUHAMAD YASIN
13194	4486	196810102005011012	DEDE, SE
10600	4487	196905161993031003	WAKIRIN, SH
13195	5212	196008201982042004	SUPIATI, S.Pd
13196	4489	197006122007011016	RASIM SUGIANTO, SH
10611	4491	197009032007011014	IWAN SAPRUDIN, S.IP
10613	4493	197304012009012001	SOPIAH MAYA SAPUTRI, S.IP.
10601	4494	197403272007012004	HELEN NURLELA, S.Sos
10602	4496	197404232009011002	NANDANG SAFEI, S.Sos
10605	4502	197902082006042007	SALVIDA DWI PRASETYANA, S.Sos. MM
13197	5213	196008201984101005	SUHAEDI
10603	4499	197510141994031002	NURHANUDIN, SKM, M.Si.
13198	4500	197605092007011012	DADANG SUKANDAR, S.Sos
13199	5214	196008241979121001	ADE RUHIAT, S.PD
13200	5215	196008241981091005	Drs. SUTARNO, MMPd
13201	5216	196008281981092006	SITI JUARSIH
10606	4505	198409022009022004	IA NURDIANA, ST
13202	4506	196108062006041002	KASNAN SUHARYA
13203	4512	196312011989031012	MOHAMAD SUBKI, S.SOS
13204	4507	196110301986032007	Dra. YUS RUSMIATI, M.Si
13205	4508	196112011986031017	DIDIN
13206	4509	196305171986031019	IIS JUARSA, S.IP
13207	4510	196307042007011010	ANDEN
13208	4511	196310191989031011	M. HUSNI THAMRIN, SE
13209	4535	196012311992122001	R DIAN PERMATA HADIAH, SE
13210	5217	196009011983022001	R YATI MULYATI
13211	15450	199503012025211060	AHMAD RIFKY RAMADHAN
13212	4513	196406102007011016	AGUS
13213	4514	196407071988031013	ENDANG MULYAWAN, S.Sos, MM
13214	4515	196505121986031012	H. AHMAD PATONI, SKM.S.IP. MM
13215	4516	196605251990031010	CECEP MAINUR
13216	5218	196009011984121005	MAHRUR, S.Pd.I
13217	5219	196009021986101001	AHMAD SAMSUDIN, Drs
13218	5220	196009031981092001	EKA WIARSIH
13219	15451	199503072025212096	SITI HUSNIAH
10621	4517	196705142007011019	AHMAD YONI, S.IP
10623	4519	197004252001121001	UDIN, SE, M.Si
10624	4520	197008102005011013	JENAL MUTAKIN, S AG.,M.Si
13220	4540	196211102006041008	MUHAMAD SIDIK
10630	4523	197301312007012007	YANTI MALA, S.IP
10625	4524	197307141994031004	MIRDA, SKM
13221	5221	196009041981012001	JUBAEDAH, S.Pd
13222	5222	196009061982041006	DIDI RUHYADI
13223	5223	196009061993011001	MAYUDIN, S.Pd.SD
13224	5224	196009071979121002	JAKARIA
10634	4528	197604062009061001	JAENAL ARIPIN, SH
13225	5225	196009081984101001	H. YUSUF, S.Pd.
13226	5226	196009091982041004	SAHUDIN, S.Pd
13227	5227	196009111983051004	UMAR SUMARNA, S.Pd.MM
13228	5228	196009121983051006	SUHADI, S.PD
13229	5229	196009151984101004	AHMAD SANUSI
10626	4531	198001172010011007	RIO PUJO LISANTO, SH.
13230	4532	198010172010011009	RAHMAT HIDAYAT
10627	4533	198107052006041009	AAN ANSORI, SE, M.Si
13231	15452	199503252025211072	AHMAD HAFIDZ RAMDHANI
13232	4536	196106011985031008	ADNAN, S.Pd.I
13233	4537	196203101986031011	H. TOLIB EFENDI, S.IP,  M.Si
13234	4538	196204071983032011	TATI KURNIATI, SE
13235	4539	196209051982121001	DEDENG SUHENDI
13236	4541	196305041989021002	ALI ADHARI
13237	4542	196308081999031003	M. SOLEH
13238	4543	196312211988032004	NASHIROH, S.Pd.
13239	4544	196403182007011012	ABDUL MAJID
13240	4635	196202221985032004	RUMIYATI, S.IP
13241	4545	196403211986031012	T B KOMARUDIN
13242	4546	196409102007011012	EDI JUNAEDI
13243	4547	196412102005011002	ADO SUBIARTO
13244	4548	196503201990031009	TAUFIK HIDAYAT
13245	4549	196510021984121002	ACE KURNIAWAN, SIP
13246	4550	196511191991032006	JUHAERIYAH, S.Sos
13247	4551	196602161986031003	Drs. TEDY MURYANTO
10753	4735	197109111998032003	YANI FATHONAH, A.Md
13248	4556	196810162008012005	SITI ROHAYA, S.PD
10640	4557	196912111991012001	EVY FETRIATI, SE, MM
13249	4558	197008022009061005	UBAEDILAH
10641	4561	197208152008012011	YENI MULYANI, SH
13250	5230	196009151995121001	Drs. NANA SURYANA ADIWIJAYA
13251	5231	196009171981011004	TATA Y SUTARYADI
13252	5232	196009171983052002	YOYOH SOLIYAH, S.Pd.
13253	5233	196009181983051003	ROHYADI
10642	4564	197704051998031002	OMAN APRIAMAN, SKM
10653	4567	198402212008012005	WINDA ODJOBOLO, SH
13254	4606	196704101989031007	ABDUL GANI, SKM. M.Si
13255	4568	196102041986031009	HASBI
13256	4569	196102232007011005	SUPARTO
13257	4570	196106161988031005	NURSAMSU NURDIN
13258	4571	196205201986031017	MULYADI, S.Sos, M.Si
13259	4572	196210041983031010	SLAMET RIYADI, S.Sos, MM
13260	4573	196210092007011011	KUSNADI
13261	4574	196211112007011005	BADRUDDIN
13262	4575	196402042007011018	MOH. YAMIN
13263	4576	196408161983081001	ZAENUL AJEPAN
10672	4608	196802212007012009	SITI AISYAH, S.IP
13264	4577	196501211993112001	TATI MULYATI
13265	4578	196502011987031015	TATA JANURI, S.Pd. MM
13266	4579	196601052007011010	MOKHAMAD DANI
13267	4580	196603142007011011	ASPAN, S.Sos
13268	5234	196009211981121002	JAKA SUNDANG
13269	4581	196701231990021001	SAEDAMAN, SH
13270	4582	196702182010011003	MUNAWAN
13271	4583	196704012005011006	WANHAR
13272	4584	196704212003121003	MOHAMAD KARTIAWAN
13273	4585	196706032009061003	ROKIB FADILAH
10656	4586	196710092009061002	SAHLIR, S.Sos
10670	4610	196810041991031008	TUBAGUS YAYAT MUJIAT, SE
13274	4589	197109302008011002	SUDARMA HERMAWAN, S.PD.I, M.Si
10660	4591	197307241999031002	MUHAMAD SANUSI, SH.,M.Si
13275	15453	199505112025211047	WISNU ADITYA PERDANA
10661	4592	197404042008011005	MUHAMAD DEDI, SE
10662	4593	197504042008012009	IDA KUSMAWATI, S.E
10664	4595	198205042009012004	IKA MAYNARNI, S.IP
13276	5235	196009231982042007	LESTARININGSIH
13277	5236	196009241989031003	BANGUN SAKTIONO
13278	5237	196009251982041007	LASIMAN
13279	5238	196009261982041003	ADE SOBARA, S. Pd
13280	15484	199803252025212059	SITI ASIAH
13281	4596	196209051986031010	H. SUPRIYADINATA, S.Sos. M.Si
13282	4597	196209151986101005	MUHIDIN Z I
13283	4598	196308142007011014	H. AMINUDDIN
13284	4599	196308181988031019	BASIT
13285	4600	196407101993031010	WHISNU ANGGONO, SE
13286	4601	196409042002121001	ANDI KARYADI, SE
13287	4602	196510092009011002	SUMINTA
13288	4603	196604091989021002	JAJANG SURYANA, SKM
13289	4604	196604152007011035	SUHANDA
13290	4605	196607141994031006	Drs. KARNADI
13291	5239	196009261983021003	AIP EKUSDI SJIBLI, S.PD
13292	5240	196010011981122002	RUSMIATI, S.Pd
13293	15485	199805052025212069	RISMA
10671	4611	196905041995031001	ALVAN ANSORI MANURUNG, SE
13294	4612	196905132009061001	H. MADSURI
10674	4613	196906062008012022	TETI RATNAWATI, S.IP
13295	4614	197503122007011011	ILHAM LANZIA
10675	4615	198109022010011009	BUNYANI, ST
13296	5241	196010031982041007	IIM ABDULROHIM, S.Pd
13297	5242	196010131992012001	ENDANG TRI WINARTI, S.Pd
13298	5243	196010141982041004	RASINAN YUSUF
13299	5244	196010151981091006	YAYAT SUKIYAT
13300	4616	196102071989021002	KAMSA
13301	4617	196111091994032002	RESTI SETYA UTAMININGSIH, SIP
13302	4618	196202221986031016	MULYONO
13303	4619	196206071990031008	M TUSRI DARJAT
13304	4634	196106081985011003	SHOLEH
13305	4620	196307251991032004	TITI SUNARTI, S.Pd
13306	4621	196403181992031004	SAMSU, S.Sos
13307	4622	196410152007011025	OONG
13308	4623	196512062007011009	EKO ANDANG IRIYANTO
13309	5245	196010151984121003	Drs. M ALIJAYA
13310	5246	196010201983051005	SELAMET, S.Pd
13311	5247	196010201983082002	MARMIYATINI, S.Pd
13312	5248	196010201988032005	SARMA SIMAANG
13313	5249	196010261984101002	JUPRONI
13314	15486	199811232025212031	SITI NABILA
13315	4624	196604111998031003	MUHIDIN A
10682	4628	197005241996031002	AGUS HAERUDIN, SH
13316	4629	197203022007011011	DUDI SUGANDI
10683	4631	197806072007011008	RAHMAT HIDAYAT, S.Sos.,M.Si
10684	4632	197901222010012003	HETI KUS ENDANG, SP, M.Si
13317	4636	196207041985031015	NASRUDDIN, S.Sos
13318	4637	196208081982031008	NAPIS
13319	4638	196307132007011004	DAUD
13320	4639	196406061991031011	H. ABDULLAH, S.Sos, M.Si
13321	4640	196603011995031001	Drs. BADRI GATOT SANTOSO, MM
13322	5250	196010271979122004	IJAH
13323	5251	196010281981092004	NENENG SUPIATI, S.Pd
13324	4641	196607141986021003	MUFTI ALI HS, S.Pd, M.Si
13325	4642	196704032007011058	YUDI DEIMANUDIN
10694	4643	196705121994031011	H. KARSAN, S Sos, MM
10696	4644	196710112005011003	MARYADI, S.Sos
13326	4693	196604072006041006	MISDI
13327	4645	196711222008011002	AHMAD RUHYAT JAMAL, S.Ag, M.Si
10699	4648	197101222008011003	WARTA, S.IP
10700	4649	197112172009012001	Hj. NENENG NOPIAWATI, S.Sos.
13328	5252	196011011981091002	WAWAN SUWARDI, S.Pd.I
10702	4651	197208152009061003	H. AGUS, S.Sos
10704	4653	197212172009061001	BAIRUDIN, .S.Sos
13329	5253	196011041979121004	UDIN BAHRUDIN, S.Pd
13330	5254	196011041983032006	KURNIANINGSIH, S.Pd
13331	4656	197403082010011003	SUWANDI
10707	4657	197605152010012002	FARIDAH FAIZAH, S.IP
10695	4659	197908262008011007	IRFAN WIJAYA, ST
13332	5255	196011041983051002	MUHAMAD SUHADINATA, S.Pd
13333	4661	196107141990031006	MOHAMAD EPENDI
13334	4662	196204021990031004	SAHRI HIDAYAT
13335	4663	196204061992031007	Drs. AKHMAD RUSDI, M.Si
13336	4664	196209171988021001	BAMBANG MISBAHUDIN, S.Sos. MM
13337	4665	196304031993031010	AHMAD RIPAI
13338	5256	196011051981092004	PURWANTI RAHAYU
13339	5257	196011101984122005	ROHMAH
13340	5258	196011111983032011	ASIMA HUTAPEA
13341	5259	196011121979121003	WARIJO, S.Pd.SD
13342	5260	196011121984121002	U QOMARUDIN, A.Ma
13343	5261	196011121984122006	SITI JENAB
13344	4666	196305122008011001	APENDI, S.E
13345	4667	196306051990031015	FAHRONI
13346	4668	196306241988031011	SAMHUDI, SH
13347	4669	196308181992031007	BAKAT, S.IP
13348	5262	196011131981012005	NANI MULYANI, S.Pd
3145	8609	197007032007012012	DEDEH KURNIASIH, S.Pd.SD
3160	8610	197007042002122006	USBAH, S.Pd
17118	17046	199309272025212086	SUSILAWATI
3175	8611	197007052005011014	ANGGIT WAHYU MAHENDRATMO, S.Pd.Mat
3190	8612	197007062007012016	YUNENGSIH, S.Pd.SD
13349	4670	196408141993031013	DIDI EFENDI, S.IP
13350	4671	196605072007011042	ARSIDI
13351	4672	196703231989111001	SELFANUS HENRY DONALD MANUHUTU, SE
10713	4674	196801092008011002	M LUKMAN NUR HAKIM, S.Pd
10714	4676	196806181988031003	ABUDIN, S.Ip, MM
13352	4677	197006172009061003	ROHMAT SANA
10715	4680	197203031998032002	AHDIYATUL HIJAH, S AG
10720	4681	197309222008012001	YUYUN YULIANTI, SE
10722	4683	198010222005012009	NUNU KUSNIAH, SE
13353	4684	196105081989031005	A SUDRAJAT
13354	4685	196212271989032007	MUTAMIMAH
13355	4686	196303271983031002	YOYO SUTARYO, SE
13356	4687	196308081986032009	ROPIYAH, SE
13357	4688	196312262007011002	KOMAR
13358	4689	196411101986031026	DEDI H SUHILMAN
13359	4690	196502081992031005	SUBUR,  S.Pd
13360	4691	196507072010011001	HADI WIJAYA
13361	4692	196512181990031016	M YUSUF EFENDI
3206	8613	197007062008011013	JALALUDIN, S.AG
3221	8614	197007062008012011	RIANA SARI, S.Pd
3238	8615	197007081993012001	HALIMAH MUHAMAD, M.Pd
13362	8616	197007082014081001	SHALAHUDDIN, A.Ma.Pd
13363	4694	196604252007011007	H. A. BUCHORI
13364	4695	196704202007011033	SUHANDA, S.IP
10730	4696	196705152007011052	HUSEN, S.IP
10731	4697	196706032009061001	ASMADI WIJAYA, S.IP
13365	5310	196102071982061004	MARBAWI
13366	15487	199811242025211034	WILDAN FAKHRIANSYAH
10726	4699	196805201989031005	SAEPUDIN, S.IP
13367	4701	196910222007011006	R AHMAD MAKMUR
10734	4702	197004212007012015	SIDATUL UYUN, S.IP
10735	4703	197005242009061001	HERWAN BAHRUDIN, S.IP
13368	5311	196102071984102002	SURATMI
13369	5312	196102071984122003	NURYANAH
3271	8617	197007102008012010	SUPRIYATI, S.Pd.SD
4414	8691	197010042008011007	ADENAN, S.Pd
13370	15488	199901192025211035	ROBY
10736	4704	197103062010011007	YADIH WILIYANTO, S.IP
13371	4705	197105042002121007	SURTAWIJAYA, S.Pd,M.Si
10738	4707	197205152009061003	SAPRUDIN, S.IP
10739	4708	197209232009012001	TASBIAH, S.IP
10741	4710	197605022010011005	SAHRONI, S.IP
10727	4711	197606052009011008	SUKRON, S.Sos
10742	4712	197705022010011016	SUHARI, S.IP
13372	4718	196301122010011001	MAHMUDIN
10728	4713	197802081996121001	SUPRIYADI, S.STP
10743	4714	197804152010011009	HASAN BASRI, S.IP
10729	4715	198303152001121001	MIFTAH SHURITHO, SSTP, MM
13373	4717	196201081984121005	ENDI DULHADI, M.M
13374	4719	196302141985021001	SULAEMAN, S.Pd
13375	4720	196303081990031006	SUPRIADI, S.IP
13376	4721	196312042007011008	HASAN
13377	4722	196406081989011004	MUSTAFA RAHMAN
13378	4723	196601231989031008	AKHMAD ZAENUDIN, S.Sos, M.Si
13379	4724	196607172006041004	YAYAD SUYADI, SH
13380	15489	199905182025212050	LAELATUL NUR HUMAEROH
10762	4726	196709281999011001	YASIN BUHRO, STP
10750	4729	196810302009012001	EKA KARTIKAWATI, S.Sos
13381	15490	199907062025211032	MUHAMAD ALI MUSTOFA
10751	4730	196906141989031004	AKHMAD GAOS, S.IP.,M.Si
10752	4734	197105182007011007	TUBAGUS MUH WAISULKURNI, S.Sos,MM
10754	4737	197208081994031003	YAYAT ROHIMAN, SIP. M.Si
13382	5334	196103111981092009	NETTY MURNIATI SULAEMAN
3726	8646	197008142008011008	ARTADINATA, S.Pd
3743	8647	197008142008012010	SUNDARI, S.Pd.PD
3758	8648	197008152008012015	MURNI, S.Pd.SD
10755	4742	197405022008012003	SITI AS SHOFA, ST.,MT
10756	4745	197710282010011007	WAWAN KURNIAWAN H, SE
13383	5358	196104111982041005	MOHAMAD ROSYID
13384	5359	196104131982041005	SURNATA, S.Pd
13385	5360	196104151984101004	MOHAMAD MAMAN
3774	8649	197008171990031006	AHMAD JUAENI, S.Pd. M.Pd
3790	8650	197008171999032010	MARYATI, S.Pd
10757	4746	197712252011012002	DESY NATALIA, SE, M.Si
13386	5383	196105061991012001	SEDI NURHATI
13387	5384	196105071982042010	WILAN ROHAYATI, S.Pd.SD
13388	5385	196105071984121004	MASROJI, S.Pd.I.
13389	5386	196105071986031012	MASHUDI, S.Pd
10777	4750	198007052011011003	EDY SETIAWAN, SE
10758	4751	198008052002121005	M. ALI YUSRI, SE
10759	4752	198104152010011009	ARON NUGRAHA, SH
13390	4764	196402281986031017	ALAM BAHTIAR
13391	15511	197807252025211034	TEDI MARTIN
10760	4755	198604082004121001	GALIH PRAKOSA, S.STP. M.Si
13392	4756	196012121989031014	JAJANG PRIATNA, SH
13393	4757	196102141982031008	NURHASAN, SE
13394	4758	196109102007011004	ENDANG SUPIAT HUSNI
13395	5387	196105101984121004	H. AMAN
13396	5388	196105131983051005	ENDANG JAYA
13397	15512	197106052025211036	ANAS SATARI
13398	4759	196201191983031006	AGUS IRIANA
13399	4760	196205141986112001	RINI
13400	4761	196206041986031020	WAWAN GUNAWAN, S.Sos
13401	4762	196207271987031011	ZAKARIA
13402	4763	196211101986031029	Drs. H. YUSUF HERAWAN
13403	4765	196406111986031010	MULYADI
13404	4766	196506042008011003	AGUS TOHIR
13405	4767	196512252010011001	WAWAN SETIAWAN
13406	4768	196512312007012074	NETI FIRNANIE
13407	4769	196601011997031007	TARYONO
13408	4770	196605051994032005	LAMTIUR NAINGGOLAN, SE
13409	4771	196610311986031004	Drs. DADANG NUGRAHA
13410	4772	196611101989032013	MULIANIH
13411	4773	196703102007011014	TAUFIK
13412	4774	196703151994011002	DADI IBRAHIM, SE
461	4775	196706112002121001	THOMAS SIRAIT, SH
13413	4777	196902221998032005	N MURNANINGSIH, S.IP
468	4781	197001042007011018	ALI ANWAR, S.IP
13414	15513	198303202025211082	MUHAMAD NUR
469	4782	197004082008011009	AHMAD SUHENDI, SE
13415	5389	196105131983052004	SUMARNI, S.Pd.SD.
13416	5390	196105141984101003	MUKTI
13417	5391	196105151981112002	N. MIA ROSMIATI
13418	15514	198310172025211048	APIPUDIN
474	4787	197202082009011004	FERY GUNAWAN HERMANSYAH, S.IP.
463	4789	197204191997031005	MUH SYAHDAN M,  S.Sos
13419	5413	196106221984101003	SENTRA
13420	5414	196106241982021003	SUHAMDI
13421	5415	196106241983052003	SLAMET TULUS RAHAYU
13422	5416	196106261983052008	ROHMAH SURTINI
13423	15515	198106122025211073	MUSLIH
481	4795	197607202008011007	RD. RUSNANDAR, S.IP
13424	5417	196106261989021001	WAHYUDIN
13425	5418	196106301982042003	JUARSIH, S.Pd
13426	5419	196107021981092001	MULYANIH, S.Pd, M.Pd
13427	5420	196107031981092003	SUWARTI
13428	5421	196107031984032006	SITI MASITHOH
483	4797	197706222008011013	AYUB SURYANA, SE
490	4805	197906152008011009	ALMU`ARIF, S.IP
487	4801	197712152008011007	ACEP PUDIN, S.AP
464	4804	197812082008011004	ARSUDIN, SH
13429	5422	196107051982041009	RAWADI
13430	5423	196107051983051009	DADANG SUKAYAT
13431	5424	196107051984101008	JAYADI, M.M
13432	5425	196107061982041011	WITARSA, A.Ma.Pd
13433	15516	197805152025211051	MASRURI
13434	5426	196107071982042009	EMIN TARMINI
13435	5427	196107071983031011	WAWAN DARNIWAN, S.PD
13436	5428	196107072007012003	MURTI
13437	5429	196107081982042010	ENGKOY SUKARSIH, S.Pd
499	4814	198401302008011001	YUDI FIRMANSYAH, S.E
504	4819	198502062008011003	ACHMAD SATIBI, SH
505	4820	199004042012061001	MOHAMAD YUSUF, S.IP, M.Si
13438	4821	195802251984031004	DJUDJU MULYANA, S.Pd.
13439	4822	195804241985032008	Dra. ENDANG PURWIDIARSI
13440	4823	195810011981091001	MANHURI, A.Ma.Pd.
13441	4824	195810051978031009	R HADI SUMANTO, S.PD
13442	4878	195903111979121006	KOSASIH, S.Pd
13443	4879	195903131979121005	APENDI
13444	4880	195903141981091001	SUKARI, S.Pd
13445	4881	195903141984121002	BADRI, S.Pd.I
13446	4882	195903161982041002	SUTARYANA, S.Pd
13447	4883	195903171979121004	DEDE MUMAN
13448	4884	195903171988031002	DEDEN SUPENDI
13449	4885	195903191982061001	MASAHUD
13450	4886	195903241984101002	RUBAI, A.Ma.Pd
13451	4887	195903271978032006	KASIYEM, S.Pd.SD
13452	4888	195903291982042003	HERTINA TAMBUNAN
13453	4889	195904021981122003	Hj. SUIRAT, S.Pd.I
13454	4890	195904031979122006	IIS ROSITA
13455	4891	195904031980031012	Drs. SUYONO
13456	5430	196107101985031005	Drs. MAMAN SUARMAN, M.Pd
13457	15517	197301122025211045	MANSYUR
13458	4892	195904041978032009	EMA MUTHIA KAMALYA, S.Pd
13459	4893	195904041982062004	N. ROSYIDAH, S.Pd
13460	4894	195904051982061004	SUHAENUDDIN, S.Pd
13461	4895	195904101984121002	ACENG DEDI
13462	4896	195904111982041003	MARGIYO, S.Pd
13463	4897	195904111984121002	TURLIHAT, S.Pd
13464	4898	195904121979121010	ENGKUS KUSMANA
13465	4899	195904131980111002	UDIN SYAMSUDIN, S.Pd.I
13466	4900	195904141981091003	DIDI RACHMADI
13467	4901	195904141982061002	Drs. SYAMSUDIN
13468	4902	195904141984121001	JARMAN
13469	4903	195904151979121004	TOTO ISMAIL, A.Ma.Pd
13470	4904	195904151983051001	ROHIPUDIN, A.Ma.Pd
13471	4905	195904181978031001	H. JAJA SUHARJA, S.Pd.
13472	4906	195904211979122008	HAMIDAH
13473	4907	195904211981031013	ENDING SURJADI, S.Pd
13474	5431	196107121983052004	NURSARI
13475	5432	196107121991031004	MUCHTAR
13476	5433	196107141984101003	SUDOMO
13477	5434	196107151982042012	NURSINTA
13478	5435	196107161983051005	RASAD
13479	5436	196107171982042016	LASMI MAEMUNAH
13480	4908	195904231982031009	SUGITO, S.Pd
13481	4909	195905011986101001	MUHTAD, A.Ma
13482	4910	195905021978032004	IMIK MIKARYATI
13483	4911	195905021981091005	APIPUDIN
13484	4912	195905041981031018	SOEHARSONO, S.Pd
13485	4913	195905071981091006	MAMAN
13486	4914	195905111979122006	HINDASAH, S.Pd
13487	4915	195905111986022001	RACHMANI SUSIATY, S.Pd
13488	4916	195905121983081003	MASDUKI
13489	4917	195905131983081003	SULHAIMI
13490	4918	195905151979122005	SUKESIH, S.Pd
13491	4919	195905151981091004	MA`MUN
13492	4920	195905151981091005	NASRUDIN
13493	4921	195905151984121004	ENJAY JAYA DISASTRA
13494	4922	195905161984032002	ERMINA MEILAWATY SUHANDA PUTRI, S.Pd
13495	4923	195905171979121006	MASKUR
13496	4924	195905181985012001	HALIMAH, S.Pd
13497	4925	195905251978031003	H. SAPRUDIN, S.Pd
13498	4926	195905251982041004	ENANG SETIAWAN
13499	4927	195905271978032002	SUMARMI, S.Pd
13500	4928	195905281979122004	AMALIA BUDININGSIH
13501	4929	195906021979122009	Hj. ETIH RUHYATI, S.Pd
13502	15518	198001122025211060	A.ROHMAT B. RANIM
13503	4937	195906121979121005	SUHERMAN, M.Pd
13504	4938	195906131982041001	SUKMA LESMANA
13505	4939	195906161982042001	SRI EKO ASTUTI
13506	4940	195906201982041003	A RAPIUDIN
13508	4942	195907011982031012	SUPIAN, S.Pd
13509	4943	195907021981031013	TATANG SUTRISNA, M.MPd
13510	4944	195907031978032005	Hj. BARIROH, S.Pd.SD
13511	4945	195907031983082002	ST NAJWAH
13512	4946	195907041979121005	NANDANG
13513	4947	195907041983081003	HASBULLAH, S.Pd.I
13514	4948	195907051979052001	SRI WAHYUNI
13515	4949	195907061981121005	KOMARUDIN, S.Pd.SD
13516	4950	195907071984121005	SURYADI
13517	4951	195907081981091002	JUDANI, S.Pd
13518	4952	195907081982041003	KAMIJA, S.Pd.SD
13519	4953	195907081982041004	UDIN RASUDIN
13520	4954	195907081984101002	RUSMANA, S.Pd
13521	4955	195907091979122006	CUCU SUKAESIH, S.Pd
13522	4956	195907091979122007	KIKI, S.Pd
13523	4957	195907111981092001	WATI
13524	4958	195907121979122012	TOWILAH
13525	15519	197607082025212031	HEMI YULIANTI
13526	4981	195908241982061001	H. RAHMATULLAH, S.Pd.I
13527	4982	195909061984101003	WIYATA
13528	4983	195909071981092006	PUJILESTARI
13529	4984	195909081981121001	SUMARLAN, S.Pd
13530	4985	195909081981121002	BUDI SANTOSO
13531	4986	195909091982042004	VIN SUTARNI
13532	4987	195909101982041003	ADID, S.Pd
13533	4988	195909121979121003	ACHMAD SETIAWAN, S.Pd
13534	4989	195909141979121003	DADANG SUTISNA, S.Pd., M.M
13535	4990	195909161982011003	MARJANI
13536	4991	195909221994032001	Dra. SRI DJUWARNI
13537	4992	195909271982012005	RABIATUL ADAWIAH
13538	4993	195909291981091002	GUNTUR GUNAWAN
13539	4994	195909291982042003	LINCE GULTOM
13540	4995	195909301979122007	MENUK PARYANTI
13541	4996	195910051981011004	SUPARNO, S.Pd.
13542	4997	195910071984101001	AYI SURYANA
13543	4998	195910081979122003	HERMAWATI, A.Ma.Pd
13544	4999	195910081984121001	JAYA SUPENDI
13545	5437	196107201982041006	TATANG HERMAWAN, A.Ma.Pd
13546	15520	199405182025212155	SITI ROHILLAH
13547	5062	196002121979121004	DADANG HARIP PAMUDA, S.Pd
13548	5063	196002151981112001	ZULHAYATI, S.Pd
13549	5064	196002161983051002	ASIM
13550	5065	196002171982041002	ABDUL SOMAD
13551	5066	196002181979121001	PEPEN SUMPENA
13552	5067	196002181982042002	YATI HASYATI
13553	5068	196002201983052002	ECIN KURAESIN, S.Pd
13554	5069	196002221982041004	SUHERMAN, S.Pd
13555	5070	196002231982042004	YEYET
13556	5071	196002271979121002	AWAN JUANDA, M.Pd
13557	5072	196002281982021003	ABD KABIR
13558	5073	196003011984121003	A NASRULI
13559	5074	196003021983051007	HOEDIH ROHAEDI
13560	5075	196003041982041009	DARSU HERLIANTO
13561	5076	196003041982042006	N ARPIAH
13562	5077	196003041982061005	AMAN BIN ALI
13563	5078	196003041983052002	ROHAYATI
13564	5079	196003041986031018	MAD HOLID
13565	5080	196003051982041011	SUPRIATNA
13566	5081	196003061981092002	MURTINI
13567	5082	196003061982061001	DADANG UBAIDILLAH, S.Pd.I
13568	15521	198105252025211074	JEJEN JAENUDIN
13569	5083	196003081983051008	ASMA WINATA, S.Pd
13570	5084	196003091979122006	TINTIN KARTINI, S.Pd
13571	5085	196003091981091003	SUKARMA
13572	5086	196003101982121003	UCIN
13573	5087	196003111983081001	NARHAWI
13574	5088	196003121981092005	Hj. SAYUTI, S.Pd.SD.
13575	5089	196003121982041006	RIDWAN
13576	5090	196003121983052003	JUNAH, S.Pd
13577	5091	196003121984121005	SUDARMA S
13578	5092	196003122006042007	FAZRIAH, S.Pd SD
13579	5093	196003151982041011	SIDIK SAMSUL HIDAYAT, S.Pd
13580	5094	196003151985031014	MAHMUDI, S.Pd
13581	5095	196003161981092002	MIHAROH, S.Pd.SD
13582	5096	196003181979032001	RATNA SUMINAR
13583	5097	196003191983051003	NADIH
13584	5098	196003201983081002	A. GUSLANI, A.Ma.PD
13585	5099	196003241982041003	SONI IRAWAN
13586	5100	196003271981092003	YANTI GANDARESMI
13587	5101	196003301986032003	RATNA RUMIYATI
13588	5102	196004021982042004	TITI SUPRIYATI, S.Pd
13589	5103	196004021983051004	AKHMAD BADRI, S.Pd
13590	5104	196004031982041009	Drs. TAHYA
13591	5105	196004041982041008	BUSRA, S.Pd
13592	5106	196004041983081004	DULSAMAN
13593	5107	196004061982041006	SUTARYONO
13594	5108	196004071981121002	SUYATA
13595	5109	196004071986101005	NURIL ANWAR
13596	5110	196004081983051004	ARMADI, S.Pd
13597	5111	196004091982061002	MOH HARIRI
13598	5112	196004091983051007	SAKIM
13599	5113	196004091984101001	MADARIP, S.Pd
13600	5114	196004101984121001	SAHYAR
13601	5115	196004111983051005	ROMLI, A.Ma.Pd
13602	5116	196004121982041009	WAWAN RUSWANDI
13603	5117	196004121983052004	NINING YUNINGSIH, S.Pd.SD
13604	5118	196004152006041016	H. M TIRMIDI, S.Pd,MM
13605	5119	196004171982042004	NUNUNG NURJANAH, S.Pd SD
13606	5120	196004171984102002	SWAMINI
13607	5121	196004181982041003	DARTA MUHIDDIN
13608	5122	196004191983051001	NURJEN
13609	5123	196004191984101002	ADE SUHENDA, S.PD.
13610	5124	196004201982061001	MOH NUR
13611	5125	196004201983052001	ATIKAH
13612	5126	196004211981032008	SRI KARTINI PURWATI, S.Pd
13613	5127	196004211981091002	PARIJO
13614	5128	196004211984031009	KOSWARA
13615	5129	196004231979122008	AI HERYATI, S.Pd.SD
13616	5130	196004251984101005	SUHERDI, S.Pd
13617	5131	196004291984101001	SUHERMAN
13618	5132	196005011982042004	TATI SURYATI
13619	5138	196005071982021002	MOH APIPI, S.Pd
13620	5139	196005111984122002	ROGAYAH
13621	5140	196005121982041007	MUHAMAD
13622	5141	196005121982041008	Drs. HERI SUSANTO
13623	5142	196005151983051002	MOHAMAD RAFEI
13624	5143	196005151984032008	R SRI YULIATI
13625	5144	196005151984101005	DANUSAIPI
13626	5145	196005171981092003	SITI ANDRIATI, S.Pd
13627	5146	196005171982041005	A SUHARYA
13628	5147	196005181981121001	MARWOTO, S.Pd
13629	5148	196005181998031002	Drs. YANSEN
13630	5149	196005191982011004	SUPRIYADI
13631	5150	196005201982041010	SUMINTA, S.Pd.,M.M
13632	5151	196005211983051001	DAHLAN
13633	5152	196005271983051005	SUWARDI
13634	5153	196005271983081001	AMING, S.Pd
13635	5154	196006011984121002	MADSATA S, S.Pd.I
13636	5155	196006031982032008	SUHAPSIAH, A.Ma.Pd
13637	5156	196006031983052002	SITI KOMARIAH, S.Pd.
13638	5157	196006061984121001	MARSADI, S.Pd
13639	5158	196006071982042010	MUTH MAINNAH, S.Pd.SD
13640	5159	196006071983032005	SUZANAH, S.Pd.
13641	5438	196107211982012007	OON SAPRONAH
13642	5439	196107211983032015	DWI  MARYATI RETNANINGSIH, S.Pd
13643	5440	196107251986032005	SYAFRIDA HARAHAP, S.Pd
13644	5441	196107261988101001	FIRMANSYAH
13645	5442	196107271983051007	EDI JUNAEDI
13646	15522	198001282025211033	HARMOKO MADYOREDJO
13647	5160	196006081982041008	SAIL SAHWAN, M.M
13648	5161	196006081982041010	SUPARMAN
13649	5162	196006081984122004	ROSANI
13650	5163	196006121982021006	ISHAK
13651	5164	196006121983081008	A DJUNAEDI, A.Ma.Pd
13652	5165	196006151979121007	Drs. YUYUN SUBEKTI
13653	5166	196006151982042004	EULIS RUSMIATI
13654	5167	196006151983052003	JUJU JUBAEDAH, S.Pd
13655	5168	196006151984122001	MAEMANAH, S.Pd.I
13656	5169	196006191984121002	AMIR HAMZAH
13657	5170	196006241982042006	JUWARNI
13658	5171	196006301981091001	NURSAMSU
13659	5172	196006301982042002	SRI MULYATI
13660	5173	196007011981092004	MURTIYEM, A.Ma.Pd
13661	5174	196007011985031010	FADLUDIN, S.Pd
13662	5175	196007031979122003	TARWILAH
13663	5176	196007031982041007	MOMON SUHERMAN
13664	5177	196007041982041009	WAWAN RUSWANDI
13665	5178	196007061982041014	Drs. AHMAD SUDRAJAT
13666	5179	196007061983051005	NAHRAWI, S.Pd
13667	5180	196007071983081004	KAMAT
13668	5181	196007071984121003	ABDULLAH
13669	5182	196007081982041007	SUNARYO
13670	5263	196011131984101001	Drs. H. YUS RUSDI
13671	5264	196011181981092004	MUSYAWAROH, S. Pd
13672	5265	196011211982041004	SUNARYA
13673	5266	196011261981031007	WAWAN HERMAWAN, S.PD
13674	5267	196011271982042002	SRI LOEDY INDRAWATI
13675	5268	196012031982042003	ACIH KURNIASIH
13676	5269	196012031986102002	TITIN SULASTRI
13677	5270	196012061983051002	INSAN KAMILUDIN
13678	5271	196012092006042002	ADE JULAEHA, S.Pd
13679	5272	196012111982042005	DEDE SURYATI
13680	5273	196012111984101002	IDI MASYIDI, S.Pd
13681	5274	196012121982042011	ROSMINI, S.Pd.SD
13682	5275	196012121982042012	KARNINGSIH
13683	5276	196012141981122006	MUFLIKHATUL MASRUROH
13684	5277	196012151982042005	EMPON RUSDINAH
13685	5278	196012191999032001	Dra. NURSITI, MA, MM, PHD
13686	5279	196012201983051004	UJANG SUPRIATNA
13687	5280	196012241981092001	MURTAPIAH
13688	5281	196012241981122004	LILIS NURAENI, S.Pd
13689	5282	196012241982041006	ASEP SUHENDAR
13690	5283	196012271982042003	NINING HERSIH
13691	5284	196012291986101001	SUKANDI, S.Pd
13692	5443	196107271986102001	YOHANAH
13693	5444	196108011982042007	DEDEH SUKERSIH
13694	5445	196108011982042008	ENTIN SUMARTINI
13695	5446	196108011984101005	AGUS MUHARI, S. Pd.
13696	5447	196108021982042010	NENI ROHAETI
13697	5285	196012301980111004	SUPARDI
13698	5286	196012312006042097	PUDJI LESTARI, S.Pd I
13699	5287	196101011982042012	ATMANAH, S.Pd.SD.
13700	5288	196101011983051017	MOHAMAD YAHYA
13701	5289	196101021983042002	SUWARSIH
13702	5290	196101051983081003	JAYAMIN
13703	5291	196101071982042008	SUARNIH
13704	5292	196101091981092001	YAYAH FATHIYAH
13705	5293	196101111983081003	AHMAD
13706	5294	196101121982042007	UCU SRIWATIERIE, S.Pd
13707	5295	196101121982042008	IIM MALAEHA, S.Pd.SD
13708	5296	196101141982022002	RASNAWATI, S.Pd.
13709	5297	196101151979122002	MAMAH YENDRIATI S, S.Pd
13710	5298	196101161984101001	NGADIRAN, S.Pd
13711	5299	196101211983031016	AT AT AHDIAT
13712	5300	196101231983051002	JENDA
13713	5301	196101231990031001	YAMIN
13714	5302	196101271983052002	JAMILAH
13715	5303	196102011982022005	AIBA
13716	5304	196102021983051003	SUPANDI, S.Pd
13717	5305	196102031983051006	MADSUHI
13718	5306	196102041982041011	SURYADI, S.Pd, MM
13719	5307	196102041984032003	SYAHADAH, S.Pd.I
13720	5308	196102051981091001	Drs. HUSEN
13721	5309	196102051982041004	ARMIN
13722	5448	196108021982042011	IKOH, S.Pd.SD
13723	5449	196108021984101002	SAMSUDIN, S.Pd., MM
13724	15523	198712112025211092	DIDI SUPRIYADI
13725	5313	196102081981091003	ASMARAN, SPd
13726	5314	196102101982011002	SUPENDI ALFIEN
13727	5315	196102101983022002	ENDANG MULYATI, S.Pd
13729	5317	196102101986031014	SIDIK, S.Pd.I
13730	5318	196102141983081001	KAELUBIH, S.Pd
13731	5319	196102151982041003	RUKMANA, S.Pd
13732	5320	196102161982061001	SYAMSUDIN, S.Pd
13733	5321	196102181982041002	SUMARNA, S.Pd.M.M
13734	5322	196102211985091001	MAHPUL INDRA, S.Pd
13735	5323	196103011986031016	M USUP, S.Pd
13736	5324	196103021982042013	TEHA JULAEHA
13737	5325	196103021984101005	BUKHARI
13738	5326	196103031984102005	RESKANAH, S.PD.SD
13739	5327	196103041983052003	SAMIATUN
13740	5328	196103051981091002	M MAMAN A
13741	5329	196103051983051006	ABDULAH, A.Ma.Pd
13742	5330	196103062007012004	MUKTASARAH, S.Pd.SD
13743	5331	196103081984101006	HERI ATMAJA
13744	5332	196103101982041010	SAMANAN
13745	5333	196103101984031004	HARNGUJI
13746	5335	196103121983051008	TATANG SUPRIATNA, S.Pd.MM
13747	5336	196103131982041007	DAYAT HERMANA, S.Pd.SD
13748	5337	196103141982041004	SAEPUDIN
13749	5338	196103141989021003	SANUDIN
13750	5339	196103151982041008	AHMAD KHOERUDIN, S.Pd
13751	5340	196103171983082002	Hj. SULHA, S.Ag
13752	5341	196103201982042007	UUM SUMIATI
13753	5342	196103211981091001	NAWAWI, S.Pd
13754	5343	196103231982062001	SITI AMINAH
13755	5344	196103261983052002	ROHMAH, S.PD.SD
13756	5345	196103261983052003	SITI ANIS
13757	5346	196103291983051003	MARSUDIN
13758	5347	196103311981122004	NANI MARYANI
13759	5348	196104011984121004	RAFIUDIN
13760	5349	196104021983051005	MAULANA, S.Pd, SD
13761	5350	196104031984121003	SALDI
13762	5351	196104031986122001	WIYATI, S.Pd.
13763	5352	196104041982041009	ILYAS, S.Pd
13764	5353	196104061983051005	H. SUPRIATNA, S.Pd.SD
13765	5354	196104061983052005	NIARTI
13766	5355	196104081983081003	MAD IDIL
13767	5356	196104101983081003	ASMAIL
13768	5357	196104101989021002	KARNAEDI, S.Pd
13769	5361	196104171982041008	DULMUTI
13770	5362	196104171988031003	Drs. EDIARNO SETIAWAN
13771	5363	196104201986102001	SUBARYATI
13772	5364	196104201993081001	H.M. NAPSIN, S.Pd
13773	5365	196104231982041002	AHMARUDIN
13774	5366	196104241983051004	URI JUMHARI
13775	5367	196104261982041004	PIAN SOPIAN
13776	5368	196104271982041004	NANA MULYANA, S.Pd
13777	5369	196104271982042003	NANI WIDAYATNI
13778	5370	196104281983052003	SRI MIMI MULYANI
13779	5371	196104301983052002	IDA LESTARI
13780	5372	196105011982042010	MAYA WARTINI
13781	5373	196105011983051005	YUSUP
13782	5374	196105021982042011	WAWANG, S.Pd
13783	5375	196105031982041012	HASDI
13784	5376	196105041982011003	UDIN ARSUDIN
13785	5377	196105041983051007	ABAS, S.Pd.SD
13786	5378	196105041983052006	MARWALELA
13787	5379	196105051982041009	YAYAT SURYATNA
13788	5380	196105051984041003	HERI SUPRIADI
13789	5381	196105061982042014	SUNINGSIH
13790	5382	196105061984101003	SAIFULLAH
13791	5392	196105151986031018	Drs. EDDY RUSTAN EFFENDI WIJAYA, MPD
13792	5393	196105161984031007	OO, S.Pd
13793	5394	196105201982011008	RUSWA, S.Pd.SD
13794	5395	196105201983052005	ELIH TUMARNI
13795	5396	196105201984122002	SITI ROHMAH
13796	5397	196105211988031006	SUPRIYONO, S.Pd
13797	5398	196105241992032002	WASTIKAH
13798	5399	196105261981092003	ITAR SUTARSIH
13799	5400	196105272007011001	ABDUL MUBAROK, SE
13800	5401	196106031981092002	NENENG ATIKAH
13801	5402	196106031982041008	SUTARBIN
13802	5403	196106041984122005	SYARIFAH
13803	5404	196106051983052005	MAEMUNAH
13804	5405	196106061981121002	TABRANI
13805	5406	196106071984101002	ABDUL MUKTI, S.Pd
13806	5407	196106101984121002	MAHMUDIN, S.Pd.I
13807	5408	196106111984031005	Drs. MAD SOLEH
13808	5409	196106131982122001	ROHANI
13809	5410	196106161983052002	EMI SUHAEMI, S.Pd.SD
13810	5411	196106161984031006	SAEFUL MUKHLIS, S.Pd, M.Si
13811	5412	196106211981092003	CHRISTINA TRI RUMNASIH, S.Pd. SD
13812	5462	196108231982041007	GUNANDI, S.Pd
13813	5463	196108301982042005	USDIAH MANIPAH, S.PD
13814	5464	196109021984102002	YAYAH SYAMSIAH
13815	5465	196109031984102002	SUHARTI
13816	5466	196109041982042007	EUIS HENDAYANI, S.Pd
13817	5467	196109081982041009	EME DARMA TUNGGARA
13818	5468	196109081982042013	WARSIDAH, S.Pd
13819	5469	196109091983051003	ARIP RAHMAN
13820	5470	196109091984121003	SUMANTRA
13821	5471	196109111984101001	MADROSIN
13822	5472	196109111985032005	TASLIMAH, S.Pd
13823	5473	196109131982042007	JUJU ROHANAH
13824	5474	196109141981042001	MALUMRIA MUNTHE, S.Pd
13825	5475	196109141986101001	DIMYATI
13826	5476	196109151983031025	MAMAN SUDIRMAN, S.Pd
13827	5477	196109151984121001	MURSID
13828	5775	196207181983051006	SUARTA, S.Pd. MM
13829	15524	196812032025211019	GUGUP GUNARTO
13830	5478	196109181981091002	AMAN SARKADI, SPD
13831	5479	196109191981091001	PARJOKO, S.Pd.SD
13832	5480	196109191984032012	ESRAWATI SITORUS, S.Pd
13833	5481	196109201984101002	SANUSI HAMIDI RAIS
13834	5482	196109211984102001	RUSNANINGSIH
13835	5483	196109241982041004	KUSWARA, S.Pd
13836	5484	196109271981091001	GUNAWAN
13837	5485	196110041982041003	JAPAR SIDIK
13838	5486	196110091982042010	ROHAYATI
13839	5487	196110102006041010	AKHMAD SAFTAL HAJAR, S.Pd
13840	5488	196110111981091002	SURADI MADSURO
13841	5489	196110111982042010	PIPIN HALIMAH, S.Pd.SD
13842	5490	196110121981092003	MUJIANTI
13843	5491	196110121983052006	ROHMULYATI, S.Pd
13844	5600	196202281983051006	SAIJAN, S.Pd
13845	5601	196202281984121003	MOHAMAD RUDIANTO, S.Pd
13846	5602	196203011984101004	NURHAEDI, A.Ma.PD
13847	5603	196203021984101010	MADSUPI
13848	5604	196203031983021002	TOMORI MARADI
13849	5605	196203031983052009	KURNIATY, S.Pd
13850	5606	196203031983052010	MULYATI
13851	5607	196203031983052011	UCU SUTARSIH, S PD
13852	5608	196203041984101009	JASINAN
13853	5609	196203042006042001	NURHAYATI, S.Pd
13854	5610	196203051986021005	HAERUDIN
13855	5611	196203061989021004	M. SHOFA, S.Pd
13856	5612	196203071983051010	SAYUTI, S.PD
13857	5613	196203081982042007	NINGSIH CAHYAWATI, S.Pd
13858	5614	196203101983052009	SUHARTINI
13859	5615	196203121983051014	SAYUTI, S.Pd
13860	5616	196203121989021001	AHMAD SUPIANI, S.Pd
13861	5617	196203121992032003	Dra. DENNI PANE
13862	5618	196203131982042005	UEN SUHARTINI
13863	5619	196203141982041003	RUHIMAT
13864	5620	196203151984101007	SUPARMAN BADRI, S.Pd
13865	5621	196203191984101004	FUADI, A.Ma.Pd
13866	5622	196203201984101005	MOHAMAD ISHAK
13867	5623	196203241983051002	MAMAN PENDIE HERMANSYAH, S.Pd.SD
13868	5624	196203242007012002	KENENG NANA HUNAENAH
13869	5625	196203251982041005	USUP SUPRIYADI, S..Pd. SD
13870	5626	196203261985032004	ARMI SUDESI
13871	5627	196203291982042004	DEWI FATIMAH
13872	5655	196204121982121001	H. MIWARJA, S.Pd
13873	5656	196204121983051015	FIRDIK
13874	5657	196204121983052021	TOTOY MASITOH, S.Pd
13875	5658	196204121983052022	KRISNAYATI, S.Pd
13876	5659	196204121990031007	ANTASA
13877	5660	196204131984032006	YANI PATIMAH
13878	5661	196204141982042010	RATNA DININGSIH ZAINAL, S.Pd
13879	5662	196204141982042011	NANI SUMARYANI
13880	5663	196204151982041005	ADANG  SUTAWIJAYA
13881	5664	196204151984101010	ASMIN
13882	5665	196204152014062002	SUHEMI
13883	5666	196204161998031003	Drs. ENCEP SYAFRUDIN, M.Si
13884	5667	196204171982042011	IMIH NANIH, S.Pd.SD
13885	5668	196204181984101003	SUYONO, S.Pd
13886	5669	196204181986031011	ABDUL JABAR, S.Pd
13887	5670	196204201983052002	DIAN NURWATY
13888	5671	196204211982041004	ENDANG SUPRIATNA
13889	5672	196204211984101007	MEMI SUHAEMI, S.Pd.MM
13890	5673	196204211986032006	NURBAETI
13891	5674	196204231983051002	MUSTAJIB
13892	5675	196204241982042006	NANI HERAWATI ROSIDAH, S.Pd.SD.
13893	5676	196204241984101007	MUHAMAD NUR
13894	5677	196204251983052006	KOMARIAH
13895	5678	196204271984102007	ARWACI, S.Pd
13896	5679	196204281983051005	ENDRA SUHENDRA, S.Pd
13897	5680	196204301982041004	EDI SETIADI
13898	5681	196204301983051003	DADI SOBARI
13899	15525	198503282025212045	FITRIA  ANIS SOLEHA
13900	5687	196205051982041005	MUHTARUDIN, SPD
13901	5688	196205061983051012	SUMITRA
13902	5689	196205061983052011	ACUM SURYANINGSIH
13903	5690	196205071984102010	ROHDIANAH, S.Pd.I
13904	5691	196205081982041005	APAD SUPADMA, S.Pd
13905	5692	196205081986031018	SOLEMAN, A.Ma.Pd
13906	5693	196205101983052014	CICIH KURNIASIH, S.Pd SD
13907	5694	196205101985022002	NURSUMIATY, S.Pd, MM
13908	5695	196205121982061001	JAMSUR
13909	5696	196205121983052011	NURMAYA SIHOMBING, S.Pd.SD
13910	5697	196205121986102004	IKA SETIA KURNIAWATI
13911	5698	196205131984122004	SITI KHODIJAH, S.Pd
13912	5699	196205141982041004	SURAJA, S.Pd
13913	5700	196205141982041005	ISNARDIYANTO
13914	5701	196205141989032006	SRI NURYANI
13915	5702	196205151983081003	BURHANUDIN
13916	5703	196205151983081004	LAMPUNG
13917	5704	196205161982041006	YAYAT, A.Ma.Pd
13918	5705	196205161984101003	MUSTAR HIDAYAT
13919	5706	196205161986101002	SUHARNO
13920	5707	196205171983052008	SRI HARYATI, S.Pd
13921	5708	196205181986101003	SAMLAWI
13922	5734	196206101982041006	IRIM, S.Pd
13923	5735	196206111983051007	SOLEH
13924	5736	196206111984101009	SUPENDI, S.Pd
13925	5737	196206131984101003	WARIS, S.Pd
13926	5738	196206141982042007	N. TINTIN, s. pD
13927	5739	196206141984101002	Drs. LILI GOZALI
13928	5740	196206151982061001	SAINDA
13929	5741	196206151983052017	SRI NURYATI
13930	5742	196206151984121008	ISKAKUNG YUNIADI
13931	5743	196206161985112001	TATI HERAWATI
13932	5744	196206171986011001	PARJANI
13933	5745	196206211983052007	N SUPRIATIN, S.Pd
13934	5746	196206231982042003	YUTI HERTATI THOLIB, S.Pd.SD
13935	5747	196206231983051007	MOHAMAD NURAENI
13936	5748	196206251982042006	HETY SUHAETI, S.Pd.SD
13937	5749	196206261982041001	SETIYANA
13938	5750	196206261983022005	NINA YUNI FONA, S.Pd., M.M.
13939	5751	196206271984031003	PUSAKA, S.Pd
13940	5752	196206291984101002	CECEP HAERUDIN
13941	5776	196207191982061002	SARNATA, S.E
13942	5777	196207202006041005	EDI APANDI
13943	5778	196207221983052009	NUNUNG NURBAETI
13944	15526	198407152025212063	NURMALA
13945	5753	196206301983012003	ROSNAILI, S.Pd.AUD
13946	5754	196207011984101004	HALIMI, S.Pd.SD
13947	5755	196207021982041003	SUNARTA, A.Ma.Pd
13948	5756	196207031983051016	ACIM, S.Pd
13949	5757	196207031984101006	SARIPUDIN
13950	5758	196207041982042010	NONENG ROKAMAH, S.Pd.
13951	5759	196207051983051008	MUHAMAD SUHALINUHRO
13952	5760	196207051983052012	ENENG SOLEHA, S.Pd.SD
13953	5761	196207051984031011	HIPNI, S PD
13954	5762	196207061983081008	Drs. SUPARDI, MM
13955	5763	196207061984101010	SAMLAWI
13956	5764	196207081982042011	WIWI, S.Pd.SD.
13957	5765	196207081983051010	ABDUL GANI, SPD
13958	5766	196207091984041002	MADSAI
13959	5767	196207101982042010	PARYATI
13960	5768	196207101984101012	ROUP
13961	5769	196207101986021004	MULYADI, A.Ma.Pd
13962	5770	196207101986031014	ADANG, S.Pd
13963	5771	196207121982042011	Hj. IIS YULIASIH, S.Pd
13964	5772	196207141983052017	TITIN KARTINAH
13965	5773	196207141984122003	APIPAH JUMAILIYAH, S.Pd.I
13966	5782	196207251982041001	Drs. HEPPY PRAMUJIONO
13967	5783	196207271983031015	H. MOH IBRAHIM LAKONI, S.Pd
13968	5784	196207271983052011	NANI WARYUNAH
13969	5785	196207271985031015	SUPARWOKO, S.Pd
13970	5786	196207311987032006	ZUHAELA ROMZI, S.Pd
13971	5787	196208011983082003	DJAHROTUNNUFUS
13972	5788	196208031982042003	EUTIK ATIKAH, S.Pd.SD
13973	5789	196208041983051012	MOHAMMAD YUSUP
13974	5790	196208041983051013	MUSTARI
13975	5791	196208041984121003	ENCEP SUHERMAN
13976	5792	196208051982041003	SUMANANG HARYANA
13977	5793	196208051982042006	Dra. YENI IRYANI
13978	5794	196208051983051009	TATA WASTAMA
13979	5795	196208051983052015	SUPINAH, S.Pd.
13980	5796	196208051984101003	JUHAERUDIN
13981	5797	196208061985021002	IWAN HERYAWAN
13982	5798	196208071981091002	KASIDIN
13983	5799	196208071982041004	WAHYU RUKMANUDIN, AM.Pd
3806	8651	197008201997031008	ZAENAL ARIFIN, S.Pd.sd
13984	8652	197008202007012012	BAHYATUL AENAH, S.Pd
3836	8653	197008211991032003	YENI KUSMIATI, S.Pd
13985	5800	196208071984031011	ACENG SAKUR, S.Pd,MM
13986	5801	196208071984101008	MULYANTO, S.Pd
13987	5802	196208071984102004	SUMARNI
13988	5803	196208091982042011	DEDEH KURNIASIH
13989	5804	196208111984101004	SURYADI
13990	5805	196208121982042011	DEDAH HIDAYAH, S.Pd.SD
13991	5806	196208121983052013	SOLHAH
13992	5807	196208121984122007	ASBAH, S.Pd
13993	5808	196208141983051006	AGUS RIYADI, S.Pd
13994	5809	196208141984102005	ROHIMAH, S.Pd
13995	5810	196208151983052010	HUZAIMAH, S.Pd.SD
13996	5811	196208171982042017	NUNUNG DEWI IRYANI SUSANA, S.Pd.SD
13997	5812	196208191982041002	MUMUH MUHYIDIN, S.Pd
13998	5813	196208241982042006	DETI SURTINI, S.Pd.SD
13999	5814	196208292007012002	SRI SUGIARTI, S.Pd.SD
14000	5815	196208301983052009	KOYAH RIAH, S.PD
14001	5816	196208311984032006	SULAENI
14002	5817	196209011983052014	HAYATI
14003	5818	196209011983081006	SACADIBRATA
14004	5819	196209021983051009	MAD ALWI
14005	5820	196209021990092001	SRIYATUN
14006	5821	196209031983051005	SOLIHIN, S. Pd
14007	5822	196209041982042005	RUPI`AH
14008	5823	196209041982042006	AI SURYATI, S.Pd
14009	5824	196209051989041001	RAPIUDIN, S.Pd
14010	5825	196209051990031004	JUHENDI
14011	15527	200202062025211019	AHMAD KURNIAWAN
14012	5843	196209271986031005	HIDAYAT, S.Pd.
14013	5844	196209291984101003	SUNARYA, S.Pd.
14014	5845	196209301983081002	DAKOSIM
14015	5846	196210021982041003	YAYAT HIDAYAT
14016	5847	196210022007012002	SIMIR MIRAWATI, S.Pd
14017	5848	196210031983051006	ADANG GANDA SAPUTRA
14018	5849	196210051982042007	DEWI SUKRIAWATI
14019	5850	196210051984032026	IRIYANAH
14020	5851	196210061982042009	ISNAENI, A.Ma.Pd
14021	5852	196210061984101001	AHYAR KOMARA
14022	5853	196210081983042006	SUTINAH, S.Pd.SD
14023	5854	196210091983032003	SURATMI, S.Pd
14024	5855	196210101982042018	PURWATI
14025	5856	196210121984101003	MUNARDI, SPD
14026	5857	196210151990032006	HALIMATUSADIAH, S.Pd
14027	5858	196210171982041003	TATANG HIDAYAT, S.Pd
14028	5859	196210181991031004	SALURI
14029	5860	196210191983052006	DADAH YUDANINGSIH
14030	5861	196210251982042006	RATU YANI RINAYANI, S.Pd
14031	5862	196210271984101002	FATRIA, S.Pd., MM
14032	5863	196210301982042003	EMPONG ENTIN HARTINI, S.Pd
14033	5864	196210311983052008	ROSNANI SALAM, S.Pd
14034	5865	196210312014071001	Drs. ASEP ZAENAL ARIFIN
14035	5866	196211021984122001	SUYATI, S.Pd.
14036	5867	196211021989041001	KUSTAM
14037	5868	196211041983052013	UDRIAH
14038	5869	196211051983081001	M RAHMAN, S.Pd
14039	15528	198303222025211048	MASRUDI
14040	5874	196211101990031015	R DONI S, S.AP
14041	5875	196211111982041004	ANA ROSADI
14042	5876	196211121988031006	AHMAD SYAHRONI, S.Pd
14043	5877	196211131983051005	LUKMANTARA
14044	5878	196211141983052003	UUN SUNIARSIH, S.Pd.SD
14045	5879	196211151984101004	MOHAMAD DIDI
14046	5880	196211161982041002	AMUN SULAEMAN
14047	5881	196211161983052009	MARSINAH
14048	5882	196211171984101009	ADING, S.Pd.SD
14049	5883	196211181983052007	MUJIANTI
14050	5884	196211191984101007	YUPRIANDI, S.Pd
14051	5885	196211192000122001	RUWIYATI, S.Pd
14052	5886	196211201982041003	ENDIN BADARUDIN, S.Pd
14053	5887	196211241982042005	WATI SUNDAYATI, S.Pd.SD
14054	5888	196211241984031005	TUBAGUS ACHMAD, S.Pd.
14055	5889	196211261982042003	ROHAYATI, A.Ma.Pd
14056	5890	196211261984122002	N SITI AISYAH
14057	5891	196211281982042004	NYI RUSMIYATI
14058	5892	196212011982042006	YATI SUHARYATI
14059	5893	196212011982042007	YAYAH KOMARIAH, S.Pd.SD.
14060	5940	196302071984101012	AKHMAD JAENUDIN, A.Ma.Pd
14061	5941	196302081984101011	SUBARI, S.Pd.SD
14062	5942	196302081984121003	MULYANI
14063	5943	196302101984102010	SULAEHA
14064	5944	196302111984102008	CHAERIAH, S.Pd
14065	5945	196302121984121003	SUPARDI, S.Pd
14066	5946	196302131983052009	RUSMAENI, S.Pd
14067	5947	196302141983052014	UMI KULSUM
14068	5948	196302141984101006	Drs. AGUS GUSTOMI
14069	5949	196302141986032006	ANIMAH
14070	5950	196302151983051005	ACENG LUKMAN NULHAKIM
14071	5951	196302161986032005	ISWATUN
14072	5952	196302181982061001	SAMAR
14073	5953	196302181983081002	KHAERUDIN
14074	5954	196302181986101004	NARYONO
14075	5955	196302181993012001	LINAH  HERLINAH, S.Pd.SD
14076	5956	196302201992122001	ZAKIYAH, S.Pd.SD
14077	5957	196302231986021004	AHMAD SANUSI, S.Pd
14078	5958	196302252014061001	MADSALIM
14079	5959	196303011986032008	ELI MULYASARI
14080	5960	196303011986042007	ERNI ASTUTIWATI
14081	5961	196303011986102005	SITI HALWAH
14082	5962	196303011989022001	SUDIASIH, S.Pd
14083	5963	196303031984121006	SAEFULLAH, S.Pd.I
14084	5964	196303061986032007	BARDIYATI
14085	5965	196303071982042001	HENI JUHAENI
14086	5966	196303071983052009	PATMAH
14087	5967	196303071984121010	FAHRUDIN
14088	5968	196303072007012002	SUWARTINI, S.Pd.SD.
14089	5980	196303121991031010	Drs. HADISA MASYHUR, MM
14090	5981	196303131983051009	LILI HAMBALI
14091	5982	196303151988031014	KUSWARA
14092	5983	196303161983051006	ARIM BAHARUDIN LUSITA
14093	5984	196303161984102009	YENI JAENI, S.Pd.SD
14094	5985	196303171984121006	DULHAMID
14095	5986	196303181984101006	KUSEN
14096	5987	196303181985042007	CATHARINA RADEN RARASRI M, S.Pd.SD
14097	5988	196303181986031012	DIDI HARYADI
14098	5989	196303191983051003	SOBIR
14099	5990	196303201982042002	ETI NURHAYATI
14100	5991	196303201983051003	ASEP SYAMSU YASEP, S.PD
14101	5992	196303221983052006	Dra. UNI SURTIATI
14102	5993	196303231983052015	PIPIN SUWARSIH, S.Pd
14103	5994	196303231983082001	SITI SUSILAWATI
14104	5995	196303241991031005	SUGANDA, S.Pd
14105	5996	196303261988031008	SANUSI, S. Pd
14106	5997	196303302007011001	NARAN, S.Pd.I
14107	5998	196304011984032005	AYU KARTIKA, S.Pd
14108	5999	196304022007011008	Drs. AMAT SURAHMAT
14109	6000	196304031984032011	HANA KURNIATI
14110	6001	196304031984101007	ALINURDIN, AM.PD
14111	6002	196304031984121006	D WAHIDIN, S.Pd.I
14112	6003	196304031984121007	JAHAR B
14113	6004	196304041992122001	SAPARIAH, S.Pd.SD
14114	6005	196304051984102017	MARYATI, S.Pd.SD
14115	6006	196304071983051007	KHAERUDIN
14116	6025	196304231987041001	Drs. AHMAD SUKARNI
14117	6026	196304251984101005	HAMAMI, S.Pd
14118	6027	196304271992022001	HODIJAH, S.Pd.SD
14119	6028	196304281991032002	ANA IRIANINGSIH
14120	6029	196304301984101003	EDY RANCANI
14121	6030	196305021983052009	ELLY, S.Pd.SD
14122	6031	196305031982042001	TINI WIARTINI, S.Pd.SD
14123	6032	196305032007012005	SUNARTI, S.Pd.I
14124	6033	196305041984031006	BUDIYONO, S.Pd
14125	6034	196305041984101015	SUPAWIHARJA, S.Pd
14126	6035	196305041984102011	NENENG KURNIASIH, S.Pd.SD.
14127	6036	196305051983052013	PUDAELIAH
14128	6037	196305051984121007	SOGIMAN
3851	8654	197008242007012009	HIKMAWATI, S.Pd.SD
3866	8655	197008251999031005	AGUS SAERI, S.Pd
14129	15529	198409272025212067	LISTIA
14130	6038	196305061994031008	WAHYUDI BUDI SAKSONO
14131	6039	196305081994021001	ZAENAL ARIFIN, S.Pd
14132	6040	196305101986031026	MAUN, S.Pd
14133	6041	196305101986031027	SAPRUDIN, S.Pd. SD
14134	6042	196305111989022001	MURTIYAH, S.Pd
14135	6043	196305121985032007	Hj. SUTINAH, S.Pd
14136	6044	196305121988032007	ESTER LINA PANGARIBUAN
14137	6045	196305121989031008	PARDI, S.Pd
14138	6046	196305141984102011	ELY SUPENI, S.Pd.SD
14139	6047	196305152007012005	RUSMINI, S.Ag
14140	6048	196305152014072001	WANTI SUTIARTI
14141	6049	196305162008012001	YASMAELI IRIYANI
14142	6050	196305181986101004	ASMAT
14143	6051	196305181989021003	SUMANTO, S.Pd
14144	6052	196305191984101006	PARDI SUPARDI, S.Pd.
14145	6053	196305211986102004	RUGAYAH
14146	6054	196305241983052008	MEILY SEPTIANI
14147	6055	196305241983052009	SITI FARIDA, S.Pd.SD
14148	6056	196305241983052010	SITI JUMILAH, S.Pd, SD
3883	8656	197008252000031003	ASMADI, S.Pd.SD
14149	15530	197308192025212008	LESMAWATI
14150	6057	196305251983051006	TRESNA SUMANTRI, S.Pd
14151	6058	196305261982061001	HARTO
14152	6059	196305261984101003	MOH AYENG, A.Ma.Pd
14153	6060	196305261984102005	JULAEHA
14154	6061	196305261984121002	WAWAN SETIAWAN, S.Pd
14155	6062	196305281984102006	ETIN PUJIWATI
14156	6063	196305291992122001	HERAWATI, S.Pd.SD
14157	6064	196305311984032004	SUGIARTIK, S.Pd
14158	6065	196306011983051008	SUPYADI, S.Pd
14159	6066	196306011986032008	JUMAROH, S.PD
14160	6067	196306011991032007	EEN ERNAWATI, S.Pd
14161	6068	196306012007012006	SUPRAPTI WARDANI, S.Pd
14162	6069	196306021989021002	YAYAT RUHYATNA, S.Pd
14163	6070	196306041988031012	ALI HUPIN R
14164	6071	196306051985121002	Drs. PATHONI, M.Pd
14165	6072	196306051994032006	WASIH, S.Pd, MM
14166	6073	196306052014072001	ROHMAH, S.Ag
14167	6074	196306061984102013	DEDEH, S.Pd
14168	6075	196306071984101007	NANA SUJANA, S.Pd
14169	6076	196306072007012003	SUMARTI, S.Pd.SD
14170	6077	196306091983051004	HARIS MUNANDAR, S.Pd.I
14171	6078	196306111982042002	CICIH RUKMIASIH
14172	7240	196609141990031011	NENDI
14173	6079	196306121983051011	EDI ROSADI, S.Pd
14174	6080	196306121983052016	AMINAH, S.Pd
14175	6081	196306122007012004	NURAIDAH, S.Pd.SD
14176	6082	196306131981091001	USUP
14177	6083	196306151984101010	MUNIR
14178	6084	196306152008012001	A KUSNAWATI, S.Pd.I
14179	6085	196306162002122001	Dra. SUSIYANTI, -
14180	6086	196306171984101008	HAERUL UMAM
14181	6087	196306171989032003	SRI WAHYUNI
14182	6088	196306181988021003	SUKARJA
14183	6089	196306201984121002	GOPAR
14184	6090	196306211983051004	TATANG SUPRIATNA
14185	6091	196306221984101006	JAJAT SUMARTA
14186	6092	196306231986032005	TATI JUNARTI
14187	6093	196306241988031007	WAWAN YUNIAWAN
14188	6094	196306251984122007	Dra. MARSYAH
14189	6095	196306262007012003	Dra. PERSEVERANSIA ESTI PURNAMI
14190	6096	196306291983052006	ENTIN WARTINI, S.Pd
14191	6097	196307011982061001	H. SYAMSUDIN
14192	6098	196307011988112003	MAEMUNAH, S.Pd
14193	6099	196307031986031020	TRIYONO
14194	6100	196307041983051008	SULAEMAN, S.Pd
14195	6101	196307041984101010	SUKATMA
14196	6102	196307051988031011	SAWIT
14197	6103	196307061984101014	TARTIM
14198	6104	196307061984102016	ETIN SUHAETIN
14199	6105	196307062014061001	BAMBANG PURWANTONO JULIADI, S.Pd.I
14200	6106	196307081986021001	HAYATUDIN
14201	6117	196307161986121001	SIGIT SUKIMIN, S.Sos
14202	6118	196307171982042003	SITI RUMANAH
14203	6119	196307181986032010	ETI SURIANI, S.Pd
14204	6120	196307191990031008	H. SAHDAN
14205	6121	196307201982061001	HAMID
14206	6122	196307222007012002	Dra. ENDANG DWIWASTUTI, M. Pd
14207	6123	196307241983051003	SALEH, S.Pd
14208	6124	196307242007012003	TUTI YULIASTUTI, S.Pd.SD
14209	6125	196307251988031004	SUHENDI
14210	6126	196307252014071001	AGUS BREN, S.Pd
14211	6127	196307262007011003	HORAS SIAHAAN, S.Pd
14212	6128	196307301984101003	SAEFUDIN AL AZMI, S.Pd
14213	6129	196308021984101003	SUJADI, S.Pd
14214	6130	196308021984101005	JAMAN HAERUZAMAN
14215	6131	196308022007012005	E. BAHIROH, S.Pd
14216	6132	196308031984101006	MUHAMAD YUSUP
14217	6133	196308041983052008	SUMIYATI
14218	6134	196308041984101009	OCID NUROSID HENDRAWAN
14219	6135	196308041992122001	ISTIQOMAH, S.Pd. SD
14220	6136	196308051983052010	SUHAENI, S.Pd.SD
14221	6137	196308051984122003	YUSROH, A.Ma.Pd
14222	6138	196308062007012003	Dra. TUTI ANGGORO WARIH
14223	6139	196308071983051005	MUHAMAD ERNAWAN ERI
14224	6157	196308231983052011	Dra. ETI KURNIATI FARIDAH
14225	6158	196308271986032008	PUJI ASTUTI
14226	6159	196308301984031005	AGUS SULISTIO, S.Pd., MM
14227	6160	196309031986101002	AHMAD JAWADI, S.Pd
14228	6161	196309041986031010	NASUDIN
14229	6162	196309051984101002	JAPAN, S.Pd.SD
14230	6163	196309051984101003	NEDI
14231	6164	196309052007012005	Dra. YATRIWARNI
14232	6165	196309061985041002	JUANDA
14233	6166	196309061986031015	AHMAD LOMRI, AM.Pd
14234	6167	196309071983052010	SUTATI
14235	6168	196309071984101009	ABDUL ROKHMAN, S.Pd
14236	6169	196309081984101010	MUSADAD
14237	6170	196309082007012006	UNIH
1795	7241	196609141995122002	Dra. KUSTIYANINGSIH, S.Pd,.M.Pd
1810	7242	196609151992032007	ROHAYATI, S.Pd
14238	6171	196309111985082002	ENDAH SITI SALAMAH
14239	6172	196309111986032012	NURAENY, S.Pd.SD
14240	6173	196309121984031010	M ASEP SURARUMENGGA, S.Pd., M.Pd.
14241	6174	196309151983051003	LUJAENI
14242	6175	196309151984101008	JAENUDDIN, S.Pd
14243	6176	196309151986031022	HIDAYAT, S.Pd.SD
14244	6177	196309191986032011	ENI SUARNI, S.Pd
14245	6178	196309211984121004	DEDENG PURWADHANI, M.Pd
14246	6179	196309251983052008	TATIN KUSRIATIN
14247	6180	196309272007011006	Drs. H. ABDULLAH
14248	6181	196310011986101002	SAIFUL BAHRI, S.PD
14249	6182	196310021986031010	AKAT HIDAYAT
14250	6183	196310051986031016	JALALUDIN
14251	6184	196310072007012002	MUHYATI, S.Pd
14252	6185	196310082007012002	WARDIYANTI, S.Pd.SD
14253	6186	196310091984102007	UMYANAH
14254	6187	196310101986022012	NENI OKTAVIA, S.Pd
14255	6188	196310111986101003	SUKARYA
14256	6189	196310131984102006	MISYANI
14257	6190	196310151986032005	MUNAYAH, S.Pd
14258	6191	196310152007011003	ASEP HIDAYAT, S.PdI
14259	6202	196311071985111001	SAJIMAN, S.Pd.MM
14260	6203	196311071994032003	N. ANAH ROHANAH, S.Pd
14261	6204	196311101983052011	MIMI JAMIATI
14262	6205	196311101985082004	NINA NURLINAWATI
14263	6206	196311111983052010	ANISAH
14264	6207	196311111984121004	YAYAT RUCHIYAT
14265	6208	196311121984122003	CUCU SRI RAHAYU
14266	6209	196311121994051002	EMUD SARMUDI
14267	6210	196311141984121002	ADE SAEFUROHMAN, S.Pd
14268	6211	196311141986031016	RUDI KOMARUDIN, S.Pd
14269	6212	196311141990031004	THAUFIK
14270	6213	196311151984122003	YAYAT UMYATI
14271	6214	196311151988031004	ASID, S.Pd.SD
14272	6215	196311161984102011	CARWITI, S.Pd.SD.
14273	6216	196311181984101003	JUNED, S.Pd.SD
14274	6217	196311221984122002	SOLIHAH, S. Pd
14275	6218	196311221988032008	SITI FAUZIAH
14276	6219	196311241983052005	TATI SUKARELAWATI, S.Pd.SD
14277	6220	196311241991032006	SITI SOLIHAH AS, A.Ma.Pd
14278	6221	196311251984102010	HAULAH, S.PdSD
14279	6222	196311262014061001	YUDI YUDIANTO, S.Pd
14280	6223	196311281984102004	KULSUM
14281	6224	196312011984121004	JANA SUJANA
1913	6225	196312031984101004	RAMLI, S.Pd
14282	6226	196312051984101007	HENDRO
14283	6227	196312072007011005	KUJAENI, S.Pd
14284	6228	196312091982042001	ATMAWIATY
14285	15531	199508182025211070	MARDIKA AL HAFIDZ
14286	6229	196312091983032006	SUPRAPTI
1990	6230	196312091984102003	Hj. ADE SINTAWATI, S.Pd
14287	6231	196312101984102006	ASIYAH
14288	6232	196312121986021007	SUPENDI
14289	6233	196312121986031022	SLAMET RIADI, S.Pd
2050	6234	196312121986102007	NAFIAH, S. Pd. SD
14290	6235	196312121990102001	Dra. ENDAH NURANI, M.Pd
14291	6236	196312121992021003	AOS SUNARYA, S.Pd
14292	6237	196312131986101001	MOH YUNUS, S.Pd.I
14293	6238	196312231983082001	SUBIAH
2124	6239	196312231987032006	JUMSI, S.Pd
14294	6240	196312241986032010	NENENG IDA SUNDARI
14295	6241	196312251986031012	DIDIN SAHRUDIN
2170	6242	196312261983052002	SUATMAH, S.Pd.SD.
14296	6243	196312271984102006	SITI NURUL CHOMSYAH
14297	6244	196312271991031007	JAHARI
14298	6245	196312301984122006	TITI SRIYATI, S.Pd.
14299	6246	196312302007011002	MANARINSAN TOGATOROP, SE
14300	6247	196401011984101010	SUKMA
14301	6248	196401011988031037	IMAM BUDIARTO, S.Pd
14302	6249	196401011988032015	RD WIWI ERNAWATI
14303	6250	196401021986031017	DIDI KURYADI, S.Pd.
14304	6251	196401021986032017	OON ONIAWATI
14305	6252	196401021992021001	SUDANA
1838	7244	196609191988032008	ENGKAR SUKARNI, S.PD
1854	7245	196609201993121001	ADE JUHENDI, S.Pd
14306	15532	197102252025211022	SAMSUDIN
14307	6253	196401041983052004	LILIS NURAENI
14308	6254	196401041984101003	AHMAD JUWAENI
14309	6255	196401051986031015	WANDA JUANDA
14310	6256	196401081984122003	HENNY NUR`AINI, S.Pd
14311	6257	196401082008011002	MURMIN, S.Pd.I
14312	6258	196401101983051001	BAHLANI
14313	6259	196401101983052003	ACIH YULYANAH
2455	6260	196401101988031014	ZAENI, S.Pd
14314	6261	196401102014062001	ANIS FARIKHAH, S.Pd.
14315	6262	196401121984102008	SUBRIAH
14316	6263	196401121986031017	HAERUSABAN
14317	6264	196401121992032005	SUKMAWATI, S.Pd.SD
14318	6265	196401151984101002	EMBAD BADRUDIN, S.Pd
14319	6266	196401151989032003	SUYANTI, M.Pd.
14320	6267	196401171998022001	Dra. NUR FAUZIAH
14321	6268	196401181983081001	SAEPUDIN, S.Pd
14322	6269	196401181988031002	ADE NURSAMSU
14323	6270	196401181998022001	Dra. YURNELI
14324	6271	196401191984102003	ETI SUMARTI
14325	6272	196401261992021001	HASANUDIN
14326	6313	196403051991032007	Dra. MIMIN ROSMIATI
14327	6314	196403091986031015	MARDA
14328	6315	196403111984102008	LILIS LAELAWATI
14329	6316	196403111986101006	ARNAN
14330	6317	196403112003121001	Drs. TARMEDI, M.Si
14331	6318	196403112012122001	ETI SUHARYATI
14332	6319	196403131986031016	SATRIA, S.Pd.SD.
14333	6320	196403131998022001	Dra. DWIYANTI WISMORINI
14334	6321	196403141982061001	SUPARDI
14335	6322	196403141986031019	ENDANG SUPRIATNA, S.Pd
14336	6323	196403141989021003	AHMAD MAHILI
14337	15533	198301012025212112	SURNAWATI
14338	6334	196403241986101003	H. RALIM, S. Pd.M.M
14339	6335	196403251986101001	SUHANDA
14340	6336	196403281986102002	NINA HARTIANTI
14341	6337	196403281992022001	SITI SAMSIAR
14342	6338	196403282007011004	Drs. SALEH
14343	6339	196404011983052002	KARNIAH
14344	6340	196404011988031013	ANANG ZAENAL ABIDIN, SH
14345	6341	196404021984101006	SAHLI
14346	6342	196404031982121001	MAD SALIM
14347	6343	196404031984101004	AKHMAD
14348	6344	196404031994022001	LESTARI, S.Pd
14349	6345	196404032010011001	IWAN
14350	6346	196404041984102008	YAYAH FAJRIAH, S. Pd. SD
14351	6347	196404041986102005	RUMSINAH, S.Pd
14352	6348	196404051984102006	MARYATI
14353	6349	196404051984121005	DAYAT
14354	6350	196404051986102009	SRI MULYANI, S.Pd.
14355	6351	196404051990031010	ABDUL MUKTI
14356	6352	196404061987032011	SARMI
14357	6353	196404061989031017	UJANG EMAN, S.Pd
14358	6354	196404061990031006	MARSIN, SH
14359	6355	196404071994052001	SUHARTINI, S.Pd.SD
14360	15534	199304232025211095	AHMAD FAUZAN RAHMANTO
14361	6356	196404081992031008	SIGIT SUJATMIKO
14362	6357	196404081994022001	MIMI SUMARNI, S.Pd.SD
14363	6358	196404101986101009	SOBRI, S.Pd
14364	6359	196404121986101011	ILYASA
14365	6360	196404122000122002	Hj. HERNAWATI, S.Pd
14366	6361	196404122007011014	TOTON ISKANDAR, S.Pd
14367	6362	196404132007011011	SUNANI, S.Pd.I
14368	6363	196404151989041002	Drs. TB ABDUS SOMAD, S.Pd,MM
14369	6364	196404161984102005	N OSIH SUKAESIH, S.Pd.I
14370	6365	196404161984102006	HOLILAH, S.Pd.SD
14371	6366	196404161988031016	SAHRONI
14372	6367	196404162007011010	EMAN SUHERMAN
14373	6368	196404171986101005	JUHARNA
14374	6369	196404171988031011	INDA, S.Pd
14375	6370	196404172014061002	BADRI, S.Pd.I
14376	6371	196404181983051002	SALIPAN, S.Pd
14377	6372	196404181983081001	TABRANI, S.Pd
14378	6373	196404191986031010	MAKSUM, M.Pd
14379	6374	196404191986101006	RUMDOLI
14380	6375	196404191989022001	ETI SUHAETI, S.Pd
14381	15535	199702042025211071	SEPTIYA NOVA
14382	6376	196404211983081001	ANWARI
14383	6377	196404251983052003	KOSASIH, S.Pd
14384	6378	196404251991092001	MAEMUNAH
14385	6379	196404251994032005	ROSMI, S.Pd
14386	6380	196404291982061001	SUHAER
14387	6381	196404302000032002	DEDEH HERMILA, S.Pd
14388	6382	196405011986031014	EDI SUHAEDI, S.Pd
14389	6383	196405022006041019	MULYADI, SE
14390	6384	196405031983081004	USMAN
14391	6385	196405041984101007	HATOMI
14392	6386	196405041986031023	NURDIN, SPd
14393	6387	196405041986032014	YATI NURHAYATI
14394	6388	196405051986101005	SAEPULLAH, S.Pd.
14395	6389	196405052007012009	SITI AISAH
14396	6390	196405061986031022	UYAT RUCHYAT
14397	6391	196405071984101005	SUHARJA, S.Pd
14398	6392	196405071984102002	ERSIH
14399	6393	196405071992122001	N ELIS YUNENGSIH, S.Pd
14400	6394	196405072000122001	TRI RAHAYU, S.Pd
14401	6395	196405081991032003	MUTIAROH, S.Pd.SD
14402	6396	196405081994022003	JURIAH, S.Pd.I
14403	6397	196405082000122002	Dra. SUNARTI
14404	6398	196405091986101002	UJANG SUKRI, S.Pd
14405	6399	196405091991031012	Drs. MUHAMAD ENUR
14406	6400	196405101992122001	SURHANI, S.Pd.SD
14407	6401	196405111986102007	N OJAH
14408	6402	196405121986102002	SUNARIAH, S.Pd
14409	6403	196405122007011006	SUHANDA, S.Pd.I
14410	6404	196405122014061001	RAPIUDIN, S.Pd. I
14411	6405	196405141992121001	DULHADI, A.Ma.Pd
14412	6406	196405151984102010	RODIAH, S. Pd
14413	6407	196405151987032013	ONAS MEILANI
14414	6408	196405151988031025	APENDI, M.Pd
14415	6409	196405181986031010	SUBHI
14416	6410	196405191994032005	RUMDAYAH, SP.d.SD
14417	6411	196405201994032004	ROHNI SURTIAH, S.Pd.SD
14418	6412	196405212007012004	NURAYU, S.Pd.SD
14419	6430	196406071984101007	Drs. NURDI
14420	6431	196406071988031011	SUHADI
14421	6432	196406081986022007	TETI TURYATI, S.Pd
14422	6433	196406081988102001	ATIKAH
14423	6434	196406101994031009	YAYA SUNARYA, S.Pd
14424	6435	196406102007012006	SITI DJUNIARSIH, S.Pd.SD
14425	6436	196406111986031009	HALIMI
14426	6437	196406121988031015	AKHMAD HAERUDIN
14427	6438	196406122007012010	SISWANTI, S.Pd.SD
14428	6439	196406131986101004	Drs. NAHAMAN, M.M.Pd
14429	6440	196406131986101005	AMAN, S.Pd
14430	6441	196406131993021002	NANA SUMARNA, S.Pd
14431	6442	196406132008012003	JUNI, S.Pd.SD
14432	6443	196406141989031007	WAWAN ALWANI, S.Pd,M.M
14433	6444	196406142007011004	SAMAR
14434	6445	196406151986101007	H. KULYOBI, S.Pd
14435	6446	196406151986102014	UNAH
14436	15536	198901162025212057	DEVI NURMALA
14437	6467	196407071984122005	Hj. AFIDAH, S.Ag
14438	6468	196407071986032015	Hj. ENI SAHENI, M.Pd
14439	6469	196407081988031013	SUAMAD
14440	6470	196407081991032006	ENI SUTARSIH
14441	6471	196407091984101004	Drs. MAMAN MADHYA PERMANA
14442	6472	196407111986031015	NEMAJAYA, S.Pd
14443	6473	196407111994031003	MAHMUDI, S.Pd.SD
14444	6474	196407121984102012	TATI HERAWATI
14445	6475	196407121986031027	SUHARTONO, S.Pd, MM
14446	6476	196407121988031017	AMSUDIN
14447	6477	196407131991121001	ADE MISWAR, S.Pd.I
14448	6478	196407141986032011	SUMINAH
14449	6479	196407141987032012	SRI SUGIYARNI
14450	6480	196407141992022001	ICIH SARNICIH, S.Pd
14451	6481	196407151986032022	NANI SUNANIAH
14452	6482	196407201986032011	N NURHAYATI, S.Pd
14453	6483	196407221989032006	TETI NURKOMALA HERDIATI, S.Pd
14454	6484	196407232002122001	DAROJAH, S.Pd
14455	6485	196407241988032006	TUSILAH, S.Pd
1991	6486	196407241991081001	MISRO, A.Ma
14456	6487	196407261992032004	SUKMIYATI, S.Pd.SD
14457	6488	196407291986122001	TITING KURNIATI, S.Pd
14458	6523	196409031984101005	ABDUL MUTI, S.Pd
14459	6524	196409031986102007	ROMBIYAH
14460	6525	196409031992022001	ROHAEDAH, S.Pd.SD
14461	6526	196409052008011003	MADSUKI
14462	6527	196409081986101010	SAMSUDIN
14463	6528	196409082000121002	Drs. TAUFIK HIDAYAT, M.Pd
14464	6529	196409092007011009	EMOD MULYANA, A.Ma.Pd
14465	6530	196409101984102004	LILIS NASRIAH, S.Pd
14466	6531	196409102014081001	AKHMAD SUBKI, SE
14467	6532	196409111984102004	SITI MARIYAH
14468	6533	196409121986021005	MUNAWAR
14469	6534	196409121986032023	SITI SUMARTINI, S.Pd
14470	6535	196409121986102006	MUNI, S,Pd.SD
14471	6536	196409141998022001	Dra. MARGARETHA RIWI RUS ERNITAWATI
14472	6537	196409151984101004	TATANG ABDULLAH, S.Pd
14473	6538	196409161986031007	R CECEP TAUHID H
14474	6539	196409171987011001	MAYUDIN
14475	6540	196409191986101004	JAMAKSARI, S.Pd
14476	6541	196409191989042002	FATIMAH
14477	6542	196409201988031004	JUNAEDI
14478	6543	196409221986022003	Hj. BAHRIAH
14479	6583	196411301987022002	RATIH HANDAYANI
14480	6584	196412011988032010	HARTUTI
14481	6585	196412021984122002	JAHROH, S.Pd.I
14482	6586	196412022007012003	YURNIATI, S.Pd.SD
14483	6587	196412061984101005	MUHIDIN
14484	6588	196412061992122001	NURFATONAH, S.Pd.SD
14485	6589	196412062007012005	SULASTRI, S.Pd
14486	6590	196412071986032005	IDA FARIDA, S.Pd
14487	6591	196412092008012002	Hj. NURLELA, S.Pd
14488	6592	196412111986032017	SITI MASITOH, SE
14489	6593	196412111986102002	WIWIN SUTIYAH
14490	6594	196412121985112001	EMPIN, S.Pd.SD
14491	6595	196412121994032005	ETI ROHAETI, S.Pd.SD
14492	6596	196412152005011002	Drs. JAMALUS, MM
14493	6597	196412181994032005	UYOH, S.Pd.SD
14494	6598	196412191986032009	ADE TETI SUHARTINI
14495	6599	196412201989031007	UDI SUPRIYADI, S.Pd
14496	6600	196412212007011005	Drs. II RIFAI
14497	6601	196412311986021047	MOHAMAD NA`ANG A
14498	6602	196501011986031029	ENGKOS, S.Pd.SD
14499	6603	196501011986031030	DANA
14500	6604	196501011992021003	AHMAD JAMALUDIN
14501	6605	196501012007012025	YUNI ASTUTI, S.Pd.SD
14502	6606	196501012009011004	IDIS
14503	6607	196501031988031017	M HUSNI
14504	6608	196501042014061001	SUJIYANTO, S.Pd
14505	6609	196501051994022003	NUNUNG ATIKAH, S.Pd.SD
14506	15537	199502262025212070	SHAFA DINA MUSLIMAH
14507	6630	196502061989031007	MOHAMAD SYAEFUDIN BASYAR, S.Pd
14508	6631	196502071991031016	NEMAN
14509	6632	196502082005012003	FATMAWATI, S.Pd.SD
14510	6633	196502091991031005	SUKI, S.Pd.SD
14511	6634	196502091994022001	YANI SURYANI
14512	6635	196502111989041001	MULYADI, S.Pd.SD
14513	6636	196502111992022002	TATI SUJI HARTATI, S.Pd.SD
14514	6637	196502121986102009	TUTI ERNAWATI
14515	6638	196502121988031015	M YAMAN
14516	6639	196502122005012003	RUSISTI DARWATI, S.Pd
14517	6640	196502122007012013	JUJU JUHARIYAH, S.Pd.I
14518	6641	196502141993011002	SADAM, S.Pd.SD
14519	6642	196502142007012004	AISAH, S.Pd
14520	6643	196502151986032012	TATI HAERIYATI, S.Pd
14521	6644	196502151986102008	MUNIROH, S.Pd.I
14522	6645	196502151989012002	DYAH HERLINA
14523	6646	196502151998021002	Drs. MUHAMMAD SA`ID, S.Pd
14524	6647	196502181984121002	JUBAEDI, S.Ag
14525	6648	196502181984122002	MACHFUDOH
14526	6649	196502181987091001	ASNAWI
14527	6650	196502191986102005	YOYOH ROKAYAH, S.PD.SD
14528	6651	196502191990032002	MUNASAROH
2283	7273	196611052008011004	SUHERMAN, S.Ag
2299	7274	196611061994031003	A JUM, S.Pd
2315	7275	196611071989031009	SUDERAJAT, S.Pd
2347	7277	196611102007012021	NURHASANAH, S.Pd.
14529	6652	196502201986031011	Drs. WASIS ADI PURWANTO
14530	6653	196502201992121002	CHOLILLUDIN, S.Pd.SD
14531	6654	196502202005011003	BASRI
14532	6655	196502212007012003	TUTI ARIYANTI, S.Pd
14533	6656	196502212014061002	ABDUL KUDUS, S.Ag
14534	6657	196502221986101005	JAJAN SUKARJAN, S.Pd
14535	6658	196502221992122001	KUSMIATI, S. Pd
14536	6659	196502222007012016	SRI WIJAYANTI, S.Pd.SD
14537	6660	196502232007012002	DWI KORAWATI, S.Pd.SD
14538	6661	196502241988032005	EUIS TRUSTIATI, S.Pd
14539	6662	196502251990031008	MAT TOBRI, S. Pd
14540	6663	196502271986032012	SUKAROMHATI, S.Pd.AUD
14541	6664	196502281986102006	SITI HASANAH
14542	6665	196503011988121002	SURADI, S.Pd
14543	6666	196503022003121002	AMSORI, S. PD. SD
14544	6667	196503022005012005	Dra. Hj. SUHAEDAH, M.Pd
14545	6668	196503022007011020	RIYADI, S.Pd
14546	6669	196503041994022002	MAMAH UMAMAH, S.Pd
14547	6670	196503071988031017	MUHAMMAD TOHA, S.Pd
14548	6671	196503072000121002	HAERUDIN, S.Pd.I
14549	6672	196503081994032005	SURYANI, S.Pd.SD
14550	15538	199905172025211063	DINAR MAHARDIKA
14551	6689	196503181986101007	SARIM
14552	6690	196503191993011002	SUNARDI, A.Ma.Pd
14553	6691	196503231987031003	ROHYANI, S.Pd
14554	6692	196503242000032002	YUYUN YUNIAR
14555	6693	196503271992022002	HASI ASTUTI, S.Pd.SD
14556	6694	196503301986102004	TITIN RUSTIATI, S.Pd.SD
14557	6695	196503311990032003	TUTI ERNAWATI
14558	6696	196504011989022001	RUSNI HASIBUAN, S.Pd, M.Pd
14559	6697	196504011993011001	H. PUDHOLI, S.Pd.I
14560	6698	196504012005012004	SULYANAH, S.Pd
14561	6699	196504021988031014	JUANDA
14562	6700	196504021988032011	SULASTRI
14563	6701	196504021990031006	SUKANDI HB
14564	6702	196504021991032009	SITI NINGRUM, A.Ma.Pd
14565	6703	196504021992032004	NURYANI, S.Pd
14566	6704	196504022007012013	MURNAWATI, S.Pd
14567	6705	196504041992021006	MOHAMAD ABDUH ROSYID, A.Ma.Pd
14568	6706	196504042007012013	VINCENTIA ISIDORA
14569	6707	196504051988031012	MUHADI
14570	6708	196504051993021002	HUDAYA SUDRAJAT, S.Pd.
14571	6709	196504052014061002	Drs. KUSNATA
14572	15539	198302042025211073	SULAEMAN
14573	6724	196504161983081001	CECEP SAEPUDIN
14574	6725	196504161986101003	ASNALI
14575	6726	196504162008012003	LOMRAH, S.Pd
14576	6727	196504202014062001	ROMDONAH, S.Pd.I
14577	6728	196504211986032013	Dra. AMSAH
14578	6729	196504221986102003	N. JAMILAH, S.Pd.SD
14579	6730	196504232007011005	YADI RUSYADI, S.Pd
14580	6731	196504241988031008	RASIM
14581	6732	196504241991031011	MARGONO, S.Pd
14582	6733	196504241997022002	Dra. SUNARTI
14583	6734	196504252002122001	NENENG MULYANI, S.Pd
14584	6735	196504261985032006	RENA ANGGRAENI
14585	6736	196504282000031002	AKHMAD PADILAH, S.Pd
14586	6737	196504292008012002	LISWATI, S.Pd.AUD
14587	6738	196505011993032005	ETIN MAETIN, SE
2363	7278	196611111987032007	MIMI GARTIMI, S.Pd.SD
14588	7279	196611111988031010	UNING
14589	7280	196611121992121003	AKIM, S.Pd
14590	15540	198002132025211034	ABDUL KIFLI
1975	6741	196505021994031010	JALILI, S.Pd
14591	6743	196505031994032008	ADE MUHAROMAH
2018	6744	196505032008012004	MULYATI, S.Pd.SD
2051	6746	196505051988031025	USMAN, S.Pd
14592	6747	196505051988031026	DUDUNG RISNANDAR
2079	6748	196505062007011013	FAERUS ALI, S.Ag
2096	6749	196505062007011034	MAHMUDIN, A.Ma
14593	6750	196505062007012008	TITIN MARLENA, S.Pd.
14594	6751	196505071990031012	KAMSUDIN
2298	6762	196505131986032011	WAWAH RAHMAWATI, S.Pd
2329	6764	196505142007011010	SAJI, S.PD.SD
2345	6765	196505152007011023	SUGIANTO, S.Pd
2378	6767	196505161999031002	ADITIAWARMAN, S.Pd
2394	6768	196505171986032019	MARWATI, S.Pd.M.M
2410	6769	196505172007012010	SITI ROMLAH, S.Pd.I
2424	6770	196505181992022002	YUSMIASIH, S.Pd.SD
2456	6772	196505232007012006	YUYU ROHYUYATI, S.Pd.SD
2472	6773	196505241992082003	NURYATI, S.Pd.SD
2488	6774	196505251988032018	MARHUMAH, S.Pd
2503	6775	196505271989042002	ZAKIYAH, S.Pd
14595	6776	196505301988031004	JUNAEDI
14596	6777	196505301989041001	KAPI
2566	6779	196506011994032007	Dra. ENDANG SUSILAWATI, M.M
14597	6780	196506022014062001	SITI ROPIAH
2593	6781	196506041986102005	ROKIMAH, S.Pd.I
14598	6795	196506101992121001	JUHRI
2819	6796	196506102007012011	DWI WARNA KUSNAWATI, S.Pd.
2833	6797	196506121986102005	JAMIYAH, S.Ag.
2850	6798	196506121992022003	MULYATI, S.Pd. SD
2866	6799	196506122007012010	SUKARSIH, S.Pd
2899	6801	196506131993012002	DEDEH KUSNIATI, S.Pd.SD
2916	6802	196506141984102002	AMINAH, S.Pd
2945	6804	196506141994022001	MAEMUNAH, S.Pd
2960	6805	196506142014062001	DEWISRI NURSURYA PURNAMA, S.Pd
2976	6806	196506152007012006	MUNIROH, S.Pd.SD
3006	6808	196506192007011005	MADRONI, S.Pd.I
3034	6810	196506211988031008	KUSNADI, S.Pd
3050	6811	196506221992081001	MOH NURDIN, S.Pd
3067	6812	196507011998022001	SRI SULASTRI, S.Pd
3080	6813	196507031992121001	SUMINTA, S.Pd
3264	6825	196507141985121002	WILDAN CHANDRA, S.Pd
3281	6826	196507141988031014	AHMAD SUHANDI, S.PD
3296	6827	196507151988032014	USRI NURLIANI, S.Pd
3312	6828	196507171984122001	LIZANA, S.Pd
3327	6829	196507171989032015	NURMINI, S.Pd
3358	6831	196507192014061002	ABDUL TAZILI, S.Pd.SD
3372	6832	196507192014061003	EDI CASMUDI, S.Pd
3419	6835	196507201992082001	ELIS NURYANI, S.Pd.SD
3452	6837	196507242007012006	ELMI ROSILAWATI, S.Pd
3467	6838	196507271994051001	PARTA, S.Pd.SD
3657	6850	196508081993011001	SUPIYAN, S.Pd
14599	6839	196507281986031008	DARYONO, S.PD
3561	6844	196508041986031016	RAMDANI MUHTIAR, S. Pd
14600	6845	196508051985032004	MARYATI, S.Pd
3610	6847	196508071988031012	SAMSUDIN, S.Pd.I
3624	6848	196508071994032004	SUBIYATI, S.Pd
3641	6849	196508081986102006	KOMARIAH, A.Ma
14601	6851	196508091991032004	SUKARMINI, S.Pd
3704	6853	196508101989012003	RATINEM, S.Pd
14602	6862	196508182007012012	TUTI GUSTINI, S.Pd
3876	6864	196508221992032003	NINGRAT, S.Pd.SD
14603	6865	196508292003122001	SITI KOMALA INDRA
3908	6866	196508302008012003	SUMIARSIH, S.Pd
3924	6867	196509012002122002	MASPIAH, S.Pd
14604	6868	196509022007012006	ROSMIDAH, S.Pd
14605	6869	196509031986102006	Hj. AFIYAH, S.Pd.
3971	6870	196509031988032010	TIN SURTINI, S.Pd
14606	6871	196509061988032014	SRI WAHYU, SE
14607	6873	196509072007011010	Drs. ENOH SUNARYA
4033	6874	196509081986032015	ANI KUSNIAWATI, S.Pd,MM
14608	6875	196509081991032005	NINING, S.PD.SD
4061	6876	196509082007012009	SRI SUNENGSIH, S.Pd
4120	6880	196509121994052001	YATI NURHAYATI, S.Pd
14609	6883	196509131989042001	SURYATI
4228	6887	196509161986102004	MULYATI, S. Pd
14610	15541	199308012025211074	IRWAN SAUDI
14611	6889	196509221988031005	EDIH, S.Pd
4303	6892	196509262007011005	TUSI, S.Pd.I
4350	6895	196509301991032008	ALEX SUPRIHATIN, S. Pd
4365	6896	196509302007011015	SUBARIANTO, SE
4379	6897	196509302014062001	SULLIYA, SE
14612	6899	196510052000122001	Dra. ATIKOH ZUKHRI
4424	6900	196510052007012014	NINGSIH, S.Pd.SD
4441	6901	196510071992021002	BAHARI, S.PdI
14613	6902	196510072007011011	DAMING, A.Ma
4471	6903	196510081986032002	ELLI HENRAWATI, S.Pd
4502	6905	196510111994032003	AGUSNIDA, S.Pd
4518	6906	196510112014071002	MUKLAS, S.Pd
14614	6907	196510121986101007	WITA, S.Pd
4548	6908	196510121993012001	Hj. TETI MASWATI, S.Pd
14615	6909	196510171986022004	LILIS MARDIANA, S.Pd
2442	7283	196611151989021001	MUHAMMAD HAMIDI, S.Pd
14616	15542	198510092025211061	MUHAMAD RUS
4580	6910	196510171986031011	SUTARYA, S.Pd
4595	6911	196510171986102005	NINA LUSIANA, S.Pd.SD.
708	6912	196510172007012006	WIWIK PURWATI, S.Pd.SD
725	6913	196510181991032004	Hj. SUHARTINI, S.Pd. MM
741	6914	196510201988031011	SUPRIATNA, A.Ma.Pd
755	6915	196510201991031009	MAMAN NURJAMAN, A.Ma.Pd
771	6916	196510202003122001	SUHERNI LUBIS, S.Pd
787	6917	196510211992022001	NYI HALIMAH, A.Ma.Pd
820	6919	196510251994032002	YENI AHYANI, S.Pd.SD
836	6920	196510281993102002	SRI REDJEKI, A.Ma.Pd
851	6921	196510302007012007	SUYATINAH, S.Pd.SD
867	6922	196511011991031006	SUHERMAN, A.Ma.Pd
880	6923	196511022000121002	SUPIRJO, S.Pd
896	6924	196511022005012003	JUMANAH, S.Pd.SD
910	6925	196511032007011010	ABAN NAKSABANDI, S.Pd
14617	6926	196511051989021001	ABDUL QODIR, ST, M.Si
966	6929	196511072005011005	MADROHIM, S.Pd.SD
981	6930	196511072007012006	SRIYATUN, S.Pd. Ind
1095	6938	196511171986032017	SITI DWI DIANAWATI, S.Pd
1111	6939	196511201993011001	ASMAD, S.Pd.SD
14618	6940	196511221988032010	N IYAM WARTIYAM
1169	6943	196511291992022001	ANI MARDIANI, S.Pd
1198	6945	196512011986101006	ALWANI, S. Pd.I
14619	6946	196512011987031011	AMALUDIN, S.Pd
1243	6948	196512031986101003	ARMIN, S.Pd
1274	6950	196512051988031006	LUKMAN JUBAEDI, S.Pd
1288	6951	196512081990031010	ENA ALIANA, S.Pd
14620	6952	196512092007011008	SUHIN
1329	6954	196512111986031006	DAENURI, S.Pd
1359	6956	196512122007012015	IIS YUDA ATMAJA, S.Pd, M.Pd
1405	6959	196512261986102003	N NURJANAH, SPd.SD.
14621	6987	196602112000121002	RAFEI, S.Pd.SD
1837	6988	196602122007012015	SURYANAH, S.Pd
14622	6990	196602131988031014	SUHANDI
1898	6992	196602132007011010	RUDI, S.Pd
1914	6993	196602141991031010	KARSU, S.Pd
1929	6994	196602141992022002	NURHAENIH, S.Pd.SD
14623	6995	196602151994051002	MUHTADI, S.Pd.SD
1962	6996	196602152007012010	SUTARMI, S.Pd.SD
14624	6998	196602272007011004	ADI DULHADI, S.Pd
2005	6999	196603012007012014	SITI MARYATUN KIPTIYAH, S.Pd.I
2035	7001	196603041988032009	SITI HOTIMAH, S.Pd.I
2052	7002	196603041991031010	AHMAD ASTAPURA, S.Pd. MM
2066	7003	196603042005011006	RIPNO ABDULHAJI, S.Pd.SD
2080	7004	196603051986031012	MEDI SOPIAN, S.Pd
2458	7284	196611151995121001	Drs. SUGIYANTA, MM
2474	7285	196611161994021001	APENDI, S.Pd
2110	7006	196603051989021003	AKHMAD SUPANDI, S.Pd,M.Pd
2125	7007	196603052014061002	MOHAMMAD JAENUDIN, S.Pd.I
2141	7008	196603062007012008	TITIN SUPRIATIN, S.Pd.SD
2172	7010	196603082005011005	SUMARDI, S.Pd
2205	7012	196603101994052002	IYUS RUSTINI, S.Pd.SD
2236	7014	196603102002121002	SUHANDI, A.Ma
2252	7015	196603102010011002	AYUB, S.Pd
2267	7016	196603112008012002	TETI NURHAYATI, S.Pd
2282	7017	196603121989032014	TURMANINGSIH, S.Pd.SD
14625	7018	196603131990031007	SARMITA
2314	7019	196603132000122001	NURHAYATI, S.Pd
2346	7021	196603161988012001	HETI IRAWATI, S.Pd
2362	7022	196603161992121001	TARMIDI, S.Pd
2379	7023	196603161994031005	MAHRUDIN, S.Pd
2395	7024	196603162007012006	BUNAYAH, S.PD.I
2411	7025	196603191990032003	ROYATI, S.Pd
2425	7026	196603202007011011	SLAMET, S.Pd
2473	7029	196603211992122002	SUMARNI, S.Pd.SD
2489	7030	196603221988032003	TUTI SUGIARTI, S.Pd
2504	7031	196603222007012007	SITI MUAWANAH, S.Pd.I
2519	7032	196603222014071001	SUHADA RAHMAT, S.Pd.
2535	7033	196603232000121003	UMDANA, S. Pd. SD
14626	15543	199403182025211062	DONI SANJAYA
14627	7064	196604132007011012	Drs. RODIN
3020	7065	196604132007012015	NAJAT SUMIATI, S.PD.SD
3035	7066	196604142007012007	MARKIZATUNNUR LUBIS, S.Pd.PAUD
3051	7067	196604151992022002	BADRIYAH, S.Pd
3068	7068	196604151992031012	ROJALI WAHYU SATYA, S.Pd., M.Pd
3081	7069	196604151994052003	N ETI SUMIATI, S.Pd.SD
3110	7071	196604172002122001	SRI PURWATI KRISTIANI, S.Pd.SD
3124	7072	196604181987031002	NARYONO, A.Ma.Pd
3169	7075	196604211986101002	JAJULI, S.Pd
14628	7076	196604211989041001	AHMAD
3201	7077	196604212000032001	ARI KARTINI, S.Pd
3232	7079	196604242008012003	IKA HATIKA, S.Pd
3249	7080	196604251988031011	KHAERUL AMIN, S.Pd.I
3265	7081	196604251994021002	ILHAM HUDAYA, A.Ma.Pd
3282	7082	196604262002122001	PIOH, S.Pd.SD
3313	7084	196604292007012005	AMILINA, S.Pd
3328	7085	196604301988031008	WAWAN SURYANA, S.Pd
3545	7099	196605131998021001	TRISNO SUJADI, S.Pd
3562	7100	196605141988031011	MOHAMAD IPIK, S.Pd
3594	7102	196605151992031011	AHMAD KURTUBI WINATA ATMAJA, S.Pd, M.Si
3611	7103	196605151993031011	A YANI SALEH, S.Pd
3625	7104	196605152007012016	SITI BADRIAH, S.Pd.I
3642	7105	196605152008012004	SULESTRI, S.Pd.SD
14629	7106	196605152014062001	SAPIAH
14630	7110	196605171990031007	KASIMAN, S.Pd
3737	7111	196605181992122003	N. NA`AH, S.Pd.SD
3754	7112	196605231990032005	JULAEHA, S.Pd
14631	7287	196611172007011004	MOHAMMAD YUNUS, S.Pd
2520	7288	196611182000122003	NURJANAH, S.Pd
2536	7289	196611191988032005	AMINAH, S.Pd.SD
14632	7290	196611202007012006	UMI HASANAH, S.Pd.SD
14633	15544	199504132025212050	LUSI LUSITA
3785	7114	196605261986032005	ETI SUPIDAH, S.Pd.SD
3816	7116	196605281994122002	YETI PATIMAH, S.Pd, SD
14634	7117	196605301988031005	ROSID
3845	7118	196605312007011006	UCI SANUSI, S.PdI, M.Pd
4722	7119	196606012014081001	A. RIDWAN, S.Pd
3877	7120	196606021988031006	BAEDI, S.Pd
3909	7122	196606032007012005	PARTILAH, S.Pd.SD
3925	7123	196606041988031024	SUHANDA, S.Pd
3940	7124	196606051991031015	SARMIN, S.Pd.SD
3956	7125	196606051998031009	MADSARI WIGUNA, A.Ma
3972	7126	196606052007012016	SOLEHATI, S.Pd
3988	7127	196606052014062001	SUMIYATI, S.Pd
14635	7128	196606061986101006	H. JASMAN, S.Pd
4034	7130	196606061994051001	SAKI, S.Pd.I
4046	7131	196606062007012023	N MUSDALILA, S.Pd
14636	7132	196606062014061001	NAHYA
4076	7133	196606081994052001	UENG SUHAENI, S.Pd.SD
4106	7135	196606101992121001	LUNTARDI, A.Ma.Pd
4121	7136	196606102000031003	DEDE JUARSA, S.Pd
4138	7137	196606102007011018	AKHMAD HOTIB, S. Pd
4152	7138	196606102007011020	SUKRI, S.Pd
4167	7139	196606102007012017	TRI HARTINI, S.Pd
14637	7145	196606151994032007	ASPIAH, S.Pd
4288	7147	196606162007011021	H. SUKARNA, S.Pd.SD
4304	7148	196606171991032010	AISAH, S.Pd
4319	7149	196606182007011008	MUSTAPA, S.Pd.SD
4336	7150	196606192007011010	Drs. SUWADI, M.Pd
4351	7151	196606192007011011	MAKSUM, S.Pd.SD
4366	7152	196606201992021001	BADRAWI, S.Pd.SD
4380	7153	196606202007012014	SULASTRI, S.Pd.I
4394	7154	196606212007012005	SUHARYATI, S.Pd.SD
4409	7155	196606222012121001	SUMARDI, S.Pd
4425	7156	196606232005012005	NENI YUNINGSIH, S.Pd
4442	7157	196606261988031014	ASDUPI, S.Pd
4455	7158	196606261988032012	WIWI MAWARNI, S.Pd.SD
4503	7161	196606282007012006	RETINAH, S.Pd.SD
4519	7162	196606302008012003	EEN NURAENI, S.Pd
4534	7163	196607031992122002	YUYUN YUNINGSIH, S.Pd.SD
4549	7164	196607031997021002	Drs. AKHMAD RUSWANDI, S Pd. MM.Pd
14638	15545	199602042025211056	MUHAMAD ROMLI
14639	7190	196607151988031013	AKHMAD SUMARDI, S.Pd
1051	7191	196607152007012017	SARHENI, S. Pd
1082	7193	196607171986102006	BADRAH, S.Pd
1112	7195	196607172007011015	AZIZ SARWONO, S.Pd
1126	7196	196607172007012010	YESI MAZIDA, S.Pd.SD
1154	7198	196607202007012013	SANIPAH, S.Pd.SD
1170	7199	196607221995032002	LILIS ROSTIKA HERLIYANI, S.Ag
14640	7200	196607231989031009	SUBANDI
1199	7201	196607241988031002	HIDAYAT, S.Pd
1213	7202	196607241991031009	HAERUDIN, A.Ma.Pd
1228	7203	196607242002121002	TUPAN, S.Pd
1244	7204	196608011986101003	SANUSI, S.Ag
1260	7205	196608022005012002	ELA NURLAELA, S.Pd.SD
1275	7206	196608041990031008	NURDIN SARNUDIN, S.Pd.I
14641	7207	196608041992021002	ARMANA, A.Ma.Pd
1301	7208	196608061997021001	AGUS SASONO EDI, M.M
1315	7209	196608071991032011	FAOZIAH, S.Pd.SD
1330	7210	196608072007012011	IAH HAYATI, S.Ag
1345	7211	196608092012121002	NAHWAN, S.Pd.I
14642	15546	197710052025211055	MUHAMAD IDRIS
14643	7227	196609022007011006	LATIPUDIN, S.Pd, MM
1600	7228	196609032007012004	JUNDIAH, S.Pd
14644	7229	196609051988031010	M IDRIS ROSANI, S.Sos
1645	7231	196609081992122003	OTING, S.Pd.SD
1676	7233	196609111991032008	TUTI INDRAWATI, S.Pd
1691	7234	196609121998021002	PONIMAN, S.Pd, M.Si
1707	7235	196609121998032003	ANISAH, S.Pd
1723	7236	196609122014071001	BUYUNG SAHRUDIN, S.Pd.SD
14645	7237	196609131990031005	AHMAD ANIM, S Pd I
1751	7238	196609131991032008	ALIYAH, S.Pd
1766	7239	196609141988032006	Hj. SUMARNI, S.PD.SD
2579	7292	196611222007012013	CEACILIA DEWI TJATUR ATMININGSIH, S.Pd SD
2595	7293	196611222014062001	FAIZAH, S.Pd
14646	7247	196609211998021002	Drs. FAHRUDIN
1899	7248	196609291999032003	EEN INAWATI, S.Pd
1915	7249	196610012008011003	MARSEN, S.Pd.SD
1930	7250	196610031991031007	SUBYANI HADI, S.Pd.SD
1946	7251	196610091991031008	M NASIR, S.PD
1977	7253	196610102002122002	MURDANAH, S.Pd
1993	7254	196610111990022002	RENI NURBETI, S.Pd
2006	7255	196610112007012014	SUKAESIH, S.Pd.SD
2020	7256	196610142007011011	ILMI SOLIHIN, S.Pd
2053	7258	196610161994122004	IDA KUSMAYANTI, S.Pd
14647	7259	196610162007011008	YAHYA, S.Pd
2081	7260	196610162007011009	RADEN CUCU CAKRA KUSUMAH, S.PD
2098	7261	196610171992121001	DULAMID, S.Pd.SD
2111	7262	196610181988032006	Hj. IKAH NURMAYATI, S.Pd
2126	7263	196610191994052001	LELI NURLAELI, S.Pd
2142	7264	196610252014061001	NURHASAN, S.Pd.I
2158	7265	196611012002122002	S MAHFUZOH, S.Pd.SD
2173	7266	196611012007012006	ELIS SULASMINI, S.Pd
2206	7268	196611022002121004	NURYADI, S.Pd
2237	7270	196611041992121001	ADAM, S.Pd.SD
2253	7271	196611041994032008	LILI UMIYATI, S.Pd
2268	7272	196611041998021002	HANDRA ROZA, SPD
2744	7303	196612061994122002	SUSILAWATI, S.Pd
2759	7304	196612092007012004	IJAH HODIJAH, S.Pd.
2774	7305	196612141990031009	SOLIHIN, S.Pd
2790	7306	196612151991031008	NGARIMAN, S.Pd
2835	7309	196612231989022002	NUNUK IDAYATI, S.Pd
14648	7310	196612251988031010	SUMARDI, S,Pd
2868	7311	196612252007012004	NURMILA ROSALINA, S.Pd.SD
17228	17155	198809102025211085	MUHLIS
2884	7312	196612262007012025	ELI ROSMILI, S.Pd. SD
2901	7313	196612292008012003	DELVI ERIKA P, S.Pd
14649	7316	196701011992022001	MARWATI, A.Ma.Pd
2962	7317	196701011999031009	ASMUN, S.Pd
2978	7318	196701012003122003	SUNARMI, S.Pd
2992	7319	196701021992032014	YAYAH SAMSIAH, S.Pd SD
3007	7320	196701021993102001	ONAH ROHANAH, S.Pd
3036	7322	196701041992022001	RASNAH, S.Pd
3052	7323	196701042002121002	BASIRAN, S.Pd.SD
3069	7324	196701042008012006	N AYANIH, S.Pd
3082	7325	196701052002122004	LILIS SURYATI, S.Pd
14650	7349	196702041990031006	SAKIM
3468	7350	196702041992022003	TANIH SUSILAWATI, S.Pd.I
3498	7352	196702051988032015	ASIH KARYASIH, S.Pd
14651	7353	196702051991031011	SULAIMAN, A.Ma Pd
3529	7354	196702051991031012	ABDUL MUKTI,  A.Ma.Pd
3546	7355	196702051998022005	YERMA YENTI, S.Pd
3579	7357	196702072007011007	ACHMAD SOFYAN, M.Pd
3612	7359	196702092007012005	RUSMIATI, S.PD SD
3626	7360	196702102008011007	MOH. EDI SUPRIADI, S.Pd
3643	7361	196702112002121001	PAYUMI, S.Pd
3672	7363	196702121998021003	SUKARJO, S.Pd., M.Pd
3899	8657	197008272008011005	IJA, S.Ag
3915	8658	197008272008012005	SUMARSIH, S.Pd
3931	8659	197008281998012003	ITA RATNA JELITA, S.Pd
3946	8660	197008292008011001	H. AGUS TRIKARNA, S.Ag
14652	16021	199012282025211073	DIMAS EKA FADILAH
3878	7376	196703021992112001	SAHANAH, S.Pd
3894	7377	196703022007011016	H.ABDUL ROSID, S.PD
3910	7378	196703031988032010	ROSWITA, S.Pd
3926	7379	196703032002122003	RATNANINGSIH, S.Pd
3941	7380	196703042002122001	LILIS AKBARIAH, S.Pd
3957	7381	196703052007012009	ROCIH, S.Pd
3973	7382	196703061993012001	YAYAT SURYATI, S.Pd
4004	7384	196703072002122002	WIYAH, S.Pd
4035	7386	196703102005011006	DADANG DAHYANI, S.Pd.SD
4047	7387	196703122007012025	IDAH NIAWATI, S.Pd
4062	7388	196703122008011006	AHMAD YUSUP, S.Pd
4077	7389	196703151992122002	SUPILAH, S.Pd.SD
4091	7390	196703152002122004	OJAH, S.Pd
4107	7391	196703152008012006	YAHRIAH, S.Pd.I
4122	7392	196703162014072001	ERNA MARTIKA, S.Pd
4139	7393	196703172003122004	NURYATI, S.Pd
4168	7395	196703201997021001	SUHARYA, S.Pd.,M.Pd
4185	7396	196703211991032007	ULPAH, A.Ma.Pd
4199	7397	196703222007012003	PUPUNG PUSPITA SARI, S.Pd.SD
4215	7398	196703231989032008	RUMIAH, S.Pd
14653	7399	196703241990091002	AKHMAD SUHERMAN, S.Pd, MM
4244	7400	196703272007011008	ALIMUDIN, S.Pd
4259	7401	196703281988032006	HUSNAWATI, S.Pd. SD
14654	16078	198004102025211074	DEDE MUHAMAD JUHRI
14655	7410	196704051993031012	Drs. CHAERIL APRILIANA
4410	7411	196704052000031008	KARSOMA, S.Pd
4426	7412	196704052007012011	Dra. SITI UMI HAMIDAH, S.Pd
4456	7414	196704062007011014	ASWADI, S.Pd.I
4535	7419	196704091991031013	BAEHAKI, SH,
4550	7420	196704092005012003	UMSIH, S.Pd.SD
4566	7421	196704112002122004	NIKMATIN KHASANAH, S.Pd.I
4581	7422	196704121988092001	INA AMINAH S, S.Pd
4596	7423	196704131988031007	NABHANI, S.PD
710	7424	196704132003122002	SITI HAMIDAH, S.Pd.SD
727	7425	196704132005011007	AMIR, S.Pd.SD
743	7426	196704142008012005	ROHILAH, M.Pd
757	7427	196704151994031013	JUNAEDI, S.PD
3962	8661	197009022014062001	WAHJOENING PRABOWO, S.Pd
3978	8662	197009062014061003	JAIMAN, S.Pd.SD
14656	16079	198111082025211053	ARIYANTO
773	7428	196704151996012001	UCU JULAEHA, M.Pd
14657	7429	196704162005011007	MAD NUR
805	7430	196704162007011015	SUBIR WIJAYA, S.Pd.I
822	7431	196704162007012014	MIMI KURNIASIH, S.Pd.SD
838	7432	196704171988032008	TITIN HARTINI, S.Pd
853	7433	196704172014071001	Drs. SEHAN LUTFI, S.Pd.I
869	7434	196704181990031013	TRIS SUMIRAT, S.Pd
882	7435	196704191992122001	BUNYANAH, S.PdI
898	7436	196704201988031010	KITIN SARWANI, M.Pd
14658	7438	196704232012122001	UMAYAH
940	7439	196704242007012011	MUDIYANI, S.Pd
954	7440	196704252014072001	HANI SURYANI, S.Pd.SD
967	7441	196704271991031009	RIDWAN MUSLIHAT, S.Pd.I
996	7443	196704302007012006	IKA MARLINA, S.Pd
1012	7444	196705012007012007	WAHYU WIDAYATI, S.Pd.SD
1036	7446	196705021991032010	KARNINGSIH, S.Pd.SD
1052	7447	196705032007011016	AJID SUPRIADI, S.Pd.SD
1067	7448	196705032007011018	MUHAMAD SUKRI, S.Pd.SD
1083	7449	196705032014072001	TATI SURYATI, S.Pd.I
1097	7450	196705042007011061	MUHAMMAD, S.Pd
3993	8663	197009072005012007	SUPIYATI, S.Pd.SD
4009	8664	197009072008012010	HAROM HURIYAH, S.Ag
4023	8665	197009072014062001	NINING SUNARTI, S.Pd.SD
14659	16080	198304042025211115	SAEPLI EPIATNA
1127	7452	196705051991032013	Dra. TRI KURNIAWATI, MM
1141	7453	196705051991032014	SUTARSIH, S.Pd.SD
4626	7456	196705072008011009	BAHRUM, S.Ag
1229	7459	196705122007012012	NURHAYATI, S.Pd.SD
1245	7460	196705151992122002	IDAH HAMIDAH, S.Pd.I
14660	7461	196705151994031009	HANASI SALIAGUNG, S.Pd
1276	7462	196705152005012008	SITI KOMARIAH, S.Pd.SD
1289	7463	196705171992121002	SAEPULLAH, S.Pd.SD
1331	7466	196705201994052001	EUIS HOLISOH, S.Pd,SD
1346	7467	196705202007012010	SAAH NURMAYANTI, S.Pd.SD
1361	7468	196705211998021001	Drs. ABDURAHIM, MA
1376	7469	196705212007012012	DWI HIDAYATI, S.Pd. SD
1391	7470	196705242007012009	EMI SUDIARTI, S.Pd.SD
1407	7471	196705251988032012	NANI SURYANI, S.Pd
1422	7472	196705252002122003	YUNI SUPRIYATI, S.Pd.SD
1468	7475	196706032005012004	SUMARYATI, S.Pd
1484	7476	196706052007012027	N MASKANAH, S.Pd
1513	7478	196706072014062001	ACIH TARSIH, S.Pd.SD
1885	7503	196706182007011007	MARYUDI, S.Pd.SD
1900	7504	196706232007012005	Dra. FORLINA DOHAR, S.Pd, MM
1916	7505	196706242007011008	JAJULI MASTUR, S.Pd.
1931	7506	196706242014062001	HAYATI, S.Pd
1947	7507	196706251989032007	EULIS AAN RODIANTINI, S.Pd.AUD
1964	7508	196706252007012011	IIM SULASTINI, S.Pd.SD
1978	7509	196706252007012012	WATINI, S.Pd.SD
1994	7510	196706302007012012	IYUS RUSMIHARTINI, S.Pd.SD
2021	7512	196707011991032010	AYANAH, S.Pd
2037	7513	196707011992021002	YUHNADI, S.Pd.SD, MM
2054	7514	196707021995122003	Dra. IIS KOMARANINGSIH, M.Pd
2067	7515	196707022007011008	TAUFIK, S.Pd
2082	7516	196707041991031009	HERYADI, S.PD
2099	7517	196707051988032010	NURLAELA, S.Pd
2112	7518	196707061988031008	SURYANI, S.Pd
2127	7519	196707061998022005	ERLINDA Y, SPd. M.Pd
2143	7520	196707062005012004	HURIYAH, S.Pd.SD
2159	7521	196707071988032013	TUNAH HERLINA, S.Pd
2174	7522	196707072008011008	ROMLI, A.Ma.Pd.SD
14661	7526	196707101995121002	BENYAMIN ILHAMSYAH
2254	7527	196707102002121006	ATA SARBANI, S.Pd.SD
2269	7528	196707112003122003	EMERI EMPERAWATI, S.Pd, S.Pd.SD
2284	7529	196707121991032012	NANI, S.Pd.SD
2300	7530	196707121993011003	SULAIMAN, S.Pd
14662	7531	196707131992032006	RADEN NUNUNG SUPRIATIN, S.Pd
2332	7532	196707131999031001	DAKIM, S.Pd
2364	7534	196707141998021002	SUGENG RAHMANTO, S.PD
2380	7535	196707152007012018	MALIHA, S.Pd.I
2396	7536	196707162007012011	SITI NURIAH, S.Pd.SD
2413	7537	196707162014062001	NURMIANTI, A.Ma.Pd.SD
2427	7538	196707202002122001	AI PATIMAH, S.Pd
14663	7540	196707232007012008	KHOMSIYAH, S.Pd.I
2475	7541	196707242003122002	WALNGAPIYAH, S.Pd
2491	7542	196707242007012008	ERMI ASTUTI, S.Pd.SD
2505	7543	196707262007012010	NURHATIKAH, S.Ag
2521	7544	196707262007012011	MARTA WAGIYAH, S.Pd.SD
2537	7545	196707272008011008	NASRULLAH, S.Pd
2552	7546	196707282007012009	SUCI DARMAYANTI, S.Pd
14664	7547	196707292007012004	NENENG TETI HURIATI, S.Pd.SD
2596	7549	196708012007012017	SUPINAH, A.Ma
2610	7550	196708022007011014	ACING ASMADI, S.Pd
3022	7577	196709122007012014	ASIAH, S.Pd.SD
3037	7578	196709141990031005	SAHRUDIN, S.Pd
3053	7579	196709181991032008	EUIS JUARIAH, S.Pd
3070	7580	196709182007012012	IPAH SARIPAH, S.Pd.SD
3083	7581	196709192007012015	TATI ROHAETI, S.PD.SD
3096	7582	196709212007012012	MURTAFIAH, S.Pd
3111	7583	196709221994052001	ROSITA, S.Pd.SD
3126	7584	196709241992021002	ASEP ADANG JAUHARI, S.Pd. M.Pd
3141	7585	196709252003122003	WARSIATUN, A.MA.PD
3156	7586	196710022007011005	H. AMIN, S.Pd.SD
3171	7587	196710041992121003	MADSANA, AM.PD
3187	7588	196710062014082001	OON ONASIH, S.Pd.SD
14665	7589	196710081988031009	RAHIDI
3217	7590	196710082007012016	NURHASANAH, S.Pd.SD
3234	7591	196710102014062002	SITI SAHROH, S.Pd
3251	7592	196710112007011020	AHMAD ROSIDIN, A.Ma.Pd.SD
3267	7593	196710122003121003	RASDIRA ATMAJA, S.Pd
3284	7594	196710122008012010	DARIANAH, S.Pd
3299	7595	196710132003122004	JUAIRIAH, S.Pd
3315	7596	196710142002122005	SRI HARTATI, S.Pd
3329	7597	196710142007012013	TUKINEM, S.Pd.
14666	7598	196710152003122002	EHA SOLEHA, S.Pd
3220	8358	196911082003121001	SUWITO, S.Pd
3389	7601	196710211993012002	RETNO PRATIWI, S.Pd
3405	7602	196710212005011003	NURHALIM, S Kom
3439	7604	196710242005012003	UUN MARIA ULFAH, S.Pd.
3454	7605	196710251988032008	NENI MULYANI, S.Pd
3469	7606	196710252007012008	TITIN SURYATIMAH, S.Pd.SD
14667	7608	196710301993011001	KUSNADI, A.Ma.Pd
3514	7609	196710302000121001	MOHAMAD ROUP, S.Pd
3530	7610	196711031994032007	ETI NURBANINGSIH, S.Pd
3547	7611	196711032008012002	ADE ROHAENI, S.Pd.SD
3596	7614	196711051994022003	APIPAH, S.PD
3613	7615	196711062005011006	MOHAMAD SUDRAJAT, S.Pd
3627	7616	196711071992121004	HAERUDIN, S.Pd.
3644	7617	196711072012121001	Drs. H. ASNADI, MA
3659	7618	196711081992122002	ANCE MATHOPANI, S.Pd.SD
14668	16081	199110302025211077	WISNU DWI PRANATA
4169	7651	196712191988032005	HETI NURAETI, S.Pd
4216	7654	196712282007012011	ETI SUTIHAT, S.Pd.SD
4245	7656	196712291994122003	IDA NURUL HIDAYAH, S.Pd
14669	7657	196801012002121006	ARDANI, A.Ma
4275	7658	196801012008012026	TITIN SUNDARI, S.Pd.
4290	7659	196801021991032013	DADAH, S.Pd
14670	7660	196801022014072001	LILIS SUBAEKAH, S.Pd.SD
4321	7661	196801031988032005	SITI JULAEHA, S.Pd
14671	7662	196801032005011007	MURSID, S.Pd
4395	7666	196801051992032010	NANI HERAWATI, S.Pd.SD
4411	7667	196801072005012005	SUHARTI, S.Pd
4427	7668	196801082007012007	MAMAH ROSYADAH, S.Pd.I.
14672	7669	196801101988032006	MUNIJAH, S.Pd.SD
4457	7670	196801102003122003	SUHAWATI, S.Pd.SD
4474	7671	196801112007012009	SALHAH, S.Pd.SD
4505	7673	196801162000031003	SUGANDA, S.Pd.SD
4536	7675	196801201994052001	SURIAH, S.Pd.SD
4551	7676	196801202008012004	EROS SUKASROTIN, S.Pd
4582	7678	196801222014062001	SUMARNI, A.Ma.Pd.
4597	7679	196801232008012014	MUNJAYANAH, S.Pd
711	7680	196801241991031002	UDIN HAERUDIN, S.Pd
728	7681	196801262012122001	MASYANI, S.Pd
744	7682	196802011992032004	LISNAENI, S.Pd.SD
758	7683	196802011992121002	RUSDI, S.Pd.SD
774	7684	196802012007011022	MAHPUD, S.Pd.SD
789	7685	196802021990091001	SUHERMANTO, S.Pd
806	7686	196802032007012018	SITI JOHARIYAH, S.Pd.SD
854	7689	196802052008011010	SANACA, S.Pd
870	7690	196802061994032003	ATI SUMIATI, S.Pd.SD
883	7691	196802072000122001	MARYANAH, S.Pd
899	7692	196802081990031008	ROSUDIN SAPUTRA, S.Pd.
4617	7693	196802111991032005	ERAWATI, SE
926	7694	196802121986102001	ROBIAH, S.Pd
941	7695	196802121992032009	ACIH SUPARSIH, S.Pd.SD
955	7696	196802122007012021	CICIH S, S.Pd.I
968	7697	196802131996031004	JENAL MUTAKIN, S.Pd.SD
14673	16082	198812202025211085	MUHAMAD LUZAENI
14674	7773	196804101989031006	SUNARTO, S.Pd, M.Pd
2113	7774	196804102007012010	MUSSARWENI, S.Pd.
2128	7775	196804121991032013	DEDAH SUHARTINI, S.Pd
2144	7776	196804131995122001	MAEMUNAH, s. pD
2160	7777	196804132002122005	NURMALINAH, S.Pd.SD
2175	7778	196804132002122006	ROHISNA MULYANA, S.Pd.SD
2208	7780	196804141991032013	WITI SUMIATI, S.Pd.SD
2224	7781	196804142008011009	SURKI, S.Pd
2238	7782	196804151991031009	SUPENDI, S.Pd.SD
14675	7783	196804151992032008	PINCE PIRDAH
14676	7784	196804151997021002	APIN, S.Pd
2285	7785	196804152007011022	ROHYANI, S.Pd.SD
2333	7788	196804212014062001	ULIS UJIANI, S.Pd
2349	7789	196804231998021002	MOHAMMAD TASLIM, S.Pd, M.Pd
2365	7790	196804241996031005	HACKAM ARIPIN, S.Pd, MM
2381	7791	196804272014062002	TEDJA NINGSIH, S.Pd.I
2397	7792	196805011993022002	MARYANIH, S.Pd
4661	7793	196805012008012011	JUHARMI, S.Pd.
2428	7794	196805031992022002	EDAH SUHAEDAH, S.Pd
2444	7795	196805032014062001	Hj. SITI NURHAELILAH, S.Pd.SD
2476	7797	196805042014062001	MARYANI HADIRIYANTO, S.Pd
2492	7798	196805052007011024	ELI WAHYUDIN, S.Pd
2506	7799	196805052007012022	AAN JUHAENI, S.Pd SD
704	7806	196805111990031004	SUPARTA, S.Pd.M.Si
2638	7808	196805122007011021	JAENUDIN, S.Pd
2701	7812	196805162005011012	AKHMAD SUKARTA, S.Pd
2715	7813	196805162008011007	AKHMAD SANUSI, S.Pd
14677	7814	196805171991031008	EDIH SUGIANA
2746	7815	196805202007012019	NOOR ROCHAYATI, S.Pd.SD
2761	7816	196805212007012008	SUNEWI, S.Pd.SD
2776	7817	196805222000122003	SUMINI, S.Pd, MM.
2792	7818	196805251992022001	ILA JUMAILA, S.Pd
2837	7821	196806022007011014	FAUZI, S.Pd
2853	7822	196806022008012010	NINA MARLINA, S.Pd
2870	7823	196806022014061001	SAYUTI, S.Pd.SD
2886	7824	196806031991031014	ROPI `I, S.Pd
2903	7825	196806031991031015	ASWAD, A.Ma.Pd
14678	7826	196806032005011008	SURYANA, S.Pd.SD
2933	7827	196806041993011001	ODIN MAHRODIN, S.Pd
2947	7828	196806042007011074	MOHAMAD JAPAR, S.PD.SD.
2964	7829	196806042008012010	JUHAERIYAH, S.Pd.SD
2980	7830	196806052007012032	ENDEN NURDIAWATI, S.PD.I
2994	7831	196806062014072001	SANG AYU KETUT SUASTINI, S.Pd
3008	7832	196806072008012015	SRI HARMINI, S.Pd
4698	7839	196806131992032006	NURSIYAH, S.Pd
3127	7840	196806142000122006	WATINEM, S.Pd.SD
3142	7841	196806142008011007	SUGIAT, S.PD
3157	7842	196806151991031010	AHMAD JAMHURI, S.Pd
3172	7843	196806172007012019	YUNI ERNAWATI, S.Pd
3188	7844	196806172008011006	Drs. KOKO ARQOM IBNU MAHAL, S.Pd
3218	7846	196806182014072001	UMROH NURLAELA, S.Pd.SD
3235	7847	196806191991032007	JUHAENAH, S.PD
3252	7848	196806192008012005	SUPRIYATI, S.Pd
3268	7849	196806201999031002	SUTANTO, S.Pd
3285	7850	196806202008012002	INDAH SETIYO RAHAYU, S.Pd
3300	7851	196806211996031003	AAN TARTIKA, S.Pd, M.Si
3316	7852	196806222007012007	TORSA SITUMORANG, S.Pd
3330	7853	196806222008012008	ERNI LINDIANI, S.Pd
3346	7854	196806262007012013	AISAH YUNIARSIH, S.Pd.SD
3361	7855	196806301993012001	ANITA PUJIANTI, S.PD
3375	7856	196807022008012010	PATMAWATI, S.Pd SD
3390	7857	196807031990092001	SUWINAH, S.Pd.SD
3406	7858	196807032007011015	MADHUMIN, A.Ma.Pd.SD
3423	7859	196807032008012013	EEM MAHBUBAH, S.AG
3484	7863	196807062007011026	TOTO KUSWANTO, S.Pd.SD
3499	7864	196807062007011027	SUJAI, S.Ag. MM
3515	7865	196807082005012006	SUWARSIH, S.Pd.SD
4037	7898	196808051991031011	SULAEMAN ROSYID, S.PD
4063	7900	196808061992121003	JUNED JUNAEDI, S.Pd
4078	7901	196808062007012026	SARIJEM, A.Ma.Pd
4093	7902	196808072008012008	MANAWIYAH, S.Pd
4109	7903	196808081993012003	LILI YANTI, S.Pd
4124	7904	196808082008012018	YAYAH SOPIAH, S.Pd.SD
4141	7905	196808092007012009	RIYATIN, S.Pd
4155	7906	196808101995031002	UNTUNG SETIAWAN, S.Pd
4170	7907	196808102007012022	TRI IRIAN NINGSIH, S.Pd.SD
4740	7908	196808102007012023	SITI KHOTIJAH, S.Pd.I
14679	7910	196808131990031010	MADIH, S.Pd.SD
4231	7911	196808141991031011	JAZIRI, S.Pd
4246	7912	196808142007012015	SITI HAERIAH, S.Pd.I
4260	7913	196808151999032004	SUHAEDAH, S.Pd.SD
4743	7914	196808152000122002	HURIAH, SE
14680	7915	196808152008012008	NUNUNG, S.Pd
4322	7917	196808172007012019	TUTI  HASTUTI, S.Pd.SD
4613	7944	196809041990031006	IDUS FIRDAUS, S.Pd
17339	17268	198802192025211055	JUHDIJANTO
855	7945	196809051992081001	UTUY MASTURO, S.Pd, MM
14681	7946	196809072005011003	SUKRA, S.Pd.I
884	7947	196809082008012009	NURLAELAH, S.Pd.I
900	7948	196809091991032005	SURYANI, S.Pd.
913	7949	196809111992121001	YAMIN, S.Pd.SD
927	7950	196809121992021001	NAPSIN, A.Ma.Pd
942	7951	196809121993012001	ULYANAH, S.Pd.SD
956	7952	196809182007011007	BASUNI, S.Pd
969	7953	196809202007012012	IPAT PATHIAH, S,Pd
983	7954	196809222002122003	BETI NURBAETI, S.Pd
1014	7956	196809272014062002	WALINAH, S.Pd.SD
14682	7957	196809281993011002	WARKUM, S.Pd
1038	7958	196810032008012008	ASNI LINDA, S.Ag
1054	7959	196810051990032005	RAHMAWATI, S.Pd.,MM
1085	7961	196810051995012002	NURHAYATI, S.Pd
1099	7962	196810052005012011	RURI WIYANTI, S.Pd
1129	7964	196810071993012002	ROSANI,  S.Pd
1142	7965	196810072007011014	AGUS WIDODO, S.Pd
1157	7966	196810072008011006	H. AWANG, S.Pd
1173	7967	196810081991031011	SAIFUL HARIS, S.Pd.. MM
1187	7968	196810112008012007	ROSANNI SINAGA, S.Pd
1216	7970	196810132014062001	MAESAROH, A.Ma
1231	7971	196810151994121002	Drs. MAMAT ROHIMAT, M.Pd.
1363	7980	196810302003122002	EEN YUNARSIH, S.Pd.SD
1378	7981	196810311992032004	JAMILAH, M.Pd
1393	7982	196811032005012009	ROSADAH, S.Pd
1409	7983	196811042007011012	JUENI, S.Pd
1440	7985	196811071994121004	ELAN SUNARDI, S.Pd
1456	7986	196811082007011012	JAELANI, S.Pd
14683	7988	196811112002122007	ROHILAH, S.Pd
1499	7989	196811112007012014	NENI JUHAENI, S.Pd
1515	7990	196811121991032007	WIWIN ROHMAYATI, S.Pd.I
1531	7991	196811122007012013	DARTI, S.Pd.SD
1559	7993	196811152008011003	BADUKI, S.Pd
1573	7994	196811182007011012	HABLULLAH, S.Pd.I
1588	7995	196811202008011008	UKAN SUKARDI, S.Pd.SD
1603	7996	196811232007012007	RIRIN MUGIYARTI, S.Pd
1617	7997	196811252002122005	SAMRIAH, S.Pd.SD
1633	7998	196811261992112001	NURBAITI, A.Md
1648	7999	196811292008012005	TRI SULANDARI, S.Pd.SD
1663	8000	196812032008012008	SOIMAH, S.Ag
1679	8001	196812072007012006	RUMYANAH, S.Pd.MM
1694	8002	196812091990032006	SITI NURSAUM, S.Pd
1726	8004	196812092002122003	SUMIYATI, S.Pd.SD
14684	16083	199307072025211118	CHUMAEDI
2398	8048	196901242002121003	MAHADI, S.PD.SD, MM
14685	8049	196901252000122003	MAIDALENA, S.Pd
14686	8051	196901272008011004	ARSIM, S.Pd
2460	8052	196901292000032004	MULYATI, S.Pd.SD
2477	8053	196901301999032002	SITI ATIKAH, S.Pd.SD
2507	8055	196902021988032003	RESTRI RARASTIWININGSIH, S.Pd.I
2539	8057	196902021994082001	SRIWARNINGSIH, S.Pd
2554	8058	196902022014061001	MUHAMMAD NUR APENDI, S.Pd.I
2569	8059	196902031991032004	ROSNAH, S.Pd.SD
2582	8060	196902042007012020	MUFRI CHAYATI, S.Pd
2598	8061	196902052007012013	LILIS SURYANI, S.Pd.SD
2611	8062	196902061998021004	MARALI, S.Ag
2626	8063	196902062002121004	TUGIYO, S.Pd, M.Pd
2639	8064	196902062007012009	ENTIN MARTINI, S.Pd.SD
2655	8065	196902062008011007	ARSA, S.Pd
2670	8066	196902072002122001	ERLIYATI, S.Pd.SD
2686	8067	196902072008012011	ISAH SITI AISAH, S.Pd
2702	8068	196902082002122002	MINA YULIANTI, S.PD.SD
2716	8069	196902082007012012	HUDLRIYAH, S.Pd.I
14687	16084	199010132025211062	SUHERDI
713	8192	196906042002122004	ROHANAH, S.Pd. SD
729	8193	196906042008012041	KASMIRAH, S.Pd
760	8195	196906052007011035	SUPRIATNA, SPd.SD,
776	8196	196906061995012001	RATNA DEWI, S.Pd, MM
791	8197	196906061999032004	ELAH RUSTILAWATI, S.Pd
808	8198	196906062002121009	SATIBI, S.Pd
824	8199	196906062007011012	RUHANTA WIRAATMAJA, M.M
839	8200	196906081991031003	SARMIN, S.Pd
856	8201	196906081999032004	ETI SUPIYATI, S.Pd.SD
871	8202	196906082008012012	EROS ROSWATI, S.Pd
885	8203	196906091998021002	KATNO, S.Pd
14688	8204	196906112007011012	SOLIHIN DARUSALAM, S.Pd.I
914	8205	196906112007012015	BAHNIAR, S.Pd.SD
928	8206	196906122007012021	NELMIDA EFIARNI, S.Pd.I
943	8207	196906122007012022	NURIYAH, S.Pd
957	8208	196906122007012023	N TUTI MULYATI, S.PD.SD
970	8209	196906122008012019	HENI SUNARIYAH, S.PD
984	8210	196906131999031008	KASTA, S Pd
999	8211	196906142000032007	SOLEKHA, S.Pd.SD
1015	8212	196906142002122003	SITI ROHIL, S.Pd
14689	8213	196906142007012009	TARIAH, S.Pd.SD
1039	8214	196906142008012009	ENIH, S.Pd
1055	8215	196906152007012021	JURIAH, S.Ag
1070	8216	196906161992031005	TABRANI, S.pd, MM
1086	8217	196906162008012012	SITI ROHAMAH, S.Pd.I
4624	8220	196906181998022001	OLGA HANDAYANI, SE
1143	8221	196906182007012007	JUMIATI, S.Pd.SD
1158	8222	196906182008012006	NINA NURESMINA, S.Pd.Mat
1174	8223	196906192007011007	ROHMAT YUNIARDI, S.PD
1188	8224	196906202007012017	ERMALA, S.Pd.SD
1203	8225	196906202007012018	IHLASIAH, S.Pd.SD
1217	8226	196906211994052001	SUKRIYAH, S.Pd.SD
1232	8227	196906212007012009	RAHMAWATI, S.Pd.SD
1248	8228	196906231991031003	ROHADI JAYA, S.Pd
1278	8230	196906232007012008	NENY RISMAWATI, S.PD.SD
1305	8232	196906261997021003	ARIS MUNANDAR, S PD
1319	8233	196906262008012018	N.SYAIDAH AHMAD, S.Pd
1349	8235	196906292000032002	ADE PERMANA SARI, S.Pd.SD
1364	8236	196906292003122004	MULYATI, S.Pd
17340	17269	199808102025211049	NUR ARIFIN
1379	8237	196907011991032008	DEDEH ERAWATI, S.Pd.SD
1410	8239	196907031994022001	EPON, A.Ma.Pd
1425	8240	196907032008011011	SARMANI, S.Pd.I
1441	8241	196907032014071001	SUKANO, S.Pd.I
1457	8242	196907041992032009	Hj. JURIAH, S.Pd.SD.MM
1471	8243	196907061990091002	UDING, S.Pd
1486	8244	196907061997021004	H. MARIMUN, S.Pd, M.Pd
1500	8245	196907062014062001	IDA KUSTIWI, S.Pd.SD
1532	8247	196907071991031010	BASUKI JAYA, S.Pd
1560	8249	196907081993031003	DEDI SUPRIADI, S.Pd
1574	8250	196907082008012012	EEN SUNARSIH, S.Pd.SD
14690	8251	196907091999032006	SUBIHAT, S.Pd
1604	8252	196907092008012012	SULASTRI, S.Pd
1618	8253	196907102007011017	HARYADI, S.Pd.SD
1634	8254	196907111998031008	ENDANG SUHERMAN, S.Pd.SD
1649	8255	196907112008011006	ADE SUPRIATNA, S.Pd
1664	8256	196907131996031005	TOSIN, S.Pd
1680	8257	196907132000122001	SUMIATI, S.Pd
1695	8258	196907141998021001	WAHYUDIN RAKHMAT, S.Pd.SD
1711	8259	196907142007011013	ARDI, S.Pd.I
1727	8260	196907142007012014	YULI INDRIASTUTI, S.Pd
1739	8261	196907182008012007	EVI SURYATINI, S.Pd
1755	8262	196907182009021001	SEJA, S.Pd.
1770	8263	196907202008011006	MULYADI, S.Pd
1784	8264	196907202008012010	ROHAETI, S.Ag
1799	8265	196907222008012009	WINDA NINGSIH, S.Pd
1814	8266	196907262002121006	WARTONDHO, S.Pd, M.Si
1826	8267	196907262008012010	LINCERIA, S.Pd
1842	8268	196907272002122007	AMSINAH, S.Pd.SD
1858	8269	196907272007011011	KUMAEDI, S.Ag
1873	8270	196907282014062001	MARYATI, S.Pd.SD
1888	8271	196907301991032008	ELY SETIAWATI, S.Pd
1903	8272	196907302008012007	TETTY ROSTIAWATI, S.Pd.SD
1919	8273	196908012000031003	HUSNI, S.Pd.SD
1934	8274	196908012008012031	UAH TASLUHAH, S.Pd.I
1950	8275	196908022000122002	WARTIKA, S.Pd.MM
4644	8276	196908031991031005	AGUS ENDANG UMBARA, S.Pd
2240	8294	196908211993011003	BAMBANG PRANOTO YUDO NEGORO, S.Pd.
2256	8295	196908212007011007	ZAKARIA, S.Pd I
2287	8297	196908221991032012	ATIKAH, S.Pd.SD
14691	8298	196908231991032009	SUWARSIH, S.Pd
2318	8299	196908241993022001	YUNI SURTINI, S.Pd.
2334	8300	196908272008012012	SUHARTINI, S.Pd.SD
2351	8301	196908282007012023	SURIATI, S.Pd
2367	8302	196908311993012001	SURYAWATI, S.Pd
2383	8303	196908312008012009	AFIAH RAHAYU, S.Pd
2399	8304	196909012007011023	SAUDIN, S.Pd.SD
2414	8305	196909012014062002	LILIS SURYANI, A.Ma
2430	8306	196909012014062003	SRI SUDARSINI, S.Pd
2445	8307	196909032000122003	LELAH HAMSANAH, S. Pd
2461	8308	196909042007012011	ICEU HERLINA, S.Pd
2478	8309	196909051995121002	BAMBANG DOYO PRAMONO, S.Pd
2494	8310	196909062008012017	WARIAH, S.Pd.SD
2508	8311	196909072002122007	IDA KIRANA, S.Pd.SD
2524	8312	196909092008012020	EMUN MUMINAH, S.Pd.SD
2540	8313	196909092014062002	ZURAIDA, S.Pd
2555	8314	196909101991031010	IDRUS, S.Pd.SD
2570	8315	196909111993012001	ADE SINTAWATI, S.Pd.SD
2583	8316	196909111997021005	TJATUR SUGITO, S .Pd
2599	8317	196909112008012007	Hj. RAHMAWATI, S.Pd.SD
14692	8327	196909262007011005	DEDE WASKA
2763	8328	196909272000031007	KASMIN, S.Pd., MSi
2778	8329	196909272007012013	SULASTRI, S.Pd.SD
2794	8330	196909281994122004	KADARWATI, S.Pd
2825	8332	196910012007012010	ROJANAH, S.Pd.I
2839	8333	196910022005012009	AIDA DEWI WIDYANINGSIH, S.Pd
2855	8334	196910032000122003	HUMAEROH, S.Pd
2888	8336	196910082007011009	SUHARDI, S.Ag
2905	8337	196910092002121004	IWAN SETIAWAN, S.Pd
2920	8338	196910102000122002	RUSMIYATI, S.PD
2935	8339	196910102005012013	SUSI SAMSIAH, S.Pd
2949	8340	196910111990031011	ARIPIN, A.Ma.Pd
2966	8341	196910111992121002	BAHRUDI, S.Pd
2982	8342	196910132006042005	ERNA YUNIAR FARAH, S.S.
2996	8343	196910142014062001	NANIK SRI MULYANI, S.Pd. SD
3009	8344	196910151990092001	MUAWANAH, S.Pd.SD
3025	8345	196910161994021001	ABDUL GONI, S.Pd
3040	8346	196910192007012010	OJOH HODIJAH, S.Pd.SD
3056	8347	196910222003122002	TITIN KARTATI, S.Pd
3072	8348	196910222007012007	EUIS RIANASARI, S.Pd
14693	16085	198606292025211073	JUMPA ARDIANSYAH PUTRA
3270	8361	196911102000032003	SITI HABIBAH, S.Pd, MM
3287	8362	196911102007012020	UMYANAH, S.Pd
3302	8363	196911111998022002	ISUM SUMYATI, S.Pd
3318	8364	196911112007011019	RAHMAT, S.AG
3332	8365	196911122000031003	SUMITRO HARAHAP, S.Pd.SD
3348	8366	196911122008012016	EUIS, S.Pd
3363	8367	196911151993012003	ETI NURDIATI, S.Pd.SD
3377	8368	196911152008011008	DAMYATI, S.Pd.I
3392	8369	196911182008012004	UMINI TRESNA DEWI, S.Pd
3408	8370	196911211991031008	HASANUDIN, S.Pd
3425	8371	196911222007012012	CHANDRA ELVIANA, S.Pd
14694	8373	196911242007011013	KHAIRUL SALEH, S.Pd
3472	8374	196911242007012009	MUJINARYATI, S.Pd
3486	8375	196911252008012009	KARTIKA, S.Pd.SD
3501	8376	196911272008012008	AMNAH SUMARLIAH, S.Pd
3517	8377	196911282007012006	NANAN SUMARNI, S.Pd.SD
3533	8378	196911301991031005	JAENUL ARIPIN, S.Pd
3550	8379	196912012008012010	YUYUN HAERUNISA, S.Pd.SD
3567	8380	196912022003122007	EMA SURTINI, S.Pd.SD
3583	8381	196912022007011006	BADRUDIN, S.Pd
3599	8382	196912031999031003	MAMAN, A.Md
3616	8383	196912041992121001	DADANG SUPRIADI, S.Pd
3630	8384	196912051998031004	SUMPENA, S.Pd
3647	8385	196912052007012006	EMUN, S.Pd.SD
3662	8386	196912062008012011	AGNES SRIWAHYUNI, S.Pd
3676	8387	196912072010012001	SITI NURLAELA, S.Ag
3693	8388	196912092002122005	FAUJIYAH, S.PD.SD
2764	8584	197006122014071001	DIMYATI, S.Pd.
2779	8585	197006152003122005	SUTRIANAH, S.Pd., MM
2795	8586	197006162008011009	PAINO, S.Pd
2810	8587	197006172003122002	RIVLIZA, S.Pd
2826	8588	197006172008011005	SUHARNO, S.Pd, M.Pd
2840	8589	197006182002122004	PUSBAETI, S.Pd.SD
2856	8590	197006182007012012	ANITA WAHYUNINGRUM, S.Pd.SD
2872	8591	197006182008012008	SITI SATIAH, S.Pd.I
2889	8592	197006182014072001	RUBI SUMIYATI, S.Pd.SD
4685	8594	197006192014071002	SUHERMAN, S.Pd
2936	8595	197006201997022003	HANDAYANINGSIH, S.Pd
2950	8596	197006201998022004	DIAH SETIYAWATI, SPd. M.Pd
4687	8597	197006202000031001	AMAN, S.Pd.I, M.Si
2983	8598	197006202008012009	ICIH SUSILAWATI, S.Pd.SD
2997	8599	197006212008012007	SITI BAHRIAH, S.Pd.I, S.Pd
3010	8600	197006242010012003	SUGINI, S.Pd.I.
3026	8601	197006252000122002	ERNA YUNIAR, S.Pd
3041	8602	197006252007012013	YUYUN, S.Ag
3057	8603	197006262007012011	RESITOH, S.Ag
3073	8604	197006262014062001	ELILING NURTIAH, S.Pd
3303	8619	197007152007012012	TITI MURNI, S.Pd.SD
4706	8620	197007182014071001	MISAR, S.Ag
14695	8622	197007232014061001	ZAENAL ABIDIN
3378	8624	197007262007012005	ROSMIATI, A.Ma.Pd
3393	8625	197007271991032008	MIMIN CARMILA, S.Pd.SD
3409	8626	197007271992122001	INDAH KURNIAWATI, S.Pd
3426	8627	197007311998022003	HJ. SUBARIAH, S.PD
3457	8629	197008012012122001	SUMIATI, S.Pd.I
3473	8630	197008021998022008	SRI UTAMI NINGSETYOWATI, S.PD
3487	8631	197008032002121007	AGUS HERU PURWANTA, S.Pd
3502	8632	197008062007011013	SLAMET, S.Ag . M.Pd
3518	8633	197008062007012017	IDA SRIWENDA, S.Pd
3551	8635	197008062014061001	AGUS ROMLAN, S.Pd.SD
3568	8636	197008072008012021	LUSIA SUDARTI, S.Pd. SD
3584	8637	197008081991031007	UMIYAYA, S.Pd.SD
3600	8638	197008091996031005	JUNDAHA, S.Pd
3631	8640	197008102002121008	AKHYAR, S.Pd
3648	8641	197008102005012010	SITI MAE, S.Pd
3663	8642	197008102008011011	WASIUDIN, S.Pd.SD
3677	8643	197008112014062001	SUMARNI, S.Pd.SD
3694	8644	197008132005012008	YUYUN WAHYUNI, S.Pd.SD
4040	8666	197009081999032004	ELVIRA NURHAYATI, S.PD
14696	8667	197009082006042016	SITI MARIANA
4066	8668	197009082008011007	HASAN BASRI, S.Pd.I
4081	8669	197009101998032005	ROSTINI MULYANINGSIH, S.Pd.SD
4096	8670	197009102008012013	SRI LESTARI, S.Pd
4127	8672	197009112008012004	JUHENAH, S.Pd.SD
14697	8673	197009121993012002	LATHIPA, S.Pd
4158	8674	197009132008011007	AHMAD JUBAERI, S.Ag
4173	8675	197009142008011006	AEP SAEPULLOH, S.Pd
4204	8677	197009152014061001	SUHANDA, S.Pd
4219	8678	197009162008012009	FATMAWATI, S.Pd
4234	8679	197009181998022007	UMI LATIFAH, S.Pd
4249	8680	197009222008012005	UMI ROCHISOH, SPd.SD
4263	8681	197009262008012008	NOOR HASANAH, S.Pd, M.Pd
4277	8682	197009271997031007	ISROK, S.Pd
4293	8683	197009272007012014	Hj. YAYAH AMARIAH, S.Pd
4309	8684	197009272008012007	HELMIYATI, S.AG
4325	8685	197009282008011004	JANURI, S.Pd.I
4340	8686	197009301991032005	SITI MAEMUNAH, S.Pd
4356	8687	197009301996032002	BABAY ARYATI, S.Pd.,M.Pd
14698	16086	198311082025211069	AHMAD ARIF RAHMAN HAKIM
4431	8692	197010052007012024	MUAWANAH, S.Pd.SD
4446	8693	197010061993071001	MULYADI, A.Ma.Pd
4461	8694	197010062008012008	NENGSIH, S.Pd
4492	8696	197010082008011007	WAHYUDIN, S.Pd
14699	8697	197010082014062001	MUHARDYNA, S.Pd.SD
4525	8698	197010092002121003	NANA SUTISNA, S.Pd
4540	8699	197010092008011004	SUBRO, S.Pd
4555	8700	197010092008011005	MAHYUDIN, S.Pd.I
4571	8701	197010092008011006	MOKH. NURSETIAWAN, S.IP, MM
4586	8702	197010092008012011	SRI REJEKI, S.Pd
4600	8703	197010101999032005	HOLILAH, S.Pd.SD
731	8705	197010121994022003	ALIS SURYANI, S.Pd.SD
746	8706	197010122008012007	JUNARIAH, S.Pd
762	8707	197010132002122005	SITI ROKAYAH, S.Pd.SD
778	8708	197010142000121002	SUPANDI, A.Ma
793	8709	197010152007012005	TUTI RAHAYU, S.Pd
826	8711	197010152008011007	MUHAMAD CHANDRA, S.Pd
841	8712	197010152008012011	EMI RUSTINI, S.Pd.I
14700	8713	197010172005012005	SUSI KARYAWATI, S.Pd
873	8714	197010172007012004	TUTIK SUPADMI, S.Pd.SD
887	8715	197010181997031005	H. ASPURI, S.Pd
902	8716	197010212008011005	MARYONO SUYATMAN, S.Pd
916	8717	197010222008012010	PUJI ASTUTI, S.Pd
930	8718	197010242007012005	LENI SUKMIATI, S.Pd.SD
944	8719	197010282007012034	ROKHIYAH, S.Pd
14701	8720	197011011997032004	LUTHFIANAH, SE
972	8721	197011022008012009	RUSMINI, S.Pd
986	8722	197011041994122002	ARWANAH, S.Pd
1001	8723	197011052008012012	HJ. ROHMANAH, S.Pd. M.Si
1017	8724	197011062007011009	MUHTADIN, S.Pd.I., M.M
1028	8725	197011091996031004	ASEP SARIP HIDAYAT, S.Pd.MM
1041	8726	197011092000032004	LENI NOFIATI, S.Pd.SD
14702	8727	197011092007012010	ANIDAR, S.Pd.
1072	8728	197011141996031005	SUWANDI, S.Pd, MM
14703	8729	197011142014071001	DIDI NURHADI, S.Pd
1102	8730	197011152008012007	SUWARTI, S.Pd
1118	8731	197011162005012006	NUR `AENI, S.Pd.SD
1131	8732	197011172008011004	ASEP ABDUL KADIR, S.Pd
1145	8733	197011182008012009	HODIJAH, S.Pd.SD
1160	8734	197011192002121004	WAWAN KURNIAWAN, A.MA
1176	8735	197011222008012007	TITIN KARTINI, S.Pd.AUD
1205	8737	197012031991031002	ENGKUR KURNIA, S.Pd
1218	8738	197012052014071001	AKHMAD GUNAWAN, S.Pd.I
1234	8739	197012061994011002	WAYONO, S.Pd.Fis
1250	8740	197012062008012008	MARYANI, S.Pd.SD
1265	8741	197012121991032009	NURIAH NURYANTI, S.Pd
1280	8742	197012122007012025	MARTA SUZANA, S.Pd
1294	8743	197012122008011012	SUKANTA, S.Pd.SD
1306	8744	197012132002122005	IIS KUSNIATI, S.Pd
1321	8745	197012181997031005	WAWAN RUSWANDI, S.Pd
1335	8746	197012232008011001	SYAIFUL ERMAWAN, S.Pd
1351	8747	197012262000122001	RAMA SARI DEWI, S.Pd
1365	8748	197012272014062001	IYAT RAHMI, S.Pd.SD
1380	8749	197012292008012009	ISNAWATI, S.Pd
1396	8750	197012301999032006	NURISMI, S.Pd.SD
1412	8751	197012302005011008	NURDIN, S.Pd
1427	8752	197012302008011007	ROMDANI, S.Pd
1443	8753	197101012006041043	SUHERMAN, S.Pd
14704	8754	197101012006042049	ROHAENI, S.Pd.SD
1473	8755	197101012006042050	TITI SARIATI, S.Pd.
1488	8756	197101012006042051	MASNIYATI, S.Pd.SD
1502	8757	197101022006042013	EMI SUISTRIAWATI, S.Pd.SD
1518	8758	197101042003122002	SURIYAH, S.Pd.I
1548	8760	197101042006041014	HAYADI, S.Pd.
1562	8761	197101052006041011	SUGENG ATMOKO, S.Si
1576	8762	197101072006042009	ENGKUS KUSIAH, S.Pd
1590	8763	197101102006042009	SAMSIATI, S.Pd
1606	8764	197101111996032003	ETITA, S.Pd.SD.M.Si
1620	8765	197101122014062001	RUMINAH, S.Ag
1636	8766	197101141993082001	SRI KADARSIH, S.Pd.SD
1651	8767	197101142000031005	SYAFRIANTO, S.Pd, M.Pd
1666	8768	197101142006042014	ENI NURAENI, S.Pd
1682	8769	197101162006042013	MARIAM, S.Pd
1697	8770	197101171998022001	ZURAIDAH, SPD
1713	8771	197101182000122002	SUPARSIH, S.Pd
1728	8772	197101202000032002	RUSIA VIDA HARYANI, S.Pd
1741	8773	197101202006042009	LATIFAH, S.Ag
1757	8774	197102011999031004	ABDUL THOLIB, S.Pd
1786	8776	197102052006042010	THERESIA TITIK WIDYASTUTI, S.Pd
1801	8777	197102072006042008	HUSAINAH, S.Pd
1828	8779	197102112006041012	NURSODIK, S.Pd
1844	8780	197102141999032001	ISAH, S.Pd.SD
1860	8781	197102151999031004	MULYADI, S.Pd
1890	8783	197102161992031001	KHANAPI, S.Pd.
1905	8784	197102162006041010	SAPARI, S.Pd.SD
1921	8785	197102182014061001	SARWADI, S.Pd.SD
1936	8786	197102242006042012	BADRIYAH MARYAMI, S.Pd.SD
1952	8787	197102261999032004	AENG JUHAERIAH, S.Pd
1967	8788	197102271999031003	AKHMAD SOPANDI, S.Pd
1982	8789	197103012006042016	KARTINI, S.Pd
1997	8790	197103032000032004	ASAROH, S.Pd
2011	8791	197103042008011003	ABDUL HOLIK, S.Pd.I
2042	8793	197103082006042018	MARYANAH, S.Pd.SD
2057	8794	197103092006042015	ASWANI, S.Pd.SD
2072	8795	197103092008012008	SITI HAPSAH, S.Pd
2087	8796	197103102006042014	HERMAWATI, S.Pd
14705	8798	197103122006042012	DEDEH HARYANTI, S.Pd.SD
2132	8799	197103131999032006	INDARWATI, S.Pd.SD
2148	8800	197103132006042012	MAISYURI CANDRA DEWI, S.Pd.SD
2164	8801	197103132006042013	ATIKAH, S.Pd.I
2179	8802	197103142006041011	MADSARI, S.Pd.SD
2196	8803	197103142008011010	MAHFUD, S.Pd
2212	8804	197103152008012009	SUMARNI, S.Pd
2227	8805	197103162005011001	AKHMAD ROMLI, S.Pd
2242	8806	197103172000121002	AHMAD HIDAYAT, S.Pd.SD
2257	8807	197103172006042012	SILMA ERITA, S.Pd.SD
2273	8808	197103181998022001	LILIA CHANDRA, S.Pd
2289	8809	197103222000121001	SUKARMAN, S.Pd
2304	8810	197103242005011004	MULYADI, S.Pd
2320	8811	197103272002122005	Hj. ROKAYAH, S.Pd
2336	8812	197103272007012010	NENENG FARIDA, S.Pd.
2352	8813	197103282000032001	SOFI INDRIYANI, S.Pd
2369	8814	197104031998021005	SOENARDJO, S.Pd
2385	8815	197104052008011009	PANUT, S.Pd
2401	8816	197104052014071002	ATOILAH, S.Pd.SD
2416	8817	197104062000031004	ADE YAYA SUHARYANA, S.Pd
2432	8818	197104062008012010	SAMINAH, S.Pd
2447	8819	197104072014061001	DWI MARWANTO, S.Pd
2463	8820	197104082008012007	MUTHI`AH, S.Pd.I.
2480	8821	197104092006041012	JARIAN, S.Pd.SD
2496	8822	197104092006042025	AMELIA, S.Pd.SD
2510	8823	197104102006042021	YAYUK SRI RAHAYU, SE
2526	8824	197104102006042022	UUM UMLIYATI, S.Pd.SD
2542	8825	197104102006042023	JUNASIH, S.Pd.I
2557	8826	197104102006042040	ASTI WIJAYANTI, S.Pd
2572	8827	197104102014061002	SURONO, S.Pd.Bio
2585	8828	197104121998022004	SITI NGARIYAH, S.Pd, M.Pd
2601	8829	197104122006042016	NURLAELAH, S.Pd.SD
2614	8830	197104132006042003	PARTINI, S Pd
14706	8831	197104142006041002	SANTANI, S.Pd
2642	8832	197104162006041011	SUPYAN, S. Ag
2657	8833	197104162008011009	KOMARUDIN, S.Pd SD
2689	8835	197104181994101001	SUAMAN, S.Pd.SD
2705	8836	197104192003122002	RUSTIANTI, S.Pd.SD
14707	16087	198012282025211051	SUHERMAN
2719	8837	197104202014062001	LILIS CARMIDA, S.Pd.SD
2735	8838	197104302002122002	ELIS HILALIYAH, S.Pd.SD
2749	8839	197105011999031003	JAJAT SUPRIATNA, S.Pd
2765	8840	197105012006041017	DULHADI, S.Pd.SD
2780	8841	197105012006042013	SITI SUMARDILAH, S.Pd
2796	8842	197105022008012007	NINING HUMAEROH, S.Pd.I
2811	8843	197105031999032006	NENENG MUSLIPAH, S.Pd.SD
2827	8844	197105032006042016	TETI HERAWATI, S.Pd.I
2841	8845	197105032006042017	NENENG KOMARIAH, S.Ag
2873	8847	197105082014062001	SAMANI, S.Pd
2890	8848	197105092006042009	ESIH, S.Pd.I
2907	8849	197105102008012009	RUSMIYATI, S.Pd.SD
2921	8850	197105102014061001	ANDA SUHANDA, A.Ma.Pd.SD
2937	8851	197105102014061002	AHMAD SUPENDI KALAMULLAH, S.Ag
2951	8852	197105112002122002	Hj. SRI DEWI NURMAESIH, S.Pd. M.Pd
2967	8853	197105132006041014	SUKHBI, S.Pd.SD
4688	8854	197105132006041015	H. MADRASAN, S.Ag
2998	8855	197105142014072002	DEWI SUMARTINI, S.Pd
3011	8856	197105202006041011	YAHYUDI, S.Pd
14708	8857	197105202007011014	UDIN SAPRUDIN
3042	8858	197105291995082001	SITI BADRIYAH, S.Pd.SD
3058	8859	197105291998032007	SRI NURYATI, M.Pd
14709	8860	197105301999032004	LELI YULIANTI, S.Pd.
3086	8861	197106012006041025	SUKAMTO, S.Pd
3100	8862	197106012006042013	DEWI ARIANI, S.Pd.SD
3115	8863	197106012007011011	RIDWAN ANDRIAWAN, S.Pd
3130	8864	197106022002122003	SOPIAH, S.Pd
3334	8877	197106232000121001	ERWIN SUTISNA, S.Pd
3349	8878	197106242014061001	DADANG, S.Pd
3365	8879	197106242014061002	AGUS SUMANTRI, S.Pd
3394	8881	197106271999032002	YETI KAENTI, S.Pd.SD
3146	8865	197106022008011006	AHMAD RUYANI, S.Pd
3161	8866	197106052006042023	SUSILAWATI, S.Pd.SD
3176	8867	197106052006042024	WIWI SUSANTI, S.Pd.SD
3222	8870	197106122006042015	ATI SUPIYATI, S.PD
3239	8871	197106132006042016	MUNIMAH, S.Pd
3255	8872	197106152006041017	SUPANDI, S.Pd.I
3272	8873	197106162006041015	MARPUDIN, S.Pd.I
3288	8874	197106171997021002	ABDULLAH HAMIDI, S.AG, M.Pd
3304	8875	197106182006042013	ENDANG SUJATININGSIH, S.Pd
3319	8876	197106182007011009	SIROJUDIN, S.Pd.I
3427	8883	197106292006042011	NURHAENI, S.Pd.SD
3444	8884	197107021999031008	SOHIB ABDULLAH, S.Pd.SD
3458	8885	197107021999031009	AHMAD AS`ARI, S.Pd
3474	8886	197107042014061002	EDI SUNARDI, S.Pd.SD
4712	8887	197107062006041020	DIDING, S.Pd.SD
3503	8888	197107062008011006	JUHDI, S.Pd.
705	8889	197107071998021002	MAMAT MATHLUBI, S.Pd, M.Pd
3535	8890	197107072006042024	SITI SUAEBAH, S.Pd
3552	8891	197107072008011006	IMAM BUNAWAN, S.Pd.SD
3569	8892	197107101998031009	SUJAI, S.Pd
3585	8893	197107101999032007	YULI HERLIANI, S.Pd
3601	8894	197107102005011007	DEDI RUSMIYADI, S. Pd. SD
3618	8895	197107112000031004	RASNITA, S.Pd. M.Pd
3632	8896	197107121995082001	HERLINAWATI, S.Pd., M.M
3649	8897	197107122006042014	YULI TRIYATUN, S.Pd.SD
3664	8898	197107122006042015	RASITI, S.Pd.SD
3678	8899	197107142002122006	YAYAH SUDIAH, S.Pd
3695	8900	197107142006042009	MISNAH HERLINAH, S.Pd
3712	8901	197107142008012004	MUSTAFIAH, S.Pd.SD
3727	8902	197107152008012005	BUDI NURNIWATI, S.Pd.
3744	8903	197107172008012007	ENCIH, S.Pd
3759	8904	197107212008011003	QASTHOLANY, S.Pd
3775	8905	197107241996031002	DIDI SUHANDI, S.Pd, MM
3791	8906	197107261997031005	EDI SUNANDAR, SPd.SD. M.Pd
3807	8907	197107262008012003	SITI HAWA, S.Pd.SD
3822	8908	197107272006042016	MUGIARNI, S.Pd
3837	8909	197108012006042013	HAMIDAH, S.Pd
3852	8910	197108022008012005	SULAILAH, S.Ag
3867	8911	197108042000122001	ROBEAH, S.Pd.SD
3884	8912	197108042006042013	ROMLAH, S.Pd
3900	8913	197108052000031007	H. APAS, S.Pd
3916	8914	197108052008011013	AZEN SUJANA, S.Pd.
3932	8915	197108062007012007	IIS SETIAWATI, S.Pd
3947	8916	197108072008011008	HAERUDIN, S.Pd
3963	8917	197108082006042015	JUJU JUARSIH, S.Pd.SD
3979	8918	197108092000032003	MUTMAINAH, S.Pd
3994	8919	197108092014062001	AROPAH, S.Pd
4010	8920	197108101996032002	SITI NURAMILAH, S.Pd SD
4024	8921	197108112008011004	JAJANG, S.Pd SD
4041	8922	197108122008012013	ROHAYATI, S.Pd.SD
4052	8923	197108142008011006	SHALAHUDDIN, S.Pd I
4067	8924	197108152006042023	MAKHFUDAH, S.Pd
4082	8925	197108161994021002	IWAN RUSWANDI ISMAN, S.Pd
4097	8926	197108161999032011	SUSILARTI, S.Pd.SD
4113	8927	197108162006042014	SUCI RAHMAWATI, S.Pd.SD
4128	8928	197108162008011009	AGUS SANTOSA, S.Ag
4144	8929	197108162008011011	SUMARNA, A.MA.Pd
4159	8930	197108192006042011	MULYANAH, S.Pd.SD
4174	8931	197108192008012014	SUTINI, S.Pd.SD
4190	8932	197108212008012007	PURWANINGSIH, S.P. M.Pd
4205	8933	197108222008012006	RUSMINIA, S.Pd
4250	8936	197108301997021002	BUDI HANDRIYANTO, SPD
4264	8937	197108312006042021	ENI ROAENI, S.Pd, M.Pd
4278	8938	197109022014062002	MARSINAWATI, S.Pd
4294	8939	197109052014061001	SUMALTIN, S.Pd
4310	8940	197109072005012012	RIFQO MULYANA, S.Pd.SD
4326	8941	197109072007012010	SITI NUHAEROH, S.PD
4341	8942	197109092006041019	SUKIRDI, S.Pd
4357	8943	197109112008012004	IFFAH AFIFAH, S.Ag
14710	8944	197109131993072001	ETIN SUHARTINI
4385	8945	197109131996032004	TUTI ALAWIAH, S.Pd.SD
4400	8946	197109141999031006	SOLEH SUHERMAN, S.Pd
4415	8947	197109142008011004	JAJA SUHERMAN, S.Ag, M.-Pd
4432	8948	197109142008012004	SITI SOPIAH, S.Pd
4447	8949	197109152005012011	KARMILAH, S.Pd
4462	8950	197109171999031004	SAEPUDIN, S.Pd
4478	8951	197109172008012008	NURMAWATI, S.Pd
4493	8952	197109192006042011	ELMI YATMI, S.Pd
4509	8953	197109212008012004	ETY SULASTRI, S.Pd.SD
4526	8954	197109222003122001	SULASTRI, S.Pd
4541	8955	197109242000032005	NURHAYATI, S.Pd
4556	8956	197109292008012003	SRI SUBEKTI, S.Pd.SD
4572	8957	197109302007012004	ENDANG SRI WAHYUNI, S.Pd
4587	8958	197110012014062001	KHAPSAH, S.Pd.SD
4601	8959	197110032003122002	ROSTIKAWATI, S.Pd.SD
716	8960	197110032008012004	ESTU PUJI ANANI, S.Pd
14711	16088	198503142025211054	IWAN KURNIAWAN
732	8961	197110051993072002	MUHAWAROH, S.Pd.SD
747	8962	197110062008012006	NURJANAH, S.Pd
763	8963	197110102009021003	SUHARYONO, S.PD
779	8964	197110122008012006	ST FARIDAH, S.Pd.SD
794	8965	197110162008012005	UTARI, S.Pd
811	8966	197110201999032005	SULISTIYORINI, S.Pd.MM
827	8967	197110202008011004	JUNEDI, S.Pd
842	8968	197110232007011011	DEDI TRIYADI, S.Pd
858	8969	197110232008012003	YUYUN HERTIYAH, M.Pd
874	8970	197110242010012003	ROHMAH, S.Pd
888	8971	197111022008012004	NURCANTIKAH, S.Pd
903	8972	197111072014062001	EMIJATI, S.Pd
917	8973	197111122008011004	SIDIQ NUR ROCHMAD, S.Pd
959	8976	197111152008012005	ROHAYA, S.Pd.SD
973	8977	197111192007012005	NURMALASARI SAGALA, S.Pd. SD
987	8978	197111251999031004	NURJAYA WIHARJA, S.Pd,MM
1002	8979	197111262006042006	NURLISA, S.Pd
1018	8980	197111282006042009	NUNUNG NURHAYATI, S.Pd
1042	8982	197111282014062002	ATI SUPARTI, S.Pd
1057	8983	197112012008012006	SOPIYAH, S.Pd.SD
1073	8984	197112022008012004	NUHAYAH, S.Pd.I
14712	8985	197112032000121006	USEP BUDIANA
1103	8986	197112032007012008	JUMAENAH, S.Pd
1132	8988	197112122006042015	NIMATU HURIAH, S.Pd.SD
14713	8989	197112151999031006	Ir. HARIS SUHAILY, S.Ag. M.Pd
1161	8990	197112152002122004	YAYAH HALIYAH, S.Pd.I
1191	8992	197112152014062001	ATIT, S.Pd
1219	8994	197112252007012007	DJUHERLIS, S.Pd
1235	8995	197112252008012010	RINI BUDHY HERAWATI, S.Pd.Bio
1251	8996	197112292008012007	IRMA AMANAH, S.Pd
1266	8997	197201012000032004	MASLIAH, S.Pd
1281	8998	197201012008012017	NURJANAH, S.Pd.SD
1295	8999	197201022006041015	KARNATA, S.Pd.SD
14714	9000	197201032007011009	ABAS SUNARDI, S.Pd.SD
1322	9001	197201032008012006	JUNARIAH, S.Pd.SD
1336	9002	197201052007012008	IMAS SITI MARIYAM, S.AG
1352	9003	197201062008012005	ROHILAH EKA SUSILAWATI, S.Pd.SD
1366	9004	197201082008012007	RINA WIDYA, S.Pd
1381	9005	197201102006042016	DINA YANUARTI, S.Pd
1397	9006	197201122006042018	MULYA ASIH, S.Pd
1413	9007	197201141998032007	RINI KARTINI, S.Pd.SD
1428	9008	197201162007012010	NURJAENAH, S.Pd.
1444	9009	197201202008012004	KHAERIAH, S.Ag
1459	9010	197201272007012004	NURHAYATI, S.Pd
1489	9012	197201282008012001	S JUBAEDAH, S.Pd
1503	9013	197201291996032002	EFA YANUAR SETIANINGSIH, S.Pd
1519	9014	197202022008011013	HAERUDIN, S.Pd
1534	9015	197202042008012007	YOHANAH, S.Pd.I
14715	16089	199212252025212097	PUTRI ANDYNA
1563	9017	197202062006042009	LIA HERLIANI, S.Pd SD
1577	9018	197202062007012007	SUSI FADJARWATI, S.Pd
1591	9019	197202072008012009	EEN NURYENIH, S.PD
1607	9020	197202092014062001	SUNARSIH, S.Pd.I
1621	9021	197202102007012016	SULISTIAWATI, S.Pd.
1637	9022	197202142014062002	HAYATI, S.Pd.Sd
1652	9023	197202142014062003	SUYANTI LESTARI, S.Pd
1683	9025	197202192007011006	H. MUHAMMAD HASBI, S.Pd.I
1698	9026	197202201997031006	SUPRIYATNO, S.Pd.SD
1714	9027	197202222006042006	ST NAHRIYAH, S.Pd.SD
1729	9028	197203022014061001	SODIH, S.Pd.I
1742	9029	197203022014062001	ENDE UHA SUHAESIH, S.Pd.SD
1758	9030	197203031996032006	N ENTAY, S.Pd.SD
1773	9031	197203042008011013	SOPIYAN SORI, S.Pd
1787	9032	197203051997032002	DEDEH KURNIASIH, S.Pd
1802	9033	197203082006041004	TATANG SONTANI, S.Pd
1816	9034	197203082008012003	ROHAYATI, S.Pd.I
1829	9035	197203092005012007	PATIMAH, SPd.SD
1845	9036	197203092014061001	SURANTO, S.Pd.SD
1861	9037	197203101998021002	MUHTARUDIN, S.Pd. M.Pd
1876	9038	197203112005011008	H. MULYADI, S.Pd.I
1891	9039	197203142006041008	RAJUDIN, S.Pd
1906	9040	197203152006041015	GAPUR, S.Pd.SD
1922	9041	197203152006042017	SULISTYANI, S.Pd.SD
1937	9042	197203152014062002	YAYAH RIFATULHASANAH, S.Pd
1953	9043	197203192008012007	ELA HAYATI, S.Ag
1968	9044	197203251998021004	TRI WAHONO, S.Pd
1983	9045	197203252008011001	HENDI, S.Pd.I
1998	9046	197203262014062001	SUNANTI, S.Pd.I
4650	9047	197203272002121005	ABDUL HADI, A.Ma
2027	9048	197204012010012004	TRI WAHYUNI, S.Pd.SD
2043	9049	197204032008012004	DEDEH, S.Pd.SD
2058	9050	197204041999031008	ASEP SOPYAN, S.PD
2073	9051	197204062006042018	RATNAWATI, S.Pd
2088	9052	197204062012122001	SITI SARAH, S.Pd.I
2103	9053	197204081998022003	NETTY RISMAYANTI, S.Pd
2116	9054	197204081999032003	ATI NURYATI,  S.Pd
2133	9055	197204102008012003	DESI, S.Pd
2149	9056	197204122006041031	AHMAD YANI, S.Pd
2165	9057	197204122006042023	AANG SUNARIAH, S.Pd.SD
2180	9058	197204122008011008	AYUB ALIMANAH, S.Pd
2197	9059	197204122008012008	NUNUK ERNAWATI, S.Pd
2213	9060	197204132006042012	TITIN KARTINI, S.Pd.SD
2228	9061	197204132008011006	SUJA`I, S.Pd, M.Pd
2243	9062	197204142014062001	ENOK HOTIMAH, S.Pd
2258	9063	197204152006042017	NAMIROH, S.Pd
2274	9064	197204152008012010	SUNARTI, S.Pd
2290	9065	197204161998022002	NUNUNG NURHAYATI, S.PD
2305	9066	197204162000032004	ANIH, S.Pd.SD
2736	9094	197205162008012003	NANI YUNENGSIH, S.Pd.SD
2750	9095	197205172007012008	SITI NURYANAH SY, S.Pd
2321	9067	197204192006041009	MUHAMAD BADRUDIN, S.Sos
2337	9068	197204202008012011	MUHIMAH, S.Pd.I
2370	9070	197204231999032005	NIA KURNIASIH, S.Pd.SD
2386	9071	197204232008011006	KHOIRUL ANAM, S.Pd
2402	9072	197204251996032002	ROKHANI, S.Pd.SD
2417	9073	197204251998032007	SITI NURJANAH, S.Pd
4662	9074	197204252000121005	SUHANDA, S.Pd.I., M.Si
2464	9076	197204302011012001	SITI HASANAH, S.Pd.SD
2497	9078	197205031999032006	LAELAH ROHMAWATI, S.PD.SD
2511	9079	197205031999032007	NENENG MULYATI, S.Pd.SD
2527	9080	197205041999032007	ASMARANDANI, S.Pd.SD
2543	9081	197205042002122003	SUTIKAT, S.Pd
2558	9082	197205042008011011	RAMDAN, S.AG
2586	9084	197205072000031006	SUPARDI, S.Pd
14716	9085	197205072008012006	SITI NURLAILA
2615	9086	197205102008011012	OPIK ROPIUDIN, S.Pd.SD
2643	9088	197205102008012013	SITI MAIMUNAH, S.Pd .I
2658	9089	197205102014062001	SAENAH, S.Pd SD
2674	9090	197205121996032001	ADE NURHAYATI, S.Pd
2690	9091	197205122007012014	AMINAH, S,Ag
14717	9092	197205152007011023	HAERUDIN A RACHIM, S.Pd.SD
2720	9093	197205161997032005	CAHYATI, M.Pd
2797	9098	197205231999032001	NELI MARLINA, S.Pd.SD
2812	9099	197205232008012005	YANI SRI HANDAYANI, S.Pd
2828	9100	197205232008012006	SOBIKHA, S.PD
2842	9101	197205302008012003	SRI ASMIYATI, S.Pd.I
2891	9104	197206032000031005	AEP SAEPUDIN, S.Pd, MM
2908	9105	197206032008011005	MASIR, S.Pd.SD
2922	9106	197206032008011006	NURDIN, S.Pd.I
2938	9107	197206052007011024	MOHAMAD NURDIN, S.Ag, M.Pd
2952	9108	197206052008011013	RAJAI, S.Pd.I
2968	9109	197206061996031003	SAEFUL MUKTI, S.PD
2984	9110	197206092008011004	RUSMANA, SPd.SD
2999	9111	197206092008012008	RESMIKA, S.Ag
3012	9112	197206102008011007	AJANG, S.Ag
3027	9113	197206112008012009	MUKHLISIYYAH, S.PD.SD
3043	9114	197206121999031009	SUTARYO, S.Pd, M.Pd
3059	9115	197206122006042024	ETI NURHAYATI, S.Pd
14718	9116	197206132008012004	RINA JUNI RAHAJU, SE
3087	9117	197206142014062001	ADE RATNA KOMALA, S.Pd.SD
3101	9118	197206161999032010	SRI WAHYUNI, S.Pd
3116	9119	197206162008012008	MAESAROH, S.Pd.
14719	9120	197206182006042009	NIA KURNIASIH, S.Pd
3147	9121	197206192006042007	MIMIN, S.Pd.I
3162	9122	197206202006041019	AHMAD FAZRI, S.Pd SD
3177	9123	197206221999031004	JOHARI AAN NURCAHYADI, S.Pd.SD
3192	9124	197206252005012009	SAIDAH, S Ag
3633	9152	197208022008011009	MOHAMAD NAWAWI, S.Pd.I, S.Pd
14720	16090	198510182025211062	FIRDAUS THEODORE
3208	9125	197206261999032004	PUR INDRATMI, SPD
3223	9126	197206262008012006	SRI HENDAYANI, S.Pd.SD
3240	9127	197206291999032005	YUYUN YUNIAWATI, S.Pd.SD
3273	9129	197207021997031005	AHYANI, S.Pd,MM
14721	9130	197207022000031010	ADE SURYADI, S.Pd
3305	9131	197207022007012007	TATI YULIATI, S.Pd
3320	9132	197207032002122004	SRI YULIYANTI, S.Pd.I
3335	9133	197207032006042020	DWI HAYU WULANDARI, S.Pd
3350	9134	197207052003121006	NASRUDIN, S.Pd
3366	9135	197207062008011010	SUPARDI, S.PD.I
3380	9136	197207062008012007	EUIS RAHAYU, S.Pd
3395	9137	197207062014061001	H. SAEFUL B, S.Pd
3411	9138	197207091999031004	AKIL KAMIL, S.Pd.SD, M.Pd
3428	9139	197207102006042017	IMAS SUKAESIH, S.Pd.SD
3445	9140	197207121999032003	SUNARTI, S.Pd
3459	9141	197207122006041009	PURBANI, S.Ag
3504	9144	197207162008012012	Hj. SITI MAEMUNAH, S.Ag
3519	9145	197207222006042012	SITI NURROHMAH, S.Pd
3536	9146	197207232003121002	DADI MULYADI, A.Ma.Pd
3553	9147	197207232007012007	KARTINI, S.Pd.I
3570	9148	197207282008012004	MUNTAHA, S.Ag
3586	9149	197207312008012006	SRI JULI RINDAYANTI, S.Ag
14722	9151	197208022006041011	MAHPUDIN, S.Pd.SD
3650	9153	197208022014062001	UUM HUMAEROH, S.Pd
3665	9154	197208041999031006	RAHMAT FAHROJI, S.Pd, MM
3679	9155	197208051999032006	ESIH SUKAESIH, S.Pd.SD
3696	9156	197208052007012017	MARKUAH, S.Pd.SD
3713	9157	197208062008011015	WARNITA, S.Pd
3728	9158	197208062014061001	SAPRI, S.Pd
3745	9159	197208082008012006	MARIFAH, S.Pd.I
3760	9160	197208092002121003	JAMHURI, S.Pd. M.Pd
3776	9161	197208112002122009	LELAH JAMILAH, S.Pd
3792	9162	197208122008012012	YAN YAN YANTI AGUSTINA, S.Pd, M.Pd
3823	9164	197208162000122001	SUTIARI, S.Pd
3838	9165	197208162003122005	NENENG SUMASIAH, S.Pd
3853	9166	197208162005012005	EMI RAHMI AGUSTINI, SH
3868	9167	197208162007011015	ANDRIANTO, S.Pd
3885	9168	197208162008012008	Hj. BADRIYAH, S.Pd.I
3901	9169	197208171995082001	AGUS TIANAH, S.Pd.SD
3917	9170	197208172006042022	SRI AGUSTIAH, S.Pd.SD
3933	9171	197208172008012008	AGUSTINAH, S.Pd
3948	9172	197208212006042011	SITI ROHAEBAH, S.PD.SD
3964	9173	197208212008012006	NURAINI, S.Pd.I
3980	9174	197208222011011001	SAEPUDIN, S.Pd
4741	9189	197209122000031008	YATMANTO, A.Ma.Pd.SD
4221	9190	197209162014062001	TIURMA CHRISTINA, S.Pd.
4236	9191	197209182006042012	MUMU MUHIMAH, S.Pd.SD
4251	9192	197209191998021003	UJANG WASRAN, S.Pd
3995	9175	197208232006041013	MUHAMAD SIDIK, S.Pd
4011	9176	197208241999032002	YETI SUMIATI, S.Pd
4025	9177	197208262014072002	ENENG SAROJAH, S.Pd
14724	9178	197208262014072003	AFLIHAH, S.Ag
4053	9179	197208282000032004	AGUSNIAH, S.Pd.SD
4068	9180	197209012008012005	SRI NURYATI, S.Pd.I
4083	9181	197209042008011006	WINATA, S.Pd.SD
4098	9182	197209042008012003	Dr. KAMIRI, S.Pd, M.Pd
4114	9183	197209052006041013	IWAN SOMANTRI, S.Pd.SD
4129	9184	197209052006042010	DEDAH, S.Pd
4145	9185	197209061999031005	IMAM TAUFIQURROHMAN, S.PD
4160	9186	197209062006042012	NUR RATNALAELA, S.Pd
4175	9187	197209071999031003	SLAMET MUGI SANTOSO, S Pd. M.Pd
4191	9188	197209101996032001	IVA BUDI SOPYANI, S.Pd.MM
4279	9194	197209212008012004	NURYANI, S.Pd,Bio
4295	9195	197209282008011002	ABDUL KHARIS BAEDLOWI, S.Ag
4745	9196	197209302014072001	CUCU SUMYATI, A.Md
4327	9197	197210031999031009	SUHERMAN, S.Pd.SD
4342	9198	197210041998022003	NUNUNG NURJANAH, S.Pd
4358	9199	197210052006041021	FADLI JUSUF, S.Pd
4747	9200	197210052008012007	ENDANG SETIAWATI, A.Ma
4750	9201	197210092014061001	SALA, S.Ag
4401	9202	197210101999032012	LENI HERAWATI, S.Pd.SD
4416	9203	197210142007012005	HENI MARLINA, S.Pd
4448	9205	197210152008012006	SITI MU`MINAH, S.Ag
4463	9206	197210172006041003	MOHAMMAD NURSAN, SE
4479	9207	197210182008012005	FATRINELDA, S.Pd
4494	9208	197210222006041007	RACHMAT, S.Pd.SD
4510	9209	197210261999032004	RENI OKTAVIA HARDIANTI, M.Pd
4527	9210	197210262008011009	ENCEP SAEPUDIN, S.Ag
14725	9211	197210272006041009	RUSTAM EFFENDI, S.Pd.I
4573	9213	197210282008012005	MURNI HARTATI, S.Pd.SD
4588	9214	197210292006042011	HAYATI KOMARAWATI, S.Pd.SD
4602	9215	197210292008011004	LUKMAN MAKMUN, S.Pd
717	9216	197211101994031003	FIRMAN EDI, S.Pd.M.Pd
733	9217	197211101997021001	GEDE KARTONO FITRIAWAN, S.Pd, M.Pd
748	9218	197211102002121012	NASRUDIN, S.Pd
764	9219	197211192008012003	LILIS KHAERUNNISA, S.Ag
14726	16143	199406102025211081	MUHAMAD ASEP PRANDIKA
780	9220	197211201995082001	YUYUN SUHARTINI, S.Pd
795	9221	197211212006042010	SUAEBAH, S.Pd
812	9222	197211252008012004	SITI KHUMAEROH, S.Ag
828	9223	197211262008012006	SRI RENGGANIS, S.PD
843	9224	197211271999031006	MOHAMAD SAEKHU, S.Pd
859	9225	197211272008012006	TITIN  MARYATI, S.Pd
875	9226	197211292008012003	SUMASNI, S.Pd.SD
904	9228	197212031999032003	DAHLIAWATI, S.Pd
918	9229	197212051996031002	IMAN SUHARDIMAN, S.Pd
932	9230	197212102000122010	ROHMAH GIYANA YANTI, S.Pd.,MM
946	9231	197212112007012007	ANI PURWANTI, S.Pd
960	9232	197212122002121004	HADI TRISNO HANDOKO, S.Pd.SD
974	9233	197212132008012007	HAMDIYAH, SE. M.Pd
14727	9234	197212151999031007	EDDY FITRIADI, S.Pd
1003	9235	197212232006042010	YAYAH URYANTI, S.Pd.I
1019	9236	197212252014061001	ADE EMAN SUHERMAN, S.Pd
1030	9237	197301012006041006	AHMAD LUWIH, S.Pd.SD.M.Pd
14728	9238	197301012014062001	AYATI
1058	9239	197301022007012008	ELDAWATI, S.Pd.SD
1074	9240	197301041998032004	SULASRIANI ABDULLAH, SPd, M.Pd
1088	9241	197301041999031008	ARSADI, S.Pd
1104	9242	197301051996031001	MULYANA, S.Pd
1120	9243	197301132008012004	SURYATI, S.Ag
1133	9244	197302052014062001	WIWIK SURYANTI, S.Pd
1146	9245	197302072014062001	MIFTAKHUL JANNAH, S.Pd.SD
1162	9246	197302092005011004	NAJIKUN, S.Pd.I
1178	9247	197302092008011003	ABDUL FATAH, S.Ag
1192	9248	197302112014072001	SRI MURNIATUN, S.Pd.SD
14729	9249	197302122007012007	KARTINI, A.MA
1220	9250	197302122008012006	YULISNAWATI, S.Pd
1236	9251	197302142014062001	ROHAYA, S.Pd
1252	9252	197302162008012004	DIAH RUKIAH, S.PD
1267	9253	197302172014062001	WIWIK DWI HARJANTI, SE
1282	9254	197302191999031003	ADE SUMARDI, S.Pd
14730	9255	197302192006042009	AMINAH, S.Pd
1307	9256	197302202006041011	ABDUL HADI, S.Pd.
1323	9257	197302202007012006	LAILA  FEBRIANI, S.Pd
1337	9258	197302272006042010	PATONAH, S.Pd.SD
1353	9259	197303032008011009	OON GUPRONI, S.Ag
1367	9260	197303032008012012	DEDEH KOMALA SARI, S.PD
1382	9261	197303042007012010	MEGAWATI, S.Pd.SD
1398	9262	197303042008011005	NANDANG HERMAWAN, S.PD.
1414	9263	197303052006041004	DWI HARYANTA, S.Pd.SD
1429	9264	197303062000032004	EMI SUHAEMI, S.Pd.SD
1445	9265	197303132008012004	SITI BARKAH, S.Pd.I
1460	9266	197303152008012013	RUMSANAH, S.Pd
1475	9267	197303162008012006	HAWAIJAH, S.Ag
1490	9268	197303212014062001	KARTINI LIASARI, S.Pd SD
1504	9269	197303232008011006	AHMAD MAHBUBI, S.Ag
1520	9270	197303242000032004	SUPARMI, S.Pd.SD
1535	9271	197303242014062001	ETI KURNIAWATI, S.P
1549	9272	197303252000032004	SITI ISTIKOMAH, S.Ag
14731	9273	197304021999032007	LIDIA CHAIRUMAN, S.Pd
1578	9274	197304021999032008	SRI WINARNI, SPD
1592	9275	197304021999032009	EKO SUMIATI, S.Pd
1608	9276	197304031996032003	TATI HARYATI, S.Pd
1622	9277	197304032006042026	UMIKAH, S.Pd
1638	9278	197304032008011009	AHMAD NASEH, S.PD.I
1653	9279	197304032008012005	MUTMAINAH, S.Pd.SD
1684	9281	197304052008011009	MIFTAHUDIN, S.Pd.SD
1699	9282	197304071999032004	RAUDATUL JANNAH, S.Pd.SD
1715	9283	197304082008012013	UNARIYAH, S.Ag. M.Si
4637	9284	197304082014062002	ROHNANI, S.Pd
1743	9285	197304142008012006	NIA KURNIATI, S.Pd.I
1759	9286	197304151999031006	SRI KUMOLO HADI, S.Pd,.M.M
1774	9287	197304152014061001	HASAN TAUFIK, S.Ag
1788	9288	197304162006042024	RUHANAH, S.Pd.I
1817	9290	197305041999032005	HARYATI, S.Pd.Sd
1846	9292	197305052014062001	YULI HARTATI, S.Pd.SD
1862	9293	197305072008012004	SITI HODIJATUL MARNIAH, S.Pd.I
1877	9294	197305102005012007	ASTUTI, S.Pd
1892	9295	197305102010012005	YATMI, S.Pd
1907	9296	197305151999032008	HENY NURAENI, S.Pd.SD
1923	9297	197305201997031002	WAWAN GUNAWAN, S.IP, M.Pd
1938	9298	197305261999031007	MUHAMAD WARSANA, S.Pd
1954	9299	197305282008012005	TRI MARTUTI, S.Pd
1969	9300	197306012006042021	ISAROH RATNASARI, S.Pd.SD
1984	9301	197306032008012005	NANA MARYANAH, S.Pd.
4649	9302	197306032014061001	AGUS SURYANTO, S.Pd.I
2012	9303	197306041999032009	HASTUTI BUDHIMIYARTI, S.Pd
2028	9304	197306042008012012	SHOHIBUL ALAMAH, SE
2044	9305	197306042008012013	UUM MARHUMAH, S.Pd
2059	9306	197306051999032007	SUMIYATI, S.Pd,SD
2074	9307	197306052008012009	SITI NURSYAMSIAH, S.Pd
2089	9308	197306061999032004	MIKDARIA HUTAGALUNG, S.Pd.SD
2104	9309	197306072008012006	TITIN NASUHA, S.Pd
2117	9310	197306112008012007	MULHAMAH, S.PD.I
2134	9311	197306162008012009	IDA RUMIDA, S.Pd
2150	9312	197306222008012006	SURATIYAH, S.Pd.SD
14732	9313	197306232006042010	YUYUN CANDRA NURHAYATI, S.Pd
2181	9314	197306252014061002	JAJANG BAIJURI, S.Pd.I
2198	9315	197306272007012012	WULANSARI, S.Pd.SD
2214	9316	197307052008012004	EPAH HAWATI, S.Pd SD
2229	9317	197307162008012006	SADIYAH, S.Ag
2259	9319	197307172007011014	TARMIZI, S.Pd.M.Pd
2275	9320	197307172014061001	IMAM SOFWAN, S.Pd
2291	9321	197307222014072001	YULI KRISTIYANTI, S.Pd
2306	9322	197307242008011006	MASNIN, S.Pd.I
2322	9323	197307261998032004	ENENG HENDRAYANI, S.Pd.SD
2338	9324	197307302014062001	KUTIYANI, S.Pd.SD
2354	9325	197308052005012011	HAPSAH, S.Pd.I
2371	9326	197308072008012004	KUSMIYATI, S.Pd.I
2387	9327	197308072014062002	ASMARIYAH, S.Pd.SD
2403	9328	197308091997032007	IIN INWANAH, S.Pd
2418	9329	197308102000032006	KURNIA MARYATI, S.Pd
2433	9330	197308142008012004	MASPUPAH, S.Pd
2448	9331	197308152000121002	AGUS YULIYANTO, S.Pd
2465	9332	197308152008012005	DARIS SALAMAH, S.Pd.SD
2481	9333	197308152014072001	RATNAWATI, S.Pd.I
2498	9334	197308172008012013	ELNAWATI, S.Pd SD
2512	9335	197308172010012006	AGUSTINA ERY PROBORINI, SPd.SD
2528	9336	197308202008012003	MENIK SUPRIATIN, S.Pd
2573	9339	197308292014062002	RIANI PURWANINGSIH, SE
2587	9340	197308302008012004	HAJIKOH YAHYA, S.Pd I
2616	9342	197309022014062001	AMBARUKMI DEWI, S.Pd.SD
2630	9343	197309122014062001	ELIH HERYANI, S.Pd
2644	9344	197309131999031002	HERI SEVERIANTO, S.Pd
2659	9345	197309171999032005	TUTI SULASTRI, S.Pd
2675	9346	197309212003122003	Hj. TUTI HANDAYANI, S.Pd.I
2691	9347	197309271999031005	HERI AKHMAD FANARI, M.Pd
2706	9348	197309291994122001	Hj. KOKOM ROHAYAH, S.Pd.SD
2721	9349	197309292006042006	ALOYSIA TWO RATIH SUKMAWATI, S.Si
2737	9350	197310022014072003	LELIS SUMARLINA, S.PD
2751	9351	197310032008012004	ENUNG LAELASARI, S.Pd.SD
14733	9352	197310092008012002	HAYIN IMRONIATI, SE, M.Pd
2782	9353	197310102008012009	AMINAH, S.Pd.I
2798	9354	197310112014062002	NUNIK ARIYANTI, A.Ma
2813	9355	197310151999031004	RADEN JAINI PURKON, S.Pd
2843	9357	197311012008012006	RINI WIDIARTI, S.Pd
2859	9358	197311032000032004	NURAISAH, S.Pd.SD
2875	9359	197311041998032007	HARTATI, S.Pd.SD
2892	9360	197311072014062001	SITI ISTIQOMAH, S.Pd.
2909	9361	197311082007011008	SUKARDI, S.Pd
2923	9362	197311132002121001	ROHANDI, M.Pd
2939	9363	197311182008011005	AHMAD GAZALI, S.AG
2953	9364	197311232008011004	MHD YUSUP ANSORI, S.Pd.I
2969	9365	197311242000032005	ENCU FATRIATI, S.Pd
2985	9366	197311301999032006	MAMNUN, S.Pd
3028	9369	197312092008012003	JUJU JUMIATI, S.Pd
3044	9370	197312122007012016	LILIS SURYANI, S.Pd
3060	9371	197312182005012005	SITI ZAHARAH, S Ag
3074	9372	197312192005011004	HASANUDIN, S.H
3088	9373	197312232007012007	TATI NURHAYATI, S.Pd.I
3102	9374	197312252008011003	KHAIRUL LISMAN, S.Ag
3117	9375	197312252008012004	INDAH, S.Pd
3131	9376	197312282008012003	YANTI, S.Ag
4701	9377	197312302008012005	MARYANTI, S.Pd.SD
4702	9378	197401042008011002	BADRI, S.Pd.I
3178	9379	197401102008012006	KHUMAEIDAH, S.Ag
3193	9380	197401112008011004	MUSTAYA ARIP RAHMAN, S.Pd.SD
3209	9381	197401122008012006	ARROHMAH, S.Pd
3224	9382	197401132008012002	NENENG ZAHROTUNAQIYAH, S.Ag
3241	9383	197401141999032007	HERIYANTI, S.Pd
3257	9384	197401142008011003	SALIM, S.Pd
3274	9385	197401142008012003	EVA FATIMAH, S.Pd
3289	9386	197401221999032002	NANIK HAFIDAH, S.Pd
3306	9387	197401242008011003	EKO WARSO, S.Pd., M.Pd.
3321	9388	197401292008012009	SRI RAHAYU, S.Pd
3336	9389	197402012008012008	DEDEH KURNIASIH, S.Pd.SD
3697	9412	197404062014061001	SUHAENI, S.Pd
3714	9413	197404072007012007	SRI SUMIATI, S.Pd
3729	9414	197404072008012008	NANI ROHANI, S.Pd.I
3746	9415	197404082005011006	AHMAD FAHRUROZI, S Pd, M.Pd
3351	9390	197402122008011005	SARKANI, S.Pd.SD
14734	9391	197402151999071001	SUPADMA WIJAYA, S.Pd
3381	9392	197402212008012005	EFA SUSANTI, S.Pd. MM
3396	9393	197402222002122005	UMROH, S.Pd.I
3412	9394	197402272008012004	ENI NURAENI, S.Pd
3429	9395	197402281998031003	BAMBANG SUBAGYO, S.Pd
3446	9396	197403021999031004	JUMADI, S.Pd
3460	9397	197403022009022003	KURNAMAH, S.Pd
3475	9398	197403022014072002	SARI, S.Pd.I
3489	9399	197403042014061001	SULAEMAN, S.Pd.I
3505	9400	197403052014062002	UKTIAH, S.Pd.I
3520	9401	197403081999032003	PURIDAH, S.Pd
3537	9402	197403112007012009	HOIRIAH, S.Pd.SD
3554	9403	197403112008012006	ARNAH, S.Ag
3571	9404	197403161999031003	SURYANTO, S.Pd.SD
3587	9405	197403271999032004	SRI WIDIYANTI, S.Pd
3603	9406	197403272014062001	SITI HARYATI, S.Pd
3619	9407	197403292008012006	SUTRIYANAH, S.Ag
3634	9408	197404012008012017	CICIH MULTIASIH, S.Pd
4715	9409	197404022007011010	HASAN BASRI, S.Ag
3666	9410	197404022008012008	ANISUN, S.Pd
3680	9411	197404052007011016	RUSDI, S.Pd
3761	9416	197404082008012006	MUTAMANAH, S.AG
3777	9417	197404082014062002	SUHENI, S.Pd.SD
14735	9418	197404092008012006	TITIN WINARSIH, S.Ag, M.M
3808	9419	197404132008011009	SAEPUDIN, S.Pd.SD
3824	9420	197404132008012005	NURHASANAH, S.Pd
4721	9421	197404132014061001	HILMAN HIDAYAT FIRMANSYAH, SE
3854	9422	197404142007011016	AHMAD HAMBALI, S.Ag, M.Pd
3869	9423	197404142008012005	RAHMAWATI, S.Pd
3886	9424	197404142008012006	UGEN, S.Pd
3902	9425	197404152007012016	SUMENAH, S.Pd
3918	9426	197404202008012005	SUKRIAH, S.Pd
3934	9427	197404232008012002	RINA GINARSIH SUNDARI, S.Pd.SD
3949	9428	197404232008012003	ENCUM SUMARNI, S.Pd.I
3965	9429	197404252014061001	SLAMET, S.Pd
3981	9430	197404262014061001	AHMAD SAHRAWI, S.Pd
3996	9431	197404292000032002	ROMLAH, S.Pd
4012	9432	197404302008012003	RT.ENENG MUSYAROFAH, S.Pd.SD
4026	9433	197405012014061001	ABDUL HAKIM, S.Pd. SD
4042	9434	197405032008012005	HABIBAH, S.PD
4054	9435	197405041999032005	EVA HAJAROH, S.Pd
4069	9436	197405141999032009	NANI RUKMINI, S.Pd.SD
4084	9437	197405152014061003	DEDEN, S.Pd.I
4099	9438	197405252008011003	DARWIN, S.PD.I
14736	9439	197406012014071003	AHMAD SUJAIH, S.Pd. SD
4130	9440	197406032014062002	NENENG JUMAELIYAH, S,Pd
4146	9441	197406062008012012	MARYUNAH, S.Pd
707	9442	197406102005011010	NAPIUDIN, S.Pd
4176	9443	197406102007012009	MISNAH, S.Ag
4192	9444	197406122008011005	SUKANAN, S.Pd.I
4206	9445	197406141999031006	BAHRUL ULUM, S.Pd. M.Si
4222	9446	197406152007012007	BAI SAPINAH, S.Pd
4237	9447	197406172014061001	GUNANDAR, S.Kom
4252	9448	197406202008012006	AAN ROHAYATI, S.Pd
4266	9449	197406212008012010	MIMIN RUSMINI, S.Pd.SD
4280	9450	197406272014061001	GANDARA INPRESANO, S.Pd
4296	9451	197407032008012006	SITI NURLAELAH SUKARHAYATI, S.Ag
4311	9452	197407062007012013	SURIYA, S.Pd.i
4328	9453	197407062008011009	ABDUL GONI, S.Ag
4343	9454	197407072014072002	NURSYAMSIAH, S.Ag
4359	9455	197407082008012003	YAYAH NURASIAH, A.Ma
4373	9456	197407142008012007	SITI JAMILAH, S.Pd
4386	9457	197407142014062002	YUSRILAWATI, S.Pd. SD
4402	9458	197407162008012005	DARMAWATI, S.Pd.SD
4417	9459	197407162014062001	SUHELAWATI, S.Pd.SD
4434	9460	197407172008012010	SUGIYATI, S.Pd
4449	9461	197407212008012009	NINING YULIASIH, S.Pd
4464	9462	197407222007012004	MARNAH SRI MARYATI, S.Pd
4480	9463	197407232008011002	ROHMAN, A.Ma
4495	9464	197407252008012004	NANI NURSIDAH, S.Pd.SD
4511	9465	197407282000032005	HARLENI, S.Pd.SD
4528	9466	197407282007012007	YULIATI, S.Pd
4542	9467	197408022014072003	ATI NURHAYATI, S.Pd.SD
4558	9468	197408062007012011	SRI YUDIYANI, S.Pd
4574	9469	197408072014061001	ASMITA, S.Pd.I
4589	9470	197408081998032004	KUSWARDININGSIH, S.Pd.
4603	9471	197408092008012003	SRI RAHAYU RENANINGSIH, S.Pd.SD
718	9472	197408102010011007	ACHMAD MAULANA, S.Kom
734	9473	197408122014062002	OYAH ROHAYAH, S.Pd. SD
749	9474	197408142007012012	SITI HOLILAH, S.Ag
765	9475	197408152009022001	SITI HALIMAH, S.Pd
781	9476	197408162014072001	SRI LESTARI, S.Pd
796	9477	197408182008012004	SITI AMALIAH SYACHIRO, S.Pd
813	9478	197408182008012005	NENENG HASANAH, S.Pd.SD
844	9480	197408192014072002	NURUL JANAH, S.Pd.
860	9481	197408212008012003	TITIN SUHARYATI, S.Pd.I
876	9482	197408271999032003	SITI NURAENI, S.Pd
890	9483	197408282008012007	HASANAH NINGSIH, S.Ag
905	9484	197408292008012007	SUPRIYATIN, S.Pd.SD
919	9485	197408302008012004	RODIYAH, S.Pd.SD
933	9486	197408312008011002	NUR SAMSUL HADI, S.Ag
4618	9487	197409062002122003	MUTIAH, S.Pd.I
961	9488	197409102007012011	TETI HANDAYANI, S.Pd
975	9489	197409102010011006	BUHARI, S.Pd.SD
988	9490	197409112008011004	HASAN BASRI, S.AG, S.Pd, M.M
1004	9491	197409201999122001	SYAFRIMAWATI, S.Pd.SD
4620	9492	197409212009021001	WELLY SUSILO, A.Md
1031	9493	197409242007012009	BABAY NURBAYA, S.Pd
1043	9494	197409251999032003	SITI HANDAYANI, S.Pd
1059	9495	197410022008011002	BARA INDRAWAN, S.Pd.I
1075	9496	197410062006041011	NANANG KUSNADI, S.Pd
1089	9497	197410102008011006	SELAMET, S.Pd.I, MM
1105	9498	197410122000031002	AHMAD FARID, S.Pd.SD
1121	9499	197410142008011003	HARUN, S.Ag
1134	9500	197410152008011012	ABDUL GONI, S.Ag
1147	9501	197410162008012007	YULIYANTI, S.Pd.SD
1163	9502	197410172008012003	KASMI, SPd.I
1179	9503	197410282008012006	NETI YARNI, S.Pd
1193	9504	197411012014062001	ELI AMALIA, S.Pd
1207	9505	197411032008012002	MIRA, S.Pd
1221	9506	197411072014062001	ERNA TRIASTUTI, S,Pd
1237	9507	197411082008011005	JAHIDI, S.Pd
1253	9508	197411092008012006	SITI MUZAYYANAH, S.Pd.SD
1268	9509	197411122008012006	ROHMIATI, S.Pd
1283	9510	197411132008012003	MUASYAROH, S.Pd.SD
1296	9511	197411172008011003	AHMAD JUPI, S.Pd.I
1308	9512	197411252008012004	MIFTAKHUL JANAH, S.Pd.I
1324	9513	197411262007012008	TETI MULYAWATI, A.Ma
1338	9514	197411302008011002	SULKI, S.Ag
1354	9515	197411302008012004	NURHAMAH, S.Pd.SD
1368	9516	197412062007012007	MAMAH NUROHMAH, S.Pd
1383	9517	197412082014061001	DEDE NURSAMSAH, S.Pd. SD
1399	9518	197412112008011009	SETIAWANSYAH, S.Ag
1415	9519	197412122008012004	MAMAH HOTIMAH, S.Ag
1430	9520	197412141999031003	SUKARNO, S..Pd., M.Pd
1446	9521	197412142008012006	ERNA YUSNIAR, S.Pd.SD
1461	9522	197412152002122005	ROKIAH, S.Pd
1491	9524	197412172003122004	AMALIYAH, S.Pd
1505	9525	197412252008012006	NARMA WASNI SINAGA, S.Pd
1521	9526	197412272000032005	DINA PITA JAYANTI, S.Pd
1536	9527	197501012007012020	HARTATI, S.Pd
1550	9528	197501032008012008	MARDIAH, A.Ma
1564	9529	197501052014061001	AMBIN, S.Pd
1579	9530	197501072005012006	SUMANTRIYAH, S.Pd.SD
1593	9531	197501082008012007	MULIYANINGSIH, S.Pd.I
1609	9532	197501082014062002	SUBIAH, S.Pd
1623	9533	197501101998032003	DIDA JURAIDAH, S.Pd
1654	9535	197501132008012004	ELPIYAH, S.Pd
1669	9536	197501192008011004	RUDI HARTONO, M.Pd
1685	9537	197501192008012002	Hj. WATI HASNAWATI, S.Pd .I
1700	9538	197501262007012004	IIS KOMARIAH, S.PD.I
1716	9539	197502012008012011	SITI SOPA, S.Ag
1744	9541	197502022014062001	DEWI AJENG, A.Ma
1760	9542	197502042008012003	NURLAELA, S.AG
1775	9543	197502052008011010	SUPRIYADI, S.S
1789	9544	197502052014061001	DIDIN AMIN NURDIN, S.Pd.SD
1804	9545	197502062014062001	NURHASANAH, S.Pd
1818	9546	197502092014062002	SITI NURHAYATI, S.Pd.Kn
1847	9548	197502122003122005	IDA ROYANI, S.Pd
1863	9549	197502142008011005	RAHMATUN, S.Pd.I
1878	9550	197502142008012003	UYOH MASRUROH, S.Pd.SD
1893	9551	197502142014062001	RIMA ROSLYANA, S.Pd
4642	9552	197502152014062001	LILIS HERMAWATI, A.Ma.Pd
1924	9553	197502201999032004	MELFA JOHANA SUHARTI, S.Pd.SD
1939	9554	197502232008012004	ADE HOTIMAH, S.Pd
1955	9555	197502272014072001	SITI ROSITA, S.Pd.SD
1999	9558	197503091999032002	AYAT PUTIHAT, S.Pd
14737	16144	199406122025211101	WIDYANA CANDRA SAPUTRA
2013	9559	197503092008011005	SUHENDAR, S.Pd.SD
2029	9560	197503102014062001	AKA, S.Pd
2045	9561	197503131999032005	INDAH RAHAYU DEWI, S.Pd
2060	9562	197503182010011008	RASIYAN, SE
2075	9563	197503202008011003	SAMSUDIN, S.Pd.I
2090	9564	197503232008012023	NURHASANAH, S.Pd.SD
2105	9565	197503232014071002	RATUSI, S.Pd.SD
2118	9566	197503262009022001	SUSSIANI, S.Pd
2135	9567	197504032008011005	RUSMIN SY, S.Pd.I
2151	9568	197504062005012005	HILWIYAH, S.Pd
2166	9569	197504102008011008	ENDANG, S.Pd.I
2182	9570	197504122008012008	SITI KHODIJAH, S.Pd
4657	9571	197504192008012004	YULIYASIH, S.Pd.SD
2215	9572	197504192008012005	SAPTINAH SITI NURHASANAH, A.Ma.Pd.SD
2230	9573	197504202000032003	LIA ROSALINA, S.Pd.SD
2245	9574	197504262014061001	MUHAMAD ANAS WAHYUDIN, S.Pd.SD
2260	9575	197505041999032005	MELIYANI, S.Pd
2276	9576	197505042006042007	RINA YULIANA, S.Pd.SD
2292	9577	197505052014061003	ABDULLAH, S.Pd.I
2307	9578	197505072008012004	MURSIDAH, S.Pd
2323	9579	197505072008012006	DIAN KARTIKASARI, S.Pd.
2339	9580	197505082014061002	JAMHURI, S.Pd.I
2355	9581	197505102008012010	WIDIYASTUTI, S.Pd
2372	9582	197505152008011008	JARKASIH, S.Pd.SD
2388	9583	197505152014062002	SITI KHULAYAH, S.Pd.I
2404	9584	197505152014072002	NURLAILAH, S.Pd
2419	9585	197505161998032003	ENONG LATIPAH, S.Pd.SD.
2434	9586	197505172014062002	SITI SOPIAH, S.Pd.SD
2449	9587	197505202008012017	RETNO DYAH ARTATI, S.PD.I
2466	9588	197505252008011011	AHMAD FUADI, S.Pd
2482	9589	197505272008012007	ROSMIATI, S.Pd SD
14738	9590	197505292007012010	EEM SRI PRIHAYATIN, S.Pd
2513	9591	197505292007012027	ERNI YULIANI, S.Ag
2545	9593	197506032014062002	YENI HERMIATI, S.Pd.SD
2560	9594	197506052007012017	SITI NURAESAH, S.Pd.I
2574	9595	197506062014062001	EKA ROHMATIKA, S.Pd.
2588	9596	197506102014062002	ROSMIYATI, ST
14739	9597	197506112008012011	NENENG NURASIAH, S.Pd
2631	9599	197506121999032004	ETIN SUHARTI, S.Pd.SD
2645	9600	197506142008012005	TATI YULIATI, S.Ag
2676	9602	197506222008011006	LUJEN, S.Ag
2692	9603	197506242014062001	NURAENI, A.Ma
2707	9604	197506262006041011	UNANG RIYADI, S.Si
2722	9605	197506262008012005	HANI HARYANI, S.Pd.SD
2752	9607	197506282014062002	IDA FARIDA, S.Pd
2766	9608	197506292009022001	ANASTASIA ENI HARTATI, S.Pd
2783	9609	197506301999032010	YULIATI, S.Pd
2799	9610	197507042010011012	SAMAWI, S.Pd.SD
4680	9611	197507042014061002	JON FAIZAR, A.Ma.Pd.SD
3179	9635	197508162003122008	SUMARTINI, S.Pd
3194	9636	197508172009022004	URSIH MASWATI, S.Pd.I
2844	9613	197507052008012011	ROMLAH, S.Pd.SD
2860	9614	197507092014071001	HILMI, SE
2876	9615	197507122002122005	ROPILAH, S.Ag
2893	9616	197507132007012010	JUJU KURNI, S.Pd.
2910	9617	197507152002122008	MASYULYANI, S.Ag
2924	9618	197507152008012015	WIWIK TAOFIQOH, S.Pd
2940	9619	197507162014061001	GEDE JULIYANTO, S.Pd
2954	9620	197507172008011006	WAWAN KURNIAWAN, S.Pd
2970	9621	197507202014061001	A RUYAT EFENDI, S.Ag
2986	9622	197507242008012007	HADIJAH, M.Pd
3001	9623	197507242014071001	AKHMAD BAYU KURNIAWAN, S.E.
3013	9624	197507272008012006	SA`ADAH, S.Pd.SD
3029	9625	197507272008012007	ADE, S.Pd.SD
3045	9626	197508012007012009	IYUS RAHMAWATI, S.Pd
3061	9627	197508062008012005	HERNAWATI, S.Pd
3075	9628	197508092008012004	ENTIN SUPRIYATIN, S.Pd.I, MM.
14740	9629	197508101999032005	YUYUN NUR UYUNI, S.Pd
3103	9630	197508102008011007	SYAHRONI, S.Pd
3118	9631	197508102008012014	LESTARI EKOWATI, S.Pd
3132	9632	197508102008012015	AHADIYAH WALUYATI, S.Ag
3148	9633	197508112008012006	MURNAH, S.Pd.I, S.Pd
3163	9634	197508132008012007	MULYATI, S.Pd.I
3210	9637	197508172010012005	AINIYAH, S.Pd
3225	9638	197508211998032002	SUSI ELIN HERLINA, S.Pd.SD
3242	9639	197508212008011005	AHMAD UBED BADRUDIN, S.Pd.I
3258	9640	197508232010012005	MARYUHA, S.Pd.SD
3275	9641	197508242008012009	TETI SUWANTI, S.Pd
3290	9642	197508252008012006	AMALIYAH, S.Pd
3307	9643	197508281999032002	NENI HANDAYANI, S.Pd.SD
3322	9644	197509012014062001	SAMDIAH, S.Pd
3337	9645	197509042014072002	DESI ARUMSARI, S.Pd.
3352	9646	197509062014072001	NUR ROMLAH, S.Pd
3367	9647	197509072008012007	NURHAYATI, S.Pd
3382	9648	197509082007012011	UUN HASANAH, S.Pd.
3397	9649	197509092008012008	NURSANI, S.Ag
3413	9650	197509102008012004	RIMYANI, S.Pd.SD
3430	9651	197509112008011008	HADI SUSANTO, S.Pd
3447	9652	197509122002122004	SITI AMINAH, S.Pd.SD
3461	9653	197509142010012005	ENI PAMUNGKAS, S.Pd.SD
3476	9654	197509162008012005	JUMHARIYATUL ALAWIYAH, S.Pd.I
3490	9655	197509212008011003	ABDUL FATAH FURQON, S.Ag.MM
3506	9656	197509222014062001	NURJANAH, S.Ag
3521	9657	197509232014061002	ASEP SEPNI LASTIA, A.Ma
3538	9658	197509242008012006	ROHANI, S.Pd
3555	9659	197509251999032006	SETIAWATI, S.Pd
3572	9660	197509281999032003	EVI SUSILOWATI, S.Pd
3588	9661	197509292008011010	MUHAMAD EL FURQON, S.Pd.I
3604	9662	197510012008011004	MUZNI, S.Pd.I
3620	9663	197510032008012007	SRI PUDIYETI, A.MA
3635	9664	197510091999032003	RUNIK ERNAWATI, S.Pd.SD
3667	9666	197510102014062001	MUKTI HARTANI, S.Pd.Bio
3681	9667	197510122014062001	MARNIAH, S.Pd.I
3698	9668	197510171999032003	SUSI BUDIASTUTI, S.Pd
3715	9669	197510182008012006	NURIAH, S.Ag
14741	16145	199409152025211073	RANGGA SAPUTRA
3730	9670	197510182010012010	PUJILESTARI, S.Pd. SD
3747	9671	197510242008012005	DJUMRIAHWATI, S.Ag
3762	9672	197510282008012008	HERNAWATI, S.Pd
3778	9673	197511032008012006	LINA MARLINA, S.Pd.SD
3793	9674	197511041999032004	NUR KHIKMAH, S.Pd.SD
3809	9675	197511081999031003	DRAJAT SANTOSA, S.Pd
3825	9676	197511122007012015	BADROH, S.Pd.SD
3839	9677	197511132008012007	MUSLIHAH, S.Pd
3855	9678	197511142014072001	IYAH SADIYAH, S.Sos
3870	9679	197511152008012007	DARSIH DAYDA, S.Pd. I
3887	9680	197511212008012005	ELLA NURLAELAH, S.Pd.I
3903	9681	197511222003122006	ANI SETIAWATI, S.Pd
3919	9682	197511222007011003	ANAN SUTIAWAN, S.Pd.I
3935	9683	197511242008012004	SUMARNI, S.Ag
3950	9684	197511252008011004	RAHMAT HIDAYAT, S.Ag
3966	9685	197511302008012005	YOYOH HUSNAENI, S.Pd.SD
3982	9686	197512021999031003	MASKAN, S.Pd
3997	9687	197512022008012016	SRI KADARWATI, S.Pd
4013	9688	197512062008012012	NURLAELA SARI, S.Pd.I
4027	9689	197512122008012007	DESRIZA EKA PUTRI, S.Ag
4730	9690	197512152010012003	MIKE LISTIAWASIH, S.IP
4055	9691	197512162008012002	NURAENI, S.Pd.I
4070	9692	197512222010012002	RANTI WIDHIHASTUTI, S.S
4403	9714	197602212008012005	ISMARIYAM, S.Pd
4418	9715	197602232007012006	SUMIYATI, S.Pd
4435	9716	197602272014061001	ACHMAD SYAEFUL RACHMAN, S.Pd.SD
4100	9694	197512292005012009	NURJANAH, S.Pd
4115	9695	197601042011011001	TIRTA GUNA PRAJA, S.Pd
4131	9696	197601052008012006	BAHRIAH, S.Ag, S.Pd
4738	9697	197601062014062001	NURJANAH, S.Pd
4161	9698	197601112012121002	M. NANANG SURYANA, S.Ag
4177	9699	197601142002121005	AKHMAD GOJALI, S.Pd.I
4193	9700	197601162008012002	SITI NURHASANAH, S.Pd.SD
4207	9701	197601192008012004	MASWAH, S.Pd.SD
4238	9703	197601232008012002	SUHRIYAH, S.Pd.I
4253	9704	197601292008012007	YUANA KARTIKA DEWI, M.Pd
4267	9705	197602012008012011	MIMI MIFTAHUL JANNAH, S.Pd.SD
4297	9707	197602101999031003	YUDI NURSAPYUDIN, S.Pd.SD, M.Pd
4312	9708	197602142008012009	DUROTUN NAPISAH, S.Pd
4329	9709	197602161999072001	NONSARI ZAINAL BADRI, S.Pd.SD
4344	9710	197602172008011008	MARHADI, S.Pd.I
4360	9711	197602172008011009	ARIF RAKHMAN, S.Pd
4374	9712	197602172008012008	SUHATI, S.Pd.I
4387	9713	197602192006042014	SITI SAPINATUN NAJAH, S.Pd.I
4450	9717	197602282014062001	ERNI YULASTRI, S.Pd
4465	9718	197603011999032005	ENY SAYEKTI, S.Pd
4481	9719	197603022014072001	IIP IPATILLAH, S.Pd
4496	9720	197603062008012011	SITI NURJANAH, S.AG
4512	9721	197603082007012009	SURATMI, S.Pd.
4529	9722	197603082014061001	KURNIADIN, S.Pd.I
4543	9723	197603102008012007	NENENG SITI FATMAWATI, S.Pd
4559	9724	197603112008012007	RATNAH, S.Pd
4575	9725	197603112008012008	TINI SUMARTINI, S.Pd.I
4590	9726	197603142007011010	MAHMUDIN, S.Pd.I
4604	9727	197603142014061001	MASRIK, S.Pd.SD
719	9728	197603152014062002	EVI RISNAWATI, S.Pd.SD
735	9729	197603181999031005	SALMAN, S.Pd
750	9730	197603202008011007	KUSNADI, S.Pd
766	9731	197603221999032006	IIN RAMAWATI, S.Pd.SD
782	9732	197603242008012009	EKA MELIA, S.Sos.S.Pd
797	9733	197603272008012006	NURHASANAH, S. Pd
814	9734	197603282008012011	DALILAH, S.Pd
830	9735	197603282009022003	FITRY ARIFIYANTI, ST
845	9736	197604062008011006	AHMAD JAENUDIN, S.Pd.I, M.SI
861	9737	197604062008012007	SOBRIYAH AMELIA, S.Pd
4614	9738	197604062014061001	ABDUS SYUKUR, A.Md
891	9739	197604112008012009	NUNUNG ROBIATI AKHIRIAH, S.Pd
906	9740	197604152008012009	SITI WARDAH, S.Pd
920	9741	197604152014061001	ROHYADI, S.Pd.I
934	9742	197604152014062002	NURMAWATI, S.Pd.I
947	9743	197604182008012003	YUYUN SURYANI, S.Pd.SD
976	9745	197604192008012004	MUTIAH, S.PD.I
989	9746	197604222014061001	SIROJUDIN, S.Pd.I
1005	9747	197604241999032006	MASTUNAH, S.Pd
1020	9748	197604242014071002	SUBAN SALIM, SH
1032	9749	197605022008011008	EPEN SUPENDI, S.Pd
1044	9750	197605042008012012	NUR FARIDA, S.Ag
1060	9751	197605102008011011	BAHRUL ULUM, S.Pd.I
1076	9752	197605102010012002	ELIS SURYATI, S.Pd.SD
1090	9753	197605122007012007	YAYAH ABIDAH, S.PD.I
1106	9754	197605132008011004	YUSUP KUSTIAWAN, S.Pd
1122	9755	197605142014061001	DADANG KURNIADI, S.Pd
1135	9756	197605162008012011	NUNUNG NURHAYATI, S.Pd I
1148	9757	197605212008012005	RISTIN NOFITA, S.Pd
1164	9758	197605212011012001	SUHAETI, S.Pd
1180	9759	197605242008011005	TOHIRUDIN, S.Pd.I
1194	9760	197605252008012010	HIKMAH, S.Pd
1208	9761	197605252014061002	SUNARJA, S.Pd
1222	9762	197605282014071002	WAHYONO HADIWIBOWO, A.Ma.Pd.SD
1238	9763	197606012014062001	NGESTIOWATI, S.Pd
1254	9764	197606042008012011	HERIYANTI, A.Ma,Pd
1269	9765	197606042014061002	UCI SANUSI, S.Pd.I
1284	9766	197606062008012021	NURYATI, S.Pd.SD
1325	9769	197606112008012010	TUTI ALAWIYAH, S.Pd
1339	9770	197606122008012010	RATNAWATI, S.Pd.I
1355	9771	197606142008011011	YAMAN YODASWARA, S.Pd
1369	9772	197606162014062002	YEYEN HERAWATI, S.Ag
1384	9773	197606222007012005	NENENG KOMARIAH, S.Pd
1416	9775	197606292008012009	YENI ROJFIANI KUSUMA, S.Pd
1431	9776	197606302007012014	YANTI YULIANTI, S.Pd
1447	9777	197607012008012003	SOPRIAH, A.MA
1462	9778	197607032007012015	SITI ROHILATUL HAMIDAH, S.P.d
1477	9779	197607062008012013	NURLAILAH, S.Pd.I
1492	9780	197607062014061001	MOHAMAD RAUP, S.Pd.I
1506	9781	197607122010012008	MERI SUHERTI, S.Pd
1537	9783	197607132008012006	SITI PATIMAH, S.Pd
1551	9784	197607142014062001	SITI UMIYATINI, S.Pd.SD
1565	9785	197607152008012009	HAMIDAH, S.Pd
1580	9786	197607152014062001	EKAWATI, S.Pd
1594	9787	197607162008012012	ROHMAH, S.Pd.I
1610	9788	197607162014062005	ASAROH, S.Pd.I
1624	9789	197607172007012016	HAPSAH, S.Ag
1639	9790	197607201999031006	UDI SUPRI YADI, S.Pd
1686	9793	197607272007011007	SAMHURI, S.Ag
1701	9794	197608062010011007	RAKHMAT ISBAMBANG, S.Pd
1717	9795	197608122009022006	IDA SUAIDAH, S.Pd
1731	9796	197608132014062002	INA IRYANI, S.Pd
1745	9797	197608141999031004	AAN MADSUNI, S.Pd
1761	9798	197608152014061001	ALEK YUSTIKA, S.Pd
1776	9799	197608162008011014	NURUL HUDA, S.Pd
14742	9800	197608172007012012	NURHAMAH, S.Pd.I, PGSD
1805	9801	197608182008012013	ISMAWATI, S.Pd.SD
14743	9802	197608202014071002	RUSTAM NAWAWI
1832	9803	197608232008012008	SUMIATI RAVIKA DEWI, S.Pd.SD
1848	9804	197608282008012017	SRI WIDHIANI, S.Pd.SD
1864	9805	197608282008012018	SITI HAPIPAH SARIPAH, S.Pd.I
1879	9806	197608282014061001	AGUS SOPIAN, S.Pd.SD
1894	9807	197608282014062002	LAELAH FITRIYATI, S.Pd.SD
1908	9808	197608302008012007	ST AMSANI, S.Pd.I
1925	9809	197608302010012002	ESTER SUSANTI, S.Pd.SD
1940	9810	197608312007011005	MAHMUDIN, S.AG
1956	9811	197608312007012006	RIKA QORIATUL HASANAH, S.Pd
1970	9812	197609022014062001	ELI SUSILAWATI, S.Pd.SD
1986	9813	197609042007011013	ENDI SUGIMAN, S.Pd.SD
2000	9814	197609082008011008	ARSUDIN, S.Pd
2014	9815	197609082008011009	MARYADI, S.Pd
2030	9816	197609102014061001	ISLAHUDIN, S.Pd
2046	9817	197609122008012012	AILIAH, S.Pd
2076	9819	197609122014062002	SARIPAH ADAWIYAH, S.Pd
2091	9820	197609142008011004	MADLUDIN, S.Pd.SD
4654	9821	197609162010011008	NISMAN HALIM, S.Sos., MM
2119	9822	197609172005011006	KHAERUDDIN, S.Pd
2136	9823	197609182008011006	HIDAYAT, S.Ag
2152	9824	197609182008011007	LOMRI, S.Ag
2167	9825	197609202008012004	ELA HAYATI, S.Pd
2183	9826	197609222008011005	HAERUL BAHRI, S.Ag
17668	17598	198705282025212075	FAUZYAH
2199	9827	197609242007012014	FITRIZA, S.Pd
2389	9839	197611072009022002	NOVI HANDAYANINGRUM, S.Pd
2405	9840	197611092008011002	MOHAMAD NOPIANTO, S.Pd.
2420	9841	197611112007011007	TOHIDDIN, A.Ma
2435	9842	197611122014072001	ASMA, S. Pd
2450	9843	197611142011012001	LINA PEMILASARI, S.Pd
2467	9844	197611192008012001	EEN HANIFAH, S.Pd.I
14744	16146	199711132025212050	AYU ISLAMIATI MULYARDI
2246	9830	197609272008011003	MASUM, S.Pd.I
2261	9831	197610092014062001	ROHENI, S.Pd.SD
2277	9832	197610192000122001	TIMING MERAWATI, S.Pd
2293	9833	197610232014072001	TATI SETIAWATI, S.Pd.SD
2308	9834	197610242007012006	ANI PERBATASARI, S.Pd
2324	9835	197610282008011004	YAYAT SUPRIATNA, S.Pd.SD
2340	9836	197611042008011003	NASRUDIN, S.Ag, MA
2356	9837	197611052014062001	MULYANAH, S.Pd.SD
2373	9838	197611052014062002	SITI HOLIKAH, S.Pd.SD
14745	16147	199409162025211072	KURNIAWAN ALMESION PUTTILEIHALAT
2483	9845	197611222005011006	KUSNANDAR, S.Pd.I
2499	9846	197611231999031005	SUPRIADI, S.Pd.SD
2514	9847	197611251999032004	IIN FITRIANI, SPd
2530	9848	197612012008011006	ALI NURJEN, S.Ag, MM
2546	9849	197612021999032003	EMUN MUNAWAROH, S.Pd
2561	9850	197612022010012004	HILDHAH, S.Kom
14746	9851	197612032008012003	SITI TSUROYA, S.Pd
2603	9853	197612051999032003	DEWI UTARI, S.Pd.SD
2632	9855	197612122008011011	MUHDI, S.Pd
2646	9856	197612122014062002	EMUN MUNIAH, S.Pd.I
2661	9857	197612162008012005	TUTI ALAWIYAH, S.Ag
2677	9858	197612222007012024	IRYANI, S.Pd
4674	9859	197612232007011004	AHMAD ZAENI MAHDI, S.PD
3014	9880	197702062007012002	MILA KARMILA, SH, M.Pd
3682	9923	197705032008012009	JUHAEROH, S.Pd.I
4675	9860	197612242008012003	SUSILAWATI, S.PD
2723	9861	197612242009032004	KRISTIANI, S.Pd
2739	9862	197612282007012015	DENOK ASMORO, S.Pd
2753	9863	197612301999032002	DESI NURAENI, M.Pd
2767	9864	197612312011012002	SITI ASURO, S.Pd.I
14747	9865	197701052007012010	MASRIYATI, S.Ag
2800	9866	197701052008012010	SITI KHANIFAH, S.Pd.SD
2814	9867	197701052008012011	SUHARTI, S.Pd
2829	9868	197701082014061001	BAY MAHDI, S.Pd.I
2845	9869	197701132014062001	IDA ARIANTI, S.Sos.
2861	9870	197701162008011003	PUJIONO, S.Pd.SD
2877	9871	197701162008012015	DEWI SARININGSIH, S.Pd
2894	9872	197701172008012006	SYARIFAH MALIHA, S.Pd
2911	9873	197701212009021002	INDRIYANTO TERTIGROHO, A.Ma
2925	9874	197701252010041001	YANWAR SAFARI, S.Pd
2941	9875	197701292014062001	RATNA KOMARAWATI, S.Pd
2955	9876	197701302008012005	EUIS MARTINIGSIH, S.PD
2971	9877	197702022007012009	SITI AISYAH, S.Pd
3002	9879	197702052007012012	SULASTRI, S.Pd.SD
3951	9940	197705222011012002	ELI NURYATI, A.Ma
3062	9883	197702142008012002	FEBRA HESTI, S.Pd
3076	9884	197702152014072002	SRI JAETUNI, S.Pd.SD
3089	9885	197702162014062002	ATIN UNGSU SUPRIATIN, A.Ma
3104	9886	197702172008012006	MARPUAH, S.Ag
3119	9887	197702172008012007	SUHAENI, S.Pd.
3133	9888	197702282006042007	IRMA YUNIAR, S.Pd.I
3164	9890	197703022010012007	MUNAWATI, S.Pd
3180	9891	197703092008012006	HENNY HERAWATI, S.Pd
3195	9892	197703152002122009	NURAENUN, S.Pd. M.Pd
3211	9893	197703162014062003	MARITA KUSTIAWATI, S.Pd. SD
3226	9894	197703172014062002	NANI MARYANI, S.Pd.SD
3243	9895	197703202005012004	DIANA, S.Pd
3259	9896	197703202008012008	TUTI ALAWIYAH, S.Pd
3276	9897	197703232011011002	MATLAI, S.Pd.SD
3291	9898	197703282008012008	RATNA SARI, S.Pd
4705	9899	197704012014061001	ABDUL ROHMAN, A.Ma.Pd
8626	9900	197704052008011008	CUCU SYAEFULLAH, S.Pd.I
3353	9902	197704062014062003	ST SAODAH, S.Pd. SD
9973	9903	197704072009021003	ADI WIJAYA, S.Pd
3383	9904	197704072012122001	MUNAWAROH SUCIWATI, S.Pd.SD
3398	9905	197704082008011005	DEDE SAHRUDIN, S.Pd
3414	9906	197704092008012009	ASMUNAH, S.Pd.I
3431	9907	197704122014071001	SUNARYO, ST
3448	9908	197704132008012004	HAMIDAH, S.Pd.SD
3462	9909	197704142014062003	NIMAH, S.Pd.I
3491	9911	197704172000032002	TINI SUHARTINI, S.Pd.SD
3507	9912	197704202009022001	NURHAYANI, S.Pd.I
3522	9913	197704202011012001	PUTIK NUSAINDAH, S.Pd.SD
3539	9914	197704232014061002	AHMAD SUBA`IH, S.Pd. SD
3556	9915	197704242008012013	RUSMIYATI, A.MA.PD
3573	9916	197704262014061001	ENDI SURYADI, S.Ag
3589	9917	197704272007012007	EKA SUARTININGSIH, S.Pd.SD
3605	9918	197704272009021002	JURIADI, S.Pd. M.Pd
3621	9919	197704272010011006	MUHAMAD RONY, S.Pd
3652	9921	197705032002122009	MULYANAH, S.Pd.SD
14748	9922	197705032006042006	TRI MEILIYANTI, S.Pd.I
3699	9924	197705032010011011	AKHMAD YUSWENDI, S.Pd.SD
3716	9925	197705042008011008	AHMAD SOPIAN SARI, ST. S.Pd
3731	9926	197705082002121007	SUKROWARDI, S.Ag
3748	9927	197705092007012011	SUMIARTA SIBAGARIANG, S.Pd
3763	9928	197705092014062002	ENI RAHAYU, S.Pd. SD
3779	9929	197705102006042010	SURYA, S.Pd.SD
3794	9930	197705112008012007	SOLEHA, S.Pd.I
3810	9931	197705112010012004	SITI CHOLILAH, S.Pd
3826	9932	197705132011012002	ENENG SUPRAPTI, S.Pd
3840	9933	197705142014072002	YAYAH FAUZIYAH, A.Ma
3871	9935	197705162014061001	SUARDI, S.Pd
3888	9936	197705172010011008	HUJENI, S.Pd.SD
3904	9937	197705202006042008	HARBA NURHASANAH, S Si
3920	9938	197705202008012009	SUHAEBAH, A.MA.PD
3936	9939	197705212007012013	AMBAR TUGI WAHYUNIATI, S.Pd
14749	16148	199410302025211076	WILDAN RAHAYU
3983	9942	197705252008012014	DINI MAHDAYANI, S.Pd.SD
3998	9943	197705272007012006	LINA KARMILA, S.Pd
4014	9944	197705272014072001	MARYANTI, S.Pd.I
4028	9945	197705302014061001	ASLI, S,Pd.SD
4043	9946	197706032008011008	DANI MULYANI, S.Pd.I
4085	9949	197706062008012014	SITI HALIMAH, S.Pd
4101	9950	197706092008012009	R. ERNI KURNIA DEWI WANGSANEGARA, S.Pd
4116	9951	197706092010011012	NIRWANTO, S.Pd
4132	9952	197706092014062001	SUSILAWANI, S.Pd.SD
4162	9954	197706112008012006	LINA HERAWATI, S.Pd
4178	9955	197706122008012013	RATU SALMIAH, S.Pd.SD
4194	9956	197706142007012009	NAWAH, S.PD SD
4208	9957	197706142008012012	ISEU SUSANTI, S.PD.I
4224	9958	197706152007012011	LILIS HANDAYATI, S.Pd
4239	9959	197706152008012014	ROHIMAH, S.Pd.SD
4254	9960	197706182014062001	SITI YOHANAH, S.Pd
4268	9961	197706192010012008	DEWI ROSALINA, S.Kom
4282	9962	197706202008012010	ELANAH, S.Pd
4298	9963	197706212007012008	HAMNAH, S.Pd
4313	9964	197706212014061001	JUNAEDI ATMAWIJAYA, S.Pd.SD
4330	9965	197706232014072001	LENNY WINDANINGSIH, S.Sos
4345	9966	197706302014062002	PATIMAH, S.Pd.SD
4361	9967	197707012014072002	SITI HINDUN, S.Pd.I
4375	9968	197707052008012011	SOBRIYAH, S.Pd
14750	16149	199412052025211077	SUDRAJAT
4404	9970	197707062002122004	LINDA, S.Pd
4419	9971	197707062008012013	SUMARNI, S.Pd.I
4436	9972	197707072005011017	M KUDSI, S.Pd.I
4451	9973	197707092008012007	IIS, S.Pd.I. M.Pd
4466	9974	197707102014071001	DEDI NURAEN, S.Pd.SD
4482	9975	197707132011011001	SUHENDI, S.Pd
4497	9976	197707142014062001	SRI MULYATI, S.Pd.SD
4530	9978	197707152014062001	NURSITI, S.Pd.SD
4544	9979	197707162008012010	SA`ADAH, S.Pd
4560	9980	197707202005012018	YULIANI RISADIAH, S,Pd
4576	9981	197707202007012014	NENENG HERNAWATI, S.Pd
4591	9982	197707202014062001	MARFUATUN, S.Pd
4605	9983	197707222008012013	NENENG FAUZIAH, S.Pd.SD
736	9985	197707252008012006	SITI KHOIROH, S.Ag, S.Pd
14751	9986	197707252008012008	RATNA MULYATI, S.Pd
767	9987	197707282014082001	RAHMAWATI, S.Pd.I
783	9988	197707302008012007	KHAERUL BARIYAH, S.Pd.I
815	9990	197708022010012006	ENENG ROSMINI, S.Pd.SD
831	9991	197708052008012009	NENENG RATNANINGSIH, S.Pd.SD
846	9992	197708062007012009	AMINAH, S.Pd.SD
862	9993	197708072014062001	NENG RIKA DIANI KAMELIA, S.Si
892	9995	197708112008012008	KHODIJAH, S.Pd
907	9996	197708122007012009	AMALIA, S.Pd
921	9997	197708162005012003	MASFUFAH, S.Pd.I
14752	16150	199412222025211083	MUHAMAD IQBAL
935	9998	197708182008012011	RUKANAH, S.Pd
948	9999	197708182014062002	NANI KURNIASIH, S.Pd
962	10000	197708192008012007	DIAN SUCIATI, S.Pd.SD
977	10001	197708202008012008	YUYUN YUHANAH, S.Pd.SD
990	10002	197708202008012009	SITI JAJAH JAHROTUN NUPUS, S.Pd.SD
1006	10003	197708212014061002	OJI, A.Ma
1021	10004	197708232006042005	KOMARIAH, S.Pd
1033	10005	197708232008011007	ROHIMAT, S.Pd
1045	10006	197708252008012006	LATIPAH, S.PD.SD
1077	10008	197708282014062001	HASLIMAH, S.Pd SD
1091	10009	197708292006042007	LASMININGSIH, S.Pd.SD
1107	10010	197708312008012008	SITI NURHASANAH, S.AG
1123	10011	197709012014062001	SUSILAWATI, S.Pd.I
1136	10012	197709032008012006	MUTIARAH, S.AG
1149	10013	197709062014062001	SAIDAH ALAWIYAH, S.P.d.I
1165	10014	197709072008012005	SITI ALIYAH, S.Pd
1181	10015	197709082008012009	ISMAWATI, S.Ag
1195	10016	197709092008012011	SITI JULEHA, S.Ag
1209	10017	197709112008012006	RITA FITRIANAH, S.Pd.SD
1223	10018	197709132014062001	EMA RAHAYU, S.Pd. I
1239	10019	197709142008012009	MAYYASROH, S.Pd
1255	10020	197709152014062001	FITRI IRAWATI, S.Ag
1270	10021	197709212014061001	AKHMAD JAINUDIN, S.Pd. SD
1310	10024	197709292008012009	ELI NURLIASARI, S.Pd.SD
14753	10025	197709292008012010	TIYANAH, S.Pd.SD
1340	10026	197710052010012006	SUHAYATI, S.Pd.I
1356	10027	197710082008012010	ETI, S.Pd
1370	10028	197710092008012010	ADE HENI SUNDARI, S.Pd.SD
1385	10029	197710102008012010	SUMIYANTI, S.Pd
2120	10078	197802272008011003	JAMALUDIN, S.Pd
2137	10079	197802282014062001	HERNA YUNITA, S.Pd
1401	10030	197710102010011019	SUGIARTO, S.Pd
1417	10031	197710122008012008	HENI SUHENI, S.Pd.I
1432	10032	197710182008012011	ELLYA MUFAROHA, S.Pd
1448	10033	197710182008012012	UJIAWATI, S.Ag
1463	10034	197710252014062001	RITA NURCAHYA, S.Pd.
1478	10035	197710262008012006	OMIH SUMANTRI, S.Pd
1493	10036	197710282008012013	EVIRIA, S.Pd
1507	10037	197711012008012004	DAROYAH, S.Pd.SD
1523	10038	197711012008012005	DAHLIA KUSUMAWATY, S.Pd I
1538	10039	197711042008012006	ZAHROTUL HAYATI, S.Pd
1552	10040	197711042014062001	YANTI PIDIYANTI,  S.Pd
1566	10041	197711052014072002	HARYATI, S.Pd.SD
1581	10042	197711082008012005	SUPIATI, S.Pd.I
1595	10043	197711122008012011	EVI SUMANTI, S.Pd
1611	10044	197711162008011005	ABDUL ROJAK, S.Ag
1625	10045	197711172005011004	AHMAD DASUKI, S.Pd
1640	10046	197711202008012007	NURTATI, S.Pd
1655	10047	197711282014061001	HENDRI SUHENDRI, S.Pd. I
1671	10048	197712012014061001	DIDY HIDAYATULLAH, S.Pd
17992	17922	198606122025211112	ANSORI
1687	10049	197712072010012002	SRI PAMUNGKAS, S.Pd
1702	10050	197712092009032002	URAY DESSY LESTARI, S.Pd
1718	10051	197712162011012001	FITRI AMALIAH, S.Pd.SD
14754	10081	197803042008011008	GUNAWAN
2184	10082	197803042008012008	SUMIYATI, S.Pd.SD
2200	10083	197803052007012012	KHUSNUL KHOTIMAH, S.Pd.I
2216	10084	197803062006042011	ELINAH, S.Pd
2231	10085	197803102007012019	ANI SUSANTI, S.Pd
2247	10086	197803122008011006	UES KURNI, S.Ag
1732	10052	197712172000031003	ADE SUNARYO, S.Pd
1746	10053	197712182008012004	MELI MASLINAWATI, S.Pd
1762	10054	197712222008012007	MAESAROH, S.Pd.SD
1777	10055	197712252014062003	WINTARSIH, S.Pd
1790	10056	197712282014062001	MAFTUHA, S.Pd
1819	10058	197801012014071003	ACHMAD ROJALI SAID, S.Pd
1833	10059	197801052006041003	HERLAN SUHERLAN, S.Pd
1849	10060	197801072008012007	LILIS RUSMIATI, S.Pd
1865	10061	197801102008012010	NENENG HULIYAH, S.Ag
1880	10062	197801132008012004	YANI PARLINA SETIAWATI, S.Pd.SD
1895	10063	197801182009021001	WAHYU HERI SETIAWAN, S.PD
1909	10064	197801182009021002	DODIK IRAWAN, S.Si
1926	10065	197801202008012007	NINING SARININGSIH, S.Pd
1941	10066	197801242008012003	SAROH, S.Pd.I
1957	10067	197801292014062001	INDAH DINDAWATI, A.Ma.
1971	10068	197801292014062002	LIES TINI SUHARTINI, S.Pd.I
4646	10069	197801302014072002	PATIMAH, A.Ma
2001	10070	197802022006042008	TINI KUSLAENI, S.Kom
2015	10071	197802022007012012	LILIS SURYATI, S.Pd
2031	10072	197802052008012009	IDAH ROSIDAH, S.Pd.I
4651	10073	197802062014062001	RUKIAH, S.Pd.I
2077	10075	197802082008012014	NUNUNG NURHAYATI, S.Pd.I
2092	10076	197802132008012008	UMIATI, S.Pd.SD
2106	10077	197802142005012015	WIWIN MUTAMIMAH, S.Pd.SD
2262	10087	197803132014062001	TUTI ALAWIYAH, S.Pd.Sd
2278	10088	197803172008012005	SUNDARI, S.Pd.I
2294	10089	197803242008012007	ENDANG RETNOWATI, S.Pd.SD
2309	10090	197803252008011003	SYUKRON, S.Pd
2325	10091	197803302008012007	MASITOH, S.Pd.I
2341	10092	197803312008012005	UMI MARYATUN, S.Pd.I
2357	10093	197803312008012006	RIA MARISA ADELINA, S.Pd
2374	10094	197803312014072003	NURFARIDAH, S.Pd.SD
2390	10095	197804022008012013	MASRIH SAPARI, S.Pd.I
2406	10096	197804022008012014	AI HAMIDAH, S.Pd.SD
2436	10098	197804042008012014	SUMARMI, S.Pd
2451	10099	197804052014062002	UPIT SARIMANAH, S.Pd.
2468	10100	197804052014072002	SITI ROHIMAH, S.PdI
2484	10101	197804072014061003	AHMAD KHAERUL ANWAR, S.Pd.SD
2500	10102	197804072014062003	NUR ASIYAH, S.Pd
2515	10103	197804092014072003	WIWIN WINTARSIH, S.Pd.I
2531	10104	197804102008011009	NURYANTO, S.Pd.I
2547	10105	197804102008012013	WIWI GARTIKA, S.Pd
2562	10106	197804102009022002	LILLA ANITA, S.Si
2575	10107	197804152007011009	ANHAR, S.Pd
2589	10108	197804172008012014	ALKIYAH, S.Pd.SD
2604	10109	197804192008012011	SITI YUNENGSIH, S,.Pd.SD
14755	10111	197804242007011010	EBIT ERNAWAN, S.Pd
3368	10159	197807062010012007	RAODOH, S.Pd.I
3384	10160	197807072009021001	MUHAMMAD DIMYATI ALI ARSYADI, S.Pd
14756	16151	199712082025211055	SARBA
2678	10114	197804302014061001	MOCH HAFASH, S.Pd.I
2693	10115	197805042008011011	SARKADI, S.Pd
4676	10116	197805072012122001	ARFIANY ARFIN, A.Md
2724	10117	197805082003122008	NANI KHAERANI, S.Pd.I
2740	10118	197805092002122011	TITIN DAHLIATI, S.Pd
2754	10119	197805102008012010	MULYANAH, S.Pd
2768	10120	197805142014072001	MASRIFAH, A.Ma
2784	10121	197805152014062001	NENI YUYUN WAHYUNI, S.Pd.SD
2801	10122	197805162008011011	AA SATRIA, S.Pd
2815	10123	197805172008011006	HAERUDDIN, S.Ag
2830	10124	197805182014062001	MAYA SURYANINGSIH, S.E
2846	10125	197805222005012009	DARWATI, S.Pd.I
2862	10126	197805242008012016	IIS SUPANDI, S.Pd.SD
2878	10127	197805252008011007	ADI SAEPULLOH, S.Pd.I
2895	10128	197805252008012016	NENGRUM SETIYATUN, S.Pd.SD
2912	10129	197805252012122001	NENGRUM SETIYANI, S.Pd.SD
2926	10130	197805262008012009	MULYANAH, S.Pd
2942	10131	197805302010012014	AULIYANTI, S.Si
2956	10132	197806032007012010	LENI YUNI KURNIA, S.Pd
2972	10133	197806042008012014	SUMIYATI, S.Pd.I
2988	10134	197806052008011008	BURHANUDDIN, S.Pd
3003	10135	197806072008012010	YUNI DWI HASTUTI, S.Pd
3015	10136	197806072009022002	DIAN NOVIANTI, S.Pd
3046	10138	197806092008012006	IDAYANI, S.Pd.I
3063	10139	197806102008012016	NURUL FADILAH, S.Pd.SD
4696	10140	197806102014062002	ROYANIH HANDASARI, S.Pd
3090	10141	197806112008012009	ERA SOLEHA, S.Pd
3105	10142	197806122006042009	ROSPILIN, S.Pd
3120	10143	197806122008012015	HALIMAH, S.Pd.I
3134	10144	197806122014062002	IMAS MASPU`AH, S.Pd.I
3150	10145	197806122014071001	JAJANG HENDRIYADI, S.Pd.
3165	10146	197806142014062003	ELIS SUPRIATI, S.Pd
3181	10147	197806152008012021	KURNIAH NINGSIH, S.Pd.I
3196	10148	197806152014062001	NURBAETILAH, A.Ma
3212	10149	197806162008011006	ASEP SUPRIATNA, S.Pd.SD
3227	10150	197806172014062001	YUNIE SULISTIANI, A.Ma.Pd.SD
3244	10151	197806202008012007	SARWITI, S.Pd.SD
3260	10152	197806222007012010	TACHLIYAH, S.PD.I
3277	10153	197806222014072001	ROKHMAH, S.Pd.SD
3292	10154	197806292010011005	DIRAN PRABOWO, S.Pd
3308	10155	197807012014082001	RITA ATIKAH, S.Pd. I
3323	10156	197807032008012010	RUSLINI, S.Pd
3339	10157	197807042007012004	SITI AISAH, S.Pd.SD
3354	10158	197807052011011003	TOPIK JUBAEDI, S.Pd
14757	16152	199803232025211072	ALFIAN DARMAWAN
3399	10161	197807082008011007	JAJANG SUKAYA, S.Pd.SD
3415	10162	197807122008012016	SUMIYATI, S.Pd.I
3432	10163	197807132014062001	EVI YULYANA, S.Pd
3449	10164	197807142008012011	DEDEH SUHRIAH, S.Pd.I
3463	10165	197807152008011013	PADELI, S.Pd.SD
3477	10166	197807152008012014	JUBAEDAH, S.Pd.I
3492	10167	197807152008012015	SULHAH, S.Pd.I
3508	10168	197807162014082001	YAYAT ALHUDRIAH, S.Pd
3523	10169	197807172008011012	ROHMAN, S.Pd
3540	10170	197807182008011003	AMAD KHAERUDIN, S.Pd
3557	10171	197807212014061001	SARJAYA, S.Pd
3574	10172	197807222008011005	YULI HENDRI, S.Pd
3606	10174	197807242007012009	IDA ROSYIDA, S.Pd.SD
4714	10175	197808012014062001	FITRIAH, A.Ma
3637	10176	197808032008012009	SITI BADRIYAH, S.Pd.SD
3653	10177	197808042008012011	SURYATNI, S.Pd
3668	10178	197808042014072002	NURLAELAH, S.Pd.SD
3683	10179	197808052006041010	AKHMAD SUPRIADI, S Pd
3700	10180	197808082008012018	SUNARTI, S.Pd
3717	10181	197808082008012019	DALILAH, S.Pd
3732	10182	197808082014062003	KARTIKA DEWI, S.Pd
3749	10183	197808102014062001	SUNENAH, S.Pd.SD
4717	10184	197808102014072002	SITI BADRIYAH, A.Ma
3780	10185	197808132007011006	JAJANG ROHENDI, S.Pd
3795	10186	197808172008012015	MAEMUNAH, S.Pd
3811	10187	197808172014061001	MUHAMAD ROPEI, S.Pd
3841	10189	197808192008012011	NUR HARIRAH, S.Pd
3857	10190	197808222008011003	MASIRAN, S,Pd
3872	10191	197809052008012011	NING PRASETYO, S.Pd
3889	10192	197809092014062002	SADIYAH, S.Pd
3905	10193	197809122008012009	SITI NURAENI, S.Pd.I
3921	10194	197809142008012005	MENIH, S.Pd
4726	10195	197809152014062001	EDAH HAMIDAH, S.Sos
3952	10196	197809162008012006	SITI JUMRIAH, S.Pd
3967	10197	197809192014061002	ISNEN, S.Pd
3984	10198	197809222008012007	NURLAELAH, S.Pd.SD
3999	10199	197809222014062002	ERNAWATI, S.Pd.SD
4029	10201	197810082008011007	MUHAMMAD HASYIM, S.PD.I
4044	10202	197810082014062002	UMI SUMIYATI, S.Pd.SD
4057	10203	197810112008012006	SITI HODIJAH, S.Pd.I
4102	10206	197810202014062001	TITIN KHOTIMAH FARIDAH, S.Pd.SD
4133	10208	197810272008012002	SHOBIROH, S.Pd.I
4148	10209	197810272010011005	RIZAL HARDIANSYAH, S.Pd
4163	10210	197810312008012005	DWI OKTI WAHYUNI, S.Pd.SD
14758	10212	197811052014062004	RANI, S.Pd.SD
4209	10213	197811072014061001	ISKANDARSYAH, S.Sos,. M.Pd
4225	10214	197811092005012007	DINI RUSDIYANI, S.Pd.SD
4240	10215	197811102014062001	LAELAH FADLAH, S.Pd
4255	10216	197811112008012007	WINTARSIH, S.Pd
4269	10217	197811122008012008	KARMILAWATI, S.PD
4283	10218	197811262014061002	SAYYIDINA UMAR, S.Pd.I
4299	10219	197812062014072001	TRI ERNAWATI, S.Pd.SD
4314	10220	197812102008012015	NURLELA, S.Pd
4331	10221	197812112008012010	DIAH MARDIANAH, S.Ag
4346	10222	197812122000032003	DEASY HARYANTI, S.Pd.SD
4362	10223	197812142014061001	DENI AMSARI, S.Pd.SD
4376	10224	197812152014062001	NENY DEVIANASARI, S.Pd.SD
4389	10225	197812262014071002	SAEPUDIN, S.Pd.I
4405	10226	197812272008012005	MIA NURMALIA, S.Pd
4420	10227	197812282014061002	ANDI SUHADA, S.Pd.SD
4437	10228	197812282014072001	EVIE SILVIANTY HERMANTO, S.Pd I
4452	10229	197812312014062002	DIAN SUSANTI, S.Pd
4467	10230	197901012009022006	PUJI AMBARWATI, S.Sos.I
4483	10231	197901012014062002	LILIS SOLIHAT, A.Ma
4498	10232	197901072014062001	EKO RIYANA ANDAYANI, S.Kom
4514	10233	197901082010012006	KHOLISHOH, S.Pd.I
4531	10234	197901092007012005	IRAWATI, S.Pd
4545	10235	197901102008012013	NURJANAH, S.Pd
4561	10236	197901112008012009	SUHAEDAH, S.Ag
4577	10237	197901122007012007	IYAH SUNARIAH, S.Pd
4592	10238	197901122009022002	DEDEH KARTIKA SARI, S.Pd
4606	10239	197901132008012003	ROHAENAH, S.Pd.SD
1137	10268	197904022014062002	SITI SULASTRI, S.Pd.I
1150	10269	197904052008011008	JAENAL ABIDIN, S.Pd.I
1166	10270	197904052008012012	IMAS ROHILAH, S.Pd.SD
1182	10271	197904062008011008	SUHENDRA, A.Ma
721	10240	197901162008011003	WAHYU HIDAYAT, S.Pd
737	10241	197901182008012008	SITI PATONAH, S.Pd
751	10242	197901252008012005	ELIN HERLINA, S.Ag
768	10243	197901272014061002	HENDRI ANDRIYANI, S.Pd
784	10244	197901302008012002	IIF SYARIFAH, S.Pd
799	10245	197902032010012005	ELY SUNARSIH, S.Pd
832	10247	197902062007012006	SITI HUMAEROH, S.Pd.I
863	10249	197902132008012007	ONIH, S.Pd.I
877	10250	197902132014062002	ATIKAH, S.Pd
893	10251	197902152008012006	FIBRICA NURITA SARI, S.Pd
4616	10252	197902152014061001	EDIH SUHEDI, S.Pd.I
922	10253	197902172008012009	SITI ROMLAH, A.Ma.Pd
936	10254	197902182009021002	TUGU ARIP PIANTO, S.Si
949	10255	197902222008012009	MURTAPI`AH, S.Ag
963	10256	197902222014062002	YATI KOMARIAH, S.Pd.SD
978	10257	197902282002122006	UUN FAOZIAH, S.Pd.SD
991	10258	197902282008012006	NURHATIFAH, S.Pd
1007	10259	197903072005012014	ROSMI, S.Pd.SD
1022	10260	197903082007012010	ELI YULIYATI, S.Pd.SD
1034	10261	197903082014062001	MELLY CORINA, S.Pd.SD
1062	10263	197903132008012010	DEDE KURNIASIH, S.Pd.SD
1092	10265	197903232011012004	DEWI ISWATI, S.Pd
1108	10266	197903262007012010	ELIS ROSLINDA, S.Pd SD
14759	16153	199503102025211106	YOGI SAPUTRA
1196	10272	197904082008012013	NURUL WAHDA, S.Pd
1210	10273	197904102014072001	LIA SUMARLIA, SPd.SD
1224	10274	197904122007012010	SITI FADLAH, S.Pd.SD
1240	10275	197904122014061001	MUHJI, S.Pd
1256	10276	197904122014062002	KARLINAH, S.Pd.I
1271	10277	197904132008012011	PATIMAH, S.PD
1285	10278	197904142007012011	ASWANAH, S.Pd.I
14760	10279	197904142008011005	M. NURUS, S.Pd, M.Pd
1311	10280	197904152008012020	SITI ARMAH, S.Pd
1326	10281	197904152008012021	SITI MAWAH, S.Pd
1341	10282	197904152010011014	CECEP SUTIAWAN, S.Pd
1357	10283	197904202008012011	ELIYAWATI, S.Pd.SD
1371	10284	197904222009021002	LUKMAN HAKIM, S.Pd
1386	10285	197904262008012010	MARYATI, S.Pd
1402	10286	197904272008011005	MUPLIHANI, S.Pd
4629	10287	197904272014061003	KHAERUL SALEH, ST
1433	10288	197904282014061001	ANISUL FUAD, S.Pd
1449	10289	197905052008012014	IDA, S.Pd.I
2093	10332	197907292014062002	NURYANTINI, S.Pd
2121	10334	197908052008012009	MARIYAMAH, S.Pd.SD
14761	16154	199504122025211082	FERDY RIYADI ARIEF
1479	10291	197905072008011011	SAMUN, S.Pd.I
1494	10292	197905082008011008	MUHAMMAD YUSUF, S.Pd
1508	10293	197905132007012004	MASRUROH, S.Pd
1524	10294	197905132007012005	MASRIFAH, S.Pd
1539	10295	197905162008012014	TATI SUKMIYATI, S.Pd.I
1553	10296	197905182014062002	NURASIAH JAMIL, S.Pd.SD
1567	10297	197905272008012010	MIMI MULYANAH, S.Pd
1582	10298	197905282008012008	ADE AMELIA IDRUS, S.Pd.SD
1596	10299	197906012008012011	NURHAYATI, S.Pd.I
14762	10300	197906032008012012	ETI SUBEKTI, S.Pd
1626	10301	197906052007012015	MAHDATUL NUPUS, S.PD
1641	10302	197906052014061004	MUHAMAD HATTA, S.Pd
1656	10303	197906062014061001	ISMAT, S.Pd.I
1672	10304	197906072014062003	MARYATI, S.Pd
1688	10305	197906072014062004	ARIE JUNIAWATI, A.Md
1703	10306	197906082008012012	POPPY PURADEWI, S.Pd
1719	10307	197906092014062001	IDA PARLINA, S.Pd
1733	10308	197906112008012004	MULYATI, S.Pd.I
1747	10309	197906122008011007	AHMAD SYARIFUDIN, S.Pd.SD
1763	10310	197906152007012031	NOPIYANTI, S.Pd.I
1778	10311	197906152014061001	ZAENUDIN, S.Pd.I
1791	10312	197906152014062001	HAYANI, S.Pd.SD
1806	10313	197906172008012014	HAERUN NUFUS, S.Pd.SD
2516	10359	197909262014061001	MA`MUN HAFID, S.Pd.SD
2532	10360	197909292014062003	IIS ROCHMAWATI, S.Pd
2548	10361	197910012014062002	ELA SUSILAWATI, S.Pd.SD
2563	10362	197910032008012009	HERNAWATI, S.Pd
2576	10363	197910032014072002	EVA HERAWATI, A.Ma.Pd.SD
14763	16155	199505272025211086	MUHAMAD ARIP
4640	10314	197906212010011004	HARJUNANTORO, SE
1834	10315	197906212014072003	NURLIANINGSIH, S.Pd.SD
1850	10316	197906242006042029	UYUN WAHYUNI, S.Pd
1866	10317	197906272008011007	MUHAMAD ILHAM, A.MA.PD
1881	10318	197906282008012007	WIWIN DWI UMARTANI, S.Pd
1896	10319	197906302007012006	FAIZAH RACHMI, S.Pd.SD
1910	10320	197907082010011006	DIAN, S.Si
1942	10322	197907102014072002	SITI MAWARTI, S.Pd
1958	10323	197907142014061002	RAKHMATULLAH, S.Pd.I
1972	10324	197907152003122007	Hj. WARSIH, S. Pd.SD
1987	10325	197907152007012014	LELY AWALIAH, S.Pd
2002	10326	197907162005012016	IIN NUR INDRIASIH, S.Pd
2016	10327	197907182008012008	SITI HAMIDAH, S.Pd.SD
2032	10328	197907212014061001	AGUS SUKI, A.Ma.SD
2047	10329	197907212014072001	HENI IKHSANIYAH, S.Pd,I
2063	10330	197907252008012010	ISTI`ANAH, S.Pd
2138	10335	197908052014062001	YOYOH WINENGSIH, S.Sos
2153	10336	197908062008011007	RAHMAT HAKIM, S.PD.I
4656	10337	197908082014082001	HENI HERNAWATI, A.Ma
2185	10338	197908092014062002	SUSI LASTUTI, S.Pd
2201	10339	197908102008012010	ETI SUHESTI, S.Pd.I
2217	10340	197908142011011002	CECEP RUDIANA, S.Pd
2232	10341	197908152014082001	JAOJAH, A.Ma
2248	10342	197908222014061002	SUHENDRA SURYANA, A.Ma.Pd.SD
2263	10343	197908262008011006	ABDULLAH KHAERO MUAWWAN, S.Ag
2279	10344	197908282008012009	DAHLIA, S.Pd.SD
2295	10345	197908292008012008	TETI FARIDA, S.Pd.SD
2310	10346	197908302008012007	SITI HUSNUL KHOTIMAH, S.Pd
2326	10347	197909042008012015	KURNALIAH, S.Pd.I
2342	10348	197909042008012034	ALPIYAH, S.Pd I
2358	10349	197909052008012012	KUSNAWATI, S.Pd.I.S.Pd
2375	10350	197909082008012005	MILAWATI, S.Pd
2391	10351	197909112008012011	NURLAELAH, S.PdI
2407	10352	197909112010012002	HAERIAH, S.Pd SD
2422	10353	197909142008011010	MUKSIN, S.Pd.I
2437	10354	197909152014062002	RITA BUDIARTI, S.Pd.I
2452	10355	197909182008012011	SITI NURHAERIANTI, S.Pd
2469	10356	197909192008012008	ROHMANI, S.Pd.SD
2485	10357	197909202008012010	YANI NURYANI, S.Pd
2501	10358	197909212014062002	NURJANAH, S.Pd.SD
2590	10364	197910052008012012	UMI HARYANI, S.Pd
2605	10365	197910062008012010	NURBADRIYAH, A.MA
2633	10367	197910122008012011	RAHMAYANI, S.Pd.SD
2663	10369	197910142008012009	PONIKEM, S.Pd
2679	10370	197910152011011002	MARIYANTO, S.Pd
2694	10371	197910162007012006	Hj. ROSNAWATI, S.Pd.I
2708	10372	197910172008012010	SITI MUSYIROH, S.Pd.I
2725	10373	197910202007012008	NURLELA, S.Pd.I
2741	10374	197911052005022003	LENORA M DONUISANG, PAK
2755	10375	197911052009022004	KASIH ANDAYANI, S.Pd I
2769	10376	197911052011012003	FATMA RESI SUNANTI, M.Pd
2785	10377	197911062010012006	UMI HANI, S.Pd
2802	10378	197911102008012015	SITI SAADAH, S.Pd.
2816	10379	197911102008012016	ADE MURSIDAH, S.PD.
2831	10380	197911132007011005	SYAHRILMAHYUDIN, A.MA
2847	10381	197911142014062001	SAWITRI, S.Pd
2863	10382	197911192007012003	UMI KULSUM, S.Pd
2879	10383	197911222008012007	SUPARTINI, S.Pd
2896	10384	197911272008012004	TETI NURBAETI, S.Pd.
2913	10385	197911292014062001	KOMARIAH, S.Pd.I
2927	10386	197911302008012007	YOYOH MUAYANAH, S.Pd
14764	16156	199803302025211038	ANTON PRASETYO IRIANTO
2957	10388	197912062008011006	MISNAN, S.Pd.I
2973	10389	197912062008012008	ENDARIAH, S.PD
4689	10390	197912162014072001	DESI MAYA PURI, A.Ma.Pd.SD
3004	10391	197912272008012008	ENENG JUHAIRIYAH, S.Pd
3016	10392	198001012008012033	YANI, S.Pd SD
3031	10393	198001022008012009	EMI MARDIANAH, S.Pd
3047	10394	198001062006042007	SANDA ERPINA, S.PdI
3064	10395	198001062008012006	RATNAWATI, S.Pd
3077	10396	198001062010011005	DEDDY HERYADI, S.Pd
3091	10397	198001082008012006	DINI INAYATI, SS
3106	10398	198001082011012007	IMAS ROHAENI, S.Pd.SD
3135	10400	198001232014061001	MUHAMAD SUHAEMI, S.Pd.SD
3151	10401	198002062008011006	MUKHLIS, A.MA
14765	10402	198002082009022001	IKA RUSTIANA, S.PD
3182	10403	198002122008012013	NATALIA KRISTINA, S.Pd.SD
3197	10404	198002122008012014	NENI ANRIYANI, S.Pd
14766	10405	198002132014071001	ADAM ALIF ABDULLAH, A.Md
3228	10406	198002152008011007	MUHAMAD AHIS, S.PD.I
3245	10407	198002162007011006	SYAMSUL ARIPIN, S.Pd
3261	10408	198002172009021004	TRIYONO, S.Pd
3278	10409	198002172014061001	AMIN MULYANA, S. Pt
3309	10411	198002222007012008	ERNI, S.PD.I
3324	10412	198003092008012012	MARWIAH, S.Pd
3340	10413	198003102008012011	SITI NURHAYANI. H, S.Pd.I
3355	10414	198003162007012004	SITI NURHASANAH, S.Pd
3369	10415	198003162008012007	SITI ZAENAB, S.Pd.SD
3385	10416	198003172008012006	SITI CHODIJAH, S.Pd.SD
3400	10417	198003242010012007	SITI HILMIYAH, S.Pd
3416	10418	198003272008012015	RISNAWATI, S.Pd
3433	10419	198004012009022003	RURIT YEKTI RAHAJENG, S.Si
14767	10420	198004022014062003	NINA MARIANA, S.Pd.SD
3464	10421	198004042011012004	NITA ROSITA, S.Pd.
3478	10422	198004042014062003	RUWAEDAH, S.Pd.SD
3493	10423	198004072014071002	ABDUL ROZAK, S.Pd.I
3509	10424	198004092014062002	RATNA SUISTI, S.Sos, S.Pd
3524	10425	198004112008012007	SITI MASITOH, S.Pd.AUD
3541	10426	198004112008012008	SITI MAEMUNAH, S.Pd.SD
3558	10427	198004112014061001	ADE RAHAYU, S.Pd.I
3575	10428	198004122009022004	ST. SAODAH, S.Pd.SD
3590	10429	198004122014062003	SITI SALAMAH FAJAR, S.Pd
3607	10430	198004202008012015	SITI MASITOH, S.Pd
3622	10431	198004222010012010	HAFRILLA YENI, S.Pd
3654	10433	198004292008012007	ARI SUPRIANTI, S.Pd
3684	10435	198005012014062002	DEASY USTAMIA, S.Pd
3701	10436	198005022008012010	SITI HOIRIAH, S.PdI
3718	10437	198005042008012030	MARTINI RAHAYU, A.Ma.Pd.
3733	10438	198005062008012011	ADE ALPIAH, S.Pd.
3750	10439	198005062014062004	OKTA JUMILAH, S.Pd.
3764	10440	198005122008012012	SITI MARIYAM, SPd.  SD
3781	10441	198005162011012001	DEDEH ROSMAYANTI, S.Pd
3796	10442	198005172008011005	ENDIN SAMSUDIN, S.Pd.I
14768	16183	200012142025211023	FAJAR KUSUMA WARDANA
3812	10443	198005172009022003	INNE WIDYA PUSPITA, S.Si
3827	10444	198005222011012002	SILVIA RAHAYU, S.Pd
3858	10446	198005302008012009	FAUZIAH RACHMAN, S.Pd.SD
3873	10447	198006022007012007	ISTIHAROH, S.Pd.SD
3890	10448	198006052006042010	NENENG KURNIASIH, S.Pd.SD
3906	10449	198006062014062002	TUTI ALAWIYAH, S.Pd.SD
3922	10450	198006072008012013	KUSRINI, S.Pd.I
3937	10451	198006162008012008	LILIS ROHMATUS SUDURIYAH, SHI
3953	10452	198006162014062002	LELI NURLIANA, S.Pd.I
3968	10453	198006182008012010	SUSI NURSYAMSIAH, S.Pd
3985	10454	198006202014062003	ENOK FITHRIYAH HANDAYANI, S. Pd
4000	10455	198006252005011003	SAIPUL ANWAR, S.Pd
4015	10456	198006262005012017	SHULEHAH, S.Pd.I
4030	10457	198007032010012013	DIAN YULIASTRI DAMANIK, S.Pd.SD
4045	10458	198007062007012012	RAHMAWATI, S.Pd
4058	10459	198007062008012011	SITI NURMAYANTI, S.Pd.I
4072	10460	198007072009021002	HERI ROCHMAN RUSLIANA, S.Pd
4087	10461	198007102008011009	AHMAD YANI, S.Pd
4103	10462	198007142008012007	NINA SUZANA, S.Pd.SD
4117	10463	198007162011012002	SARWATI, S.Pd.SD
4134	10464	198007202008011012	SUBIHAT HENDRA ASMARA, S.Pd.SD
4149	10465	198007212008012010	NENENG ALAWIYAH, S.Pd
4164	10466	198007262014062001	NURUN NAZMI, S.Pd
4180	10467	198007272008012012	SANI YULIANTI, S.Pd. SD
4195	10468	198007282009021003	SHODIKIN, S.PD,.M.Si
4210	10469	198008012008012036	VIVI ROFIAH HANIFAH, S.Pd
4241	10471	198008032008012012	IIS MINTARSIH, S.Pd
4256	10472	198008072014062003	EVA SYIFA SURTIKANTI, S.Pd.SD
4270	10473	198008102008012018	EEN SUMARNI, S.Pd
4284	10474	198008122008012018	ELISA, S.Pd
4300	10475	198008132008012006	EPI SOPIAH, S.Pd
4315	10476	198008152007012005	IDA ROSYIDAH, S.Pd.SD
4332	10477	198008162010011016	MOHAMAD SABIK ARIPIN, M.Pd
4363	10479	198008172006042012	ZANAH PRIYANI, S.Pd
4390	10481	198008272008012006	AAN SA`ANAH, S.Pd.I. MM.
4406	10482	198008292007011009	AMAD HABIBI, S.Pd
4421	10483	198008312007012005	SRI NURHAYATI, S.Pd.I
4438	10484	198008312008012009	HODIJAH, S.Pd
4453	10485	198009112014061001	DIAN SAHARA, S.Pd.SD
4484	10487	198009192009021001	MURYADI, S.Pd, M.Pd
4499	10488	198009202014061001	SUPRIATNO, S.Pd.I
4515	10489	198009252008012005	PITRIS PRISTIAWATI, S.Pd
4532	10490	198010052009032004	RINI ARSIH, S.Sos
4546	10491	198010072009022004	LIA FUZI LESTARI, S.Si
4562	10492	198010082008012006	SITI SAODAH, S.Pd.SD
4578	10493	198010142008012011	RINY BUDIYANTI, S.Pd
4593	10494	198010162008012008	LILIS SUMIATI, S.Pd
4607	10495	198010182008012008	RISNAWIYATI OCTAVIA, S.Pd
722	10496	198010192014061001	SAMSUDIN, S.Pd
738	10497	198010212008012011	IDA ROSANAH, S.Pd
752	10498	198010242008012006	LELA NURLAELAH, S.Pd.SD
769	10499	198010252008012005	TUTI ALAWIYAH, S.Pd.SD
14769	10500	198010252010011008	TITIS SUTRISNO, S.Pd
817	10502	198011082007012006	MARNIYAH KOMALASARI, S.Pd.SD
833	10503	198011092007012005	ADE IRAWATI, S.Pd
848	10504	198011132008012007	ENI HELAWATI, S.Pd.SD
864	10505	198011162008012005	DINI NOVIYANTI, S.Pd
878	10506	198011182008012007	DIAN MARDIATI, S.Pd
894	10507	198011232008012007	ANISATUL KHOERIYAH, S.Pd. SD
908	10508	198011252014061002	HERMAN SUSILA, S.Pd
923	10509	198011262009022002	MULYANI, S.Pd
937	10510	198011292014061003	EDI SURYANA, S.Pd.I
950	10511	198011302014062003	NOVI ANDRIYANI, S.Pd.I
964	10512	198012022008012008	ENCUP SUPRIATIN, S.Pd.SD
979	10513	198012172008012008	MUNAYAH, S.Pd SD
992	10514	198012182008012007	ENDAH FARIDA, S.Pd
1008	10515	198012192008012007	WIDIASTUTI, S.Pd SD
1023	10516	198101012009021008	NANA SURYANA, S.Pd
1047	10518	198101022010012004	IDA RAHAYU, S.Pd
1063	10519	198101032007012007	YEYET MULYATI, S.Pd.I
1079	10520	198101082008012008	DIAH PUSPITA SARI, S.Pd.SD
1093	10521	198101122009022002	DEVI MAULIA, S.Pd
1109	10522	198101132008012006	SITI NURLAILA HAYATI, S.Pd.I
1124	10523	198101162008012010	SITI ISMIYATI, S.Pd.SD
1138	10524	198101162014062001	SITI ROHAELIAH, S.Pd.SD
1151	10525	198101262010012008	IIS SUKMAWATI, S.Pd
1183	10527	198101302014061002	ROBBY CHAHYADI, S.Pd.SD
14770	10528	198102012008012005	HASNAH WINARNI, S.Pd
1211	10529	198102052008012012	AAN HASANAH, S.Pd.SD
1225	10530	198102062014072001	YANTI SETIAWATI, S.Pd
1241	10531	198102122008011009	HAERULLAH, S.Pd.SD
1257	10532	198102132014062001	RIZKI AMALIA, S.Pd
1272	10533	198102192008012007	LINAH SANIYAWATI, S.Pd
1286	10534	198102202014061001	NASRULLAH JAMALUDDIN, S.Pd.I
1312	10536	198103022011012003	LIA NURMALA, S.Pd.SD
1327	10537	198103102007012007	IDOH NAHDOH, S.Pd. SD
1342	10538	198103212010011010	SOLEH, S.Pd
1358	10539	198103222014061001	DADANG, S.Pd.I
1372	10540	198103252008012004	NURAENI, S.Pd.SD
1387	10541	198104052008012011	FIPI SULASTRI, S.Pd
1403	10542	198104072008012007	NURHAYATI, S.Pd.I
1418	10543	198104082008012008	MARYATUL QIBTIAH, S.Pd.
1434	10544	198104122014061003	SARJANA, S. Pd
1450	10545	198104132014062002	WETI APRIANI SUSANTI, S.Pd
1464	10546	198104162010012009	PERMADYA DEVI, S.Si
1480	10547	198105012006042010	MEI RISA SETIA KRISTIYANTI, S.Pd.SD
1509	10549	198105032008011008	SUKADI, S.Pd
1525	10550	198105052012122001	DAHLIYANTI, S.Pd
1540	10551	198105062009022005	TARYUNI, S.PD
14771	16184	200012252025211034	RAMADHAN ANGGA BUDIANTO
1554	10552	198105072011012004	RATU SRI NURHAYATI, S.Pd
1568	10553	198105072011012006	SRI LASTUTI, S.Pd
1583	10554	198105072014072002	PITIN, S.Pd.SD
1597	10555	198105082005012021	ALIEF NURUL HADIAH, S.Pd.SD
1612	10556	198105122008012013	ASYIROTUR ROSYIDAH, S.Pd.I
1627	10557	198105172008012006	HILDAWATI ASIFAH, S.Pd.SD
1642	10558	198105192007012004	SITI MULYANIH, S.Pd
1657	10559	198105252008011008	ABDUL MAJID, S.Pd.I
1673	10560	198105252008012009	IDA ROSIDAH, S.Pd
1689	10561	198105252010012009	ASTINAH, S.Pd.SD
1704	10562	198105262014062001	MEYLANI RETNONINGSIH, S.Pd
1720	10563	198106012008012010	ASMANI, S.Pd.SD
1734	10564	198106012010012033	TRI ASTUTI SETYORINI, S.Psi
1748	10565	198106072008012012	UMI SHALIHAT, S.Pd.SD
1764	10566	198106102008012011	DEWI YANTI, S.Pd
1779	10567	198106122008012012	SITI MASKUPAH, S.Pd.I
1792	10568	198106202014062001	LISTI PRATIWI, SE
1807	10569	198106232010011004	ZAINAL ARIFIN, S.Pd
1820	10570	198106292014062001	ISE KURNIATI, S.Pd
1835	10571	198106302010012008	IDA NURUL SAFITRI, S.Pd
1851	10572	198107042008012009	ICIH SUNARSIH, S.Pd
1867	10573	198107092008012007	SAMSIAH, S.Pd
1882	10574	198107122008012011	JENAB, S.Pd.I
4641	10575	198107142014061002	ABDULLAH, S.Pd.I
1911	10576	198107172014061002	AHMAD SYAPEI, S.Pd
1927	10577	198108032011012002	IDA FARIDA, S.Pd
1943	10578	198108052006041007	ARBA`ANUL KHOMSANA AGUSDIANSYAH, S Pd
1959	10579	198108092007012016	DIAN NURDIANAH, S.Pd.SD
1973	10580	198108092008012008	FITRI GUSTIANA, S.Pd
1988	10581	198108102008012017	SITI ROHMAWATI, S.Pd
2003	10582	198108152008012006	RITA, S.Pd
2017	10583	198108152014072001	NURUL QOMARIYAH, S.Pd.I
14772	10584	198108162008011003	AGUSTIAWAN, A.MA.PD.SD
2064	10586	198108182008011005	AAB SEHABUROMLI, S.Pd.I
2078	10587	198108182014061001	MARDANI, S. Pd
2094	10588	198108192010012006	SITI NURBEVI, S.Pd.SD
2108	10589	198108192011012006	PITA ANGGRAENI, S.Pd.SD
2122	10590	198108232006042014	NYAI SANTI, S.Pd.I
2139	10591	198109022008012008	SITI SYARIFAH, S.PD.SD
2154	10592	198109072008012008	KOMARIYAH, S.Pd
2168	10593	198109072008012028	SITI UMIMAH, S.Pd
2186	10594	198109102010012010	SITI DJULEHA IKA CAPRICANILIA, S.Si
2202	10595	198109112009021002	ANWAR SYADDAD, S.Pd
2218	10596	198109132010012010	IYAN HENDRIYANI, S.Kom
2233	10597	198109162008012007	SITI ULWIYAH, S.Pd.I
2249	10598	198109172009022001	TUTI SOLIHAH, S.Pd
2264	10599	198109212010012024	NELI RAMAYANA, S.PdI
2280	10600	198109222009021003	MUHAMMAD SOFYAN TSAURI, S.Pd, M.Pd
2296	10601	198109222010012004	NURPADILAH, S.Pd
2311	10602	198109232008012011	DEDEH ARNASIH, S.Pd
2327	10603	198109232008012012	ULWIYAH SEPTIYAWATI, S.Pd.SD
2619	10622	198111042005012011	DEVI NOVIA, S.Pd. MM
2634	10623	198111072011012004	SITI ROHIMAH, S.Pd.I
2649	10624	198111092011011001	AGUS DEDI NURDIANSYAH, S.Pd
14773	16185	200101082025211018	APSAL ROVALDA
2359	10605	198109272009021003	ALY FIKRY, S.Pd
2376	10606	198109282009022007	PRATIKNYOWATI, S.Pd
2392	10607	198109282014061002	UKI SARUKI, S.Pd.I
2408	10608	198109282014062001	WULANDARI HANDAYANI S, S.Pd.SD
2423	10609	198109292009022001	RAHAYU, S.Pd
2438	10610	198110052014062001	DESY HIKMAH SARI, S.Pd.SD
2453	10611	198110102008012015	LILI MALIHATUSSOLIHA, S.Pd
2470	10612	198110132008012005	BUNGATI S. OKTAVIANI, S.Pd.SD
2486	10613	198110182008012007	SANTI IRMAYANTI, S.Pd.I
2502	10614	198110212006042015	HAERUNISAH ISMAIL, S.Pd.SD
2517	10615	198110212008012005	PUPU PUJIATI, A.Ma
2533	10616	198110222009021003	LUKMAN NULHAKIM, S.Pd
2549	10617	198110252014072001	TINI SUPRIHATINI, S.Pd
2564	10618	198110272008012006	IKA SUSILAWATI, S.Pd.SD
2577	10619	198110272014072002	SITI HASANAH, S.S.
2591	10620	198110302006042012	HANITA MUSTIKA, S,Pd
2606	10621	198111012010012010	GEMINAS TITI, S.Pd.SD
2664	10625	198111112008012008	SITI ROSTIANAH, S.Pd.SD
2680	10626	198111132014062001	DEWI KURNIASARI, S.Pd.I
2709	10628	198111232008012010	SITI MUAYANAH, A.MA
2742	10630	198111252008012006	NUNUNG NURHASANAH, S.Pd.SD
2756	10631	198112022014061001	IFWAN WAHYUDI, S.Pd.SD
2770	10632	198112032014061002	ABDUL RAUP, S.Pd.I
2786	10633	198112082011012006	YUNENGSIH, S.Pd
2803	10634	198112102014062001	PURWATI, S.Pd.I
2817	10635	198112152010012009	INDAYANTI, S.Pd.SD
2848	10637	198112172009022004	INA PRAPTIANA, S.Pd
2864	10638	198112192008012003	NENGSIH, S.Pd
2880	10639	198112212014061002	MOCHAMAD ASEP KURNIA, S.Pd
2897	10640	198112242006042010	DINIE SURYATI FEBRIANA, S Pd
2914	10641	198112252011011003	MUKHIDIN, S.Pd
2928	10642	198112292014061001	ABDUL GOFUR, A.Ma
2944	10643	198112302014062002	LELY UMU HABIBAH, S.Pd
2974	10645	198201062008012008	SRI PURWANINGSIH, S.Pd.I
2989	10646	198201082009021002	M. BUANG FRENGKY N, S.Pd
3017	10648	198201112007011003	FERI FERIYANA SOMANTRI, S.Pd.I
3032	10649	198201132009022005	ISNAINI TRIWAHYUNI, S.Pd
3048	10650	198201172009022003	UNING PURWATI, S.Pd.Si
3065	10651	198201192008012004	JAMILAH, S.Pd.I
3078	10652	198201242008012004	SITI ALAWIYAH, S.Pd I
3434	10675	198205042008012011	MIMIN SYA`ADAH, S.Pd.I
3450	10676	198205082008012007	LINA BUDIARTI, S.Pd.SD
3465	10677	198205082008012008	IKA SUNDUSIYAH, S.Pd.SD
3479	10678	198205082014061002	MARDIN MARDIANSAH, A.Ma
3494	10679	198205112008012004	YEYEN MEILANINGSIH, S.Pd
14774	16186	200102182025211020	SUGENG TRIONO
3107	10654	198202032014061001	SUJAI, S.Pd.SD
3121	10655	198202032014072001	DEDEH SUPRIYANTI, A.Ma
3136	10656	198202042009022003	SITI MARKUNAH, S.Pd
3152	10657	198202052014062003	SITI RINA KARMILA, S.Pd.I
3166	10658	198202092007012006	TUTI ALWIYAH, S.Pd
3183	10659	198202102006041007	DEDI SUPRAPTO, S.Pd.SD
3198	10660	198202232014062001	IIS CAHYAMI, S.Pd
3213	10661	198203022008012010	DIAN MARISA RIZKY, S.Pd.SD
3229	10662	198203032014061001	MOHAMAD ENDAR FIRMANSYAH, S.Pd.SD
3246	10663	198203152008012010	IKA KARTIKA, S.Pd
3262	10664	198203182008012004	KOKOY KOMARIYAH, S.Pd.SD
3279	10665	198203202008012006	ATLA`AH, S.Pd.I
3294	10666	198203212007012002	DIAN ANDRAENI, S.Pd.
3310	10667	198203232006041010	ADE GUNAWAN, S.Pd.SD
3325	10668	198203242010011005	UDIN TARUDIN, S.Pd
3341	10669	198203272006042009	SITI MUIZZAH, S.Pd.SD
3356	10670	198204012008012005	SUMIATI, S.Pd
3370	10671	198204032010012014	DWI WIDAYATI, S.Pd.I
3386	10672	198204052008012008	SITI AWALIYAH, S.Pd
3401	10673	198204102008012007	ELY MUFLIHAH, S.Pd
3417	10674	198205032008012010	MAY CHRISTINALAWATI HUTABARAT, S.Pd.I
3510	10680	198205162014062002	SITI RATIKAH, S.Pd.SD
3525	10681	198205182002122002	HAERUNNISYAH, S.Pd.
3542	10682	198205222011011004	GUNAWAN AHMAD, S.Pd
3559	10683	198205242010011015	DANI ANDRIANA, S.Pd
3591	10685	198206022009021002	TRI UTOMO, S.Pd
3608	10686	198206062009021003	SYAMSUDIN, S.Pd
3623	10687	198207062010012018	LINA YULIANA, S.Pd.SD
3639	10688	198207102008012012	SITI RAHMAWATI, S.Pd
3655	10689	198207142008012008	MARIA ULFAH, S.Pd
3685	10691	198207142014072002	FITRIYANI, S.Pd
3702	10692	198207182009022002	ANDINI YULIASARI, S.Si
3719	10693	198207212010011010	SURYADI, S.Pd.SD
3734	10694	198207282008012006	ERI KHAERIYAH, S.Pd
3751	10695	198208032014062003	SITI HODIJAH, S.Pd.SD
3765	10696	198208072006042015	DINA SAPTORINI, S Pd
3782	10697	198208102014061001	AMAR, S.Pd.I
3797	10698	198208122014071002	SOPIAN HADI, S.Pd.SD
3813	10699	198208172010012013	MUSTABSIROH, S.Pd.SD
3828	10700	198208182009022003	MIRNA KARTINA, S.Pd
3843	10701	198208182010012006	SITI MARYAULPAH, S.Pd., MPd
3859	10702	198208262005022006	SAHIRIN, S.Pd.SD
3874	10703	198209132014071002	ACHMAD SUHERMAN, S.Pd.SD
3891	10704	198209172008012006	YAYAH RINTIYAH, S.Pd.I.
3907	10705	198209202010012003	ELI ISNAWATI, S.Pd.SD
3938	10707	198209222009022006	HERINA PRABAWATI, S.Pd
14775	16187	200102202025211022	ANDRIAN
3954	10708	198210012008012005	RITA BUDIARSYAH, S.Pd
3969	10709	198210052008012006	EMA LASTARI, S.Pd
3986	10710	198210072010011008	AHMAD SOFYAN, S.Pd.SD
4001	10711	198210092014062001	SUTIRAH, S.Pd.SD
4016	10712	198210142010012006	AAN SUHAENIH, S.Pd.SD
4031	10713	198210152011012002	ENDANG SETIOWATI, S.Pd
14776	10714	198210172009021001	M. HARIANTO, S.Pd
4059	10715	198210282010011014	SUGIH RUSMANA, S.Pd., MM
4073	10716	198211042014061002	NANO RAHMATULLAH, S.Pd.SD
4088	10717	198211142008012004	SITI NENENG MUFLIHAH, S.Pd
4118	10719	198212042010012009	VINNA AIDAYANTI NURHASANAH, S.Pd. SD
4135	10720	198212082011012003	NURAININGSIH, S.Pd.SD
4165	10722	198212112010012004	NENI ANGGRAENI, S.Pd
4181	10723	198212182014061002	SAPTA RANGGA, S.Pd
4196	10724	198212232010012030	ISTI SETIANINGSIH, S.Pd
4211	10725	198301012010012012	SUNARSIH, S.Pd
4226	10726	198301032006042010	RENY RETAWATY, S.Pd.SD
4242	10727	198301052008012004	NENENG NURHASANAH, S.Pd
4257	10728	198301102008012007	ELIN HERLIANA, S.Pd.SD
4271	10729	198301102010011013	HADI ISMANTO, S.Pd
4285	10730	198301142010012008	DEWIYANTI, S.Pd
4301	10731	198301152014071001	MUHAMAD RAHMAT KURNIA, S.Pd.SD
4316	10732	198301172011012003	MINA RABIATUL ASIAH, S.Pd
4333	10733	198301202010012005	TRI HARYANI, S.Pd.SD
4348	10734	198301202011012007	NURJANAH, S.Pd
4377	10736	198301242010011006	ABDUL KHOLIK, S.Pd.SD
4391	10737	198301302010012005	ANI KHAERANI, S.Pd.SD
4407	10738	198302012011011003	HAIRIL ANWAR, S.Pd
4422	10739	198302022011011003	GENCAR MARAH NIAGARA, S.Pd
4439	10740	198302042010012010	SITI APIYAH, S.Pd
4454	10741	198302062006042007	MUNIROH, S.Pd.SD
4469	10742	198302072009022004	LILIS, S.Pd
4500	10744	198302142010012009	ETI SUSANTI, S.Pd
4516	10745	198302222010011008	DEDI SETIAWAN, S.Pd
4756	10747	198303122014061003	BAHRUDIN, S.Pd
4563	10748	198303142010012008	IDAWIYAH, S.S
4757	10749	198303222014061001	MAKTUM, A.Ma
4608	10751	198304032014061003	SUPRI, S.Pd.I
723	10752	198304032014072002	INDAH UCU PRIYATIN, S.Pd
739	10753	198304082014061001	YUSEP KHAERUDIN, S.P.d
753	10754	198304092008012004	NUR KAMELIA, S.Pd
14777	10755	198304152010012010	NENENG HULIYACH, S.Pd
785	10756	198304162010012014	APRILIYANTI LESTARI, S.Pd
801	10757	198304172014061001	HATTA NUR ALAM, S..Pd
818	10758	198304182009021001	ABDUL SYUKUR, S.Pd
834	10759	198304202011011002	AEF SAEFUL MULYANA, S.Pd
849	10760	198304302006042009	UJAH HUJATI, S.Pd
865	10761	198305052006041007	RUDY MURNI SAPUTRO, S.Pd.
879	10762	198305112014062001	MAYA RISKA FITRIANI KUSUMA, A.Ma
895	10763	198305142011012005	ARI FIBRIYANTI, S.Pd
909	10764	198305152006042011	MARYANIH, S.Pd
924	10765	198305172010011011	CECEP SARIPUDIN, S.Pd
938	10766	198305252008012006	Hj. SUMIYATI, S.Pd
951	10767	198305282014062002	RINA MUTIARA, S.Pd
965	10768	198305302010012005	DAMAYANTI SAFITRI, S.Pd.SD
980	10769	198305302014062001	ASTRI PRAMESWARI, S.Pd
993	10770	198306092014061001	RAHMAT, S.Pd.SD
1009	10771	198306142014062001	LENI MARLINA, S.Pd
1024	10772	198306192011011004	RAJESH SULAIMAN, S.Pd
1048	10774	198307012011012004	YEYEN YULYANTI RAHAYU, S.Pd
1064	10775	198307072010012009	DEDE YULIANTI, S.Pd
1080	10776	198307112010012003	PITRIYANI, S.Pd.SD
1094	10777	198307112010012004	LELI KURNIA, S.Pd.I
1110	10778	198307152009021002	AWING ISNUGROHO, S.Pd
1125	10779	198307172010012009	ANISAH, S.Pd
1152	10781	198307192014071002	KOMARUDIN, S.Pd
1168	10782	198308042014082001	NURMAH, S.Pd.SD
1184	10783	198308072011011012	GUSTIAN CAHYADI BAHRI, S.Pd
1197	10784	198308122011012004	ANIK HARTINI, S.Pd.SD
1212	10785	198308142011012003	SUMARDILAH, S.Pd.SD
1226	10786	198308262008012002	NIHAYATUL MASKUROH, S.PD
1242	10787	198308282011011002	EMAN SULAEMAN, S.Pd
1273	10789	198309072009022003	YETIH MARYATIH, S.Pd
1287	10790	198309122008012009	RUKANAH, S.Pd.SD
1300	10791	198309152008011002	SAID BASROWI, S.Pd.SD
1313	10792	198309162009022004	SUHENI, S.PD
1328	10793	198309222010012007	DAMROH, S.Pd.SD
1343	10794	198309252010011008	RANGGA HARJATI, S.Pd
4628	10795	198310082014062002	SITI KOMARIAH, A.Ma.
1388	10797	198310142011011005	BASANA MARULI TUAH ARITONANG, S.Pd
1404	10798	198311012010012011	ERFIN SANITA, S.Pd
1419	10799	198311062014062002	NURNAINI, S.Pd
1435	10800	198311072008012002	NITA RISMAWATI, A.Ma.Pd
1451	10801	198311092008012002	ROHIMAH, S.Pd.I
1465	10802	198311202010011010	BAYI SUBKHI, S.Pd.SD
1481	10803	198312062014062003	DWI RAHMIYATI, S.Pd
1510	10805	198312152010012009	SHOFI ARBA`ATI, S.Si
1526	10806	198312212014061001	DONY KURNIA WIJAYA, S.Pd.I
1541	10807	198401012009021002	ANTON SUJARWO, S.Pd
1555	10808	198401022010012010	DIAN ARIANI, S.Pd.SD
1569	10809	198401062010012014	SHINDA MUSTIKA, S.Pd
1584	10810	198401142010012006	HENI PURNOMONINGSIH, S.Pd
1598	10811	198401152014061001	SURAHMAN, S.Pd.I
1613	10812	198401182011012002	TENGKU NINA KHAIRUNA, S.Pd
1852	10828	198404072014062001	ELI SUNARYATI, S.Pd.I
1868	10829	198404112011012006	LENI, S.Pd.SD
1883	10830	198404222009022003	SRI NUR AENI, S.Pd.SD
1897	10831	198405012014062001	TITIN HARTINI, S.Pd.SD
1912	10832	198405042011012008	RATU TIWIK HILDAWATI, S.Pd
1628	10813	198402032014061001	IIN BATARA, S.Pd
1643	10814	198402042014062001	FEBRI ASTUTI, S.Pd.SD
1658	10815	198402072010011007	PURNAMA HIDAYAT, S.Pd
14778	10817	198402082009022004	SAPTARINI, S.Pd
1705	10818	198402122006042009	SRI REJEKI ANJARSARI WULANDARI, S.Pd.I
1721	10819	198402162007012003	AZIJAH, S.Pd.SD
1749	10821	198402242009022003	RATIH PRATIWI, S.Pd
1765	10822	198402282014061001	DIAN HADIANA PURWA, S.Pd
1780	10823	198403052014062001	PANGESTI WAHYU UTAMI, S.Pd
1793	10824	198403072010012009	SAFITRI, S.Pd
1808	10825	198403102014061001	HENDI SUJANA, S.Pd.SD
1821	10826	198403112008012003	DWI HARIMURTI, S.Pd
1836	10827	198403262010012012	MUPLIHAH, S.Pd.SD
14779	16188	200105282025211016	MUHAMAD IRVAN SOPANDI
1944	10834	198405072014062002	CHOIRUL ULUM, S.Pd
1974	10836	198405152014071003	SYAFAAT WIDI HASTONO, S.Pd
1989	10837	198405222014061001	AJI SUBRATA, S.Pd
2004	10838	198406042010012011	PUJI FAUZIAH, S.Pd
14780	10839	198406062009022005	DIAN JUNIARTI, S.Si
2033	10840	198406062010012026	RESHA PERIPIYANI PURWANTI, S.Pd
2049	10841	198406062011012006	YUNI SISWANTI, S.Pd.SD
2065	10842	198406082008011004	JOKO PRAMONO, S.Pd
14781	10843	198406082011011003	TUBAGUS MUHAMMAD A.YANI, S.Pd
2095	10844	198406132014062002	JAMILAH, S.Pd.SD
2109	10845	198406152009022005	RENY NURIA ARY NINGSIH, S.Pd
2123	10846	198406272010012012	ANJAR YUNESTI, S.Pd.SD
2140	10847	198407022008012002	YULIAWATI, S.Pd. SD
2155	10848	198407072014061001	ENDANG SUTISNA, S.Pd.SD
2169	10849	198407192014062002	MURNASIH, S.Pd.SD
2187	10850	198407212014062002	AYANAH IKA PRATIWI, S.Pd.SD
2203	10851	198408022009022002	SITI MASITOH, S.Pd.SD
2219	10852	198408082010011013	INDRA ROPIDIN, S.Pd
2234	10853	198408102014062002	SUHARYANAH UMU ISLAMIAH, S.Pd.SD
2250	10854	198408122010011007	ANDI ERIYANTO, S.Pd.Jas
2265	10855	198408142010012017	SITI NURHADAYAH, S.Pd.SD
14782	10856	198408212009022005	IKA TUSLICHAH, S.Pd.I
2297	10857	198408242011011001	ARIF BAYU RUKHMANA, S.Pd
2328	10859	198409272010012006	SEPTI KUSUMA DEWI, S.Pd.SD
2360	10861	198409302010012011	EVI HERDIANI, S.Pd
2377	10862	198410022014061002	MAHFUD, S.Pd.SD
2409	10864	198410122010012009	NANI HANDAYANI, S.Pd.SD
14783	10865	198410282010011009	MOHAMAD HAQI ANAZILI, S.Pd
2471	10868	198411062014062001	SITI FAHRIYAH, S.Pd.I
2487	10869	198411102014062004	JULAEHA, S.Pd.SD
2518	10871	198411212011012004	SRI RUHYATIN, S.Pd
2534	10872	198411232010012009	FAUJIA, S.Pd
2550	10873	198411232011011002	NOVI SUSEN ANGGARAHANA, S.Pd
2565	10874	198411232011012004	EVI ULYANI, S.Pd.I
2578	10875	198411282014092001	INDANA ZULFA, S.Pd
2592	10876	198412012014062001	HADIJAH, S.Pd
2607	10877	198412072011012004	SITI NURYANI, S.Pd.SD
2620	10878	198412102014071002	SARIPUDIN, S.Pd.SD
2635	10879	198412122011011004	FAISAL MUNANDAR, S.Pd.SD
2650	10880	198412202011012004	MILA SRI MULYATI, S.Pd.SD
2665	10881	198412232014061003	MUHAMAD HAMZAH KARIMAH, S.Pd.SD
2696	10883	198412292010012010	IIN INAYAH, S.Pd
2710	10884	198501012010012013	SITI HALIMAH, S.Pd
2727	10885	198501012014062004	IIS SUMIYATI, S.Pd
2743	10886	198501092011012004	ARI YUNITA, S.Pd
2771	10888	198501182014061001	ADE FATHURROHMAN, S.Pd.SD
2787	10889	198501232014061001	DEDEN WAHYUDIN, S.Pd.SD
14784	16189	200105312025211025	UBAIDILLAH
2804	10890	198502052014062002	SITI MUTHIA SARI, S.Pd
2818	10891	198502092014062001	LIYA MULYAWAT I, S.Pd
2832	10892	198502132014061001	MOHAMAD ANWAR, S.Pd.SD
2865	10894	198502222009022002	RURI FEBRIAN, S.Pd
2898	10896	198502252014062002	YOYOH MASRUROH, S.Pd SD
2915	10897	198503012011012004	ASRI MARLIAH, S.Pd.SD
14785	10899	198503052014061001	MOHAMAD SOPI
2959	10900	198503082014061001	AHMAD FATONI, A.Ma
2975	10901	198503092010012012	EMMA WAHYUNI, S.Pd
2990	10902	198503242014062001	NUNUNG NURJANAH, S.Pd
3005	10903	198503272010012009	WAHYU DIAN RATRI, S.Sos
3018	10904	198503302011012007	RIZA UMAMI, S.Pd
3033	10905	198504062011012006	DESI ERFIANA, S.Pd
3049	10906	198504182006042005	EKA ISMIYANTI, S.Pd.SD
3066	10907	198504252011012005	SITI SOLIHAH, S.Pd
3079	10908	198504252014062001	HERNAWATI, S.Pd.SD
3092	10909	198505092010011012	SUTISNA, S.Pd
3108	10910	198505162010012007	FINA DWI HANDAYANI, S.PD.SD
3122	10911	198505292010011007	MOH DANAR HIDAYAH, S.Pd.SD
4392	10993	198611252010011003	MUHAMAD AROBI, S.Pd
3137	10912	198506052010011011	HERI IRAWAN, S.PD
3153	10913	198506052014061001	RASYIM SYAH, S.Pd.I
3184	10915	198506162010012013	NUNUNG NURJANAH, S.Pd.SD
3199	10916	198507032014061001	ARIF BUDYARTO, S.Pd
3214	10917	198507072014062001	ATIK SUTIANAH, S.Pd
3230	10918	198507122010011006	ACKBAR PRATAMA TANJUNG MURSY, S.Pd
3247	10919	198507132011012003	YULIANTI, S.Pd
3263	10920	198507142009022007	EMPEN SUPENTI, S.Pd.SD
3280	10921	198507152011012002	YULIA PUSPITASARI, S.Pd,
3311	10923	198507252014062002	YULIYANAH, S.Pd.SD
3326	10924	198508032011012005	TINA AGUSTINA RAHMAH, S.Pd.SD
3342	10925	198508072008012001	MIMIN ARSIKAH, S.PD.SD
3357	10926	198508072014071001	ZAENAL ARIFIN, S. Pd
3371	10927	198508112010011003	MUSTAGPIRI, S.PD
3402	10929	198508152011011004	DEDEN SAMSUL HUDA, S.Pd
3418	10930	198509032010011007	ASEP KURNIAWAN, S.Pd
3435	10931	198509102010012008	ENI LARASWATI, S.PD
3451	10932	198509102014061001	DEDI MULYASANA PRAMESTIADI, S.Pd.SD
3466	10933	198509202010012008	YUSRI, S.Pd
3480	10934	198510152010012009	GITA OKTAVIANI, S.Pd
3495	10935	198510162010011006	AHMAD SATIRI, S.Pd
3511	10936	198510192009021004	DEDE TRI GUNTORO, S.Pd
3526	10937	198510242014072001	SRI HAYATI NUPUS, S.Pd
3543	10938	198510272014062003	SITI SOPIAH, S.Pd
3560	10939	198510312011012003	LELY MULIAWATI, S.Pd.SD
3577	10940	198511132010012005	RINA MAHLAN, S.Pd
3592	10941	198511172014072001	ASTRI NOVIYANTI, S.Pd.SD
3609	10942	198511242010012008	LIA MARLIANA, S.Pd
14786	10943	198511242011012006	OVI NOVIANTI, S.Pd
3640	10944	198511252010012012	NURPAIJAH, S.Pd
3656	10945	198512142006042003	YUSNAENI, S.Pd.SD
3670	10946	198512142011011004	ALDI QORIDATULLAH, S.Pd.SD
3686	10947	198512162014071001	MUHAMAD SUDAERIYAKUB, S.Pd
3703	10948	198512222009042008	WINARTI, S.Pd.
3720	10949	198512242011011002	MUHAMMAD HASBI AL GHIFFARI, S.Pd
3735	10950	198512302010011009	SOPYAN HADI, S.Pd
3752	10951	198512312014061001	ARIF GUNAWAN, S.Pd.SD
3766	10952	198601012010012018	DEWI SINTA, S.Pd
3783	10953	198602032010012009	RD VERA FAROHATUL MARDIAH, S.Pd
3798	10954	198602042014061001	DEDE KURNIAWAN, S.Pd
3814	10955	198602052011011001	FEBI MUQTI, S.Pd.SD
3829	10956	198602102010012010	SANI RAHMAWATI, S.Pd
3844	10957	198602162014062001	FEBRIANA ROSITA DEWI, S.Pd.SD
3860	10958	198602172014061002	DENY YUSWANDI, S.Pd
3892	10960	198603012014062002	SITI NURILAH, S.Pd
3923	10962	198603142010012008	SITI AMALIAH, S.Pd
3939	10963	198603202011012004	KARTIKA NURSOVA, S.Pd
3955	10964	198603202014062001	RINA ULFIYANI, S.Pd.SD
3970	10965	198603252011012004	EUIS DEWI PRATIWI, S.Pd
3987	10966	198603272014072002	HENI MARYANI, S.Pd.SD
4002	10967	198604152009021002	YUYUS SURYANSYAH, S. Pd
4729	10968	198604182014062001	RATNA KUSUMAWATI, S.Pd
4032	10969	198604192010012003	TINA SARI HASTUTI, S.Pd. M.Pd
4731	10970	198604222014081001	AHMAD FAKHRI, S.Pd
4060	10971	198605082011012002	SRI MULYANI, S.Pd
4074	10972	198605082014062002	MEININ NURWAKHIDATIN ANDI SETIANA, S.Pd.SD
4104	10974	198605202010012010	ARNI KARTINI, S.Pd.I
4119	10975	198605222011012003	SITI ROMDANAH, S.Pd
4136	10976	198606072008012001	LAELY FITRIANA, S.PD
4166	10978	198606162008032001	NURAINI PUSPITASARI, S. Pd
4182	10979	198606172010012007	YUNI RAHMAWATI, S.Pd.
4197	10980	198606252010011003	TURANGGA KRISNA WALUYA, S.Pd
4212	10981	198607032011011002	DEPI SUNGKAWA, S.Pd
4227	10982	198607132010012008	LINA WIJAYANTI, S.Pd
14787	10983	198607142011011004	ERI SETYO SUKENDRO, S.Pd.Jas
4258	10984	198607312011012006	SARI KURNIASIH, S.Pd
14788	10985	198608142011011004	AR. SOPIAN, S.Pd
4286	10986	198609022011012007	MASRURI, S.Pd.I
4302	10987	198609222011012004	LUSI ROSMALIA, S.Pd
4317	10988	198610092011012003	SRI YANI, S.Pd
4334	10989	198611022011011005	MUHAMAD DEDI SURYADI, S.Pd
4349	10990	198611052011012004	RINI SITI ROCHMAH, S.Pd
4364	10991	198611062011012003	NURHASANAH, S.Pd
4378	10992	198611082011012007	YULIYANTI, S.Pd
14789	16190	200107042025211017	NANA SOUPRIATNA
4423	10995	198612162014062001	RIA MAHASTUTI, S.Pd
4440	10996	198612272014062001	KHAERUNISA, S.Pd
14790	10997	198701152010012003	RESTI KAMIARTI LESTARI, S.Pd
4470	10998	198702242009022002	PITRY CAHYA MUNGGARAN, A.Ma.
4485	10999	198703162011012009	PURWANTI SETYANINGSIH, S.Pd, M.Pd
4501	11000	198705032011012006	IRMA MAYASARI, S.Pd
4517	11001	198705212011012004	IIS FITRIANI, S.Pd
4533	11002	198707202011011004	ODANG MULYANA, S.Pd
4547	11003	198708132011012005	LIA ISBANDIAH, S.Pd
4564	11004	198708202011012008	NURHASANAH, S.Pd.I
4579	11005	198709132010012003	PRIMA MELATY, S.Pd.I
4594	11006	198711042010012006	DIAN NURHAYATI, S.Pd
4609	11007	198711252011012001	HESTI NOVITA DEWI, S.Pd.
724	11008	198802052011011001	ADYTIA PERDANA, S.Pd
740	11009	198802092011012005	ANIS FATATI, S.Pd
754	11010	198806092011011002	FIRDIAN WALUYO, S.Pd.Jas
770	11011	198806102011012003	YUNIA WENI LESTARI, S.Pd.I
786	11012	198808212011012003	CHANDY LISTRIASARI, S.Pd
802	11013	198810042011012006	SILSA SILVANA OKTAVIA, S.Pd.I
819	11014	198901032011012008	TITIN NIHAYATI, S.Pd
835	11015	198902202011012003	IMAS PERMASSARI, S.Pd
850	11016	198907122011012003	MUDRIKAH YULIANI, S.Pd.I
866	11017	199110122014032004	NURUL OKTAVIA NINGRUM JS, S.Pd
9882	11018	199404052017082001	INDIRA MARTHA NANGAMEKA, S.STP
42	11613	199807172020121006	MOHAMMAD FAISAL, S.IP
9332	11019	198412132006042005	RESDA YANITAULI SILALAHI, Amd.Keb.
5	11020	197610272005011007	WILLY PATRIA, SE, M.Si
6	11021	198105212009021003	HERA FAIZAL RACHMAT, S.Si
522	11022	197803202003122002	ROHAYATI, S.Psi.
14791	11023	199505272017081001	WAHYU DWIJAYANTO, S.STP
14792	16191	200112042025211024	SAHRUL RAMADHAN
14793	16192	200201012025211027	ERIK MUNPAHIR
14794	16193	200207162025211011	RIZKY LATHANSA
7	11024	199502082017081003	RAMDHAN RANDIKA, S.STP
4980	11026	198802122010121002	HARYONO, AMK
4988	11027	197604052011011001	AVIV FAHRUDIN, A.Md
5088	11040	199303082019031011	SELAMAT MAJU RUDIANTO PURBA, A.Md.RMIK
14795	11028	197308072006041003	FIRMAN AGUS HERIYANSYAH, ST.,M.Si.
14796	11030	197009191995031003	EHAN IHWANUDIN
4856	11031	198004232009022005	EMI APRIYANI, S.Pd
5026	11032	197803232011012008	dr. EKA PURNAMA DEWI R, SpOG
9884	11033	197909082010012008	PENI AMBARSARI, SE
14797	11034	196508172014091001	AGUS SHOLEH
14798	16194	200209102025211018	AFDHAL LATIEF
9885	11035	199502172019031010	ARIE CIPTA RAMADHAN, A.Md.T.K
5057	11036	198407142019032009	TITIN JULI PURWANTI, A.Md.Kep.
9413	11038	198711042019032009	NOVIATI ROHMATUL KHASANAH, S.Pi
8365	11039	199101042019031011	KRISTA ALFIANDANI, SE
14799	16195	200212102025211004	M.ABDUL KAHFI
11	11041	199411012019031012	MUHAMMAD HAITSAM GHIYATS, A.Md
5103	11042	198810152019031010	ADIL BAGUS IRAWAN, A.Md.A.K
8944	11043	199504152019031009	VINCENTIUS PASCAL PRIATMAJA, S.T
8538	11044	198904182019031015	AFTRIAN RAMADHANA PUTRA, S.Kom
14800	16196	200303232025211014	OKID AZIZI
5136	11046	198505072019031005	AMIN LUDFIANSAH, A.Md.Kep.
5145	11047	198510192019032013	TRI WAHYUNI, A.Md.Kep
9627	11049	198804202019032015	SASTIKA ALMI RAMADHANI, S.E.
9742	11115	198109112003121002	SYAMSOE ASTRA NEGARA, S.Pd.I., M.M.
14801	16197	200309072025211009	MUHAMAD NAJIB AHMAD ASSUYUTI
8539	11050	199001052019032009	ANITA GIRIYANA YUSUF, S.Kom
5180	11051	199106012019032020	FATIMAH RIZAL, A.Md.Farm
5189	11052	199209072019032020	LYNSAI SEVANY, A.Md.Kep
5198	11053	199306202019032020	FISSILMI DAKHILAH, S.Farm., Apt.
5206	11054	199312272019031014	DYTO PANDU PRATAMA, A.Md.Kep
8540	11055	199002212019031009	BAIHAQI YOGIE PRASETYO, ST
5225	11056	199508202019032013	DIAN HARTANTI, A.Md.RMIK
8946	11057	198709152019032007	ANTI SUSIANTI, S.T
5260	11060	198808262019032010	FRIDA GUSTRISITA, S.Farm., Apt.
5279	11062	198909162019031014	SUYATNO, A.Md.Kep
8821	11063	199004032019032012	ANGGARDHA PARAMITA, S.IP
8947	11064	199104282019032018	THIRESIA APRILIN SIR, ST
5724	11121	197807222019052001	SRI WAHYUNINGSIH, A.Md.Keb
14802	11067	199208112019011001	TOFIK HIDAYAT, S.T
8952	11068	199302162019032015	HANINA ROSA PRADITA, S.T
14803	16198	199708072025211093	ZIKRI AGUSTIAWINDIK
14804	16199	199412192025211054	TRI ARI SADEWO
14805	16200	199504152025211062	MHD.HAIKAL RAFKY
14806	16201	198012182025211049	YANA HERDIYANA
14807	16202	198304222025211056	DENI AFIATIN
5336	11069	199305132019032022	LAILA AZZAHRAH, S.Farm., Apt.
8954	11070	199308072019031009	MUHAMMAD ADI SAPUTRA, S.T
9630	11071	199310272019032023	KARINA SARI, S.E.
5362	11072	199404022019032021	DWI APRILIANI PUTERI, A.Md.Keb
6326	11725	198001242021212004	EVA FARIDA, A.Md.Keb
5370	11073	199511242019032020	NI MADE WIDYA ARISANDI, A.Md.K.L
5378	11074	199512142019032015	NOVIANA QUSNUL KHOTIMAH, A.Md.Kes.
5386	11075	199206292019032016	LISTYORINI ABU BAKAR, S.Tr
5395	11076	199510172019032019	SATYA MUSLIMAH, A.Pt
5403	11077	199603242019032010	LUVIANY GOUW, A.Md.RMIK
5412	11078	199604062019032010	FRILLI NUR HIDAYANTI, A.Md.Keb
14808	11079	199106282019032012	drg.. DEWI SARASWATI
5427	11080	198906122019032010	RAPINA SINAGA, A.Md.Farm
5434	11081	199210122019031016	OGI HERDIANSYAH, A.Md
14809	15592	196908092025211017	ADE SUMANTRI
5459	11084	198501132019032007	NETTI YULIANI, Apt.
5466	11085	199202252019032012	DISYA C WIYANTI, Apt.
5475	11086	198806192019032013	PUJI LESTARI HERYADI, Apt
5483	11087	198904212019032025	APRILIA WULANSARI, A.Md.Kep
14810	16203	196809112025211015	SYARIFUDIN HIDAYATULLOH
14811	16204	196912072025211020	ANJAYANA
14812	16205	197007042025211019	ROHMAT RAKIM
14813	16206	197010212025211013	SARDIMAN
14814	16207	197104052025211033	ADE HAMDANI
14815	16208	197107072025211033	SUWARDI
14816	16209	197108172025211070	MIHAR
5490	11088	198802122019032015	CAHYA BETTY SULISTYOWATI, Apt.
5497	11089	199211262019032021	MA`RIFATUL MAHMUDAH, Apt.
5512	11091	199309272019031008	SEPTIAN MAHDI, A.Md.Kep
5519	11092	198610072019031007	MULKAN NASIR, A.Md.T.E
5527	11093	199212272019032021	LUH GDE ANIDA ELFRYANI, A.Md.Rad
5534	11094	199209102019032026	RUTH ELIZABETH HUTASOIT, A.Md.Ft
5543	11095	198712022019032006	SIN PUTRIANI, A.Md.KG
9553	11114	198711032019032006	NOOR ARTI HIDAYANTI, A.Md
5558	11097	198404102019032012	SRI ROHAYANI, A.Md.Gz
5571	11099	198905222019031010	MOHAMMAD IRFAN SHOBARI, A.Md.K.L
5579	11100	199212252019032019	NISRINA RAHMAWATI, Apt.
5588	11101	199604122019032018	LELASARI, A.Md, Kep
14817	16210	197110062025211025	HIDAYAT
5611	11104	199206032019031016	SIGIT HERMANSYAH, A.Md
5631	11107	199207122019032014	YULIA PUSPITASARI, Apt.
14818	16211	197202092025211039	SUNARJA
5650	11110	199705122019032007	NUR AQMALIA, A.Md.RMIK
5657	11111	199403292019032019	MARCELIA DWI SANTIKA, A.Md.RM
14819	16212	197203102025211034	TAJUDIN
14820	16213	197204062025211041	JIRJIS
14821	16214	197207232025211018	DENI DEINURI
14822	16215	197208102025211054	AGUS SUPRIYADI
8258	11116	198911072019032017	RIZKI AMALIA, A.Md
5696	11117	197812032019052001	MAESAROH, A.Md.Keb
5703	11118	197502082019052001	ALIYAH, A.Md.Keb
5710	11119	199301052019032022	NURUL LATHIFAH, A.Md.Gz.
14823	11120	197907092019052004	CRISTINE WATI, A.Md.Keb
5732	11122	198101062019052007	KURNIA NINGSIH, A.Md.Keb
5738	11123	198105142019052001	LIANA CHRISTIA, A.Md.Keb
5744	11124	197909272019052003	HALIMAH TUSSA`DIYAH, A.Md.Keb
5751	11125	196905222019052001	JUARIAH, A.Md.Keb
5101	13345	199004182025042002	dr. ARINI NURLELA, Sp.P.D.
5759	11126	198012042019052002	DINI HERLINA, A.Md.Keb
5766	11127	197907102019052003	TUTI ALAWIYAH, A.Md.Keb
5772	11128	197806152019052002	ENDANG WAHYUNINGSIH, A.Md.Keb
5778	11129	197812212019052001	GRACE ANDRIATY DEASY, A.Md.Keb
5784	11130	197901032019052001	MARIA ULFAH, A.Md.Keb
5791	11131	197710172019052003	JUJU, A.Md.Keb
5798	11132	197903132019052003	SULASTRI, A.Md.Keb
5806	11133	197212052019052001	AGNES SAPTA DESIYANTI, A.Md.Keb
5813	11134	198009022019052003	DAHLIYANTI, A.Md.Keb
6054	11171	199302112019031007	MUHAMMAD IRFAN FARHANI, A.Md.Kep.
5818	11135	197301312019052001	ENI KURNIARTI, A.Md.Keb
14824	11136	198105032019052002	RANI HASTUTI, A.Md.Keb
5830	11137	198103112019052001	EUIS PANJIWATI, A.Md.Keb
5836	11138	198010042019052005	EEN NURAENI, A.Md.Keb
5843	11139	197806042019052003	LILIS FAOZIAH, A.Md.Keb
5851	11140	198012042019052003	SITI HOPIPAH, A.Md.Keb
5858	11141	198104212019052007	IIN INDRAYANI, A.Md.Keb
5866	11142	197703232019052002	TATI MULYATI, A.Md.Keb
14825	15711	198410092025211052	RAHMAT SETIAWAN
5872	11143	197703082019052001	NENG HASANAH, A.Md.Keb
5878	11144	197606072019052001	YAYAT NURHAYATI, A.Md.Keb
5884	11145	199103052019031010	RAHMAD KHALILAH, A.Md.Far.
5889	11146	197705282019052004	MAILINDA, A.Md.Keb
6063	11172	199604262019032009	KARTIKA ZUANNANDHA PUTRI, A.Md.Kep.
5895	11147	198003102019052002	NURLAILA, A.Md.Keb
5901	11148	198008072019052004	RUKYANI, A.Md.Keb
5909	11149	198404162019032011	IKE YUHANA APRILLIA, A.Md.Kep
5913	11150	198101312019052002	ALMAINI MANULU, A.Md.Keb
5920	11151	198103242019052004	SITI IKQLIMA, A.Md.Keb
5925	11152	197811082019052002	IIN NUR INDAH, A.Md.Keb
8753	11153	198902012019031006	NUGROHO TRI HUTOMO, S.T
8116	11154	199602132019032017	FEBRIANA INTAN KURNIASARI, SP
14826	11155	196102072006041008	RUSTAM
9119	11156	199310292019031007	INDRA PURWANTO, S.T
6160	11185	198303162008012006	MARISKA PILO, S.Kep.Ns.
9120	11157	199405052019031011	FIKRI DZIKRIL HAKIM, S.T
9121	11158	199207012019032020	ROHAESIH YULIATIN, S.T
9122	11159	198409122019031006	ADE WAHYUDI, S.T
9123	11160	199604262019032008	EVIANA MAHARANI, S.T
9124	11161	199211302019032026	SETIANINGSIH, S.T
9309	11162	199309112019031016	RAHMATULLAH, S.T
5989	11163	198505112019031008	dr. IVAN RINALDY , Sp.B
5996	11164	199103142019032010	FARA BERLIANA, A.Md.Keb
6004	11165	199003182019032019	EVIANA TRISMAWATI, A.Md.Kep.
14827	15903	199908102025212069	SITI PAIJAH
6013	11166	199403052019032019	SRI AYU RISKA SYAFITRI, A.Md.Keb
6021	11167	199610292019032013	DAYANTI, A.Md.Kep
6029	11168	198606072019032013	INGE SUCI HINDIANI, A.Md.Kep.
6038	11169	199204282019031012	DENI ARPIAN, A.Md.Kep.
6045	11170	199208232019031016	IRFAN HAKIM, A.Md, Kep
6070	11173	198407132019032008	dr. RIKA PURNAMASARI WIJAYA, Sp.PK
6077	11174	198502262019031005	MUHAMMAD AMARULLAH, Sp.An
6085	11175	198508302019031004	IFTIKAR ABDULLAH, Sp.OG
97	11230	199305162020122017	AKMALIATUL MUSYAROPAH, S.IKom.
6108	11178	199302092019032012	ISNUGRAHENI SUMARAH, A.Md.Farm
6114	11179	199302102019032020	LUKY PURNAMAWATI, A.Md.AK
6123	11180	199408042019032010	ROSSA SHABRINA, A.Md.Gz
6167	11186	197912262010012011	SRI LESTARI, A.Md.Kep
6130	11181	199507172019032021	ELISA NUR WIDIYA, Apt
6138	11182	199610132019032011	SYIFA NUR NAFI`AH, A.Md.Ft
6144	11183	199206162019032024	SURYANINGSIH, A.Md.RMIK
6152	11184	199308242019032016	AGUSTINA YOSSI TRISNASARI, A.Md.Kes
14828	11187	195902101981122002	SUJINAH, S.Pd
8976	11188	198704112019032007	SHINTA PARIRI ROWE, S.T
14829	11189	198001062006041008	JECKY, dr., S.Ked.
6193	11190	197806032019052001	LISTIANINGSIH, A.Md.Keb
8723	11301	199112212020121005	BUDI NUGROHO, S.Kom.
6199	11191	197806192009082001	dr. DITRIANA, M.Ked (paru), S
6207	11192	197308052019052001	EVANDORA, A.Md.Keb
82	11193	199212062016092001	DESI RIANI DWI PUTRI, S.IP
14830	11194	199612012018081001	I KADEK ARDI SUWANDA, S.IP.
83	11195	199609272018081001	RICKY EKA BIMANTARA, S.STP.
9382	11196	199602252018081002	RAHMAT HABIBI, S.STP.
8265	11197	199207072019031007	AHMAD MUHAROM, A.Md
14831	11198	199405112016091002	RIDWAN ADHA WIBOWO, S.IP
14832	16442	199612062025211060	MUHAMAD GILAR FAIZ AULIA
9384	11201	197803242002121002	IWAN SETIAWAN, S.Pd.I
9898	11202	199704062019082002	AULIA RIZQI MUTIARA PUTRI,, S.STP
6275	11203	197403091993012002	PRIMARTI ENDANG PALUPI, S.S.T
86	11204	199307312015071005	FIQRI REZA PUTRA, S.STP
8629	11205	197503012001121001	MUHAMMAD ZAKKI, SH
9900	11206	199002052020121004	SONI BAGAS MAHENDRA, S.Kom
6295	11207	199202282020121009	drg.. KEMAS IRSAN SA\\\\\\'BANI
6318	11212	198403192020121001	dr. MUHAMMAD FAUZI CHAIRUL HUSNA, Sp.OG.
6324	11213	198902202020122009	IRIN INTIANI, S.Farm., Apt.
6332	11214	199510292020122019	MALA OKTAVIANI, S.Farm., Apt.
9626	11302	199507072020121015	FIRDAUS KHOLIL, S.Kom.
6350	11217	199307182020122018	VERONICA RINI, S.Farm., Apt.
6391	11224	199408062020122013	VALENCIA TATI NATASHA PURBA, S.KM
6362	11219	199411202020122022	ISTIE DWI KISWINDARI, S.Farm., Apt.
9475	11223	198910242020121008	ABDUL ROHIM, S.Kom.
9569	11225	199202132020121009	REZA HANDARU WINASIS, S.Kom.
6402	11226	199004072020122011	NARSIAH, SE.
657	11227	199409152020121012	ANDITA EKA PRAYUDA, S.Pd.
8051	11228	198605232020121008	TEGUH SUKMA PRATAMA, S.E.
10347	11229	199404292020121009	IRFAN ZUL FAHMI, S.Kom.
8757	11231	199001222020122006	TRI ASTUTI, S.E.
663	11232	199601112020122013	SARMA, S.Pd.
6429	11233	199301062020122012	LINA SRI MARLINAWATI, S.KM
9781	11234	199312242020121011	AULIA RIZKY, S.T.
10681	11235	198708182020121006	MUHAMMAD ARIF BUDIMAN, S.Kom.
10220	11236	198910142020121007	DEDE SOPIYAN, S.Kom.
316	11237	198910102020121009	RENDI KURNIADHI, S.Kom.
10693	11238	199508272020121010	ABDUL MUHYI, S.IP.
671	11239	198502052020121004	ABDUL AZIS, S.Pd.I
10711	11240	199606022020121010	HARI HARDIANSYAH, S.IP.
459	11241	198911192020122011	DINI NURAINI MAHALLI, S.H.
6465	11242	199204132020121007	TONY TRISTAN SAPUTRA, S.Kom.
317	11243	199408102020121015	YUDI PERMANA, S.E.
677	11244	199208182020122010	MAYA AGUSTIN WAHYU RIANI, S.Pd.
6482	11245	199706252020121005	ANANDA JUNI PRATAMA, S.Kom.
14833	16582	197205292025211011	AKHMAD SAEHUDIN
9652	11246	199006122020122012	199006122020122012, S.E.
9477	11247	199003142020121011	ERWINSYAH, S.E.
683	11248	199207212020122006	SITI HUMAEROH, S.Pd.
10408	11249	199206292020121019	ADI PRATAMA, S.Kom.
686	11250	198910142020121006	ROHMATUL HATAMIMI, S.Pd.
688	11251	198506202020121008	RICKY ELBARANO, S.Pd.
8840	11252	199405122020122024	NANDA PRATIWI, S.Si.
10450	11253	199505162020121021	PANJI CAHYA PRI ARYA IKA NANDA, S.Kom.
692	11254	199004072020121005	ABDUL ROZAK, S.Pd.I
8496	11255	198501222020121005	ANDRIKA ONGGOKUSUMO, S.E.
10712	11256	199602042020121012	FEBRIAN ARDI NUGROHO, S.Si.Kom.
8497	11257	199003132020121020	MARSANDI EKO WICAKSONO, S.E.
697	11258	199308162020121010	ARIEF ARDY WIBOWO, S.Pd.
6562	11259	199606012020121010	RAMA AL AZIS DWIPUTRA, S.Kom
10392	11260	199509182020121009	ANGGER AIFADNAN, S.Kom.
10527	11261	198803252020121006	AHMAD SYARIPUDIN, S.Kom.
10669	11262	199107112020121013	OZIL AFINDRA PUTRA, S.Kom.
9518	11263	199308232020121014	NANDA RESTU PUTRA, S.Kom.
3	11264	199312212020121015	IRFANI DERMAWAN, S.H.
507	11265	198808102020121014	JAJANG NURJAMAN, S.Pd.
10574	11266	199504102020121013	MUHAMAD RIDWAN, S.Kom.
9879	11267	199604142020121013	MUHAMMAD RESTU PRABOWO, S.E.
8249	11268	199609142020121013	RIDWAN WICAKSONO, S.Kom.
8534	11269	199607172020121012	ISNAN ASSEGHAF, S.Kom.
281	11270	198810102020121011	JAYA, S.Sos.
10596	11271	199204032020121011	MUHAMAD ADE LUKMANUL HAKIM, S.Kom.
9883	11277	199407022020121013	AMIN BASNAWI, S.E.
10690	11272	198608212020121004	JIWANTORO NDARUMURSITO, S.Kom.
8042	11273	199308152020121015	KAHFI DIRGA CAHYA, S.Sos.
517	11274	199609182020121008	ERLAN NURDIANSYAH, S.M.
8820	11275	199701102020121011	SURYA  RAMADHAN, S.H.
10491	11276	199302212020121009	MUHAMAD SUKRON, S.Kom.
9108	11278	199606012020121009	GHAZIAN HAZAZI, S.T.
383	11279	199511162020121010	BAGUS ARYA NOVENDRI, S.IP.
9367	11280	199001232020121010	M. SHANDY, S.T.
526	11281	199607092020121006	IVAN MAULANA YUSUP, S.Pd.
528	11282	199006132020121008	ERIK PRATAMA, S.Pd.
10434	11283	198911282020122023	ZAKIYATUL MUS\\\\\\'IDAH, S.Kom.
10327	11284	199710122020122016	ANITA OCTAVIANTY, S.Ak.
9619	11285	199409262020122022	HANI NURLIYANI, S.Kom
533	11286	198712232020122008	ELISABETH ADITYA, S.Pd.
9299	11287	199106062020122013	SARAH NABILAH, S.Si.
9453	11288	199411062020122016	TIA ALPIANITA, S.E.
14834	16880	198506092025211079	HELMI HUSEN SUHENDAR
537	11289	198907312020122008	RONAWAN, S.Pd.
10003	11290	199507042020122020	LISA AZAHRA, S.E.
10468	11291	199702182020122012	FANNY FEBRIANI, S.E.
8942	11292	199208112020122017	PUTRI CERIA AGUSTINA, S.T.
8104	11300	199507302020121008	AKBAR NOOR SYAHRIL SIDIK, S.Kom.
9731	11293	199509082020122030	OLA KHUSNUL KHOTIMAH, S.T.
10	11294	198805142020121005	ADRYAN STIA RAMADHAN, S.Kom.
544	11295	199011152020121012	RIZKY NOVIANDY, S.Pd.
9623	11296	199504062020122023	MAYGRES ROMI, S.Kom.
14835	11297	199310102020122024	MILA RIFA\\\\\\'ATUL MAHMUDAH, S.Pd.I
5104	11298	199208022020121012	DEA RIJKI NUROHMAN, S.Kom.
10406	11299	198702032020121003	MOCHAMAD HERRY S, S.IP.
10575	11303	198412292020121005	MUJAHIDIN, S.H.
10247	11304	199607222020121013	ARIP RAHMAT HAKIM, S.Kom.
8876	11305	199103152020121011	CHANDRA KURNIAWAN, S.Kom.
14836	11306	199308232020121020	OPI GUSSENO PARISHA, S.IP.
10281	11307	199308062020121007	RAHMAT ALI YATENDRA, S.Kom.
10723	11308	199701012020121008	ARY AHMAD JANUAR, S.Kom.
10469	11309	199006162020121010	BOBY PRIHANDOKO, S.Kom.
8105	11310	199403292020121012	M. MUNAJAT, S.T.
8541	11311	199010272020121014	KHRESNARIO SURYA GUMILANG, S.Kom.
9628	11312	198609282020121003	GATOT PRIHATNO, S.Kom.
14837	11313	199002022020121016	AGUNG PERMATA BUNDA, S.Pd.
10678	11314	199001032020121007	MUHAMAD ROSYID, S.IP.
10638	11315	198912082020121005	DEDE NURDIANSYAH, S.Kom.
14838	11316	199304252020121010	FAISAL HARIS, S.Pd.I
9500	11317	199103212020121009	NUGRAHA HARI RAMADI, S.Or
8724	11318	199504212020121011	AHMAD KABIR RIFA\\\\\\'I, S.Kom.
9629	11319	199006142020121009	ABDUL AZIZ, S.E.
9886	11320	199409112020121016	ARDA DILAH, S.Psi.
8948	11321	199603162020121006	IQBAL ALBANA AKBAR, S.T.
22	11322	199403252020121008	ABDUL HARIS NURYAKIN, S.H.
10356	11339	199703102020121008	FIRHAN ADNAN SOFYAN DENOOR, S.Kom
8542	11323	199402162020121007	FUZI NUGRAHA, S.Kom
9740	11324	199012272020121009	DENI CATUR WICAKSONO, S.Kom
5337	11325	199005202020121010	ACHMAD BASOFI, S.Kom
14839	11326	199404202020121013	AGUNG PRASETIO, S.Pd.
9111	11327	199404172020121014	FACHRUL FADILLA, ST
9888	11328	199507212020121013	AHMAD HUDZAIFI, S.Sos
14840	11340	198705312020121009	ENDRO KUSINDRIANTO, S.Pd
222	11329	199607052020121009	MUHAMAD VARIE RIZKY, S.H.
8957	11330	198511012020121004	ADHI TRENGGONO, SE
10328	11331	199606072020121011	RICQY ABDURRAHMAN SIDIK, S.Kom
10313	11332	198902142020121009	FANNY KURNIAWAN, S. Kom
5404	11333	199610172020121008	PRAPTANA RIZKY RESPATI, S.Kom
5413	11334	198910102020121008	PRISTA SAHAYADI, S.Kom.
5422	11335	199602282020121009	MUHAMAD AAN BURHANUDIN, S.AP
8045	11336	199402222020121008	DYAS PUTRA PRATAMA, S.Psi
223	11337	199012032020121008	SALAHUDIN AL HABIBI, S.H.
5443	11338	199509182020121008	RESYA MAULANA, S.Kom
9890	11341	199609102020121006	ANDHIKA SETYA PRADANA, S.Psi.
9334	11342	199311122020121008	PRAMUDA DADANG WASNARDI, S.Kom
8879	11343	198512132020121008	ERRY HANDOYO, S.Kom
14841	11344	199006102020121009	BANI CHASAN, S.Pd.I
9454	11345	199309142020121004	ANGGIKHA PRATAMA, SE
46	11367	198810052020121010	GUNAWAN, SE
8544	11346	199107042020122024	DEVITA RULYANA, S.Kom
8046	11347	199412262020122013	DESI AYU LESTARI, S.E.
10204	11348	199109012020121016	LUTFI, S.Kom
36	11349	199108262020122015	NINA AGUSTINA, SH
38	11350	198907132020122011	IDA ADHA, S.H.
14842	11389	198902072020122007	FITRI JAYANTI RAHAYU, S.Pd
8961	11351	198708212020121006	RANDY BACHTIAR, SH
8256	11352	199509172020122021	AMIN SEPTIANINGSIH, S.Si.
10513	11353	198907312020121007	ABDUL AZIZ, S.Kom
41	11354	199008112020122011	PRISILIA INNATIKA WAHYUNINGTRIAS, S.M.B
9892	11361	199212272020121011	FAHMI FATHURAHMAN, S.Kom
9891	11355	198905082020122014	SOFI NUR FITRIA SAHANI, S.Psi.
10329	11356	199405182020121013	FAHRI MAHADITYA, S.T
5589	11357	198507042020121009	ANGGAR PRIHANDOYO, S.Kom
14843	11358	198907112020122012	SUHAERAH, S.Pd.I
10553	11359	199406062020121015	AGUS SUPRATMAN, S.T
43	11360	198903042020122009	SHELLY STEVANI SUGIHARTO, S.E
10205	11362	199309012020122022	EKA SEPTI WULANDARI, S.E
8963	11363	199610292020121015	MUHAMMAD GHIFFARI RACHMAN, S.T.
8400	11364	199202272020121016	FEBRI RICANDRA, S.E
8964	11365	199207052020121007	ZULKIFLI FAIZAL, S.T.
8965	11366	199105192020121005	ERIC BARZANI, S.T.
8885	11368	198812242020122011	ELINA FIKADESTIANA , S.E.
5672	11369	199101232020121005	HARY RAHARDIAN, S.Kep., Ns.
293	11370	198910012020121013	ROBY AWALUDIN, S.Sos
14844	11371	199203032020122017	SITI SUHAMI, S.Pd
8618	11372	199502182020122023	RINDANG KUSUMANINGGAR, S.Kom
14845	11373	199701042020122019	NURUL AISYAH SARTIKA, S.Pd
294	11374	199304222020122019	DEWI MUFLIHAH, SE
8553	11375	198705132020122008	MELLISA EDRIANINGTYAS, S.Kom
9415	11376	199604072020122025	MIA DAMAYANTI, S.M
14846	11377	198809062020122012	UMU SULAEMAH, S.Pd.I
14847	11378	199212152020122008	WANDA NUNGKI AGUSTINA, S.Pd
10435	11379	199504102020122015	DEVI APRIYANI, S.E
14848	11380	199409242020122029	HERLINA, S.Pd
9894	11381	199101072020122011	RENI BANDARI ABDI, S.Sos
10554	11382	199503202020122018	SULISTIANI, S.Kom
8259	11383	199509192020122016	KHUSNA AFIFAH, S.Si
6351	11473	199006272020122010	ELI KUSTIAWANTI, A.Md
8561	11384	199311202020122021	RATU HAIRANI NOVIANA, S.Kom
8727	11385	198510202020122003	TRI OKTAVIANNY, S.E
8047	11386	199511252020122016	INDAHWATI ISMAYA,  S.Tr.Sos
10283	11387	199509152020122019	LETIFA EKA WAHYUNI, S.E
14849	11388	198702172020122009	ARLIANY DWI NGAYANI, S.Pd
10248	11390	199105202020122020	VETI SETTI PUTRI, ST
62	11391	199410112020122019	THERESIA OKTAVIA HUTASOIT, S.H
8330	11392	199505052020122033	DWI FATIATUL IZZA, S.Kom
8830	11393	199505112020122023	DWI CAHYANINGSIH, S.Si
14850	11398	199504282020122018	KHAIRUNNISA, S.Pd
5837	11394	199006222020122012	FARADISA YULANSA, S.E
8260	11395	199309222020122024	SYLVIA AYU LESTARI, S.Si
14851	11396	199103282020122014	DIAH RAHMAWATI, S.Pd
14852	11397	199004072020122018	ADELINA EKA SHAFETSILA, S.Pd
300	11399	199605262020122019	MIA EKASATI, S.M
10168	11400	199602072020122024	PUTRI RAMADHANI UTAMI, S.E
14853	11401	199405162020122025	HUSNIL KHATIMAH, S.Pd
70	11402	199210302020122022	IRMA YUNINGSIH, S.Kom
14854	11403	199105092020122016	MAGFIROH TUILLAHIYAH, S.Pd.I
5902	11404	199606302020122016	KHAIRANNISA NURWAN,  S.Tr.Kes
6356	11474	199005052020122012	LIZ ELVIN EKAWATI, A.Md.Keb
14855	11405	198602032020122009	RANY FEPRY ANDIN, S.Pd
8568	11406	199504192020122022	LISMAYANI USMAN, S.Si
9747	11407	198611082020122008	ASTRI AYUNINGTIAS, S.Mn
9508	11408	199609122020122030	ADHE EVA ANDRIANA, S.E
8569	11414	198510112020121002	WAWAN DUWI LESTARI, A.Md
608	11409	199512312020122025	DEWI YAYAN SALMIATI, S.Pd
609	11410	198603132020122015	DEWI WINARTI, S.Pd
610	11411	199411012020122023	WIDYAN SULISTYANI, S.Pd
9212	11412	199004182020121015	KUKUH IMANTO, S.E
8262	11413	199309012020121008	ANGGI REJA PERMANA, S.Kom
76	11415	199306142020121008	YOSUA, S.E
9471	11416	199708062020121012	ROHMAT HIDAYATULLOH, S.Kom
8831	11417	199308072020121011	RIDHO JATMIKO UTAMA, S.E
8049	11418	198701232020122007	EKA NURLAELA, S.Psi
8117	11419	199702282020121014	FARIS GENIS YUDI PERDANA, S.Kom
5997	11420	199710012020122012	KARTIKA AULINABILLA, A.Md.Farm
6005	11421	199304182020122008	SARAS ARIESTIANA, A.Md.RMIK
6014	11422	198905032020122011	VINA FITRIANA,  A.Md.PK
6022	11423	199601062020122013	AAH FATHONAH,  A.Md.KG
6030	11424	199110262020122009	RIRI NURDIYANTI, A.Md.,Keb
6039	11425	199007192020122019	SITI NURLAELASARI,  A.Md.Gz
6046	11426	199801282020122010	PIPIT FITRIANI, A.Md. Keb
6055	11427	199803022020122009	YUYUN NURMALA, A.Md. Gz.
6064	11428	199508312020122013	AGUSTINA DWINURYANTI,  A.Md.Gz
8263	11429	198807092020122010	USWATUN HASANAH,  A.Md
9921	11497	199606132020121016	ADE HIDAYAT, A.Md
6078	11430	199412312020122021	LULU\\\\\\' KHUSNUL BAROKAH, A.Md.Ft.
8975	11431	199204282020121012	FAISHAL FUAD, A.Md
8264	11432	198709132020121008	RIAN SEPTIAN, A.Md
6100	11433	198901272020122009	LIA LISMAYANTI, A.Md. Keb
6466	11498	199708222020121005	DEA RIFKI MAHITA, A.Md. Far
6109	11434	198606102020122005	FIKI AYU NINGSIH, A.Md.MIKRM
6115	11435	199302272020122015	INDAH RAMADHANI,  A.Md.KG
6124	11436	199705232020122011	CINDY PRATIKA HANDAYANI, A.Md.Keb
6131	11437	198606052020122006	TUTI YUNIARTI, A.Md.Farm
6174	11443	199611152020122012	THERESIA MELINA TURNIP, A.Md.Gz
9635	11438	199904092020122003	DIAN ARI RAHMAWATI, A.Md
6145	11439	199410312020122016	LITA OVIANA, A.Md. Keb
6153	11440	199404132020122013	PUNGKI PURNAWATI, A.Md. Keb
6161	11441	199304072020122020	MARATUS SHOLIKAH, A.Md. Keb
6168	11442	199510252020122014	HELIYA, A.Md. Gz
8099	11781	197812282021211006	ARIEF PRIANTO, A.Md.P
6180	11444	198906232020122005	WAHYU PURNANINGSIH, A.Md.Farm
6187	11445	198905132020122015	ENIKE, A.Md. RM
6194	11446	199208262020122014	NURUL KHOTAMIAH, A.Md.Kep
6200	11447	199005022020122009	DWI FITRIYANTI, A.Md.Keb
6208	11448	198710042020122004	WESTY OKTANTI, A.Md. Farm
6214	11449	199311052020122011	NOVIA WULAN DARI, A.Md. Gz
6222	11450	199603172020122017	NURASIYAH, A.Md.AK
6227	11451	199410152020122012	PUTRI YANA NEILOVAR, A.Md.RMIK.
9350	11452	199803072020122008	LULU NAHDILLAH, A.Md
6238	11453	199801112020122005	AMARANGGANA DWISTYDEIO ARMANDA, A.Md.Gz
8980	11454	199107142020122018	SUCI WULANDARI, A.Md
6249	11455	198807172020122009	CHILDA AMELIA, A.Md.Keb
8573	11456	199010052020121012	TEGUH PRATIKA, A.Md.
8839	11457	199901112020122002	NAHDIAH RAMADHANTY, A.Md.Ak.
8828	11628	199403072020121013	MAFTUL FAHRULROHMAN, S.Si
6268	11458	199105072020122013	VIKA PRATIWI, A.Md. Keb
9899	11459	199505042020122019	EKA MAY ERMAWATI, A.Md.
6281	11460	199509222020122025	ELLY KURNIASARI, A.Md. Keb
6287	11461	198902212020122009	SITI RIZKI AMALIA, A.Md. Keb
6292	11462	199509152020122015	DWI RENDIANI SEPTA, A.Md.Gz
6296	11463	199506282020122021	ELLA OFTAPI SIJABAT, A.M.K
6300	11464	199311032020122014	ANIS RACHMAWATI, A.Md.KG
6306	11465	198603152020122005	VERA AMALIA, A.Md
8985	11466	199001072020122009	TANTI ASTRIANI SARASWATI, A.Md
9310	11467	199307172020122014	IREN DAMAYANTI, A.Md
8756	11472	199311192020122020	SITI HALWAH, A.Md
6319	11468	198502232020122005	IKA ARIANI, A.Md.Keb
6325	11469	199305092020122012	FIKA ANGGRAENI, A.Md
6333	11470	199611062020122015	NOFA IRSALINA ADANI, A.Md
6339	11471	199507262020122011	NOVIA YULIANA, A.Md.Keb
6363	11475	199612082020122018	AJENG KHALISHAH GINATULLAH, A.Md.Gz
8267	11476	199103072020122010	IRMA BUTARBUTAR, A.Md.Kom
6375	11477	199607042020122013	WULAN JULI ASHARI, A.Md.Farm
6381	11478	199808302020122003	ROSA AYULIA AZHARI, A.Md.Gz
14856	11629	198710082020122009	NIA KURNIASARI, S.Pd
6385	11479	199104302020122012	LIANTY UTAMI, A.Md
6392	11480	199310082020122019	HUSNUL KHATIMAH, A.Md.Keb.
6397	11481	198909262020122007	LISA RIHANA KHAIRANI, A.Md.Keb
6403	11482	199306012020122010	RATNA KARTIKA SARI, A.Md.Farm
6406	11483	199305302020122011	ELA FADILAH, A.Md.KG
9650	11484	199707012020121008	ADITYA RISKY BAYUNUGRAHA, A.Md.Ak
6413	11485	199609122020122020	ASHITA SEPTINA UTAMI, A.Md.Kes.
6418	11486	199504012020122010	ADELLA ZEIN KENRATRI, A.Md.
314	11487	199205132020122019	INAYATI AMINI, A.Md
6425	11488	199712272020122004	DWI NUR CAHYANI, A.Md. Farm
8900	11489	198912202020122009	AYU MANDILA, A.Md.
6434	11490	199311192020121010	IMAM IBNUL MUBAROK, A.Md.,Farm
9311	11491	198510012020121004	MAHSUNI, A.Md. Kom
8581	11499	199203282020121007	DAMYATI, A.Md
6442	11492	199503272020122025	ANGGUN PRIHATININGRUM, A.Md
9517	11493	199106292020121010	FIKRY ABDILLAH, A.Md.
8277	11494	198812112020121014	ACHMAD HADIYANSYAH, A.Md
8279	11495	198704092020121006	AROZAWATO  ZEGA, A.Md
9919	11496	199610202020121012	IMAM MAULANA SIDIQ, A.Md
6476	11500	199403122020122010	EVI FITRIATUL ADAWIYAH, A.Md.Keb
6483	11501	199502112020122012	VERA PUJI ASTUTI, A.Md.AK
680	11502	199312152020121012	MALVALINDO AL HABSY, A.Md
6494	11503	199701312020122009	FITRIA DWIASTUTI, A.Md.AK
14857	11630	198910132020121011	AKHMAD JUBAEDI, S.Pd.I
6499	11504	199505282020122017	MEGA NUR EVERYDAYANTI, A.Md
6504	11505	199704212020122012	ANNAFI NUR LAILI HERYULIANTO, A.Md.AK
6510	11506	199005132020122014	NIA NURMALASARI, A.Md
6517	11507	199312252020122021	TIARA ROSMALINA, A.Md.KG
9932	11508	199710142020121005	HAUNA HALIMAN, A.Md.I.P.
6527	11509	199109252020122009	RIKA NOVIANTI, A.Md.Keb
6533	11510	199811012020122004	NOVITA APRIYANI, A.Md.Ak.
6542	11512	199506202020122022	ERLINNISA NIRMALA, S.Farm, Apt.
6563	11515	199004072020121006	UESUL CHURNI, S.Si., Apt.
6568	11516	199311252020122011	LASTRI PANJAITAN, S.Farm., Apt
6586	11519	199402022020121010	MOCHAMAD FEBRI ANDRIAN, S.Farm, Apt.
4874	11521	199002122020121014	FAJAR SANTOSO, S.Farm., Apt.
4880	11522	199309282020121004	EKO PRANATA LIMBONG, S. Farm., Apt.
4905	11526	199105122020122023	ICHA MEYLISA, S. Farm., Apt.
4911	11527	199112212020122016	DWI PURNAMASARI, S.Farm., Apt.
4917	11528	199406272020122030	TINE SAYYIDATINA ROSMALIA, S.Farm., Apt.
4923	11529	199210222020122006	MORITA SIRAIT, S.Farm., Apt.
4953	11534	198107062020121001	dr. DOUGLAS RONALD B. SIAGIAN, Sp.P.D.
4989	11539	199405232020122024	DINI ELINDA, S.Farm., Apt.
4997	11540	198804112020122009	SALMA SYARIFAH ELHAITAMI, S.Farm., Apt
14858	11541	199006102020122008	LIDEO LORIA SITOMPUL, S.Farm., Apt.
5019	11543	198905152020122010	LIA HAYATUDDINIYAH, S. Farm., Apt.
5346	11582	199012052020121010	DESWIEN HERIYANTO, S.Farm., Apt.
5027	11544	199010232020122015	DWI RESTIANA, S.Farm., Apt.
5035	11545	198901212020122010	ERLITA, S.Farm., Apt.
5042	11546	198605222020122006	WAHYU LISTYORINI, S.Farm., Apt
5050	11547	199409122020122007	ELFIRA SARI, S.Farm., Apt
5354	11583	199607142020121014	apt.. MUHAMMAD FAJAR DWI PUTRA, S.Farm
5058	11548	198710112020122008	IRMAWATY NAPITUPULU, S.Farm., Apt.
5089	11552	199508142020122016	NINDYA BUDIANA PUTRI, S.Farm., Apt
5096	11553	199102142020122008	DEA PRISTIN FEBRIYANTI, S.Farm., Apt
57	11636	199208162020121015	RIZKY AGUSTIAN MUBAROK, S.E
5121	11556	199507172020122020	ANGGIA PERAMAHANI, S.Farm., Apt.
5137	11558	199302042020122018	SHIFA SILFIA, S.Farm., Apt.
5146	11559	198712252020122013	SAIDAH PERMATA SARI, S.Farm., Apt.
5181	11563	198303152020121001	dr. DJAYA PURNAMA, Sp.An
5190	11564	198206162020122001	dr. ESTU SETYA ANDARI, Sp. Rad
5199	11565	199503292020122026	drg.. ROSITA ANGGRAENI, S.KG
5207	11566	198603012020122009	apt. NURDIANA MARETHA MAYASARI, S.Farm
5216	11567	198912282020122019	DEWI MURNI, S. Farm., Apt.
5226	11568	198812292020122015	NISA MILATI BIYANTINI, drg.
5234	11569	199512262020122010	NADIA RAHMIANI, S.Farm., Apt
5242	11570	199201072020122013	RIA CAHYA ANDRIANA, S. Farm., Apt.
5261	11572	199110212020122014	HIMATUL MILLAH, S.Farm., Apt.
5270	11573	198203062020121001	dr.. JOHAN, Sp.OG
5280	11574	198803052020122004	HANA NABILA, S.Farm., Apt
5288	11575	198905262020122008	RENY KUSUMA WARDANI, S.Farm.,Apt.
5297	11576	199511262020121006	ANDRIANTO SAPUTRO, S.Farm., Apt
5322	11579	199011022020121008	RENDY NOVRIANDY PANJAITAN, S.Farm., Apt.
5338	11581	199606142020122016	AMALIA NUR KHASANAH, S.Farm., Apt.
5363	11584	199311052020122013	GITA WIJIYANTI, S.Farm., Apt.
5371	11585	199409232020121015	MUHAMAD YQBAL, S. Farm., Apt.
10314	11588	199602162020122013	ARISTA FAOZIYANTI, S.E
8822	11589	199306132020122009	FELA ANITA SANDRA, S.H
8959	11590	198804252020121005	MUHAMMAD ZAID RAMADHAN, S.E
14859	11591	199305132020122020	LIA YULIANI, S.Pd
10654	11592	199210072020122014	RIZKY RIA KUMALADEWI, S.Kom
8252	11593	199305312020122010	RINDANG NDARU PUSPITA, S.Si.
10745	11594	198907072020121019	MUHAMAD JULIANTO, S.E
8254	11595	199108092020121009	GILANG MATRIANSYAH DWI PUTRA, S.T
32	11596	199409112020121021	CHEFY RAYNALDIE, S.H
9333	11597	199212112020122026	MUTIA EFENDY, SE
291	11603	198909132020121010	ADE IMAM SUHAKIM, S.E.
8255	11598	199006142020122010	CAMELIA FAHMI, S.IP.
8616	11599	198904052020121010	TEGUH MUJIONO, S.Kom
10746	11600	198904272020122013	GADIS PUSPA DEWI, S.Kom
5498	11601	199701282020122022	AYU RAMADLAN, S.Tr. Kes
9552	11602	199401012020121026	MUHAMAR, S.Kom
10492	11604	199204252020122019	APRILIA DEA ARISANDI, S.E
14860	11605	198808212020121008	ANDI, S.Pd
386	11606	199101082020122011	TRISA SUKMA ADASTRI, SE
387	11607	199112032020121010	YUGA KUSUMA NUGRAHA, S.I.P.
8823	11608	199003022020121012	NUR ANWAR, S.Si
8824	11609	199110152020121009	MUHAMMAD BAHTIAR, S.Si
388	11610	198501202020121003	ASEP JALALUDIN, S.IP
5572	11611	199606142020121013	KHAERUL BAHRI, S.Kom
8547	11612	198507172020121004	BUDI KURNIAWAN, ST
14861	18316	199212152025211091	AKHMAD REDI SALIM, S.Pd
5597	11614	199104262020121009	YUSRIL  IHZA, S.Kep, Ns
10266	11615	198806072020121004	FATTAH SHOBIRIL ANAM, S.Kom
9631	11616	198509112020121004	IRFAN PRATAMA, S.E.
9210	11617	199308212020121015	PERY PARASIA, SE
5625	11618	199101282020121009	MUHAMAD AMRI YUSUF, S.KM
5971	11672	197909192008031002	dr. FARDIAN MARTINUS, Sp.An
9503	11619	198412012020121006	AINUL ALIM, S.IP
8257	11620	199512242020121007	FAJAR ALAMSYAH, S.Kom
14862	11621	199305312020121012	MUBTADI, S.Pd.I
14863	11622	198811072020121014	AHMAD SAKIB, S.Pd.I
9307	11637	198903052020121009	RIJAL EDYANTA BARUS, S.Kom
9306	11623	199209182020121012	SAHID HIDAYAT, S.Si
14864	11624	199208232020122012	PUTRI PRATIWI, S.Pd.
10357	11625	199402222020122019	NELIN PUTRI BINANGKIT, S.IP
8827	11626	199307172020121012	WIDA NUR HASAN, S.Si.
48	11627	199505092020122027	ANISA AYUNINGTIAS, S.H.
14865	15929	200302142025211015	ADI PRASETYO
5711	11631	199602162020121007	FAIZAL QADHARI, S.Tr.KL
9743	11632	199109252020121007	ARBY LIGIA PRABOWO, S.T.
9370	11633	199105122020121013	MUHAMMAD HARRY SUPRIYADI, S.ST
14866	11634	199009052020122015	NURMALA SARI, S.Pd.
8829	11635	199102112020121012	GALIH FEBRIANTO, S.Si
296	11638	199801052020122010	IRMA HIMMATYS SUROYA IZZAH, S.Tr.Ak.
9116	11639	199107102020121009	MUHAMMAD MUKHLISIN, S.T.
10666	11640	199402122020121012	ASHARI RAMADHAN, S.E.
14867	11641	198906082020121008	JAHARI, S.Pd.l
8967	11642	199507182020121010	RYAN TANTYO, S.T
9745	11643	199008102020121011	YAYAN SUPRIATNA,  S.Kom.
297	11644	199402162020122014	MELINDA FEBRINA, S.Ak
10029	11645	198507092020121008	SAZLIZAL MUTTAQIEN, SE
14868	11646	198909112020122017	NENENG NURYANI, S.Pd.
8969	11647	198511212020121004	NOVA ARDHYANTO, ST
8115	11648	199801122020122013	DITA DWI RAHMA, S.P
8437	11649	197508052009021001	RASIMAN, S.Sos.
14869	11650	198706052020062001	MULYATI, S.Pd
5844	11651	198808222017052003	LUSIANA, A.Md.Keb
6201	11703	197611162021212002	MIA HERMIATI, A.Md.Kep
5859	11653	198306232005012006	EVY NURSA`ADAH, S.Si.Apt
9554	11655	197611052008101001	TB IWAN MULYAWAN, S.P., M.Si.
8261	11656	199404132016091003	RIFALDI AHMAD, S.STP.
8048	11657	199412162016091002	MUHAMAD SOFYAN, S.STP
9308	11659	197609292006041012	UMAR DANI BARUS, A.Md.
9746	11661	199710122020082002	FISTIA SHAVIRA HERAWAN, S.STP.
5914	11662	197709022005012006	dr. KRISTINA DIAN ISMAYAWATI, Sp.M
9374	11663	198512142005011001	ERWIND WAHYU NUGROHO, S.H.
74	11664	198707102014021001	RIZKY MAWARDI, S.H.
75	11665	199005092012061002	RIO FAHRIDHO RAHMAT, S.STP.
5936	11666	198708282017042004	KRISTIANI GULO, A.Md.Keb.
9896	11667	199406242016091001	ANANDA RIZKY NUGRAHA, S.STP
14870	11668	196606132007012021	NANI YUANA, SE.
8754	11669	198305042014071003	FIKRON RAHMAT TANU, A.Md
5959	11670	198008242010012006	HERLINA, AM.AK
6244	11710	197707022021212006	ENOK UBAIDATUL ISLAMIYAH, S.Kep., Ns
10169	11673	199412182016091001	MOHAMAD RIDWAN SAPUTRA, S.STP
5982	11674	198011222021212002	SRI MARYATI, A.Md.Keb
5990	11675	198106012021212008	ALIYAH, SKM
5998	11676	198210192021212006	NUROCHMAH, S.KM
6006	11677	197704012021212003	YATI, A.Md.Kep
6015	11678	197710022021212007	HERAWATI, A. Md.Kep
6023	11679	198205112021211006	KURDI, A.Md.Kep
6031	11680	197612302021212004	NINE NURAENI, Amd.KL
6040	11681	198010022021212006	KOMARIAH, A.Md.Keb
6047	11682	197804102021212008	NANI MULYANI, AMK
6056	11683	198106122021211008	M. AMIN, A.Md.Kep
6065	11684	198201012021211005	DEDY SUDRAJAT, A.Md.Kep
6071	11685	198006212021212006	ITA ROSITA, A.Md. Kep
6079	11686	197905112021211005	MADHOSIM, A.Md.Kep
6086	11687	198010252021211002	MASUD, A.Md.Kep
6093	11688	198209182021212006	SARTINI, A.Md.Kep
6101	11689	198307082021212007	PUSPA YULIANTI, S.KM
6110	11690	197808122021212008	SITI HODIJAH, A.Md.Kep
6116	11691	197609272021211002	ACEP SUTARYA, A.Md.Kep
6125	11692	198212162021212008	SITI ROYHANAH, A.Md.Kep
6132	11693	197703012021212003	ETI MUHAETI, A. Md.Kep
6139	11694	197804012021212011	NURHAFIFAH, A.Md.Kep
6146	11695	197411082021212003	ERMAWATI, S.Kep., Ns
6154	11696	197412312021212024	IMELDA, S.Kep., Ns
6162	11697	197504282021212009	SRI SULASTRI, A.Md.Kep
6169	11698	197507292021211002	YADI ISMA NURYADI, S.ST
6175	11699	197510042021212001	FATMAH SRI SUNENGSIH, A.Md.Kep
6181	11700	197605302021212005	OMAS KOMARIAH, A.Md.Kep
6188	11701	197609112021212005	PUJA NINGSIH, S.Kep., Ns
6195	11702	197610052021212005	ISMAWATI, S.Kep., Ns
6209	11704	197612272021212004	IKE SUNIKEWATI, A.Md.Kep
6215	11705	197612282021212007	LENI PUJIASTUTI, S.Kep., Ns
6223	11706	197702212021211003	HARIS MUNANDAR, A.Md.Kep
6228	11707	197704162021212003	ALFIAH, S.Kep., Ns
6233	11708	197705042021212006	LILY AMELIA M, S.Kep., Ns
6239	11709	197705252021212008	MAESAROH, AMK
6250	11711	197707292021212002	NUR AFIFAH ADRIANI, S.Kep., Ns
6257	11712	197708122021212008	SITI MUIJAH, S.Kep., Ns
6262	11713	197709152021212008	SITI MAEMUNAH, A.Md.Kep
6269	11714	197712032021212003	SITI HANIPAH, A.Md.Kep
6276	11715	197712282021212005	ERNY TETTINA PANJAITAN, AMK
6282	11716	197801212021212006	YAYAH AKHIRIYAH, S.Kep., Ns
6288	11717	197804022021212004	ETIN SUHARTINI, A.Md.Kep
6293	11718	197804152021212007	DWI WAHYUNI, S.Kep., Ns
6297	11719	197805052021212010	DIAH AYU IDAWATI, A.MA.Kep
6301	11720	197806162021212009	SITI UMAIROH, A.Md.Kep
6307	11721	197808102021212007	SAELAH, A.Md.Kep
6311	11722	197809282021212006	RUSTINI, A.Md.Kep
6316	11723	197810202021212008	YUMIATI, AMK
6320	11724	197811152021212004	NOFRIANI, SST
6334	11726	198008282021212010	JUNAINAH TUL HASANAH, A.Md.Kep
6340	11727	198010152021212005	LILI KHOLIDA, A.Md.Kep
6345	11728	198010162021212006	WANGSIT PUJI ASTUTI, A.Md.Kep
6352	11729	198011042021212010	INDAH DWI YANTI, AMK
6357	11730	198012142021212010	FANNY DESTRI FRILANY RATIH, A.Md.Kep
6364	11731	198103022021212008	EIS SULHIYATI, A.Md.Kep
6369	11732	198107032021212008	JULAEHA HR, A.Md.Kep
6376	11733	198112072021212003	DINI ALAWWIYAH, AMK
6382	11734	198111232021212002	WATI, A.Md.Keb
6386	11735	198205302021212006	YAYAH KAMEILIAH, S.Kep., Ns
6393	11736	198009232021212005	LIVIANTI SARANA DEWI, A.Md.Kep
14871	11737	196611012021212001	MURTI
8130	11738	196701102021211004	DEDIH, S.PKP
8135	11743	196906122021211002	TIMBUL MUKHRAM, S.P
8137	11745	197011182021211003	MARIDUN SAMOSIR, S.P
8139	11747	197207182021211004	YAYAN HENDAYANI, S.P
8141	11749	197304112021212005	ATING KARTIKA, S.P
8142	11750	197304252021212003	ENI SUPRIYANTI, S.P
8143	11751	197305132021212004	MELANI, S.P
8144	11752	197306172021211005	AHMAD RUHLI, S.PKP
8145	11753	197307122021211003	SUHANDI, S.P
8148	11756	197310072021211002	SUKANDAR, S.P
8151	11759	197404252021211003	KHAERUL TRI SUNU, S.PKP
8152	11760	197409242021211003	KUSNADI, S.P
8153	11761	197501122021211001	SUHARNA, S.PKP
8155	11763	197512232021212005	HENNY KUSUMA NEGARA, S.P
8156	11764	197608302021211004	ADE GUSTIAWAN, A.Md
8159	11767	197702092021211001	MUKHTAR, S.P
8161	11769	197705012021212008	EVYLASARI, S.Pt
8162	11770	197705272021211004	FAKHRUDDIN, S.PKP
9725	11796	199809092022021001	DZULKARNAIN ABDUL AZIZ, A.Md.A.Pj.
8163	11771	197708292021212003	AGUSTINI WULANDARI, S.P
8164	11772	197803022021211006	MOHAMAD FATKUR RAHMAN, S.P
8165	11773	197803302021212002	SITI SOPIAH MULYANI, S.P
8166	11774	198105092021211003	DEDI TARMUJI, S.Pt
8167	11775	198009092021211005	SUTEJO, SST
14872	15939	200201152025211004	DINA SATRIA PERMANA
8094	11776	198001062021211002	SULAEMAN, S.PKP
8096	11778	197907122021211008	AGUS WIJAYA, S.P
8097	11779	197905152021211005	LAMPURI, S.PKP
8098	11780	197903152021212008	DESYE NATASYA R. PANE, S.Pt
8100	11782	197810082021211002	ABDUL MALIK, S.P
8101	11783	197810072021212009	SUSILAWATI, S.PKP
8102	11784	197806152021212008	SITI MARHAMAH, S.P
4930	11786	197710202021212005	IIS RISNAWATI, S.Kep., Ns
9613	11787	200003202022021001	AGUNG DHAMAR KENCANA,  A.Md.Ak.
9718	11788	199912212022021001	ALDI YAFIQRI, A.Md.A.Pj.
9720	11789	200006062022021001	ALVIN PRADIKA PUTRA, A.Md.A.Pj.
9721	11790	200007272022021001	ARY NUGROHO PARASIAN SILABAN, A.Md.A.Pj.
9615	11791	200003312022021002	BAGAS KHAIRUL ANWAR, A.Md.Pnl.
9722	11792	200003072022021001	DAFFEL BAGASKARA, A.Md.A.Pj.
9723	11793	200010172022022001	DEDE OKTARINA, A.Md.A.Pj.
9724	11794	200005012022022002	DEVINA PUTRI NATHANIA, A.Md.A.Pj.
9618	11795	199911052022022001	DWI NURFATIMAH, A.Md.Ak.
14873	18053	198508042025211093	HENDRA
9620	11797	200007202022022002	ELMIRA ALIFIA, A.Md.Ak.
9621	11798	200008172022021003	ERWAN SIDIK PRASISTA, A.Md.Pnl.
9726	11799	200004062022022004	EYLISHA AFTHERSIA LUMBAN GAOL, A.Md.A.Pj.
9727	11800	200002052022022001	FADILLA SEKAR KINASIH, A.Md.A.Pj.
9728	11801	200005252022021003	FARID BRILIAWAN, A.Md.A.Pj.
9729	11802	200002232022022001	FEBITA SAUSAN SALSABILA, A.Md.A.Pj.
9622	11803	200001262022022001	JESSINA ADARA, A.Md.Kb.N.
9730	11804	199910052022021001	KEVIN DANIEL PARDAMEAN SITOMPUL, A.Md.A.Pj.
9732	11805	200003092022021001	KEVIN FAJAR PASARIBU, A.Md.A.Pj.
9733	11806	200001282022022001	KINNEN INGGIL DARAJATI, A.Md.A.Pj.
9734	11807	199912252022021002	M. REZA FAHLEFI, A.Md.A.Pj.
9624	11808	199911102022022001	MANNA WASALWA POHAN, A.Md.Kb.N.
9625	11809	200010132022022002	NI WAYAN CITAWATI, A.Md.Ak.
9735	11810	199812092022022001	RAHMATIKA MULIA ARSANTI, A.Md.A.Pj.
9736	11811	200003312022021001	REYNALDO MARIO, A.Md.A.Pj.
9737	11812	199811182022021001	SETO HERMAWAN, A.Md.A.Pj.
9738	11813	200104272022022002	SHAFA TALIFFA MAISYA ZAHRA, A.Md.A.Pj.
9739	11814	200011292022021002	ZIDAN ALGHIFARI, A.Md.A.Pj.
5147	11815	198309072017042001	JUHAELAH, A.Md.Keb.
5165	11817	198805262022031001	dr. BAYU ANTARA HADI, Sp.O.T.
5173	11818	199001312022032006	Ns. URDOTUL IHLAMI, S.Kep.
5191	11820	198903232022031003	dr. ARIA INDRABRATA, Sp.OG.
9296	14100	199211172025211026	AHMAD ROHIDI, S.Sos.
5217	11823	199003022022031001	Apt. ILHAM MAULANA, S.Farm.
5253	11827	198905222022031003	apt. MUHAMMAD WILLI, S.Farm.
5281	11830	198807162022031003	dr. BENNY HARMOKO, Sp.O.G.
5289	11831	198505292022031001	dr. CANDRA LASMONO, Sp.PD.
5423	11847	199309272022032009	Ns. SAWITI RETNO UTAMI, S.Kep
5306	11833	198401012022031001	dr. SIMON NATANEL YOHANES, Sp.U.
5315	11834	198204122022031001	dr. MICHAEL NORMAN, Sp.BS
5323	11835	198708022022031002	dr. HARRY MAHATHIR AKIP, Sp.J.P.
5339	11837	198705082022032003	dr. ANGGITYA RULLANTIKA, Sp.M.
5347	11838	198506152022032001	dr. DIAN ASTRIANI, Sp.M.
5355	11839	198411292022031001	dr. NOVRIZAL SAIFUL BASRI, Sp.B.
5364	11840	198404112022031001	dr. ANDRI, Sp.JP.
5372	11841	199304162022031007	Ns. RANNO SAPULETTE, S.Kep.
5405	11845	199205182022032005	Apt. DIAH KURNIAWATI SAPUTRI, S.Farm.
6178	12723	198306032022212013	apt.  RITA DWININGSIH, S.Farm
5435	11849	199405292022032014	Ns. WIDYA DAHLIA JUWITA, S.Kep.
5444	11850	199406192022032013	Ns. SHELLA YUNITA, S.Kep
5451	11851	199407062022032011	Ns. FINISHA PUTRI, S.Kep
5915	12174	199505282022031005	MADE DWI PAYANA, Amd.KL
5484	11855	199306192022032005	Ns. RANNY DWI GRYSVIANTI, S.Kep.
5499	11857	199208102022032009	Apt. NONA MAYANG SARI, S.Farm.
5506	11858	199311182022031004	Ns. SYAHRUL RAMADAN, S.Kep
5513	11859	199207312022031003	Ns. MUHAMAD HUSNI MUBAROK, S.Kep
5520	11860	199301092022032002	Ns. EVA SULIZA ELIYATUL, S.Kep.
5528	11861	199104212022032004	Apt. DHITA ANALEPTA PURBA, S.Farm.
5535	11862	199107142022032012	Apt. WULAN YULIANI, S.Farm.
5544	11863	199105242022032004	Apt. AJENG EKA ARDIYANTI, S.Farm.
5551	11864	199103142022032005	Apt. SITI DZATIR ROHMAH, S.Farm.
5598	11870	199411062022032010	Apt. NURVITA PERMATA SARI, S.Farm
5565	11866	199610112022031006	Apt. ERLAN WAHYU PRATAMA, S.Farm
5573	11867	199608302022032007	Apt. ROSYANA EKA RAHMAWATI, S.Farm
5580	11868	199604272022032010	Apt. SITI AVIRDA YULIANTI, S.Farm.
5590	11869	199604142022032017	Ns. VERMONA M. D. LIMBONG, S.Kep.
14874	16502	198507282025211067	WIHARTO
5606	11871	199708262022032016	Ns. AFLAH NINDYA ADITYANINGRUM, S.Kep.
5632	11875	199509122022032012	Ns. IKA SEPTIA YULIANTI, S.Kep
5747	12660	198406292022211006	Ns. MAHFUD, S.Kep.
5638	11876	199501212022031012	Ns. HARRY CIPTA DARMAWAN, S.Kep.
5643	11877	199410222022032015	Ns. SUCI KHAIRIYAH, S.Kep
5651	11878	199607092022032011	Ns. TITA AYUNINGTYAS, S.Kep.
5658	11879	199412282022032009	Ns. JELITA ESTER LAMTIUR SIMANUNGKALIT, S.Kep.
5673	11881	199409042022031007	Apt. AGUNG DARMAWAN, S.Farm
5678	11882	199501172022032012	Ns. EVIE NURMALA SARI, S.Kep.
5684	11883	199505172022032021	Ns. FUJI RAHMA HARIANTI, S.Tr.Kep
5690	11884	199810202022032012	Ns. DEWI OKTAVIANI, S.Kep.
5697	11885	199601112022032010	Ns. IFFA FATHIMIYAH, S.Kep.
5704	11886	199510102022032018	Apt. RAHMA ATIKAH OKDIZA PUTRI, S.Farm.
5712	11887	199510132022032015	Apt. AZURA SYAFIRA THALITA, S.Farm
5717	11888	199410112022032010	Apt. RIZKI YORA OKTRIANDITA, S.Farm.
9765	12737	200012052023022001	RONA RAHMA AULIA RAMADHANI, A.Md.A.Pj.
5725	11889	199508222022031009	DANNY KUSUMA, A.Md.RMIK
5739	11891	199505262022031012	EKO SATRIA PUTRA, A.Md.Farm
5745	11892	199408302022031007	apt. IWAN PERMADI, S. Farm.
6117	11947	199503182022032009	LINDAH WAHYUNI, Amd.Keb
5752	11893	199512142022032011	Apt. CAECILIA DESI KRISTANTI, S.Farm.
9211	11895	199508122022031004	RAFLI RIZKY FADILLAH, A.Md.
5779	11897	199504172022031004	SURYA GUNAWAN, A.md.KL
5785	11898	199612102022032015	Ns. BELLA WILITA DESI, S.Kep.
5799	11900	199512212022032012	DELLA FARADILLA, A.Md.
14875	17518	198802082025211063	FATUROHMAN
5814	11902	199710262022032009	Ns. ANGGUN DYTA DURROTUNNISA, S.Kep.
5819	11903	199601172022032014	DEVI RAHMAWATI, A.Md,Far
5831	11905	199510122022032007	LAILI HIDAYAH, A.Md.Kep
299	11906	199611082022032014	OKEU DWI NOVIANTI, S.I.P.
5845	11907	199502252022032013	Apt. AFRA FITRIANITA, S.Farm
14876	11908	199611162022031009	Apt. NOVIAN MALIK PRABOWO, S.Farm
5860	11909	199512172022032012	ATIKA WIDIANTI, Amd.Kep
67	11910	199612102022031010	ALIM RAHMAN HAKIM, S.E.
5879	11912	199511162022031008	PADLI FAID, A.Md.KG
8567	11913	199612022022031008	FARIS DANOETIRTA, S.Kom
5896	11915	199508272022032010	ANISA SUCI ROHMAWATI, A.Md.AK
5904	11916	199510152022031007	Apt. ACHMAD RIDHO, S.Farm.
9373	11917	199704022022031004	MUHAMAD RAFIF PRIJANTORO, S.M.
10679	11918	199602142022032013	AIDA ASTRIDA, A.Md.
9469	11920	199610202022031006	AHMAD RENALDI, S.E.
5932	11921	199701312022032013	Ns. TIA IMTIHANA, S.Kep.
5937	11922	199507112022032011	KURNIA DEWI SULISTYANI, A.Md.Farm.
5943	11923	199705242022032009	Apt. DWI CAHYA UNTARI, S.Farm
5948	11924	199707032022032018	NURUL HUDA, S.Kom.
8627	11953	199704112022031004	ABDUL AZIZ, S.AP
5954	11925	199510102022032019	ILFA NOVITA, A.Md.Farm.
5960	11926	199606062022032019	Ns. YULI ASTUTI, S.Kep.
5967	11927	199508302022032004	RIRIN KASI BR. HOMBING, AMd.Gz
5972	11928	199509282022032005	Ns. GALUH SEPTIKA MAHARANI, S.Kep
8576	11982	198801032022032006	DIAN PUJI KRISTIANI, S.Akun
5978	11929	199510172022032004	BERTI OKTIANA, A.Md.KL
5983	11930	199507012022031013	FIKRI KHAERUL RIZAL, A.Md.Ft.
5991	11931	199504082022032009	SANI NAFI\\'A, Amd. Rad
5999	11932	199505112022032015	RIVILDA MAYGITA, AMKG
6007	11933	199503242022032015	NEILVA LAILATUSYIFA, A.Md. Keb
6016	11934	199202192022032004	FANI FEBRIANI, S.ST
8973	11935	199711152022032013	ELFITA NEPRIYANA, S.T.
6032	11936	199502132022032010	VITIA EKA PRAHASTUTI, A.Md.Keb
304	11937	199111112022032007	ERIKA ILYANA, S.I.P
6377	11989	199709072022032012	TIARA PRAMUDITA, A.Md.Kes
6048	11938	199712222022032017	SAFIRA HANI PRATIWI, S.K.M.
6057	11939	199501102022032012	ANDHINY, A.Md.Kep
6066	11940	199202222022032010	TANIA FEBRYANI NUFUS, SKM
6072	11941	199501072022032011	YESY ZAHRAH, A.Md.Keb.
9766	12738	200006182023021001	FATWA NGALAEKA SALAM,  A.Md.A.Pj.
305	11942	199803112022031013	FAFA NURCAHYO, S.I.P.
8619	11943	199709212022032013	TASYA NADYA UTARI, S.E.
6094	11944	199502272022032014	LAILA ROMADHONA FAUZIAH, A.Md.AK
6102	11945	199610052022032011	Apt. RISMA AWANI, S.Farm.
8623	11946	199805152022032018	RIRIS MEYDINA HAPSARI, S.A.P.
9897	11948	199901022022032015	HASYYATI BADZLINA ROMDON, S.Psi.
9417	11949	199706032022032021	INDAH FAJARIYANTI, S.Pi.
6140	11950	199604072022032019	HARTIAN APRILIANA PUTRI, A.Md.Kes
8572	11951	199706172022031007	AHMAD RIFKI FIRMANSYAH, S.Kom.
6155	11952	199604052022031008	MOCH. DYKA FADLILAH, Amd. AK.
6170	11954	199512022022032012	DEVITHA SAVITRY JULCHA, A.Md,Kep
6176	11955	199601312022031008	PINANGGIH BAGUS KURNIAWAN, A.Md. Fis
6182	11956	199710132022032012	ANNISA FITRI, S.K.M.
6189	11957	199603182022032015	LISDA SUSANTI, A.Md.Kep
6196	11958	199812102022031007	HARYO REKSO HADI PROJO, S.I.Kom
6202	11959	199512222022032022	DINI DHIAN ADILLA, A.Md.Keb
6210	11960	199506012022032012	SARMUNAH, AMd.Farm
6216	11961	199503042022032017	INGRID ASTARI BR GINTING, A.Md.Farm
6224	11962	199412102022031009	AKHMAD HENDRAWAN, A.Md
6229	11963	199604242022031010	MUHAMMAD RIFQIE APRILLIAN, A.Md.Kep.
6234	11964	199901052022032006	MELIANTHA SANJUNG URIA, S.M.
6240	11965	199708092022032011	KHARISMA NILAM SARI, A.Md. Kes
6245	11966	199706192022031007	ADITYO YUGI SETIAJI, A.Md.Kep
6251	11967	199705052022031006	IKHSAN INDIARTO, A.Md.Farm
6258	11968	199706032022032017	CITA ARUNIKA RISYUDANTI, A.Md.Kep
6263	11969	199707052022032012	WAHDAH NURMILADIAH, A.Md.Keb
6270	11970	199705102022032012	Apt. NUR ALIYAH, S.Farm.
308	11971	199711272022032016	HALINA BALKIS, S.E.
6283	11972	199110312022032004	Ns. MULAT RAHAYU, S.Kep
6456	12008	199807022022031006	RIZAL HIDAYAT, S.M
309	11973	199709142022032017	MONIKA SOLA KRISTI KABAN, S.E.
8574	11974	199803172022032016	NABILA SITA FARKY, S.K.Pm.
6298	11975	199512122022032014	Apt. HUTAMI SERENA KALIBONSO, S.Farm.
6302	11976	199112232022032006	Apt. ISTA RAHMI, S.Farm.
9912	12770	198207052011012010	LELI YULIYANA, S.Psi
8630	11977	198802082022031003	JENAL ABIDIN, S.IP
6312	11978	199105092022032009	MEI RINI SAFITRI, S.Gz
14877	11979	199201162022032010	dr. YOANNEVELINE
9903	11980	199405292022031006	IBRAHIM SYAH LUBIS, S.Psi.
6327	11981	199707202022032013	KHOIRUNNISA LUBIS, A.Md.Kep
6341	11983	199709192022031007	NURAZIZ KAMALUDDIN, A.Md.Farm
6346	11984	199709162022032016	DINDA VIRGIANA SURYANTI, A.Md.KL
6353	11985	199212172022031006	ANDRI TRIASMORO, SE
6358	11986	199012272022032010	Ns. DERA EKA PUTRI, S.Kep
6365	11987	199709112022032009	HANIFAH RASYIQ SEPTIAN, A.Md.A.K
6370	11988	199311092022031011	GALVIN STEFANUS GRIFIT KUEN, S.E.
98	12771	200004032022081001	MUHAMMAD FARIZ IQBAL, S.Tr.IP
6383	11990	199303212022032011	Ns. ANNISA FITRI HAWES, S.Kep.
6387	11991	199708312022032018	NABILAH AMALIA, A.Md.Kep
231	11992	198908202022032009	ADHISTY PURNA PRAMYTHASARI, S.H
6398	11993	199212012022032006	Ns. RINI LESTARI, S.Kep.
6556	12026	199406032022032012	Ns. JENI NURSAADAH, S.Kep.
8577	11994	199701222022032011	NUR FITRIANA, S.Kom.
6407	11995	199311302022032013	Ns. ROHMATUL AZIZAH, S.Kep
6408	11996	199904032022032007	FANIRA CAHYANINGTYAS, S.K.M.
233	11998	199702212022031007	REZKY KURNIAWAN, A.Md.
6422	11999	199702092022032013	NURUL FITRI YANI, A.Md
6430	12001	199807152022032022	ANNISA TIWI PRISTANTI, S.Tr.Kes.
315	12002	199806302022032012	ERLINA, S.Ak.
6198	12982	199708102024212020	EKA PUTRI AGUSTIANI S, A.Md.Kep
6443	12004	199808182022032015	VIKA MUTIARINI, S.Sos.
9227	12005	199808072022032013	EGA DYAH AGUSTINE, S.P.W.K
99	12006	199809172022032015	INDAH PERMATASARI, S.M
6451	12007	199402062022032005	Ns. DAMARIS, S.Kep
6467	12010	199812062022032009	DEA DESMAREZA, S.Tr.Kes
6477	12012	199807072022032014	ORCHITA KIREY DEVA INDRA, S.K.M.
89	13002	199912312022082001	ASIH SABILA, S.Tr.IP
6484	12013	199701112022032010	ALFIANTI RAHMA NINGTYAS, A.Md.AK
6489	12014	199701032022031005	MIFTAH IBRAHIM, A.Md.T.
6495	12015	199804052022032014	YEMIMA IRAWANTI, S.K.M.
6500	12016	199704182022031008	MUHAMMAD ILYAS, A.Md.
6511	12018	199705022022032019	CLARA SINTA PAWESTRI, A.Md.O.T.
6518	12019	199701072022032018	NURJANAH, A.Md.Kep.
323	12020	199708052022031006	MUHAMAD RIZQI ADI NUGRAHA, S.E.
8536	12046	199412022022032011	DEROSHINTA DWI NING TIAS, S.Kom.
6528	12021	199407122022032007	Ns. NIKA SARI CAHYANINGRUM, S.Kep.
6534	12022	199612112022032008	DESI TAROI JUMARISKA, A.Md.Kep
327	12023	199805312022031007	FAHMI AL HADI, S.Ak
6543	12024	199701312022032014	ENDAH PUJIARI, A.Md.Kep
6549	12025	199704032022032012	NIKEN NURFENI PAMUNGKAS, A.Md.AK
6564	12027	199805182022032012	MAYANG NURMA YESINTA, S.Tr.Keb.
6569	12028	199702112022032020	FITRIANA DIPO IKKAWATI, A.Md.Rad
460	12029	199707152022031006	DIMAS MAULANA, S.I.P.
6580	12030	199702122022031004	RYO FEBRYAN, A.Md
8906	12031	199612022022032015	ALNA SALSABIL, A.Md.M.I.D
4868	12032	199712192022032019	IMMA KRISTY NATHALIA, S.Tr.Keb.
4881	12034	199612152022031002	ABU YAZID BUSTOMI, A.Md.Farm
4888	12035	199704042022032015	NANDA HARDIANTI, A.Md.A.K
9497	12036	199711242022031010	ANAS WIJAYATULLAH, S.Or.
4901	12037	199606062022032020	EKA NANDA AYURINI, A.Md. Keb
8873	12038	199607012022032011	TIARA ELOVANI BR B, A.Md.
8608	12039	199712062022032013	DESNIA PUTRI, S.E.
4990	12051	199605192022031005	MUHAMMAD BAGUS PRAWIRO, A.Md
4924	12041	199610012022032013	NUR OCTAVIANA, A.md.Keb
8941	12042	199501172022031010	YANUAR YUSUF YAHYA, S.S.T.
10264	12043	199607012022031008	REZA ADIYUDHA, A.Md.Kom.
8535	12044	199501172022032016	DEWI HOLILAH, S.Si.
4947	12045	199605282022032011	BELLA NADYA ULFA, Amd.Keb
218	12057	198612022022032004	WINDYA RIVA YUNITA, S.I.Kom.
4960	12047	199607092022032012	SRI AYU NINGSIH, A.Md.Keb
9109	12048	199412212022031006	GEORGE LOIS, S.T.
4973	12049	199605142022032013	ARCHI QUROTTA AINI NISSA, Amd.KL
8875	12050	198702112022032002	MADE KHRISTI WAHYUNI, S.Sos.
8610	12052	198907072022031005	FIRMANSYAH, S.AB
5005	12053	199212062022031006	Apt. FARENSYAH PUTRA, S.Farm.
5012	12054	199605262022032018	RIZKA DANILA, AMD.Keb
8611	12055	198701182022031002	RIZKY SETYA PRADIKTA, S.IP
5028	12056	199605292022032015	ERIKA MAILINA AZIZAH, A.Md.Rad
5051	12059	199605152022031009	ENCEP AHYA ABSORI, A.Md.Ak
5059	12060	199808162022032010	YELVIA AGUSTIN, A.Md.T.
384	12061	199411052022031006	JAKA PURNAMA, S.H.
8943	12062	199811302022031004	REVO DAFFA, A.Md. T.
5081	12063	199405122022031003	RIO ILMANNUR, S.Si
8537	12064	199804162022031005	ARDIANSYAH, A.Md.T
5097	12065	199204212022031004	Ns. RIFKI APRIA NUGRAHA, S.Kep.
5106	12066	199812212022032008	AJRINA MALIA, A.Md.Kes
5114	12067	199410252022032010	MEGA KEMALA, S.Tr.Gz
5122	12068	199803102022031012	WENING GALIH BINANGKIT, A.Md.Kep.
287	12069	199409282022031009	MUHAMMAD AJI LARANG, S.H.
5148	12071	199806072022032011	WITHA VENNI NEVINDA, A.Md. Kes.
6457	12264	199005302022032004	REGINA PUTRI RAHMAWATI, AMK
288	12072	199311042022032013	NOVIA FORENTI, S.E.
5166	12073	199901252022032011	ANTANIA HANJANI, A.Md.Kes.
5174	12074	199212282022032005	Ns. LUTHFIA NUR FARIDA, S.Kep.
289	12075	199310132022031006	PARASIAN SIHOMBING, S.IP
5192	12076	199807142022032013	FAUZIAH NURHAYANI, A.Md. Gz.
9414	12077	199304232022031008	ANGGA PRAYOGA, S.Tr.Pi.
5209	12078	199202192022032003	Apt. FELICIA CAHYAWATI, S.Farm.
5218	12079	198405052022032001	dr. SITI MEIRIDA KURNIATI, Sp.T.H.T.
8614	12080	199405312022031008	FIKRIRYANDI PUTRA, S.Kesos.
9202	12081	199309032022031004	BAGAS DWI SEPTYAN, S.E.
5244	12082	198605072022031001	dr. I GDE ANOM ANANTA YUDHA, Sp.BS.
9203	12083	199306082022031004	FADLY RIVALDO, S.T.
5263	12084	199902162022032005	HELEN ESRA DEBORA, A.Md. Gz.
5272	12085	199809212022032008	SRI ARTA, A.Md.Farm.
5282	12086	199306262022032008	DINAN MEUTIA, SKM
6246	12222	199303102022032011	TRI HARYANTI, A.Md.Keb
5299	12088	199305072022032012	MEGA DWI KARTIKA, S.GZ
9887	12089	199304152022031008	RIDWAN SUPARMAN, S.Psi.
5316	12090	199802252022032006	AULIYA SARI, A.Md.
8878	12091	199903032022031005	DIANDRA YUDHA PRATAMA, A.Md.S.I.
5330	12092	199902162022032006	ANNISA ANDRIASTUTI, A.Md.Kep.
5340	12093	199808012022032014	FARIDA NINGRUM, A.Md. Gz.
5348	12094	198706182022031003	dr. PRADIPTO UTOMO, Sp.P.D.
5356	12095	199809302022032009	JADIROH AMALIAH, A.Md.Kes
5529	12117	199901262022032009	PEPI HAPADOH, A.Md.Kes
9207	12097	199304052022032011	ASTRYNI APRILYA, S.E
5381	12098	198211032022032001	dr. INGGAR PERTIWI, Sp.P.
5389	12099	198402062022032001	dr. FRANSISCA MULYADI, Sp.P.K.
5397	12100	198904272022032002	Ns. FITRI YULIANTI, S.Kep.
5406	12101	199002122022032006	Ns. SILMIA IZZATI, S.Kep
5415	12102	198806252022032003	Ns. RAHMAWATI, S.Kep
290	12103	199302112022032003	NUZULA ICHWANUN NABILA, S.I.P.
9889	12104	199211032022032005	NURUNISA ALAWIYAH, S.AP
30	12105	199207142022031004	RIZKI KHAERONI AL AZMI, S.E.
5445	12106	198906302022032005	Ns. ESTERLYNA OMPUSUNGGU, S.Kep.
8615	12107	199402132022032014	ANA YUSRINA, S.E.
9501	12108	199307142022031004	AIRLANGGA, S.Or
5477	12110	199901292022032005	ANNISA AYUNINGTYAS, A.Md
9502	12111	199312032022032008	SUSIANTY NATALIA DEWI, S.Sos.
5492	12112	199809262022031006	LUTFI HAKIM, A.Md.T.
9112	12113	199311292022032009	MUSTIKA TRIKURNIA FAHNI, S.T.
8960	12114	199809212022031009	FAJAR SIDIQ, A.Md. T.
8725	12116	199311132022031006	AZIS MUSLIM, SE
5740	12147	198811152022032001	apt. ISTIQOMAH, S.Farm.
5545	12119	199404082022031007	IBNU KAMAL ALDIN, S.E.
5552	12120	199807152022032015	YULI ERMAWATI, A.Md.Ak.
5560	12121	199403182022032011	SITI MASFUPAH, S.K.M
5574	12123	199807052022031008	WISNU AGUNG HARIS ALVIANTO, A.Md.Kes.(Rad)
5581	12124	199606012022032007	LINTA KHASANAH, A.Md.M
5591	12125	199001212022032003	Apt. DAMAR KARTIKA RATRI, S.Farm.
6284	12228	199309142022032008	FRISTY KIRNA BUNGA VIRDAUSWATI, A.Md. Keb
292	12126	199402282022032010	ASTRI WIJIASTUTI, S.M
14878	12127	199611062022032018	FENTY AYU LESTARI, A.Md.AK
9209	12128	199409232022031005	IRFAN FAISAL AFIF, S.PWK.
5620	12129	199609052022032016	MISSDA YUNA TEGAR MUKTI, A.Md.
5627	12130	198901232022031004	dr. ALIF GILANG PERKASA, Sp.P.A.
9113	12131	199411032022031006	REZA NOVEMBRIE, S.T.
8884	12132	199611132022032016	ANA NOVIKA RIDWAN, A.Md.
9114	12134	199411032022031007	AFIF SUGIHARTO, S.T.
6415	12253	199111192022032007	LESTARI INDAH PALUPI, A.Md.Keb
5659	12135	199610102022032017	RINI SUHARTI, A.Md.Kep.
5666	12136	198801032022032007	dr. NATHANIA NADIA BUDIMAN, Sp.PD
8966	12137	199304022022031008	M. FAHZIANSYAH, SST
5679	12138	199704072022032016	ANISA PUTRI, A.Md.Farm
5685	12139	199703012022032012	LULU MA\\'SUMAH, A.Md.Kes
5691	12140	199301182022032007	RISA RIANI ROMDIN, S.K.M.
5698	12141	199702112022032021	FITRI DWI ARIYANTI, A.Md.Gz
295	12143	199202282022031008	GHOZALI PURUHITO, S.IP.
5718	12144	199704232022032016	ALDA DWI APRILIA, A.Md, Farm.
5726	12145	199206162022031006	ARIEF SATIAWAN, SKM
5734	12146	199707202022032012	IVANA NIRA RENGGANIS, A.Md.Gz
5746	12148	199705262022032013	NOVITA SARI, A.Md.Keb
5753	12149	199705252022032017	RETNO KUSUMAWARDANI, A.Md.Kes
5761	12150	199411282022032007	EGISTSA NOVARIQOH RIYADISETIA, A.Md.Kg
9117	12151	198705242022031004	MUCHAMAD SULTON DARDIRI, SST.
5774	12152	198909292022031003	Ns. ADE KURNIAWAN, S.Kep
5780	12153	199507242022032011	ELISA RIANI, A.Md
8728	12154	199107182022032004	ADE FESTIANANTA PERMATASARI, S.E.
5793	12155	199501062022031012	ADDAMMASH SYDDIQ, A.Md.Farm
5808	12157	199412202022032012	FIRZAH DIKA ANDRIA, A.Md.
6462	12265	199804282022032021	APRILLIA HIJRIATY, S.Gz.
405	12158	199010202022031003	ANNAS THAYEB, S.E.
298	12159	199111082022032003	PUJI WIDIASTUTI, S.E.
9895	12160	199502182022032008	FATIHATUL LUTHFI, A.Md
5838	12162	199505112022032016	SANDRA PUSPITASARI, A.Md,Kep
5846	12163	199008082022032007	HUSNIATUL FADILAH, S.ST
5861	12165	199508102022032018	MAHDALENA, A.Md,Gizi
8566	12166	199111042022031002	SYAFRIZAL RIONY, S.SI
9416	12167	199508262022031008	MUHAMMAD REZA SAHPUTRA, A.Md.M.I
5905	12172	199109192022032006	ANNISATUL AWWALIYAH WULANDARI, SKM
301	12168	199501042022032006	KINANTI SARASTALITHA, S.Akun.
9118	12169	199009182022031004	RICO SIHOTANG, S.T.
5891	12170	199603222022032007	EVA LATHIFAH MAULIDA, A.Md.Gz
5897	12171	199601172022032013	ANITA DIAH SAFITRI, A.Md.AK
10284	12173	199502182022031006	IZZUDDIN MUHAMMAD, S.E.
8971	12175	199009272022032006	AJENG FAJAR CITRA PERTIWI, S.ST.
5926	12176	199512102022032018	ISTIN NUR FARIDA, A.Md.Keb
9470	12177	199009182022032004	YESIE HANDAYANI, S.E.
5938	12178	199603132022032003	GRESYANI CHANDRA AYU, A.Md.Kes.
409	12179	199105232022031008	RICKY GIANS MARPAUNG, S.H.
5949	12180	199405102022032015	RAHMI MEISA FAJRIN, A.Md.
411	12181	199012292022031002	AGUNG PRADANA, S.E.
5961	12182	199311132022032010	EVI NOVITASARI, A.Md.Keb.
224	12183	199110282022032007	ESA NURSANTI DWI HESTI SECSIO, S.E.
6419	12254	199910012022031003	NAUFAL JAGA SAKTIOKTA, A.Md.ARS
5973	12184	199312262022032009	DESSY ARUMSARI, A.Md.Kep.
303	12185	198608072022032001	FITRIA HERLINA, S.Ak.
5984	12186	199401232022032010	SITI HALAWIAH, A.Md.Kep.
416	12187	199111032022031006	JOHN MIKAEL TAMBUNAN, S.H.
6000	12188	199502112022031007	MIFTAHUL ZOGA DARUSALAM, S.K.M.
6008	12189	199407052022032020	NIA YULY FATMAWATI, A.Md.Kep.
419	12190	199109022022031008	SEPTIYADI, S.H.
6024	12191	199407082022032012	NIA DEWI ANDINI, A.Md.Kep.
6033	12192	199501302022032012	RESYA NUR AULIA, S.Tr.Ftr
6041	12193	199407042022032013	YULIA SABRINA PURBA, A.Md.Kep
6049	12194	199104132022032009	LINA FITRIANTI, S.K.M.
6058	12195	199406202022032010	PHUSPITA MENTARY, A.Md.Kep
225	12196	199009062022032006	SEPTI MUSLIANA, S.H.
8755	12197	199803192022031008	NOPI APRIANTO, S.T.
9924	13035	200001012025042002	CUT HANTI, S.Kom
6080	12198	199409222022032014	YOLANDA SEPTIKA LAHNOYA, A.Md.Gz
6095	12200	199711182022032009	NOFRA AMRIDA, S.K.M.
6103	12201	199408072022032018	RIZKI YANAH, A.Md
9125	12202	198608192022032004	BASAULI SINABARIBA, ST.
6118	12203	199411142022032012	NOVITA WULANDARI, A.Md.KL
6126	12204	199505022022032006	Apt. KAMILIA QUDSIANI, S.Farm.
6133	12205	199409292022032018	GIO FANI LIMBONG, A.Md.Keb.
9419	12206	199710112022031006	MUHAMMAD RAJIEF AULIYA, S.Tr.Pi.
6147	12207	199209202022031010	TEGUH ILHAMULLAH, A.Md.Kep.
6163	12209	199305122022031012	ARIFAN AFIZH, A.Md.KG
10747	12210	199805182022032007	NONIK MEI AGUSTINA, A.Md.Bns.
6177	12211	199304072022032008	NUUR NISA RAHAJENG, A.Md.Ft
6183	12212	199805112022032015	RIZKA NURIANTI, A.Md
6190	12213	199304052022032015	SITI HANIFAH FITRIYATI, AM. Keb
6197	12214	199211142022031005	MOCH. FIRMAN PRAMANA, A.Md.AK
6203	12215	199808102022032011	SILMI FIRDAWATI, A.Md.Kep
9513	12216	199805182022031008	BAYU PANGESTU, S.Or.
6217	12217	199302232022032009	LINA HARDIYANTI NASUTION, A.Md.KG
8888	12218	199802222022032011	ASTILAH, A.Md.MRA
9432	12219	199803042022031017	AHMAD FAHMI SAIFULLAH, S.Pi.
6235	12220	199306222022032020	ANNISA FARADILA, A.Md.T.W.
6241	12221	199803202022032012	LISA USWATUN HASANAH, A.Md.
6218	12473	199401012022031009	MUHAMMAD JAZULI, S.K.M.
6252	12223	199803262022032018	ANITA MARTINI, A.Md.Kes
6259	12224	199709192022032015	GAYATRI CITRA SURYANINGTYAS SATRIADIGUNA, A.Md.KL
6264	12225	199308282022032021	ARODI FATU DINA, A.Md.Ak
6271	12226	199802152022032015	INTAN SAFITRI, S. Or.
6277	12227	199711292022032010	HAFIFATUL HAINI, A.Md.Keb.
9128	12229	199710312022031005	DIMAS PUJA SATRIA, S.T.
6294	12230	199802032022032011	ALFI NUR FEBRIANTI, A.Md.Ak.
311	12231	199707112022032021	UTAMI TRI HERNAWATI, S.E.
6303	12232	199802032022031004	ELFIAN ANANDA WINARKO, A.Md. Kes.
6308	12233	199310242022031011	BAYU MUHAMMAD, Amd.Kep
8575	12234	199705272022032016	WINDYANA PUSPARANI, S.Stat.
9433	12235	199712192022032013	DESTRIANA PUSPITASARI, A.Md.
6321	12236	199310172022032010	AAN KURNIASIH, A.Md.Farm.
6328	12237	199309152022032007	SEPTY RAHAYUNINGSIH, A.Md.Keb
9474	12238	199710172022032015	ENDAH SULISTIANA, S.Ak.
9129	12239	199802052022031006	ALDI YANTO, A.Md.T.
6347	12240	199108162022032011	EKA PUSPITA,  A.Md.Keb
8899	12241	199712132022032010	NURAENI SYENA, A.Md.S.I.
6359	12242	199710202022032016	RATNA FATINAH, S.Tr.Gz.
6366	12243	199903202022031004	ANDI RACHMATULLAH, A.Md.Kep.
6371	12244	199904102022032009	RATIH DWI PUSPITASARI, A.Md.Kes.
100	12774	197812212009041004	YANBI WABNIS, ST
8998	12245	199708262022031008	IRVANDY YERMAN, S.Tr.T.
9000	12246	199905062022032006	DIAH SARASWATI, A.Md.
6388	12247	199704222022032011	KARTIKA ANGGRAENI ADIRA RAHMATUN, S.KM
6394	12248	199109112022032013	INDARTI FITRIANI, A.Md.Keb.
9906	12249	199906092022032008	SEKAR ALIFIA DIASTARY, A.Md.
6404	12250	199203112022032011	ENDA SULSIYAH, A.Md.Keb
312	12251	199704092022031007	MUHAMMAD FURQON FATCHURROKHMAN, S.I.P.
6409	12252	199904112022032011	TIARA AFRINILIKA, A.Md. Farm.
9476	12255	199704182022031010	AJI NURHARYANTO, S.Ak.
6427	12256	198911262022032007	ORIZA HAMIDIAH HARIAWATI, Amd.AK
6431	12257	199905022022032014	SRI INDAH INDARTI, A.Md.Kep.
6435	12258	199803172022032017	DHEA ZAHRA HUWAIDA, S.Tr. Gz.
6452	12263	199909022022032010	FUJIATI, A.Md.Kep
6439	12259	198910292022032003	MAULIDIYA HARIS, A.Md.Rad
8901	12260	199904142022032007	HANIFAH ZUMAR, A.Md.MRA
6446	12261	198909012022032004	DEVI RIANA, AMK
8580	12262	199709022022031008	MAULANA AZKA, S.Kom.
6468	12266	199906302022032008	ANNISA RABIAH ADAWIYAH, A.Md.ARS
6472	12267	199005302022032005	LAYYINA TUSYSYIFA, A.Md.Keb
8902	12268	199905062022031003	ALVIN PRASETYANTO ACHMAD, A.Md.MRA
318	12269	199703252022031008	REZHA RASYID RIZHADI, S.H.
6490	12270	199005212022032005	DIANINGRUM, A.Md.AK
10599	12271	199908022022032007	ALIA KATINGAL MAHARDIKA, A.Md.
8582	12272	199802262022031005	ADE MUHAMAD RIDWAN, S.Kom
6506	12273	199107022022032009	KURNIA YULI ASTUTI, AMK
6512	12274	199904132022032012	HIKMAH EDRIANA LUTFI, A.Md. Farm.
6519	12275	199702052022032018	WANDA LUTHFIAH, S.K.L.
4948	12301	199907262022032008	SRI NURCAHYANI, A.Md
8903	12276	199907062022032013	HANA FAHIRA, A.Md.S.I.
8904	12277	199602022022031008	GALIH AKBAR RAMADHAN, A.Md.
8632	12278	199610172022032015	LUSI MARDIANA, SH
8282	12279	199901312022032008	VIRLY ERASTHI, A.Md.Kom
5699	12397	198702202022032003	FEBRINA ROSITA, A.md.,PK
9436	12280	199612122022032017	DESFIRA AMALIA NURSYIFA FAUZIAH, S.E.
6550	12281	199711052022031011	MUHAMMAD FAJRI, A.Md
6557	12282	198711032022032004	LANNY NOVIYANTI, A.Md
8905	12283	199909102022031005	JATI BIMO JOYO, A.Md.S.I.
6570	12284	199910022022032006	SISWATI RAHAYU, A.Md.Kep
6575	12285	199911112022032003	NOVALINDA CAHYA PUTRI, A.Md.Kes.
6581	12286	199908262022031007	OGI HERDIKA SAPUTRA, A.Md.Kep
10451	12287	199908302022032007	LUTVI AYU CAHYA MURNIYANTI, A.Md.Kom
4869	12288	199905052022032010	AMELIA AYU ROSITA, A.Md.Kep
10179	13079	198509072025211003	FAHRUDIN, SE
4876	12289	199908182022032007	IMELDA SYAFIRA, A.Md.Kes
4882	12290	199106142022031005	SAIPUL ANWAR, A.Md.Kep
4889	12291	200007192022032002	NISRINA NUR SALSABILA, A.Md. Farm.
4895	12292	199104302022032007	RISNA EKA PUTRI NOVIAN, A.Md.RMIK
6329	12493	198805112022032005	RIAZ ANASSAURI, SKM
8872	12293	199908062022032005	DANIA AZHARY SURYA DARMA, A.Md.S.I.
4906	12294	199012282022032007	NITA HILMIYAH, A.Md.Keb
4912	12295	199909292022032002	VIONARA ISTIQOMAH, A.Md.Kes
4919	12296	199106032022032004	META SARI, A.Md.Keb.
14879	18002	200111242025211025	SHEVA  ANDRYANSYAH
9106	12297	199911012022032002	RARA AURELLIA IRSAN, A.Md.
4931	12298	199104152022031006	NURAYA, A.Md.Kep
8874	12299	199904172022032007	ASTI ALIFA, A.Md.MRA
4942	12300	199105072022032009	SRI HANDAYANI, AMK
10448	12504	198904032022032008	NUR APRIANA, A.Md.
4954	12302	199711092022032011	GASELIA ROS AMANDA, A.Md. Kes.
4961	12303	199104232022032007	ASTAQOFIYATUL AINI, A.Md.Keb
4966	12304	199712222022032012	ISMAWATI, AMd.Keb
4974	12305	198912142022032006	SABRINA ELHASHEMI, A.Md.Gz
4982	12306	199802062022032011	YUNIATI, A.Md.RMIK
4991	12307	199010082022031006	ARDI KURNIAWAN, A.Md.Farm
4998	12308	199801272022032010	FITRIA ISLAMA DEWI, A.Md.Kep
5006	12309	198907292022032005	SITI NURKHAIRANI, A.Md.Kep
5013	12310	199801312022032017	SILVIA HIDRIYAH, A.Md.AK
5020	12311	199012232022032004	DEVI NURDIANA, A.Md.Kep
5029	12312	199802052022032012	FAJAR INDAH HIDAYATI, A.Md.Keb.
4949	12557	199211282022032007	EKA NOVIA DITA, Am. Keb
5036	12313	199107042022032006	TRIA SHINTA ANGELINA, A.Md.Keb
5044	12314	199709282022032009	SASTRINI PERMANAWATI, A.Md.A.K
5052	12315	199006252022031005	MOHAMMAD ARIF ROHMAN, A.Md.Kep
5060	12316	199803152022032016	SITI HARDIYANTI LESMANA, A.Md.AK
9498	12317	199804142022032016	AFRILIA DWI HANDAYANI, A.Md.AB.
5074	12318	199804052022032012	SYIFA ZALIKHA, A.Md.Kes.
5082	12319	199104262022032008	NIKEN DINI SYARASWATI, Amd.AK
5090	12320	198911012022032007	RISTIAN UTAMI, A.Md
5098	12321	199807072022031008	MUHAMAD RIZKI SETIAWAN, A.Md.Kep
5107	12322	199002122022031004	BAYU YUDHA PRATAMA PUTRA, A.Md.Rad
5115	12323	199804172022032007	NURUL WIDYA ISLAMIYAH IRSAN, A.Md.Gz.
5123	12324	198912052022032010	AYU RATNA WULANSARI, AMKG
5130	12325	199804212022032016	NENENG IIS RAHMAWATI, A.Md.Kep.
5139	12326	198910012022032010	ABDIANA TANZILIA, A.Md.
5149	12327	199809052022031008	MUH. FACHRI UMAR SETIA NURMAN, A.Md.
5158	12328	198910122022031003	EFFRY JONATHAN SITINJAK, AMK
10677	12329	199111222022031005	WIYANTO, A.Md
10665	12330	199109082022031003	SUHENDRA, A.Md
5183	12331	199005102022032005	FITRI NING WELAS, A.Md.Kep.
5193	12332	199205272022032005	MELIANI, A.Md.Kep
5201	12333	198909102022032010	RENATA RATIH BASTARI, A.Md.Keb
4955	12558	199212202022032010	EMI HARYATI, Amd.Kep
5210	12334	199112162022032006	FATHUL JANNAH AL HASAN, A.Md.Keb.
5219	12335	199011032022031004	AHLUN NOVRIAL, A.Md.Kep
5228	12336	199201312022032011	DAHLIANA, A.Md.Keb
5236	12337	199202262022031005	MOCHAMAD PRIANGGA SUCIATNA, A.Md.Kep
5037	12569	199408032022032017	PRISTIANA WAHYUNINGSIH, A.Md.Kep.
5245	12338	199008172022031003	DIKA PRADIPTA AGUSTIA DWI HAMARA, A.Md.Kes.
5254	12339	198908312022032004	DETI NURHAYATI, A.Md.AK
14880	12340	198907202022031009	OMAN, AMK
5273	12341	199202162022032007	SALIMA RATNA SATYANI, A.Md.Keb
5283	12342	199203072022032009	RESSY NINDYAMANTIKA, AMG
5291	12343	199206152022032010	YENNY ENCION SITUMORANG, A.Md.Gz
5300	12344	199202252022032006	ESTI SUPRIYATIN, S.K.M
5307	12345	199207092022031004	CANDRA PP SILABAN, AMK
5317	12346	199207082022032010	YULIANTINI, Amd.Kep
5324	12347	199209122022032017	RITA DWI MAYASARI, AMd.Kep.
10512	12348	199209072022032007	ROSITA, A.Md.
5341	12349	199209122022032018	IRA WAHYU TRIANA, A.Md
5349	12350	199206192022032011	YANNI ASPIANI, A.Md.Far
5357	12351	199208202022032008	RISKA ANGGA AGUSTI WULANDARI, A.Md.KG
5366	12352	199207102022032010	EKA RIAS YULIANTI, A.Md.Keb
5373	12353	199207022022032008	LOLA NOVRINA, A.Md.Keb
5382	12354	199206232022032007	YUNIDA ISTIKASARI, A.Md.Keb
5390	12355	199206262022032015	AULIA AJI SAPUTRI, A.Md.Keb
5398	12356	199206252022032010	ERTIN ROSIANA, AMK
5407	12357	199206232022031006	AINUR ROFIQ, A.Md.Kep
5416	12358	199204112022032008	UMI NURSITA, A.Md.Keb.
6211	12472	198902052022031004	AKHMAD JAILANI, AMK
5424	12359	199206152022032009	YUNITA KURNIA DEWI, A.Md.Keb
5429	12360	199205042022032011	GINA LUTFIAH, AMAK
5436	12361	199201092022032009	POPY ENRIFODIAN, A.Md.Keb
5446	12362	199202182022032007	ELITA DAMAYANA SIPAYUNG, A.Md.Keb
10032	13187	198401052025211004	ABDUL ROUP, S.E
5452	12363	199109062022032010	WIDYA RACHMAN, A.Md.Keb
5461	12364	199112042022032007	TRI UTAMI, A.Md.Kep
5469	12365	199112132022032006	DEBRY NURINTI, A.Md.Keb
5478	12366	199204302022032011	IKA WAHYU PRATIWI, A.Md.Kep
5706	12398	199608202022031013	ABIDZAR GHIFARY, S.Tr.Rad
5485	12367	199203162022032016	DEWI ASTRI RAHMAWATI, A.Md.Keb
8880	12368	199202202022031005	TAUFIK TRI MULADI, A.Md.
5500	12369	199112092022032007	DESIKA ROSMAWARNI PURBA, A.Md.KL
5507	12370	199111022022031006	DAPOT HALOMOAN ARITONANG, A.Md.Farm.
8545	12371	199111082022032004	ALLYNA VIRRAYYANI, S.Kom.
14881	14946	197002102025211036	MARNEN
5521	12372	199109092022032008	DWI SITI LATIFAH, A.Md.Kep
5530	12373	199602042022032011	AMETHYSA FARRAH RAMADHANI, S.Tr.Kes.
5537	12374	199207202022032009	YULIA EVADINI PUANSALAING, A.Md.Keb
5546	12375	199509092022032014	YOSSI SEPRIANI PURBA, S.K.M.
8726	12376	199511272022031003	ANDY PRAYOGA, S.Kom.
10514	12377	199206272022031008	SUGENG AJI PRASETYO, A.Md.
8546	12378	199002182022031004	ACHMAD SETIAWAN, A.Md
8962	12379	199604222022032010	PUTRI INDAH PURBASARI, S.E.
5582	12380	199004122022032009	ANNA AFIFAH FAUZIYYAH, A.Md.Gz
9369	12381	199506142022032008	TRI WAHYUNINGSIH, S.Ak.
5599	12382	199105052022032017	DIAH AYU WIDIASTUTI, A.Md.Keb
5607	12383	199508062022032011	ERNA AGUSTIANINGSIH, S.Fis.
5613	12384	199105212022032007	AMALIA NURDIANI, A.Md.Keb
9455	12385	199506142022032009	ANNISA DEWITA NUGRAHANI, S.E.
10576	12386	198707292022032004	DEWINTA, A.md
8968	12414	199603132022032004	RAHAYU RAHMAYANTI, S.T.
9504	12387	199503162022032005	DEWI PHAJRIANI, SE
8617	12388	199512032022031007	M. ADIL MUKTAFA, S.H.
5645	12389	198703202022032002	IRMA AFILIA, A. Md. Rad
5652	12390	198708032022031004	IPAD  PADILLAH, A.Md.Kep
5660	12391	198702152022031003	FIRMAN TIMUR, A.Md
5667	12392	199604052022032021	MUTIA RANTI, S.Tr.Keb.
5674	12393	198612222022032001	TRI RACHMAWATI, A.Md.Kep.
400	12394	199511012022031011	AGUNG SATRIO ELHAMIDY, S.E.
5686	12395	198711172022032003	MARDI YANA, A.Md
9115	12396	199608122022032011	PRITTA VIOLETA KHALISHAH, SST.
5713	12399	198611072022032005	YULIANA, AMK
5719	12400	199608272022032014	NEVI AZURA, SKM
5727	12401	198710152022031002	KARTONO, A.Md.Kep
404	12402	199504172022031005	MOHAMAD ARIE GHIFFARI, S.E.
56	12403	199607122022032010	PUTRI KUMALA DEWI, S.E.
8559	12404	199608162022032016	SWASTESSA DAMAYANTI, S.Stat.
5887	13193	199405102025041003	BOGI SULIAN, A.Md.Kep
5754	12405	198805122022031003	SIHABUDIN, Amd.Kep
5762	12406	199607142022031007	JULIUS PRABOWO, S.K.M.
5767	12407	198801012022032008	INDAH PUSPITA SARI, Amd. F
10282	12408	199605232022032017	SHINTA BUDIANTI, S.Tr.Keu
5820	12415	199108102022032007	ASTRI DAME RIA, A.Md.KL
9744	12409	198802022022031005	SYAHRUL ROJI, A.Md
5786	12410	199606092022032007	RAHMAH WIDYASTUTI, S.E.
5794	12411	198709082022032002	KIKI RIZKIAH, A.Md.Keb
5801	12412	199606122022031010	ROCKY SALOMO, S.Tr.Kes
5809	12413	199102122022031008	ACHMAD IMRON, AMK
5826	12416	199509032022032008	FARIDA ANDARIANTIKA, S.Gz.
10577	12417	199508252022031005	SATRIO BUDI PRAKOSA RACHMAN, S.K.M.
5839	12418	199108132022032007	IKA RAHMI SHAFARA, A.Md.Farm
5847	12419	199004302022032005	THERESIA WULANSARI. M, Amd.Keb
5854	12420	199007172022032004	SITI KOMALA SARI, A.Md.Far
5862	12421	199506032022032015	ANASTASIA ADITYA SEMBIRING, S.K.M.
5868	12422	199502252022032016	DWI MAHAYANTI, S.KM.
5874	12423	199002082022032010	IDA FITRIANI, A.Md.Kep
5880	12424	199502182022032009	SRI WAHYUNI, S.E.
9468	12425	199604172022032016	NABILLA FRIMALITA, S.E.
5892	12426	199005292022032010	FITRI MACHFUDAH, A.Md. Kep
5898	12427	199509172022032019	SYAKINA FAJARINA, S.Tr.KL
8886	12428	199001152022032005	ERIN TRIYANA, A.Md.
8970	12429	199509302022032013	HERSANINDA NERISSA JASMINE, S.T.
8974	12452	199511092022031008	HAUDHI IKNAL WARID, S.T.
5916	12430	199003202022032009	EKA WULANSARI, A.Md.Far
302	12431	199605142022032015	ANITA RAHAYU, S.I.P.
5927	12432	198912102022031003	LAUREN KRISTIAN SIREGAR, AmKg
8887	12433	199504142022031005	RIO PERMANA, S.Hum.
5939	12434	198911212022032008	RINI SULISTIYAWATI, A.Md.KL
5944	12435	199605142022032016	INDAH MAYLARINI, S.Tr.Kes.
5950	12436	198912102022032004	KORIYANA ASNIDA, Amd. Kep
5955	12437	199507272022032017	PARAMITA WAHYU WIDYANINGRUM, S.Tr.Keb
5962	12438	199003172022032006	MARETHA DWI PUTRI SEJATI, A.Md.Keb
8972	12439	199602072022031005	AHMAD ASADULLAH, S.T.
5974	12440	199009152022032006	SANTI NUR\\'AINI, A.Md.Keb
8570	12441	199606052022032010	SYIFA NAFIA, S.I.Kom.
5985	12442	198803232022032008	DWI KRISMARYATI, Amd.AK
5992	12443	199605202022031009	MIFTAH FARID, S.E.
10285	12444	198807282022032003	PISFUL NOREHMAGEY, A. Md.
6009	12445	199608012022032016	IFFA MAULIDA, S.Ftr
6017	12446	198812192022032001	DWI SANTIKA DESTARI, AMKG
6025	12447	199604122022032018	LILIS NURUL HUSNA, S.K.L.
6034	12448	198905142022032006	ASIH WULANDARI, AM.Keb
10667	12449	199505162022032017	RADITA SULISTYA NINGTYAS, S.E.
6050	12450	198708252022031005	TEGUH HANDRIYO, A.Md.Kep
6059	12451	199604122022032019	ASTRI SANI S, S.K.M.
6073	12453	199202272022032006	EVY BRINA, S.S.T
6081	12454	199204282022032012	LUCKY CITRA SAFITRI, S.Keb., Bd.
6088	12455	199407132022032010	ZULI LESTARI, SKM
226	12456	199401102022031007	FRASTIAN, S.E.
6104	12457	198808232022031004	YOPI CANDRA, A.Md
8571	12458	199407272022031007	FAJAR YULIYANTO, S.Kom
6119	12459	198811092022032006	NOVI SUGIARTI, A.Md.Kep
9126	12460	199405212022032016	INTAN KURNIAWATI, S.E
6204	12471	198709132022032004	PRANITYA AFSARI, AMF
6134	12461	198811022022032003	NOVIYANA MARISA, AMF
306	12462	199211072022031006	GILANG ADIGUNA, S.I.P.
6148	12463	198810132022032002	ELIH OKTAVIANI, A.Md.Kep
307	12464	199304122022032009	PRIHANDANI RUKMA MUSFIROH, S. E. I.
6164	12465	198708172022031006	GALIH PRATAMA, A.Md.PK
8628	12466	199207162022031005	BAYU PRAMONO, S.A.B
10578	12467	198707082022032004	YULIA RACHMAWATI, A.Md
6184	12468	199309292022032012	DYAH AYU LESTARI, S.K.M
6191	12469	198710122022031001	ARIF RAHMAN, A.Md.Kep
443	12470	199409042022031008	YOGI NAPOLION, S.IP
4963	12815	199303122024212028	LELI SURUYANI, S.Farm, Apt
8978	12474	198808022022031004	IVAN RAHMAT BUDI ANTO, S.Hum.
6230	12475	199011072022032008	AFRIDHA NUR FADHILLA, S.H.
8979	12476	199107272022031003	RIFQI FIRMANSYAH, S.Tr
9127	12477	198903112022032004	DIANA WULANDARI, S.Ars.
73	13199	198005042025211010	OJIH SARKOSIH, S.H
9383	12478	199007232022032005	RISKA SILVIANA, S.E.
6253	12479	198901162022031004	AFIAN AMIN, A.Md.Kep.
8981	12480	198712082022031002	NANDA KURNIAWAN, S.T.
6265	12481	198901252022031003	GEGER AKBAR WIDIYANJAYA, A.Md.Kep
6272	12482	198803172022032002	MARLINA HENDRYKA SITUMORANG, SKM
5930	13200	199201032025042001	ADE SRIMULYATI, A.Md.Kep
6278	12483	198802052022032002	ANNISA MUTIA RAHMAH, S.H.
229	12484	198804122022032002	AFRIYANTI, A.Md
6289	12485	198607142022032001	SITI SAADAH, AMG
9901	12486	198709202022031001	MUHAMAD PAJAR RIJKI, S.E.
8982	12487	198711042022031005	RIANG PERDANANTO, S.ST
9514	12488	198811042022032003	PUSPA NOVALIA, A.Md.
88	12489	198709132022032003	IRA RENLASRINARA, S.E.
6313	12490	198907172022032011	KARTIKA SARY, A.Md. Keb
9515	12491	198709162022031001	ARIF RAKHMAN HAKIM, S.IP.
9473	12492	198907022022031005	SUGITO, S.E.
6335	12494	198905082022031002	BILLY MARCELINO, Amkl
14882	12495	198809292022032006	PUJI SULISTYARINI, S.K.M.
9130	12496	198909292022032008	WIRNA ASRUL, S.T.
9434	12497	199003272022031001	MOHAMAD IKHSAN AMIN, S.Pi
6360	12498	198904042022032004	TRI YULIANTIKA SAKITRI, AMF
93	12499	199007082022031002	IMAM HABIBI, S.E
8996	12500	199005152022031007	HENRY SIMANJUNTAK, S.T.
6378	12501	198907082022032005	JULIATI, A.Md.Keb
9516	12502	199001022022032003	RENY KURNIA SARI, S.Hum.
10580	12503	198904202022031004	AHMAD ROMDHONI, S.M.
6399	12505	198905242022032007	EUIS JUHAERIAH, S.Sos.
232	12506	198909072022032005	HERLINA VALENTINA PASARIBU, S.Des
8578	12507	199003212022032004	AYU WINDY ASTUTI, S.Kom.
6410	12508	198702022022032002	SHINTA RISTIAWATI, S.E.
10049	13206	199211112025211008	M.SUHERMANTO, S.Kom
8579	12509	198709072022032003	KANIA ZAKIAH, S.Kom.
6420	12510	198911262022032003	RIA KURNIAWATI, S.KM.
6423	12511	199112282022032011	DETIA SAGITA, AM.Keb
6428	12512	199112102022032006	VIVI RIKA SUSANTI, A.Md.MIK
6432	12513	199604212022032011	ZORAIDA KARTINI PUTRI, AM.Keb
6436	12514	199109052022032012	SITI MARIA SUSILAWATI, A.Md.Keb
6440	12515	199108272022031005	GILAR DWI CAHYA, A.Md. RMIK
6444	12516	199108302022032011	YOHANITA CHRISTIANA, A.Md.AK
6447	12517	199109032022032010	DEWI FATMAWATI, A.Md.Kep
6449	12518	199110032022032005	DHINI ROSIANA ROHANDI, A.Md.Keb
6453	12519	199108272022032007	SITI NURTUFAH, A.Md.Keb
6458	12520	199211022022032015	VALENSI NOVI LIANI REGAR, A.Md.Keb
8281	12521	199303242022031006	RIDO PRASOJO DARSONO PUTRO, A.Md
10598	12522	199304072022032007	RATU NURUL QOMARIAH, A.Md
6473	12523	199310202022032013	ALMIRA SURIANTI, Amd.Kep
14883	18188	199203252025212090	RIZKI AMALIA
6478	12524	199309262022032012	RISKA NURFAJRIAH, Amd.Keb
6485	12525	199308282022032020	LUCIA INDAH SAFITRI, A.Md.Gz
6491	12526	199310222022031004	DITA PAMUNGKAS, A.Md.KL
6496	12527	199309212022032006	SYIFA MAULIDA, A.Md. Keb
14884	12615	196905031990031002	MUHAMAD ADIS, S.H.,M.H.
6501	12528	199304302022032014	EFFI EFRILIANI, A.Md.AK.
6507	12529	199308172022031006	ALIY SIDRAT, A.Md.RMIK
6513	12530	199308142022032013	IKA ATIKA, A.Md.
6520	12531	199309142022032009	YEDIYA MURNI GULO, AMd.Keb
4907	12550	199212242022032008	JURAIDAH, AMAK
6524	12532	199512282022032008	ENINGTYAS RISA PRATIWI, A.Md.AK
6529	12533	199309152022032006	NANI EKO SULISTIAWATI, A.Md. Keb
6535	12534	199602032022031010	NOVAL ALI YAFI RAMADHAN, A.Md. Kes.
9933	12535	199308022022031007	IBNU NUR HIDAYAT, A.Md
6544	12536	199312132022032007	SENIYA PERMANA DEWI, A.Md.Far.
6551	12537	199402022022032012	RIMA WIDIA SULASTIA PERTIWI, A.Md.Kep.
6558	12538	199402112022032017	FENI FEBRIANTIN BR BATUBARA, A.Md.Gz.
6565	12539	199305172022032011	DIANA MAIZETA, A.Md. Ft
6571	12540	199405172022032016	NISA SOLIHAH, A.Md.Keb
6576	12541	199309082022032011	RIZKI VENI PAMUNGKAS, Amd.,Kes
6582	12542	199405212022032020	INDAH MEILANI WURYANDARI, A.Md.Keb
6587	12543	199401142022032008	DWI WIDYA NINGSIH, A.Md.Kep.
4870	12544	199307122022031005	HUTOMO HERIADI PUTRA, A.Md.AK.
4877	12545	199312202022031002	ICHWANUS SHOFA AL FANNY, A.Md.Kep
4913	12551	199311192022032006	FIRDA FAJRIANTI, A.Md.Keb.
14885	12546	199206302022032009	DILLA WAHYUNI, A.Md.Gz
4890	12547	199405152022032016	SISCA MEISHA JULMI, A.Md
4896	12548	199402242022032014	TIA ROLINA KOSASIH, A.Md.
4902	12549	199306202022032015	FATIMAH NURUS SHOFA MUNINGGAR, A.Md.Keb.
5508	12626	198410232022211010	dr. FAHAD HASAN, Sp.B.
4920	12552	199301222022032006	DANIK ISMAYA, A.Md.Kep
4925	12553	199311222022031004	RINTO NURYANTO, A.Md.AK.
4932	12554	199301212022032008	RIFENTIA SILITONGA, Am. Keb
4937	12555	199401022022032011	AULIA RAHMI, A.Md.Ft.
4943	12556	199212152022032014	SITI NURKOMALASARI, A.Md.Keb
4962	12559	199402222022032011	DIAN LASMARIA TINAMBUNAN, AMd.RMIK
4967	12560	199211262022032007	SUSTIKA KHOIRUL MALA, A.Md. Kep
4975	12561	199311082022032014	RINI YULIAN, A.Md.Kep.
4983	12562	199211042022032005	NOVA ASTRIWATI, AMd.RM
4992	12563	199408042022032005	NURLITA AGNIS SAVITRI, A.Md.Keb
4999	12564	199302242022031006	RIO FEBRIAL SYARIF, A.md
10691	12565	199312112022031007	PIKRI FERDIANSYAH, A.Md.Akun
5014	12566	199305032022032013	NURUL ARUM HIDAYANAH, A.Md.Keb
5021	12567	199408062022031004	STEFANUS RIVAN YOGA ARDIANTO, A.Md.
5030	12568	199304232022032007	INDAH NOVITA SARI, A.Md.KG
5045	12570	199305182022031004	RONAL ROY, Amd. Kep
10619	12571	199407122022032011	ANIS NISRINA YULIANTI, A.Md
5061	12572	199305082022032012	EKA KUSUMA NINGRUM, A.Md.Keb.
5068	12573	199406022022032013	DANAH FAUZIYYAH LUTFIANI, A.Md.
5075	12574	199306172022032009	MELLA YUDARIANI, A.Md.Keb
5600	12638	199004152022211003	Ns. WANDRI KISWANTO, S.Kep.
5083	12575	199405242022031008	HADIANA NUGRAHA, A.Md
5091	12576	199406112022031008	ACHMAD TOMBA DAWI, A.Md.AK
5099	12577	199301252022032007	MEGAWATI, Amd.Keb
5108	12578	199406112022031007	AHMAD AWALUDDIN, A.Md.KL
14886	12598	197608182002121005	OSCAR BONAVIA, SE
5116	12579	199305072022032016	NURUL KAROMAH, A.Md.KL
8612	12580	199406152022031015	ILMI NOORDIYANA PUTRA, A.Md
5131	12581	199209142022032010	ARIE AMRIANI, A.Md.A.K.
5140	12582	199407102022031007	AHDI JAZULI, A.Md.Kep
5150	12583	199210312022032008	SIKA FAJRIA ALMAIDAH, A. Md. Kep
5159	12584	199407082022032013	IRMA YUNIKA NAPITUPULU, A.Md.Farm.
5167	12585	199410092022032018	PRETY MURNIATI, A.Md.Farm.
5175	12586	199411012022032013	WIDYA KHOIRUNNISA, A.Md.Farm
5184	12587	199408222022032010	STEVI ROSALIA PRATIWI, A.Md.Kep
8877	12588	199408072022032019	SILVIA NIKE FADLILA, A.Md.
8945	12589	199409192022032014	SHINTYA SEPDIANTI, A.Md
5211	12590	199411072022032012	ELSA GITA MONIKA, A.Md.Keb
5220	12591	199411162022031004	M. BARAROH, A.Md.Kep
5229	12592	199408292022032014	LARASATI, A.Md.Gz
10265	12593	199409222022031008	TIRTA KUSUMA, A.Md
5246	12594	199411142022031004	BIAN DWI ANANDA, A.Md.Kep
5255	12595	199410162022032014	REVI OKTAVIANI ANTASARI, A.Md.Keb
5264	12596	199410282022032016	SYARA LINTANG ALMAIDAH, A.Md.Keb.
14887	12600	197607312005011006	SUPIYATNA, S.Pd.
5308	12601	197712012009021002	RADEN BAMBANG TRI WIBOWO, SKM
5318	12602	198207112009022006	dr. YULI AMUNTIARNI, Sp.A
23	12603	199303172017081001	RUSTANDI GANDASURI, S.STP
5350	12606	198309232022212009	Ns. NITA DANIATI, S.Kep
5358	12607	198409092022212012	LINA ROSTIANA, S.KM
5367	12608	198308102022212013	ANNISA VITA WIDJAJA, A.Md.Keb.
5374	12609	198107072022212009	ERNITA ARYANTI, A.Md.Keb
5383	12610	198402292022212005	DIAN SUSANTI, AMF
9741	12611	199904012021081004	MUHAMMAD ZAKI NAUFAL, S.Tr.IP.
9368	12612	199808072021081003	FARHAN MAULANA ALFARIZI, S.Tr.IP.
27	12613	198408222009042008	DIAN AGUSTIN, SH
5437	12617	198105302019052003	RANI HASTUTI, A.Md.Keb
5447	12618	198302102022211009	apt.  AKHMAD ERWANDI, S.Far.
5462	12620	197807072022212005	Ns. MARDIANAH, S.Kep
5501	12625	198411152022211004	dr. HENRICO MARINDIAN, Sp.O.T.
5522	12628	198307282022211006	dr.  AGA PARARDYA, Sp.U.
5561	12633	198510022022211004	MUHAMMAD IBNU ATHO ILLAH, S. Farm.Apt
5567	12634	197708172022212002	Ns. AI NURHASANAH, S.Kep
5592	12637	198202242022212011	Ns. UCU RIPAYATI, S.Kep
5608	12639	198006012022212008	dr. SELFIE, Sp.P.D
5621	12641	198210052022212010	Ns. SELLY, S.Kep
5633	12643	198606272022211011	dr. FAUZI AKIRA NUGRAHA, Sp.J.P.
5646	12645	198110072022211002	Ns. MOHAMAD AROPAH, S.Kep
5653	12646	198601142022212016	Ns. RISTINA SIMORANGKIR, S.Kep
5661	12647	198502272022211010	Ns. EDI SUHEDI, S.Kep
5668	12648	198305072022212016	Ns. DEDE DARYATI, S.Kep.
5687	12651	197812092022212006	Ns. MIA ISLAMIYAH, S.Kep
5700	12653	198205302022212004	apt. ARNIKA NURISMAWATI, S.Farm.
5707	12654	197803022021211007	Ns. BUSTOMI, S.Kep.
5728	12657	198604042022212025	Apt.  NURDIANA RAHMATIKA, S.Si.
5741	12659	197702062022212004	Ns. RITA ARIANI, S.Kep
5755	12661	198209202022212012	EKA PRIYATIN, S.Tr.Keb
5763	12662	198704222022212006	BERIANA, S.Tr.Keb.
5768	12663	199004202022212003	IIS APRIYANTI, A.Md.Keb
5775	12664	198002152022212005	DEDEH DAHLIA, AMK
5781	12665	198104192022212005	WIWI TRIA ARYANTI, A.Md.
5787	12666	198408312022212011	AAN ROHANAH, Am.Keb
5795	12667	197907092019212001	WAHYUNI, AM.Keb
5802	12668	198902032022211004	NANA HERYANA, AMF
5810	12669	198508102022211014	ARYONO, AMK
5815	12670	199011032022212005	RIFDA ZULFIAH, A.M.Keb
5821	12671	198402142022211005	YADI SUHENDI, Amd.AK.
5827	12672	199107252022211008	AHMAD NURUDIN, A.Md.
5833	12673	198206122022212011	WIWI SUWINDAWATI, AMKeb
5840	12674	197902032022212003	WIDYANINGSIH, Amd.Keb
5848	12675	197509292022211002	AHMAD NURDIN, A.Md.Kep
5855	12676	198707082022212003	ULFATUL MAULIDAH, A.Md.Keb
5863	12677	199109042022212005	FANNY LARAS SEPTI, Am.Keb
5869	12678	199309282022212003	EVI SEPTIAWATI, A.Md.Keb
5875	12679	197809062022212012	TATIN SUTISNIAWATI, A.Md.Keb
5881	12680	198212292022212011	SITI ASLAMIAH, AMKeb
5885	12681	199205142022212008	SILVIA NINGSIH, A.md.Keb
5893	12682	199209262022212005	SEPTIANA TRI WIGATI, A.Md. Keb
5928	12688	198606122022212023	NUR\\'AINI, AM. Keb
5899	12683	198602012022212020	SELVIA INDAH, AM.Keb
5906	12684	199709162022212002	ERINA RIA TIRTANA, A.Md.Keb
5910	12685	198604202022212018	APRI YUNITA, A.Md.Keb.
5917	12686	198504062022212018	ANITA, AM.Keb
5922	12687	199009142022212007	AI FATHIMATUZZAHRO, A.Md.Keb
5933	12689	198811062022212002	LIA ROCHMAWATI, Amd. Keb
5940	12690	198905092022211003	AHMAD ROMLI, Amd.AK
5945	12691	198603112022212013	IIP RUMIYATI, A.Md.Keb
5951	12692	198501072022212016	ANNASTASIA INDRIANA, A.Md.Farm
6042	12705	198004072022211005	AHMAD SAEROJI, AMK
5956	12693	198507152022212030	RIKA NUR HADIATI, Amd.Keb
5963	12694	198612212022212005	NURMA DWIYANTI, A.Md.
5968	12695	198408222022212011	IRMA KURNIYAWATI, AM.Keb
5975	12696	199004042022212008	ERWITA BR TARIGAN, A.Md.Rad
6089	12711	198306062022212014	SRI PARTINI, A.Md.Kep
5979	12697	198508102022211015	NURYANDI, Am.Rad
5986	12698	197608272022212003	ROMLAH, AM. Keb
5993	12699	198407122022212016	LENI MUTIARAHATI, A.Md.Keb
6001	12700	198106052022212008	MASRIFATUL ULFAH, AM.Keb
6096	12712	198603042022212016	IKA SETIYANINGSIH, A.Md.Kep.
6010	12701	198509072022212014	SANTI, AM.Keb
6018	12702	199204132022212006	ERLINA KUSWARA, A.Md.Keb
6026	12703	198108212022212011	HARYANI, A.Md.Keb
6035	12704	197909222022212003	TITIN PRIHATININGSIH, A.Md.Keb
6051	12706	198101262022212005	YATI, A.Md.Kep
6060	12707	198105142022211003	HENDI ARIJADI, AMK
6067	12708	198003162022212007	HANIYATY SUMARNA WINANTAPUTU, AMK
6074	12709	198207172022212018	SUHELI, AMK
6082	12710	198211182022212008	NOVIA BESTY, AMK
6105	12713	198508182022212018	SITI NURAINI, AMK
6111	12714	198606062022212036	EVARINA SIMANGGUNSONG, AMD.Kep
6120	12715	198403102022212016	LIA AMALIA KURNIATI, AMK
6127	12716	198401142022212009	FITRIYANI HENDARYATI, AMK
6135	12717	198105122022212012	LINDA MAYRIANA RAHAYU, A.Md. Kep.
6141	12718	198409072022212016	JUAIRIYAH, A.Md.Kep
6149	12719	198005052022212009	YEYEN HASANAH, AMK
6157	12720	198110012022211002	FIRMAN FAUZI, AMK
9472	12721	197812112022211002	TRI MIYARNO, A.Md
6171	12722	197301112022211002	IING, A.Md.Kep.
8977	12725	199208112019031016	TOFIK HIDAYAT, S.T
79	12726	199601162017082001	NOER BUNKA RAHMAWATI, S.IP.
6205	12727	198511012010012008	NOFI KURNIAWATI, S.Tr.Keb
9767	12739	200104022023021002	MUHAMMAD TIRTA NURWICAKSONO, A.Md.A.Pj.
6212	12728	198603192011012002	PARMAH, A.Md.Kep.
9758	12730	200107152023021001	HILMAN FAZLURRAHMAN, A.Md.A.Pj.
9759	12731	200005282023021001	MOHAMAD MIFTACH MEGANTORO, A.Md.A.Pj.
5533	13653	199812302025212002	JUHAERIYAH, A.Md.Kep
9760	12732	200009302023021002	ELGI MAULANA SAPUTRA,  A.Md.A.Pj.
9761	12733	200112082023021001	NICO RAFFLIANO RAMADHAN,  A.Md.A.Pj.
9762	12734	200106082023021005	CHRISTIAN ARMANA PUTRA MUNTHE, A.Md.A.Pj.
9763	12735	200101102023021001	MUHAMMAD MARWAN, A.Md.A.Pj.
9764	12736	200008102023021002	DAVSION PETRUS PASARIBU, A.Md.A.Pj.
9768	12740	200006032023021001	MUHAMMAD HARRYS IDHAR, A.Md.A.Pj.
9769	12741	200003062023021001	MUHAMAD FAIZ HIBATULLOH, A.Md.A.Pj.
9770	12742	200102072023021005	SALAAMUN MATHLA\\\\\\'IL FAJRI, A.Md.A.Pj.
9771	12743	200009272023021003	ALIF FARIS EVANTRI, A.Md.A.Pj.
9772	12744	200011022023021002	AGUNG RIZKY AJI PRAYOGO,  A.Md.A.Pj.
9773	12745	200010022023021001	MUHAMMAD MUFTI HARIR SIHAB, A.Md.A.Pj
9774	12746	200209132023021001	MUHAMMAD ALIF ATHALLAH, A.Md.A.Pj
9775	12747	200007292023021001	ACHMAD REZA DWI SUGIARTO, A.Md.A.Pj
9776	12748	200109082023021001	GABRIEL DAMAR ASTUKALYANA SAROY, A.Md.A.Pj
9777	12749	200003282023021001	MUHAMMAD FIKRI AMALI, A.Md.A.Pj
9778	12750	199910102023021001	TAUFIK, A.Md.A.Pj
9779	12751	200010022023022001	NUR ANGGRAINI, A.Md.A.Pj
9780	12752	200012182023021004	CAESARIO SANTO H.GULTOM, A.Md.A.Pj
8484	12753	200010312023022001	EVVI TRI OCTAVIANI ISMAN, A.Md.Tra
8485	12754	200105222023022001	DITA AMALIA, A.Md.Tra
8486	12755	200009052023021002	MUHAMAD HAFIZ AZDAM, A.Md.Tra
6372	12756	196910221994031002	SONNY ANDRIAN, ST
94	12757	199603282018081001	MUHAMAD AKBAR RIJALUL FIKRI, S.IP
230	12758	198405252019031005	SENJA LESMANA, S.Pd
6389	12759	198508212009121003	EVA HASAN, S.Kep
8050	12760	197611152010121001	Aditya Aritama, S.AP
6400	12761	197707282014121002	dr. ASMANI, Sp.DLP, MARS
9649	12762	198611142010121004	RAHMAT INDRA KUSUMA, S.E
96	12763	199605202018082002	SRI RIZKI DEWIMAYASARI, S.IP, MM
6411	12764	198510022008122002	SITI NURLAELA, SST
6416	12765	197304141993012003	LELY ELFRIDA, S.ST., M.K.M
313	12766	198607292010121004	TAUFIK JULIA, SE, MM, M.Ak
9386	12767	199410142016091002	RIZKY ROBI FUADI, S.STP
14888	12768	196003091988021003	dr. NURMAN EFFENDI, Sp.OT.
9910	12769	197606172007121001	CECEP KURNIADI, SE, M.Si
6454	12775	198012052006041017	dr. PASARELLA SITANGGANG, M.Kes, Sp.B
8492	12776	200101072024032001	DINAR FATHIA SIRAJ, S.Tr.Tra
8493	12777	200102242024031002	AGUNG ISNUTAMA, S.Tr.Tra
8494	12778	200112262024032001	PUTRI NADIA, A.Md.Tra
8495	12779	200205092024031001	YUSRAN ZUL FAHMI, A.Md.Tra
6479	12780	197708122008012012	HAYATUNNUFUS, A.md, Keb
6486	12781	199206282017042001	ANASTASIA NIRWATI FAU, S.Tr.Keb
9570	12783	197105131998031002	ANTON SOEHARSONO, SP, MA
319	12784	200102222024091002	MUHAMMAD ALFANI NURIRHAMSYAH, S.Tr.I.P.
102	12785	200210052024092001	EMIRILDA MAHESWAR, S.Tr.I.P.
6514	12786	198508052024211003	dr.. MUSTIKA DIAN PERMANA, Sp.P.D.
6521	12787	198407012024212011	HAYATUL FITRI, S.Si., Apt.
6525	12788	198408152024212008	Ns.. TITIN MARLINA, S.Kep
4968	12816	199306252024212011	Ns.. MUTIA AYU WULANDARI, S. Kep
6536	12790	198604242024212011	Ns.. ARINTA SUHENDIATI, S.Kep
6540	12791	198610022024211005	Ns.. SUHENDRA, S.Kep
5562	12889	198709112024211006	RACHMAD, A.Md.Rad.
6559	12794	198703112024212008	SUSI SYAFARI, S.Kep,Ners
6572	12796	198712232024211008	Ns.. DENI RUSWANTO, S.Kep
6577	12797	198801282024211006	Ns.. DADAN KHADARSYAH, S.Kep
4871	12800	198902142024212013	Ns..  SITI HAYATUN NUPUS, S.Kep
4878	12801	198911182024212014	NOVI NUR JANNAH, S.KEP,.NERS
4884	12802	199001062024212014	Apt.. ARUM FIRDAKUSUMA, S.Farm
4891	12803	199008142024211013	FAUZI FAHRESA, Ners
4903	12805	199202102024212022	Ns ADIYANA DWI LESTARI, S.Kep
4921	12808	199206082024211006	ANANG IHDA PRATAMA, S.Kep., Ners
14889	16216	197208172025211081	DEDI DARMAWAN
4926	12809	199207072024211017	Ns.. SAMLAWI, S.Kep
4933	12810	199208212024212017	HELMI YUNITA, S.Kep.,Ners
4938	12811	199208282024212018	HILDA MUWAHIDATUL HASANAH, S.Farm., Apt
4944	12812	199209092024211008	TABAH SEPTO WIBOWO, S.Kep., Ners
4950	12813	199210282024212016	RANI SOLIHATI AZMATUN, S.Farm., Apt
14890	16217	197212312025211176	HUSNI
14891	16218	197301282025211016	VERI SUHARDI
14892	16219	197303042025211044	PAIMIN
14893	16220	197304102025211047	HAERUDIN
14894	16221	197306162025211030	SAPRUDIN
4976	12817	199308192024211005	MUHAMMAD MULYADI PRANATA, S.Kep., Ners
4984	12818	199311072024212017	apt.. REZI SRI HARYENTI, S.Farm.
4993	12819	199403072024211007	Ns.. RAPIUDIN RASID SABAN, S. Kep
14895	16222	197908152025211067	IBAN
14896	16223	197307172025211033	JAMALUDIN
14897	16224	197309152025211046	ENDANG KUSNADI
14898	16225	197310152025211033	SUMARNO
14899	16226	197310242025211016	GUNADI
14900	16227	197401292025211019	SUMAEDI
5007	12821	199404042024212026	AINUL YAQIN, S.Kep.,Ners
5015	12822	199405122024212019	Ns.. SITI DWI RAHMAWATI, S.Kep
5022	12823	199409052024212018	Ns.. RIMA SEPTIANI, S.Kep
5038	12825	199410162024212023	Ns.. RANI CANDRA DEWI, S.Kep
14901	16228	197403282025211022	YAYAN NURYANA
14902	16229	197404022025211034	MURSALIM
14903	16230	197406282025211023	MARJUKI
5046	12826	199502182024211007	Ns.. FERY PEBRIANSYAH, S.Kep.
5053	12827	199504132024212020	Ns.. CHINTYA ADE PUTRI, S.Kep
5062	12828	199508292024212015	Apt.. N. IRA ARIFKA RAHMAWATI, S. Farm
5076	12830	199606052024211012	Ns.. RIZKI SURYATAMA, S.Kep
5084	12831	199703172024212020	Ns.. PONTIA HERYANTI, S.Kep
5092	12832	199705222024212027	NIA FACHRUNNISA, S.Farm.
5100	12833	198304202024212007	KARTINI, SSt.
5109	12834	199002182024211006	AVIZENA SYAMSUL MA\\'ARIF, SSt.
5117	12835	199109032024212018	LILIK MUIZZAH, S.KM
14904	16231	197408232025211021	RADEN AGUS BUDI LAKSANA
14905	16232	197501192025211015	SUTAJI
5124	12836	199204282024212017	Bd.. ADYS WERESTANDINA, S.Keb.
5132	12837	199210092024212018	SITI HOLILAH, S.Tr.Keb
5141	12838	199301312024212017	DESI INDRYANI EMBONG BULAN, S.KM
5151	12839	199305152024212019	LUTHFA KOMALA INTAN, S.K.M
5160	12840	199312202024212015	ASRI DEWI DARMA PUTRI, S.Tr.Keb
14906	16233	197502092025211043	NURHIDAYAT
14907	16234	197503232025211042	LUKMANDRA EFFENDI
14908	16235	197506072025211034	SAIPUL ANWAR
14909	16236	197510042025211045	MOHAMAD YUSUP
14910	16237	197510052025211062	BURHANUDIN
5168	12841	199401242024212014	AISYAH PUTRI SOLEKHAH, S.ST
5176	12842	199504302024212012	HALIMATU SYADIAH, S.Tr.Kep
5185	12843	199704222024212013	NATANIA ASTRID LEONARTA HUTAGALUNG, S.Tr.Kes
5194	12844	199707202024212012	AULIA MINATI, S.KM
5202	12845	199707232024212010	YULIA NUR HALIFAH, S.Tr.Kes
14911	16238	197604152025211056	ACENG
14912	16239	197606162025211076	IHWANUDIN
14913	16240	197701182025211031	ISMAR SUNJAYA
5212	12846	199806122024212019	WILDA, S.K.M.
5221	12847	199809272024212008	HAWARIYYIN AYUDIA CHAERANI, S.Tr.Kes
5230	12848	197301042024212004	KURNIATI, A.Md.Keb
5237	12849	197508212024212001	SITI KHODIJAH, AMK
5247	12850	197508252024211002	MOHAMAD SANWANI, A.Md.Kep
14914	16286	198809222025211098	SAIFUL MUNAWAR
5256	12851	197605292024212003	YULFIAH HERYANINGSIH, AMK
5265	12852	197606162024212001	BINTANG MANURUNG, AMK
5275	12853	197610052024211002	ITON PATONI, A.Md.Kep
5284	12854	197707252024212004	DIAH MARDIAH, AMK
5399	12868	198104042024211006	RIDWANSYAH, A.Md.
5293	12855	197709072024212002	DEWI NURLITA, AMK
5301	12856	197711212024212002	WINDAWATI, AMK
5309	12857	197712052024212002	MULTAZANAH, AMK
5319	12858	197804112024211002	JUENI, A.Md.Kep
5609	12895	198906142024211007	DARTA SIREGAR, A.Md.Kep.
5325	12859	197806172024212001	HINDUN, AMK
5332	12860	197809092024212003	HELMY SULASMY, A.Md.Kep
5343	12861	197902282024212002	IKA LESTARI, AMK
5351	12862	197905152024211001	ASEP PEPEN SUPENDI, A.Md.Kep
5276	13365	199805042025041001	Ns. EKA WIRANANDA TALKA, S.Kep
5359	12863	197905202024212006	FERY PRIHATNAWATI, AMK
5368	12864	197907142024212005	YULIA HANDAYANI, Amd.Farm
5375	12865	197908102024211005	SUHAEMI, A.Md.Kep
5384	12866	197911122024211002	ABDUL RAHMAN, Amd.Kep
5391	12867	198005202024212007	MULIAH, AMK
5408	12869	198109192024212003	PONNY NOERLIYANAH, A.Md.Kep
5418	12870	198201272024212001	NURLIANASARI, AMdKep
5425	12871	198205212024212005	YAYAH NURASIAH, A.Md.Kep
5431	12872	198206262024211004	SAEFUDIN, A.Md.Kep
5548	12887	198706202024211008	SASMITA, AMD.KEP
5438	12873	198208102024212010	HENI YULIASARI, A.Md.Kep
5448	12874	198208172024212010	ALINAH, A.Md.Kep
5454	12875	198208182024212008	ANITA MERDEKAWATI, A.Md.Kep
5463	12876	198210312024211002	IMAN PURNAMA, A.Md.Kep
5554	12888	198708092024212007	SA\\\\\\\\\\\\\\\\\\\\\\'ARAH, A.Md.Kep
14915	16292	198803102025211091	YANTO
5471	12877	198301302024212003	RENI PUSPITA PURNAMA SARI, A.Md.Kep
5480	12878	198302012024212006	YEYEN DELIANA, A.Md.Kep
5487	12879	198303132024211003	IRWAN HARYANTO, A.Md.Kep
5494	12880	198309112024211001	INDRA SETIAWAN, A.Md.Kep
5502	12881	198505012024212010	AKHMALIAH, A.Md.Kep
5509	12882	198602242024212007	IIN PURWANTI, AM.Keb
5516	12883	198603072024211006	GUN PRIYADI, A.Md.Kep.
5523	12884	198610162024212006	LIA CAHYA LESTARI, A.md.Kep
5532	12885	198701122024211004	CATUR CAHYADI, AMK
5539	12886	198705232024212007	RIKHA LESTARI, AMK
5568	12890	198710202024212010	SITI SUHAROH, AMK
5576	12891	198712022024212008	LELA SITI ROBBIYATUL PADILAH, A.Md.Kep
5584	12892	198803052024212005	WARDAH, AMK
5593	12893	198808232024212010	SRI PUJI RAHAYU, A.Md
5601	12894	198810052024211009	RAMLAN, A.Md.Kep.
5615	12896	198907312024211007	BENY EKO ZULISTIYANTO, AMF
5622	12897	198910042024211003	NADIM, A.Md.Kep
5629	12898	198910232024212009	ROY YANI DEWI HAPSARI, A.Md.Farm
5634	12899	198910252024211009	MOH. ERLAN DHARMAWAN, AMK
5640	12900	199001022024211008	AGI FATUROKHMAN, AMK
5647	12901	199001052024212016	KHOIRIYAH UTAMI, A.Md.Kep
5654	12902	199001182024212017	SUPRIYATI, Amd.Keb
5662	12903	199003052024211009	AAN SUNARYA, A.Md.Kep
5669	12904	199004272024211012	PEPEN EPENDI, A.Md. Kep
5676	12905	199005072024212015	ATIK RAHMAWATI, AMK
5681	12906	199007192024212011	RISKA NITA DEWI, AMd. Kep
5688	12907	199009032024211008	DIAN SEPTIAJI TANUREJO, A.md
5693	12908	199009132024211007	MUHAMAD ENDANG SUNANDAR, A.Md.Kep
5701	12909	199012022024212018	EDITH FRIARJANTI, A.Md.Keb
5708	12910	199102112024212015	ENONG SITI HAWATIAH, AMd.Keb
5715	12911	199102232024212014	EVI FEBRIANTINI KHOTIMAH, A. md, Kep
5721	12912	199103092024212013	MARATUS SOLIKAH, A.md.Kep
5729	12913	199104012024211008	AHMAD IBNU RIDLO, A.Md
5736	12914	199104182024212022	SISKA FITRIYANTI, A.Md.Kep
5782	12921	199112242024212018	KUSUMA AYU SUGIARSIH, A.Md.Keb
5748	12916	199106202024212019	WINDA ADITYA NINGRUM, A.Md.Farm
5756	12917	199107212024211011	FENKY EDRIANSYAH, A.Md
5764	12918	199108172024212022	WINDA R TAMPUBOLON, A.md.Kep
5769	12919	199109142024211008	ILHAM MAULIDAN, A.Md.Kep
5776	12920	199110032024211009	RANDIKA SATRIA SUTARDI, A.Md.
5788	12922	199203162024212015	REZKY DEWI SUCI ANGGRYANI, A.md
5796	12923	199204062024212019	ULFIA NUR FITRIANTI, AMK
5803	12924	199205162024212020	LINA MARLIANA, AMK
5811	12925	199205302024212020	ANGGI VAN ROYENS, AMK
5816	12926	199207032024212015	ISNA HILMIYAH FANANI, A.Md.Kep
5822	12927	199209092024211006	ALGHINA DWI PUTRA, Amd. KL
5828	12928	199210032024211013	FATAH NURDIN PRAWIRA KUSUMAH, A.Md.Kep
5834	12929	199210262024211007	MUHAMMAD AZHAR FIRDAUS, AMK
5841	12930	199303022024211005	ARIEF RAMADHAN AL HAZMI, A.md
5849	12931	199304122024211009	ABDULLAH KASPUL ANWAR, A.Md.Kep
5856	12932	199306062024212024	TETI DWI HASTUTI, A.Md.Kep
5864	12933	199308202024212015	WINDA ALFIANTI, A.md,Kep
5870	12934	199310012024212022	MAULIDA, A.Md.Keb
5876	12935	199310282024212015	RESSY OKTAVIA, Amd.Kep
5882	12936	199311092024212018	NOVIA RIZKY FRISTIAN, A.Md.Keb
5886	12937	199401022024212014	HAYATI NUFUS, A.Md.Kep
5894	12938	199403252024212017	DAMAI YUSTIANI, A.Md.AK
5900	12939	199405032024212026	AYU YULYANA, A.Md
5907	12940	199405202024211007	PURWAKA SUBANGKIT S, A.Md.Rad
5911	12941	199406152024211005	GARUDA MEDIANTORO, A.Md.A.K
5918	12942	199409082024212019	YENI SELDA SANJAYA, A.Md.Keb
5923	12943	199409222024212008	SUTIRA ARDIAN, A.Md.Kep
5929	12944	199410092024212022	RIZKI OKTAVIANING PERDANA, A.Md.Farm
5934	12945	199410162024212021	ROSIDAH, A.Md.Ak
5941	12946	199501232024212016	POPY DEWI JAYANTI, A.Md.Keb
5946	12947	199502122024211006	SENO BAYU PUTRO, A.Md
5952	12948	199502162024212016	SELY SINTYA PUTRI, A.Md.Kep
5957	12949	199504092024211004	YAYAN SYAHRONI, A.Md.Kep
5964	12950	199504242024212033	EMILIA JUWITA, A.Md.RMIK
5969	12951	199505102024212023	ARFAHNI, A.Md.Kep
5976	12952	199505212024212015	SUMAYYAH NIDA AZIZAH, A.Md.
5980	12953	199508212024211010	SHODIKIN, A.Md.KL.
5987	12954	199509202024212015	PUTRI SELVIA RESMIATI, A.Md.Kep
5994	12955	199510052024212020	IKA NURUL SETYAWATI, A.Md.RMIK.
6002	12956	199510212024211004	AHMAD RUSTAMI, A.Md.T.
6011	12957	199512242024212019	DESI EKO PURNAWATI, A.Md.
6019	12958	199601012024212033	RATIH KUSUMA ASTUTI, A.Md.
6027	12959	199601062024212028	AMINAH, A.Md
6036	12960	199602112024212013	FEBRIANA LESTARI, A.Md.Kep
6043	12961	199606022024212018	BERNADETA RANY KUSUMA ASTUTI, Amd. Kep
6052	12962	199606212024212024	SITI BADRIAH, A.Md
6061	12963	199606252024212014	YUNITA SARI, A.Md
6068	12964	199607102024212016	ROSI DAMAYANTI, A.Md
6075	12965	199607182024212019	SRI WINING SULISTYA NINGRUM, A.Md.RMIK
6083	12966	199607262024211009	MIFTAHUL KHAIR, A.Md
6090	12967	199611172024212011	IIN AULIA REZKI, A.Md
6097	12968	199611182024212017	HILDAYANTI, A.Md.AK
6106	12969	199611292024212014	WIDI RISGIANTI, A.Md.AK
6112	12970	199612082024211004	AZIS FIRDAUS, A.Md.Kep.
6121	12971	199612162024212021	SISCA NOVITA DEWI, A.Md.Kep
6128	12972	199612232024212014	PAUZIAH, A.Md.Kep
6136	12973	199704022024211007	ANDINA WAHYUDI NUGRAHA, A.Md.Kep
6142	12974	199705182024212020	ENENG SUROH NUPUS PAUJIAH, A.Md.Kep
6150	12975	199706262024211007	ROHMAN MAULANA SUKRON, A.Md.Kep.
6158	12976	199706262024212028	YUNIARTI SHOLEHKA, A.Md.Kes
6165	12977	199707052024212017	IVO AYU YULIANI, A.Md.RMIK
6172	12978	199707102024212008	GINA MAULIDIYAH, A.Md.Kes
6179	12979	199707222024212009	JULIA SALSABILA, A.Md.Farm
6186	12980	199707292024212015	NUR \\'AENI RESTI RAHAYU, A.Md.Kep
6192	12981	199708092024212020	NINA NI\\'MATUL FAJRIYYAH, A.Md.Kep
6206	12983	199708172024211005	AHMAD BAGUS PAMUNGKAS, A.Md.Kep
6213	12984	199711102024212026	DWI NUR HANDAYANI, A.Md.Rad
6220	12985	199712092024212013	ELVINA NITE FRIHARDANI, A.Md.Kep
6225	12986	199804042024211004	SAEPUL ALAM, A.Md.Kep
6231	12987	199805292024211007	MUHAMAD SOLEH, A.Md.Kep
6236	12988	199806162024211009	YUDHA PRASTYA, A.Md.Rad
6242	12989	199806272024212021	NINDA DARLIANA, A.Md.Kep.
6247	12990	199808142024212014	MAYA AGUSTINA, A.Md.Kep
6254	12991	199809172024212013	ASYRIAH, A.Md.Kep
6260	12992	199809192024212022	NANDA RIZKI, A.Md
6266	12993	199811242024212013	IIN RACHMAWATI, A.Md.Kep.
6273	12994	199901182024212015	LILIS SAFITRI, A.Md.Kep
6279	12995	199903182024212007	JAVANDA HARSARI DEWI, A.Md.Kes
6285	12996	199907242024212008	EVA ERVIANAWATI HARDIANITA, A.Md.Kep
6290	12997	198202142024211002	dr.. YOHANES FRIEDI TAMA, Sp.OG
310	12998	200005142023082001	NIRA CHOPIPAH, S.Tr.I.P.
87	12999	200102122023082002	GRACE VALENTINA ALMALIDA PASARIBU, S.Tr.I.P.
9902	13000	200101232023081001	MUHAMMAD JALALUDIN SAYUTI, S.Tr.I.P.
9385	13001	199308252017081001	ARDI KURNIAWAN, S.STP
90	13003	199904212022081001	SULTAN AULIYA, S.Tr.IP
6322	13004	198502122006042001	RANTI SOFIANTINI, S.Si, M.A.P.
6330	13005	198608152009022004	DIAH RURI ANGGITA, SKM
6336	13006	198510122010012003	RUSMIATI HUTAPEA,  SKM
6342	13007	198009012006042011	IKA HERI SEPTIYANTI, SM
6348	13008	198506012011012010	DEWI PURNAMA, A.Md
9904	13009	199703202020082001	NARITA HANDAYANI PUTRI KURNIAWAN,  S.STP
9905	13010	199905292021081001	RAMAEZHA AMINO RINMAYOGA, S.Tr.IP
8487	13011	200111172025031001	MOHAMAD FIKRI ALDIANSYAH, S.Tr.Tra
8488	13012	200205072025031001	FARREL DAFFA ALKAHFI, A.Md.Tra
8489	13013	200108172025031001	MOHAMAD GUSTI RAFLIANTO, A.Md.Tra
8490	13014	200210212025031001	FIKRI ADIRA SAHASIKA, A.Md.Tra
8491	13015	200203132025031001	CHIKO JEREMI, S.Tr.Tra
6395	13016	198904232011011002	ALEXAND RAMADHAN, S.E
95	13017	199806042020082001	RAHMI HAFIZAH, S.I.P.
10725	13018	197505062005021003	BUDI, S.Pd.I
9907	13019	196803112025211002	SYARIF, S.E.
9651	13021	199904032021081002	DENDY APRIANSYAH, S.Tr.IP
9435	13022	197603012010011005	MULYADI, A.Md
9908	13023	199012062025211005	RESNU MUFTI YUNUSA, S.Kom
9909	13024	199806292025211003	DICKY MUHAMMAD SIDIK, SE
9911	13025	199109022025041001	SYAMSUL ARIFIN, S.M.
9913	13026	199112062025042001	DEVI RAHAYU, S.Kom
9914	13027	199210052025042001	IKA SULISTIYORINI, S.M.
9915	13028	199306182025041002	SUZEV ATSMA ALBORIS, S.Kom
9916	13029	199308172025042001	KHAIRINA WARDINA, S.T.
9917	13030	199411162025042001	ANDHYTTA NOVIE KARTIKANINGTYAS, S.IP.
9918	13031	199605282025042001	DELIMA SARI, S.Kom.
9920	13032	199707132025041002	AHMAD SAEFUL ROHMAN, S.Kom.
9922	13033	199710292025041001	MUHAMAD FAJRI, S.Psi.
9923	13034	199910252025041001	MUHAMMAD FIRMANSYAH, S.Kom.
9925	13036	200001172025041001	MOCHAMAD RASYID ADIRAGAMA, S.Kom.
9926	13037	200008022025042004	DITA NURAINI PUTRI, S.Psi.
9927	13038	200104122025042002	HANIFA NUGRAHENI, S.Psi
9928	13039	199805142025042007	AZIZAH NUR AMINI, A.Md.Kom
9929	13040	200005032025042002	AYU INDAH SARI, A.Md.MRA
9930	13041	198502172025211002	HERLAMBANG, A.Md
10198	13044	199106162025041001	MUHAMMAD AKBAR INDRAPUTRA, S.M.B.
10199	13046	199206152025042001	VIVI FANTIAN, S.AP.
10200	13047	199610162025041001	OKTO ALIFFUDIN MUHAMAD, S.IP.
10201	13050	199610182025041001	BIYAN ILHAM AKBAR, S.Kom.
10202	13052	199811132025042001	WULAN KUSUMAWATI, S.A.P
10203	13054	200104152025042004	MUTIARA NURUL FAJRIAH, S.A.P.
9987	13057	199506142025042002	ANNITA KARUNIA SAVITRI, S.Si.
9989	13058	199604232025042001	YOSSY ANGGRAINI, S.Si.
9541	13080	199507312025042001	SHEILA SABRINA, S.E.
9714	13063	199610062025041005	SAYUTI, S.Kom.
9715	13064	199905182025041001	YUDHA HADY PRATAMA, S.Kom.
9716	13066	199906082025042005	DUWI LAILATUL JUNIAR, S.Kom
9717	13067	200008272025041001	MUHAMAD RIFQI FADLI, S.Kom.
9719	13068	200106012025041001	IMAM FATHUR RIZQI, S.Kom
9551	13099	200210092025041001	ANDHIKA RAFGAN WICAKSONO, S.P.W.K.
10176	13069	198111102025212004	NURFAHRIYAH NOVIANI, SKom
9614	13070	199604162025042001	JESSY JAYUSMAN, SE
9616	13072	199909032025042004	PUTERI AYU FATIMAH, S.Ak.
10177	13073	198304192025211001	ACHMAD MUNAWAR, S.E.
9617	13074	200110142025041001	PARING HINGGIL SUBI, S.Stat.
9538	13075	199007102025041001	YUZARIAN FAULIZAR POHAN, S.T.
10178	13076	198310162025211022	HERRY BUDIWIBOWO, S.IP
9539	13077	199010042025041002	MARKUS BEN SEU, S.Ak
9540	13078	199303172025042002	ISTIQ DHANY NURFITRIYA, S.T.
9542	13082	199511102025042001	NAILI NAHRIYATUL ULYA, S.Tr.T.
10180	13084	199505142025212002	CINDY ASTRIDA, S.E
9543	13085	199605122025042001	SITI MARFUAH, S.A.B
9544	13086	199609052025041001	GILANG WIDIANTORO, S.Si
221	13087	197906272025211018	MUHAMAD KHOLID, SE
10181	13088	199912202025212001	ZAHRA ZAHIRA WARDANI, S.E.
9545	13089	199612212025041001	CHRISTIANTO DENI SAPUTRO, S.AP.
9546	13091	199711162025041002	AHMAD ZAKIY MUYAMMAN, S.Si.
9547	13092	199803282025042004	ALYA NURAYU SULISMAN, S.I.P.
9548	13093	199808202025041001	TEGAR ANAN ANTOMI, S.P.W.K
9549	13095	199903092025042002	REGITA VIANI GULO, S.T.
9550	13097	200207202025042001	NUR RAHADDATUL AISYI, S.E.
9499	13101	200210242025042001	SISKA NABILA, S.Si.
8949	13113	199101312025041001	NONO SUWARNO, ST
8950	13114	199607112025041001	FARDIAN SYAFARRUDIN MAAJID, S.T.
8951	13115	199901212025042002	FARAH \\'AIDAH SUWARSO, S.T.
8953	13116	199903162025041004	MUHAMMAD SHIDQY AUFA, S.T.
8955	13118	200009122025041003	ALDI ALHAMDI, S.T.
8956	13120	200009162025042002	LIDYA ANASTASYA IMMANUELLA, S.T.
8958	13123	200105292025041001	ADHI YUDHISTIRA, S.T.
8250	13125	199002022025041001	IWAN PRASETYO, S.Kom
8251	13127	199507062025042001	DWI YULIANI HARTIKA, S.Tr.
8253	13129	199912192025041002	RAMDHAN RAMADHANU HARTONO, S.Kom
5555	13144	199901062025041001	MUHAMAD LUTFI, S.Kom
5455	13131	199409132025042002	SYFA ANISA RIZKIA, A.Md.A.K.
5472	13133	199109232025042001	UMY ASTARI, S.K.M
5488	13135	200111122025042001	NABEELA QURRATU\\' AINI, S.K.M.
5510	13138	199112302025041001	DAVID ANDERSON, A.Md.KL
5517	13139	199605142025041003	KARUNIA DWI HARI PUTRANTO SECSIO, S.K.M.
5524	13140	199107152025041001	JULIUS MORE MOA, S.E.
5540	13142	200203122025041001	MUHAMMAD SIDDIQ AYOMI, A.Md.ARS
5569	13146	200008192025041001	ABIE PERDANA KUSUMA, S.Kom.
5577	13147	200111162025042001	FADIA ASYA ZAHARANI, A.Md.Ak.
5585	13148	199705272025042001	NISRINA NURAINI, A.Md. Farm
5602	13150	199305312025042001	Ns. DEWI SULISTIANI, S.Kep
5616	13152	199410272025042003	Ns. NURUL CHIKMAH, S.Kep.
5635	13155	199709082025042001	SHABILA YUBI MAYOSA, M.Si.
5648	13157	199606182025041002	CHEKO ALFIANO ALFIE, S.Tr.KL
5655	13158	199905042025042002	ALIFAH NURFADHILAH SARI, S.KM.
10195	13159	200012082025211003	ACHMAD RIFA\\'I AMIRULLAH
5670	13160	199905172025041003	HARIS SUGANDA, S.Tr.A.K.
5682	13162	199910152025042002	ANISA NURLITA SALAFIA, A.Md.Kes.
5694	13164	199803192025042002	SYIFA NUR ATHIFAH, S.K.M
51	13166	198603112025211003	JOKO PRIYANTO, A.Md.
52	13167	198311182025211001	EDHO PRAKOSO HARDIANTO, A.Md
53	13168	198109272025212001	KURNIA NINGSIH, A.Md
54	13169	197409112025211001	MUHAMMAD ANWAR, A.Md
55	13170	200005162025212003	SHAFIRA AQILLA, S.H
10027	13171	197511112025211001	NANA SUPRIYATNA, S.Sos
5749	13172	199005262025042001	Ns. SONYA FIANNA INDRA, S.Kep.
5757	13173	199505022025042002	Ns. NELI HIDAYAH, S.Kep
58	13174	199802072025212001	NENG RACHMI DIANI, S.H.
5770	13175	199710162025041001	Ns. ADHITYA WICAKSANA, S.Kep
59	13176	199707132025211002	FIRZA MAULANA, S.Kom.
10028	13177	198009092025211003	DEDI, SE
5789	13178	200008202025042001	LULU JIHAN NADHIFAH, S.Tr.Kes
5804	13180	200102152025042003	RISMAWATI, S.Tr.Kes
10030	13181	198107062025211003	HARIS WIBOWO, S.M.
61	13182	199607162025212002	SHINTA NUR AMALIA, S.Kom
5823	13183	199011102025041002	LILIK FATUROHMAN, A.Md.Kep.
10031	13184	198309132025211003	SYAFRULLAH, SE
63	13185	199604042025212009	EKA APRILIA, S.Kom
64	13186	199504152025212003	AMBAR AYU WULANDARI, S.I.Kom
65	13188	199201072025211007	BAGUS YANUAR ZURACH PRATAMA, SE
66	13189	199107252025211005	HERLYANTO ARI MUNANDAR, S.AP
10033	13190	199011162025211003	ZAKKY AGUS SUdr.AJAT, ST
68	13191	198810152025211003	YUARES PRAJA YUDHA, S.H.
69	13192	198111042025211002	ANDI SYAHRONI, S.H.
10035	13194	199107042025211003	JAMAL, S.E.
71	13195	198104172025211025	MAS YUSUP SUHENdr.A, S.Sos
5908	13196	200010242025042002	ANNISA TAZKIYAH MUKHLIS, A.Md.Kep.
5912	13197	199506112025042001	NINDY WIDIASTUTI, S.K.M.
10039	13198	199202032025211005	ADE SUMANTRI, S.Sos
10045	13203	199208092025211004	EMBI AHMAD SYARIFUDIN, SE
10053	13209	199602192025211005	BAMBANG SUGIANTO, S.M.
10057	13212	199702132025211002	MUHAMAD HIFDI NURFAJAR, S.Kom.
10062	13216	198704042025211028	FAUZI APRIANDANA SOFIAN, A.Md
6221	13241	198902032025041001	dr. BASITH HALIM, Sp.K.F.R.
6226	13242	200203012025042001	SALMA RACHIM HABIBAH, S.K.M.
6232	13243	199402182025041001	AHMAD DURAJAT, A.Md.AK
6237	13244	199806102025041004	DIMAS INDRA SETYAWAN, S.Tr.TEM
6243	13245	200105022025041001	RESTU RIFALDI, S.Tr.T
6248	13246	199202262025042001	RANISA FEBRI DAMAYANTI, SST, Bd
6255	13247	199807262025042001	ROSI HANDAYANI, S.Kep.
6261	13248	199911052025042005	DIANA IRAWATI ROSIDA, S.Tr.Keb.,Bdn.
6267	13249	199107282025041001	PERI PRIHARTONO, A. Md. Kep
6274	13250	199507022025042001	WILLY LESTIANA WINDARTI, A.Md.Keb.
6280	13251	199601112025042004	ADE DWINA HAPSARI UTAMI, A.Md.Keb
6390	13271	199505122025042003	LUTFIATUR ROHMAH, S.Gz.
6286	13252	199711062025042003	INDAH NOVITA SARI, A.Md.Kep.
6291	13253	199712232025042001	YUCHA EKA PRESILIA, A.Md.Kep
10068	13254	199006202025211003	ABDUL KAENI, A.Md
6299	13255	199805312025042003	DEDE RIANI, A.Md.Kep.
6304	13256	199912282025042002	RESSA TRY MARSELA, A.Md. Kep
6309	13257	200008032025042006	RISTI HELEN PRATIWI, A.Md.Kep
6314	13258	200010042025042002	SITI FAIKOH, A.Md.Kep
6317	13259	200011292025042005	SALSA BILA, A.Md.Kes
6323	13260	198502172025041001	dr. SOFWATUL ANAM, Sp.KJ
6331	13261	198507312025042001	dr. LINDA WATI, Sp.A
6337	13262	198703182025042001	dr. LISA LISTIARINI, Sp.K.F.R.
6367	13267	199607172025042002	Apt. MINANG SARI YULIANI, S.Farm
6373	13268	199802122025042003	apt. ANGGITA BALQIS FEBRIANTI, S.Farm
6379	13269	200003162025042002	Apt. RADEN INDAH PUSPITA SYAFITRI, S.Farm.
6384	13270	199212022025041001	DOHARMANSYAH PUTRA, S.Si.
6396	13272	199207082025041003	ARIPIN YUSUP, A.Md.Farm.
6401	13273	199511082025042003	MONICA ANDRIYANI, A.Md.AK
6405	13274	199606262025042004	ELISA PRATIWI BUDIANI, A.Md. Farm
10072	13275	199202242025211006	PRASETIYO, A.Md
10073	13276	199206222025212004	LIA LISTHIAWATI, A.Md
6417	13277	199610022025041001	THIO VEGA PERWIRA, A.Md.Kes.
6421	13278	199711262025042002	NOVIA WANDASARI, A.Md.
6424	13279	199805122025042002	MEGA DYAH LARASATI, A.Md.Farm.
6487	13293	199806262025042001	ASTRI ANGGRAINI, A.Md.Kes.
6433	13281	199901302025041001	FATKHI MARSA ADI PUTRA, A.Md.Kes
6437	13282	199902012025042001	SOLEHAH, A.Md.Kes
6441	13283	199904062025042002	NIA APRILA KUSTYANINGRUM, A.Md. Kes.
6445	13284	199905172025042002	SYIFA BELINDA, A.Md.T
6448	13285	199912032025042002	ALMA DHITA SHAFIRA, A.Md. Farm
6450	13286	199912182025041001	MAHIR HAKIQI, A.Md. Kes.
6455	13287	200004212025042004	FINI HAMDIATUNNI\\'MAH HARAHAP, A.Md. Farm
6459	13288	200104052025042002	NABILA ISNAINI ARLY, A.Md, Gz
6492	13294	199301282025042001	LIRI HANDAYANI, S.Gz.
6463	13289	199607072025042002	ANNISA GINA HUSNIA, A.Md.T.
6469	13290	199207232025042004	NIYA JULIANA NINGSIH, A.Md.Keb
6474	13291	199212222025042001	DESI RACHMAWATI, A.Md
6480	13292	199604252025042001	QONITA SITI MARDLIYAH, AMF
6497	13295	198706132025042001	dr. MARIA, Sp.A
6502	13296	198804122025041001	dr. AMRIANSYAH PRANOWO IMAMSOEDJANA, Sp.B.
6508	13297	199104032025042001	IRENE APRIANI SUDIR, S. Kep., Ners
6531	13301	199604032025042002	DYAH ROCHMAWATI, S.Tr.Kep, Ners
6537	13302	199609152025042001	apt. EVI SUSANTI, S.Farm
6546	13304	199701142025042001	Apt. SUCI DITA RAMADHANY, S.Farm.
6560	13306	199703212025041001	Apt. TENDY KURNIAWAN, S.Farm.
6589	13311	199909222025042002	Ns. WINDA AMALIA, S.Kep
4872	13312	199604272025042002	NADA ABRYLIAN, S.Tr.Keb
4885	13314	199812072025042002	LULU\\' NUR ASSA\\'DIYAH, S.Tr.A.K.
4892	13315	199912082025041001	FARIS FAKHRURROZY HASAN, S.Tr.A.K.
4898	13316	200009212025041003	MOCHAMAD IQBAL SEPTIA KHAISAL, S.Tr.Kes
4909	13318	200104172025042002	CITRA LATISIA, S.Tr.Kes.
4915	13319	199009052025042001	HERNI LAELAWATI, A.Md.Kep.
4927	13321	199103192025042002	IKA RAHMAWATI, A.Md.A.K.
4934	13322	199111062025042001	SITI AISAH NURANINGSIH, AMKG
4939	13323	199211112025042002	LISDA NURHIDAYANTI, A.Md.Kep
4951	13325	199212292025042002	RIESKY DESRIWATI, A.Md.Farm
4957	13326	199308072025042001	WINDA ANISA, A.Md.Kep.
4969	13328	199401162025041002	RHEGA SHOFANA IS PUTRA, A.md, Kep
4977	13329	199402032025041001	BAYU FEBRIANA, A.Md.Farm.
4985	13330	199708222025042001	GISHELLA NUR FADHILAH, A.Md.RMIK.
4994	13331	199803022025042002	PUSPITA ANGGRAENI, A.Md.Gz
5001	13332	199805142025042005	KAFIDA MEY DHANI, A.Md.Kes
5008	13333	199807232025042003	HERY PUTRI ANANDAH, A.Md.Keb
5016	13334	199903232025042002	DWI NUR MARGESTINIA, A.Md.Kes.
5023	13335	200007112025042003	YULITA NURJIHAN WAHYULIANAH, A.Md.Kep
5032	13336	200203202025042003	FEBY MARYANA, A.Md. Kes.
5039	13337	200207082025042001	LAURA KRISTIN BR.GINTING.S, A.Md.Kes
5047	13338	200208042025041001	AGUNG ZAELANI, Amd.Farm
5054	13339	199805262025042003	UMMI NURINA AMALINA, A.Md.Kep
5063	13340	199107222025042001	DYAH ANGGRAINI, AMd.Gz
5070	13341	199706082025042003	REZQY LAILI MUNTHARI, S.KM.
5077	13342	198410232025041001	dr. FAHAD HASAN, Sp.B.
5085	13343	198509112025041001	dr. HERU PRASETYO, Sp.O.G.
5093	13344	198811202025041001	dr. EDI CHARLEN, Sp.An
5110	13346	199103052025041001	Ns. ADY SETYO PRASTOWO, S.Kep
5118	13347	199105242025042004	dr. MEYCHA DAFHONSA, Sp.O.G.
5125	13348	199107302025042001	Ns. FRESILIA AYU ANGGANIS, S.Kep
5133	13349	199108112025041002	Ns. ANAS ALALA, S.Kep
5142	13350	199108302025042001	Ns. AGNES MUSTIKA ASMARANI, S.Kep
5161	13352	199211302025042002	Apt. NADYA ZAHRAYNY, S.Far
5169	13353	199303142025042004	Ns. PERMATA RINA NABABAN, S.Kep.
5177	13354	199312112025042001	FAIRNIENTA RANIWESTI, S.Kep, Ners
5203	13357	199410302025042001	Apt. DEWI OKTAVIANA, S.Farm.
6532	13557	199312302025211001	ANGGI PERMANA PUTRA, S.E
5238	13361	199707082025041002	Ns. HARIS RAFIUDDIN PUTRA, S.Kep
5248	13362	199708292025042003	Ns. ZAHROTUN NISA, S.Kep
5285	13366	199805212025042001	Ns. IHSANAT REFI SUHARTI, S.Tr.Kep
5294	13367	199809172025042006	apt. NENG SHELLA TRESNASARI, S.Farm
5302	13368	199902182025042003	TIARA LITA, S.Kep., Ns
5326	13371	199910122025042003	Ns. WILDA ATUSNAH, S.Kep
5333	13372	200004132025042003	Ns MUTIARA KHAEROTUL HIDAYAH, S.Kep
5344	13373	200005142025042003	Ns. BETHANIA CINDI MEI RIA SIMANJUNTAK, S.Tr.Kep.
5392	13379	199406242025042001	DESI KURNIASARI, S.Tr.Keb
5400	13380	199408192025042001	IRNA NOER AULIA, S.Tr.Keb.
5409	13381	199501102025042001	TENI ARIANCA LIGINA, S.Tr.Keb.
5419	13382	199503142025042001	MAYA ERISNA, S.Tr.Keb
5432	13384	199509162025042002	LIZA HARIYANI KOSASIH, S.Tr.Kep
5439	13385	199611072025041002	NOVAL ADHITYA WARDHANA, S.Tr.Kes
5456	13387	199710162025042002	HAMISAH, S.KM
5464	13388	199802122025041001	MUHAMMAD RAE FEBRIAN, S.K.M.
5481	13390	199809152025041004	IVAKOV AKBAR, S.Tr.T.
5702	13421	199909112025042001	TIOFANNY MUKTI PANGESTI, S.Tr.Kes.
5709	13422	199910242025042007	ROSSE ADELIA LUTHFIYYAH, S.Tr.Keb, Bdn
5716	13423	200007052025041001	RIKO TAFANI, S.Biotek
5722	13424	200107222025042001	BELLA YULANDA, S.Tr.Kes
5730	13425	200110042025042001	AZZYA OCTAVIANI, S.Tr.Kes
5737	13426	199011202025041001	FREDI PRATAMA, A.Md.Kep.
5743	13427	199101012025041001	ANGGA CAHYA AFFANDI, A.Md.Kep.
5750	13428	199103062025042001	DIAN DEVIKA PITRI SITUMORANG, A.Md.Kep.
5758	13429	199109172025041001	WISNU TRI HARNOKO, A.Md.A.K
5765	13430	199201252025042001	ASRI SITI LUXYTA, A.Md
5805	13436	199404092025041001	MIFTAHUL FUAD PUTRA UTAMA CG, AMTE
5771	13431	199208302025041001	AGUS SETIAWAN, A.Md.Kep
5777	13432	199211052025042002	ANGGI TRI NOVRIYANTI SIREGAR, A.Md.Gz
5783	13433	199306122025041002	FADILAH AULIA AKBAR, A.Md.Rad
5790	13434	199307202025042003	HELLIZA WIMANDA, A.Md.Ft.
5797	13435	199311022025042002	HANA NOVAYANTI, A.Md.K.L
5812	13437	199406172025042002	YUNITA IKA PANGESTUTI, A.Md.Rad
5817	13438	199410312025042001	ULFA URRASYIDHAH, A.Md.Kep
5824	13439	199502022025042001	AFIFAH WARDINI, A.Md.Rad
5829	13440	199504072025042001	PILAILATI SARI, A.Md.Fis.
5835	13441	199602232025042001	EKA FITRIASTUTI, A.Md.Kep
6538	13558	199408242025211003	DHIO GUSTRIANDI, S.Sos.
5842	13442	199605232025042002	ANISA NUR INSANI, A.Md.AK
5850	13443	199701152025042001	ALFA NUR KHASANAH, A.Md.Ft.
5857	13444	199707022025042003	NUR AINI, A.Md.Farm.
5865	13445	199710032025041001	RAJA BOAN TUA SITORBANDOLOK S, A.Md.Kep
5871	13446	199803212025042002	RUTI CATUR JAYANTI, Amd.Keb
5877	13447	199806112025042001	GITA FITRIA DEVI, A.Md.Farm
5883	13448	199807142025042001	GALUH SAFIRA EVANNI SUENTA, A.Md.Gz
9634	13485	197906052025211003	WIRA KUSUMA, S.Kom
9636	13486	197912012025211001	AHMAD TUTI AMRULLOH, SE
9748	13473	197109192025211002	DIDI WIJAYA ALI, S.Sos
9749	13474	197111012025211001	ABYANI, SE.
9750	13475	197401152025212001	ETI RUSLIYATI, S.Ag
9751	13476	197511122025211002	ASEP MULYADI, S.IP
9752	13477	198612272025212003	TITIK PURWANTI, S.IP
9632	13483	197305292025211001	LUKMAN, SE
9633	13484	197703052025211003	MAHYULIS, S.E
9637	13487	198211172025211004	HAINEH, SE
9638	13488	198309052025211002	REDY MARDIYA, S.Pd
9639	13489	198409122025212003	NANCY SEFTIANA, S.E.
9640	13490	199401052025211002	ARIO WIRAWAN, S.P.
9641	13491	199409232025212001	SISMIATI NURFATMALA SARI, S.E.
9642	13492	199505152025212004	MEITISYA LINDA YULIANA, SE
9643	13493	199806192025212002	JUNIYARTI FIRMANINGSIH, S.Sos.
9556	13499	199206302025212004	SITI HILDA MAJIDAH, S.P.W
9557	13500	199207142025212002	TIARA YULIA PUSPITA, S.AP.
9558	13501	199411292025212001	NURUL UTAMI, S.T.
9559	13502	199608152025212003	ENCUM JUHROTUL FUADAH, S.AB
9560	13503	199610082025211001	ARIEF FAHAD SUDRAJAT, S.Sos
9561	13504	199707152025212004	DELLA ALIFHA LEVANA, S.E.
9562	13505	199803042025212001	EVI HILDAWATI, S.A.P.
8983	13512	197912152025211004	REZA SANJAYA, S.E.
8984	13513	198004092025211007	MUCHAMAD ZIKRI, ST
8986	13514	198106192025211007	DJAYUSMAN, SE
8987	13515	198507172025212003	DEFFY WIJAYANTI, ST
8988	13516	198712242025211002	SANUSI, ST
8989	13517	198009152025211001	JAMALUDIN, A.Md
8990	13518	198107152025211001	FATHUR ROCHMAN, A.Md
8991	13519	198401252025212001	HDIYAN NURDIYANAH, A.Md
8992	13520	199107292025211005	GERYS ENDRAERY FRIMANSYAH PRAMADIPTA, A.md.SM
8268	13533	197401182025211001	CHAIRUL ANWAR, S.Kom
8269	13534	197608282025212001	SURYANIH, S.IP.
8270	13535	197701212025212001	RADEN ADE YANTI, S.IP.
8271	13536	199607032025211003	ENDRIA ALGHI SUSANTO, S.Kom.
8272	13537	199501172025211004	TEGUH PANJI PRASETYO, A.Md
6460	13544	197707172025211004	ASEP DJUNAEDI, S.E
6464	13545	198008292025211002	ASEP GUNAWAN WIBIKSONO, S.Kom.
6470	13546	198403272025212001	INDRI MEGASARI, SKM
6541	13559	199505052025212006	NIDA HANIFAH AMATULLOH, S.E.
6475	13547	198808262025212002	TATY DIANAWATI, S.Si
6481	13548	199009292025211004	MUHAMAD ASEP KURNIADI, S.Kom
6488	13549	199302132025211009	EVA FAHRUDIN, S.Kom
6493	13550	199311112025212003	LIVIA NOVENTI, S.Ak
6498	13551	199606232025212006	INTAN ZENIA PUTRI, S.E.
6503	13552	199008032025212004	NIA SONIA, AMdKL
6547	13560	199904102025212001	PARAMITHA ROSA DAMAYANTI, S.E
6554	13561	200010302025211001	AHMAD OKKY NURDIANSAH, S.Kom
6561	13562	198204222025211004	EDI HERYADI, A.Md.Kom
4922	13576	199109072025212002	DESSY SEPTIANI, S.K.M.
4928	13577	199008232025212002	ELSHA RACHMAWATI, SST
5541	13654	198404042025211002	ACHMAD ANSORI YANI, S.H
4935	13578	199609212025211002	UBAEDILLAH, S.Farm
4986	13586	198806022025212001	KURNIA NURJANAH, AMK
4995	13587	199607012025211007	IRWAN JAJULI, A.Md.Kep
5002	13588	199804072025212002	SISCA RIUTAMI, A.Md.Kep
5009	13589	199103092025212005	DIAN MARTIANI, A.Md.Keb
5017	13590	199705122025212015	RATNA YUNINGSIH, SKM
5024	13591	199110082025211003	SHANDY PRADHANA, S.E
5040	13593	199112012025212002	NURUL MAULINA UTAMI, SGz
5055	13595	199102042025211003	SYANDI KUSMAWAN, A.Md
5078	13598	197002062025212001	JULEKA, S.E.
5086	13599	197508212025212001	AMINA MAKARIA, SKom
5094	13600	197706302025212003	ANI KUSWATI, S.E
5102	13601	198310272025211003	HARDIANSAH, S.M
5111	13602	197308302025212001	DEWI AGUSTINI, A.Md
5119	13603	198403152025212004	DARMAWATI, A.Md
5178	13610	197801142025212001	Ns SITI ROMLAH, S.Kep
5187	13611	199103062025211019	MUHAMAD FIRMANSYAH, S.Kep., Ns
5196	13612	199110212025212002	Ns. SITI LULU HOFIFAH, S.Kep
5204	13613	199501262025212002	Ns HERAWATI RAHAYU, S.Kep
5214	13614	197704032025212004	ALIAH, AMK
5223	13615	198701292025211004	AHMAD LUJAENI, S.Kom.
5258	13619	199209272025211004	Ns MUSTAAL, S.Kep
5267	13620	198905262025212001	LINDA INDRIYANTI, A.Md
5277	13621	199004032025212034	LINDA AFRIYANI ADENAN, A.Md.Keb
5286	13622	199607162025212001	ANA NISA ULAZIZAH, S.Gz
5295	13623	197802042025211001	HAMZAH, S.IP
5303	13624	197903232025211002	ADI SURYADI, SH
5311	13625	198409082025211004	ZAENUDIN, S.IP
5321	13626	198603162025211002	ACHMAD SAEFUL ANWAR, S.Sos
5327	13627	198610282025211002	OKTA SUNANTO, S.Sos.
5334	13628	199307252025211004	DWIYULI EDI HERMAWAN, S.M.
5345	13629	199505102025211004	AHMAD YUDHA KURNIA, S.IP
5360	13631	198407152025212002	Ns. SOEBATUL ASLAMIYAH, S.Kep
5369	13632	199010052025211002	Ns IMAM ADITYA NUGRAHA, S. Kep
5376	13633	197805122025212001	LINDA YATI SARI, SST
5385	13634	198709132025212001	SUPWATUL MAANI, S.Keb, Bdn
5393	13635	199306092025212003	SILVIE YUNIAR GAMIARSI, S.Tr.Keb.
5401	13636	199502052025212003	RAHMA FEBRIYANTI, S.Gz
5410	13637	197007222025212001	JANNATIL YAUMA, A.Md.RMIK
5420	13638	198009282025212002	YAYAN HAFIANTY, A.Md.Keb
5426	13639	198910312025212013	VENTATHON, Amd.Keb.
5433	13640	199004122025212002	NURLAELAH, A.Md.Keb
5440	13641	199208292025212003	DESY PURNAMASARI, A.Md
5449	13642	199302072025212002	LISAWATI, A.Md.
5457	13643	199303122025212002	NUR AISYAH, A.Md.Keb
5465	13644	199401212025211001	MUHAMMAD RIZKY, A.Md.Kep
5473	13645	199406162025212005	LULU UJI RISKYANTI, A.Md.Keb
5482	13646	199406182025212001	INDAH YUNITA, A.Md.Kep
5489	13647	199504072025212011	TIARA APRILIA PRADITA, A.Md. Kep
5495	13648	199606232025212005	INDRIYANA JUNITA, A.Md.Gz.
5503	13649	199701282025212003	SISKA FITRIANI, A.Md.Kep
5511	13650	199703162025212001	AULIA RAHMAWATI, A.Md.Kep
5518	13651	199709202025212001	ASRI ARFIANI, A.Md.AK
5525	13652	199712052025212001	DHESTY ROSMAWATY, A.Md.Kep
5549	13655	198710252025211004	ARIE MISBACH, S.Kom
5556	13656	198712122025211001	DEDE SULAEMAN, S.IP
5595	13661	198103302025212002	ERLINA WIDIYANINGRUM, S.Keb.,Bdn.
5603	13662	199011022025212002	Bdn. LATIFAH, S.Keb
5610	13663	199302252025212001	SUCI MUSTIKA, SST
5617	13664	198408272025212001	DAMERIA FARHANI, Am.Keb
5623	13665	198706282025211004	ANGGA HARYADI, A.Md. Kep.
5630	13666	198901062025212003	YULYANTI, AM.Keb
5636	13667	198909162025212002	SRI PARMULATSIH, A.Md.Keb
5641	13668	199005042025212001	HERA MEIDAWATI, Amd.Keb
5649	13669	199006282025212011	MENIK SUPRAPTI, A.Md. Keb.
5656	13670	199212242025212003	DWI CAHYANI, A.Md.Keb.
5663	13671	199303032025212003	TRESALANI UTAMI, A.Md.
5671	13672	199307052025212003	DINI YULIANI, A.Md.Keb
5677	13673	199409192025212011	NURUL FADMA DAMAYANTI, A.Md.Keb
5683	13674	199502172025211008	ASEP IRFAN NAZIL RAMDANI, A.Md.Kep
5689	13675	199507072025212004	INDAH YULI KARINA, A.Md.Kep
5695	13676	199607162025211002	FAISHAL AFIF, A.Md.Kep
8551	13677	197903292025211002	DANI PUTRA SETIAWAN, S.Kom
8552	13678	198204222025212002	NIAR AFRIDANIAH, S.T.
8554	13679	199102162025211003	RYAN CAHYOADI, S.Sn.
8555	13680	199211132025211002	DANU PRASETIO, S.Des
8556	13681	199610192025212003	NURUL HIKMAH, S.Kom
8557	13682	199808022025212001	NINDY MAGFIROHTUL ULUM, S.Kom
8558	13683	199902052025211001	MUHAMAD RIZKY IQRA BAHARI, S.Kom
9456	13685	198306122025211002	AGIE BUDIMAN, S.E.
9457	13686	198307092025211024	MUTADIN, S.E.
9458	13687	199402112025212003	FEBIANA SARAH RISTIANTIE, S.E
9459	13688	198203042025212003	NOVA ASTIRIANI, A.Md
9460	13689	199705142025212001	ANNISYA MELINDA, A.Md.Kom
8729	13691	197110102025211002	HERMANSYAH, S.E.
8730	13692	197808162025212003	TITIN SRI AGUSTIANI, SHut
8731	13693	198107062025211004	MAMAN FIRMANSYAH, S.E.
8732	13694	198109102025211003	WAHANA, S.E.
8733	13695	198210222025211013	RD ASEP PADMANEGARA, S.IP
8735	13696	198302202025211003	AGUS FIRMANSYAH, S.IP
8736	13697	198504232025211002	ESKO APIANDEP, S.IP.
8737	13698	198508202025212002	AGUSTINA HERMAWATI, SE
8738	13699	199104222025211002	M BAYU MURTI PATIRADJA, S.E
8739	13700	199505132025211003	MUHAMMAD SHOFIYUDIN ATTAMIMI, S.E.
8740	13701	199511112025212005	DIAN NOVIANTI, S.M.
8741	13702	199701162025212002	RIANI NUR FITRIANI, S.TP
8742	13703	198312162025212003	AMALIA MULYANINGSIH, A.Md
8744	13704	199310182025212017	RIZKA OCTAVIA, A.Md.
8746	13705	199508172025212003	OLIVIA EKA MERDEKAWATI, A.Md.Si
8747	13706	199802012025212003	FITRIA ANITA, A.Md.Si
9375	13712	198803042025211002	AHMAD FIRDAUS, S.IP
9376	13713	199112132025212003	ROSKA AMALIA, S.E
9377	13714	199309172025212004	EVI FATRA KOMALA, S.Kom
9378	13715	199612092025212001	RESTI SURYANI, S.M.
623	13752	198108122025211001	MUHAMAD SURYADI SUDIBYO, SE
9379	13716	200004292025212001	ANIS JUHAIRIYAH, S.IP
9339	13719	198407272025211003	RHIKI ANDRIANA ABDILLAH, S.E
9340	13720	198710212025211002	RIFQI MARDIANSYAH OKTAVIANUS BACHTIAR, S.Kom
624	13753	198205132025212003	MAYA DEWI SARI, S.E
9341	13721	199104252025211002	GUNTUR TOSHI WIJAYA, S.Kom
9342	13722	199306282025211002	HAFIDZ NUR FAJRI, S.Psi
9343	13723	199402122025211002	MOHAMMAD AJAT SUDRAJAT S.H, S.H
9344	13724	199406112025212005	AYU SOPIA YUDISTIKA, S.Sos.
622	13751	198106022025212002	CICIH YUNIARSIH, S.Kom
9345	13725	197908032025212002	RETNO WIDIYASTUTI, A.md
9509	13730	197606152025211001	MUKTI, SE
2	13734	198210112025211003	JUMADI, S.IP.
611	13740	197201162025211002	AHMAD DERMAWAN, SE
612	13741	197506092025211003	AHMAD SOPYAN, SE
613	13742	197704232025212002	SRI RAHAYU, S.E
614	13743	197705032025211003	APIPUDIN KOSASIH, S.E
615	13744	197712042025212001	TATI SRIWIYANTI, S.E.
616	13745	197803012025212002	ELA ARMILANTI, SE
617	13746	197812012025211004	MULYONO, SE
618	13747	197812032025211002	AKMAL AINI, S.H
619	13748	197902172025211005	DAMANHURI, S.E.
620	13749	197909012025211002	NOPIANTO, S.Sos.I
621	13750	198004142025212001	DEWI RATNASARI, S.Sos
625	13754	198209222025211002	RIDWAN MARUP FITROHMAN, S.Kom
626	13755	198212142025211004	PUPU FAUZI .H, S.Kom
627	13756	198301092025212002	RINI WIDIYANTI, S.IP
628	13757	198303022025211003	SAMSUDIN HANAPI, SE
629	13758	198303092025211004	DODI RUDIYANA, S.H
630	13759	198306282025212001	EUIS HERNAWATI, S.A.P
631	13760	198404042025212005	RATNA DEWI LASTARI, S.Sos
632	13761	198409082025212001	SEPTI SRI WULANDARI, S.E.
633	13762	198501142025211001	AHMAD BAEJURI, S.Kom
634	13763	198511212025212002	FATMA FATIMAH, S.M.
635	13764	198603262025212003	MIRA DIAN KHOTIMAH, SE
636	13765	198608172025211003	HENDRA SUGEMA, S.E.
637	13766	198609112025211003	EKO SUPRIADI, S.Kom.
638	13767	198610302025211003	AKH RIZAL FAUZI, S.IP
639	13768	198701012025211010	UDIN SIROJUDIN, SE
640	13769	198702202025211002	IIS ISKANDAR, S.Ak.
641	13770	198801242025212005	DWI DIANAWATI, S.Sos
642	13771	198802092025211002	FIKRI FEBRI, S.E.
643	13772	198808132025211002	DHARMA HERMAWAN, S.IP
644	13773	198902252025211002	LUKMAN, S.Pd
645	13774	198904172025211002	AHMAD RUSLAN, S.IP
646	13775	198912062025212006	DESSY ROCHMAWATI, SE
14916	13776	199004052025212004	MUNIROH, S.E
647	13777	199005032025212004	ANGGY DEVI PRATIWI, S.E.
648	13778	199012282025211004	AZIS MAULANA SALAM, S.E.
649	13779	199112182025211002	MUHAMMAD ARISANDI, S.E.
650	13780	199304132025211003	FIQIH APNUR JAMAL, S.H
651	13781	199305022025212003	SATIAH, S.Hum
652	13782	199306202025211004	AHMAD IMADUDIN, S.H.
653	13783	199504092025212003	MARWAH, S.H.
654	13784	199610022025212003	DWI YANTI HANDAYANI, S.IP
655	13785	199712232025212003	RINDA NURVIANZANI, S.M.
656	13786	199812042025211001	MUHAMAD FADHMA SULAIMAN, S.IP
658	13787	199908132025212001	JUHAENI ASILAH, S.I.P
659	13788	198201012025211006	SARNO, A.Md
660	13789	198205222025211001	YUNNA NURCAHYO, A.Md.
661	13790	198309242025211002	FIRMANSYAH, A.Md
662	13791	198507112025211011	AAN BASROWI, A.Md
664	13792	199302212025211002	SYAEPUDIN, A.Md
665	13793	199805262025212002	REVI SAJIDAH SRI HANDAYANI, A.Md
14917	13862	198903282025211005	ILHAM TULUS PUTRA
14918	13857	198604112025211006	ACEP KURNIAWAN
14919	13858	198605072025211008	ACHMAD SYARIFUDIN
14920	13859	198705012025211007	MUHAMAD ABDUL MUHYI
14921	13860	198711162025212003	RIRIN NOVIA SUSILOWATI
14922	13861	198807032025211003	HASAN BASRI
14923	13863	198904052025212003	SITI MARIANA
14924	13864	198905252025211007	DENI ISKANDAR
14925	13865	198907072025211005	MUHAMAD KURDI
14926	13866	198908082025211004	TETENG JANUARDI
14927	13867	199005242025211003	ANDRI PRASETIA
14928	13868	199007182025211005	MUHAMAD SIHAPUDIN
14929	13869	199106042025211016	ABDUL RUSMANA
14930	13870	199106132025211003	RELLA HERLAMBANG
14931	13871	199107212025212004	PADILAH
14932	13872	199205042025211002	IMAM ROSADI
14933	13873	199211112025211007	MUHAMMAD KHASBIYALLAH
14934	13874	199309082025211001	SALIMAN
14935	13875	199408122025211005	AHMAD SUMANTRI
14936	13876	199710042025211005	MUHAMAD TASLIM
14937	13877	200005102025211001	DADANG FIRMANSYAH
14938	13878	200009252025211001	ZIKI SUDESI
14939	13879	200109142025211002	GILANG RAMADHAN
8315	13880	197207072025211003	NURDIN, S.Sos
8316	13881	198003252025211006	DEDE RUSDIANA, S.Sos
8317	13882	198204062025211010	IRVANSYAH, S.Sos
8318	13883	198208062025211016	HENDRI KURNIAWAN SAPUTRA, S.E.
8319	13884	199112132025212022	Ns. AMANDA DESI WULANDARI, S.Kep
8320	13885	199601222025212001	PUNGKI KHORIFATULAWATI, S.Sos.
8321	13886	198204192025211001	RICKY HERMAWAN, A.Md
8322	13887	199105212025212001	DINI RAHMAWATI UTAMI, AM.Keb
8323	13888	199312012025212002	SITI YUSROH, A.Md.Keb
8324	13889	199504252025212004	DITHA ANGGRAINI, A.Md.Keb
8325	13890	199505052025212008	DESSY MAYLANI ASTI SUSATYA, A.Md.Keb
8366	13893	197903162025212002	ENDAH PUSPAWATI, S.Kom
8367	13894	198410302025211005	HAERUL FAHMI, S.Kom
8368	13895	198703172025211003	REFI MARDE PUTERA, S.Kom
8369	13896	198805222025212002	SITI ROHMAH, S.Kom
8370	13897	198906032025212004	WAHYUNI SUSANTI, S.Kom
8371	13898	198906272025212003	ADHITA PUSPA WIDIANTI, S.Kom
8372	13899	198906302025211008	REGI SUGARA, S.Kom
8373	13900	199003152025211003	ASEP FATHU ROHMAN HARJA, S.Kom
8374	13901	199103072025211002	EGI WAHYU RUCHIYAT, S.Kom
8375	13902	199204052025212004	FITRIYANI, S.Kom
8376	13903	199207162025211007	INDRA GUNAWAN, S.Kom
8377	13904	199208302025212023	NURSEHA, S.Kom
8378	13905	199210072025211002	MUHAMAD GUNAWAN, S.Kom
8379	13906	199306072025211007	LUTFI MAHFUZH SARDIAN, S.Kom
8380	13907	199310142025211002	AHMAD SOLEH, S.Kom
8381	13908	199411032025211004	RYAN NOFRIYANSYAH, S.Kom
8382	13909	199501072025211002	AGUM GUMILAR, S.Kom.
8383	13910	199510202025212004	ISTIYANA HANIFAH, S.Kom
8384	13911	199608052025211002	DEDE RESKY NUGRAHA, S.Kom.
9418	13997	198011172025211001	AKHMAD BASUNI, S.E
9420	13998	198109132025211006	WIDI ARDIYANTO, S.E.
9421	13999	198201252025212001	SITI MASITHOH, S.H.
9423	14001	198308032025212001	NINA SUHERNI, SE
9424	14002	199208092025211005	SYAHRIR ROHMAN, S.Pi
9425	14003	199301162025211001	SANGGA BUWANA, S.E.
9426	14004	199308042025211002	AGUSTIAN, S.E.
9427	14005	199309022025211003	MUHAMAD SEPTIAN CHAIRUL UMAMI, S.Pi.
9428	14006	199312062025212003	INDRI SULISTIA, S.E
9429	14007	199803052025212004	NURUL SARAH, S.Pi.
9430	14008	199903302025212001	CINDY RAHAYU, S.E.
8832	14010	198001282025211003	ROBET JUNAEDI, S.H.
8833	14011	198007272025211002	SAIPUL RACHMAN, SE
8834	14012	198204182025211004	UJANG MUTAKIN, SE
8835	14013	199303132025211003	MUHAMAD NABIEL, S.T.
8889	14017	197907162025211003	JARIRI, S.Pd
8890	14018	198307022025211001	SYAMSUDIN, S.Pd
8118	14027	197603232025211002	KOSIM, SP.
8119	14028	198508142025211002	SYAHRUDIN, S.M.
8120	14029	198708052025211001	KOMARUDIN, S.Kom
8121	14030	198805242025212001	NURUL DWI SHINTANI, S.ST
8122	14031	199110152025212003	FUJI TAMAYASARI, S.P.
8123	14032	199203022025211002	BUDI RIZKI FAUZI, S.P.
8124	14033	199801162025211009	AFREZA RACHMAD RAMADHAN, S.P.
9213	14039	197603152025211003	BAMBANG SETIAWAN, S.E.
9214	14040	198204282025212002	MITA APRILLIA, S.IP
9215	14041	198508282025211001	UUS DEWANTO, S.IP.
9216	14042	199703132025211002	DANIEL PERDIAN, ST
8052	14056	197906062025211004	OTIS HENDARSYAH, S.Sos.
8058	14062	199804292025211003	FAIZ HELMI, S.Sos.
8053	14057	198810262025212001	KOMALASARI, S.Kom
8054	14058	199105052025212004	EPI AMELIA, S.Sos
8055	14059	199109042025211002	MUHAMAD HASAN, S.Kom
8056	14060	199403112025212001	SUSI LESTARI, S.Kom
8057	14061	199601192025211004	CHRIS BONI SANDY, S.Sos.
8059	14063	199906292025212001	DEWI FATMAWATI, S.M.
8061	14065	198805142025212002	ASRI MEIHARTIKA, A.Md.
9131	14073	198007192025211002	RICARDO JUVENSIUS LIMBONG, S.E.
9132	14074	198709012025211007	ABDUL HAMID AL AMIN, S.Pd.
9133	14075	198811062025212002	NOVIA NURBAKTI, ST
9134	14076	199301082025211002	HARI BARKAH, S.T.
9135	14077	199501042025211004	MOCHAMMAD FAIZAL ABDILLAH, S.Ars
9285	14089	198309012025211004	MUHAMAD YUSOLAH, S.Kom
9136	14078	199504032025211003	KURNIAWAN, S.T.
9137	14079	199801062025212001	CITRA AMELIA ANDIPA RAMADYANTI, S.T.
9101	14080	199912202025212002	LUTHFIA AJIDATRI HUTAMI, SArs.
9278	14084	197402132025211001	ENGKOS KOSASIH, ST
9279	14085	197902122025211018	MUHAMAD MAULANA, ST
9280	14086	197907122025212001	WIWIN, S.E.
9282	14087	198211012025211004	NOVITRIKO, S.IP
9284	14088	198304302025211005	RIAN ACHFRIANDI, SH
9286	14090	198310032025211002	HAMBALI, SE
9287	14091	198406032025212001	ASTI KURNIA YUNINGSIH, S.A.P
9288	14092	198406142025211004	AHMAD SUKRON NAWAWI, SE
9289	14093	198407152025211005	FARID AMIRULLOH, S.E
9290	14094	198410152025211001	ENDRY SUPIYANDI MUHARAM, S.H
9291	14095	198608142025211003	AGUS TABUDIANA, S.Sos.
9292	14096	198609152025212004	YULIANA, S.E
9293	14097	198806202025211005	SUHEMI, S.IP.
9294	14098	198907262025211004	IMAM ADIWIGUNA, SH
9295	14099	199004032025211003	MIFTAHUL JANNAH, SE
9297	14101	199701272025211002	ALIS RAMDAN SURYA EFENDI, S.T.
9298	14102	199712232025211003	TAJUL AULIA, S.H.
9300	14103	199801172025212004	NADA AYU NINGTIAS, S.Ak
9301	14104	199807252025212001	GALUH NUR AMALINA, SE
9302	14105	198805232025211004	SOFYAN FAIZAL, A.Md
282	14109	197701112025211002	BOBBY ARI ADHI, S.E.
283	14110	198606172025212002	ULFAH FITRIYAH, A.Md
4808	14114	199004082025211002	ADITYA RIZKI, SE
4809	14115	199512162025211002	DWIKA ARIANSYAH RUSLI, A.Md
4765	14120	198804062025212001	RIANA PUTRI PERDANA, S.Kom
4766	14121	198009012025211001	NURUL ICHWAN, A.Md
4814	14124	198107092025211005	SYAEFUL ANWAR, S.Sos.
4817	14127	198403022025211002	CECEP APENDI, SE
4818	14128	198508212025211002	MAHPUDIN, S.E.
4775	14130	199109092025212003	RANI INDAH DINI, S.E.
4776	14131	197908042025211005	MASHADI, A.Md
4799	14136	197606202025211002	SAEPUL ANWAR, S.H
4800	14137	199409232025211004	MARUF, S.E.
4793	14142	198609182025211001	ANTON HARTANTO, A.Md
4781	14146	198406092025211004	SUANDA, S.M
4782	14147	199307192025211003	FIRMAN FUDHOLI, S.E.Sy
4820	14151	198011152025212005	DWI SULASTRI, S.Ak.
4821	14152	199612292025212004	TANTY AMALIAH PRATIWI, S.E
4827	14158	197709152025211002	BAMBANG SUHENDAR, S.IP
4761	14163	199706092025211003	VICKY ALAMSYAH, S.Kom
4771	14167	199107202025211003	ALIEF LUKMAN HAKIM, A.Md
4857	14171	198708272025211001	RADITYA SUARDIPA HERYADI, S.IP.
4858	14172	198909072025211003	EBI WAHIDI, SE
4859	14173	198404022025212003	HILLATUNNISA, A.Md
4832	14180	198512112025212003	DETTY EKAWATI, A.Md.
4833	14181	199705272025212002	RODIAH, AMd
4805	14193	198607012025211006	DIDI SUNARDI, S.Sos.
4844	14199	198803152025212004	HAPIPAH, S.IP
4788	14203	200107292025212001	SITI RIZKA A., S.M.
4848	14208	198007072025211002	FIKRI WAHYUDI, A.Md
14940	14501	199006032025211045	TUBAGUS ABDUL BARRI, S.H
4852	14212	197808052025212007	TETI SULASTRI, S.Sos
4864	14216	197711132025211002	JASTARI ABDUL RAHMAN, SE
5919	14222	199812312025042001	CHIKA ISLAMIATI, A.Md.Kep
5924	14223	199904232025042003	CORNELIA TAMARA AGATHA, A.Md.Kep.
5931	14224	199906012025042003	PUTRI ANGGRAENI, A.Md.Kep
5935	14225	199907072025041002	GILANG JATI KARTIKO, A.Md.Kep.
5942	14226	199908182025042002	LUTFIATUL HASANAH, A.Md.
5947	14227	199909232025042004	ALMA ANNISA, A.Md.Kep
5953	14228	200003042025042001	DHINI NUGRAHENI, A.Md.Gz
5958	14229	200003052025042007	NIA ARDINA, A.Md.Farm.
5965	14230	200005292025041001	M. ALIF ZAYYAN, A.Md.RMIK
5970	14231	200007252025042002	RAHMI SUGIHARTI, A.Md.Kes
5977	14232	200007272025042010	ADELLA FRANCISKA SINAGA, AMd. RMIK
5981	14233	200009042025042001	DEWI DENADA, A.Md.Gz.
5988	14234	200101082025042003	VIRA PIRWANDINI, A.Md.RMIK
5995	14235	200102202025042003	FITRI ANNISA, A.Md.Kep
6003	14236	200104182025042001	ERVI NADASARI, A.Md.RMIK
6012	14237	200106242025042002	WIDIA JUNIARTI, A.Md.Kes.
6020	14238	200111062025042001	TIARA SHIFA AZZAHRA, A.Md.Keb.
6166	14257	199701202025042003	ANISA\\' NURUL FAUZI, A.Md.Kes
6028	14239	200112122025042001	DESTI ELEN SAFITRI, A.Md.Kes.
6037	14240	200112232025042001	CINDI TIANA HARAHAP, A.Md.Kep.
6044	14241	200201142025042002	KHOIRUNNISA, A.Md.Keb
6053	14242	200202132025042001	DELIA LISTRIANA GALIH HIDAYAT, A.Md.Kes
6062	14243	200202182025041001	YUGA MAULANA AKBAR, A.Md. T.
6069	14244	200208172025042002	WINDI LAURA PUTRI, A.Md.Kep
6076	14245	200209272025042002	LUTHFIAH HUSNUL KHOTIMAH, A.Md.Kes.
6084	14246	200210022025042001	PUTRI NADA HAYATUL ISMA, A.Md.Kep
6091	14247	200301132025042003	ERIKA DWI HABSARI, A.Md.Kes
6098	14248	199908282025042006	ARIE ANNISA, A.Md.Kes
6107	14249	199909192025041001	HENDRA ADISTIA BANGKIT, A.Md.Kes.
6113	14250	200102202025042002	DWI FEBRIANTI, A.Md.Kes.
6122	14251	199812032025042002	ILMIATY ROSILLAH, S.Tr.Kes
6129	14252	200102012025042003	FEBRI HANDAYANI, S.K.M.
6137	14253	199604282025042001	RAHAYU ADHANIPRIYANTO, A.Md.A.K.
6143	14254	199603062025042002	KHAIRANI CITRA AMELIA, S.K.M
6151	14255	199003172025041001	ASEP WARDAYA, A.Md.Kep.
6159	14256	199512232025042001	DESY CIKAWULANDA, A.Md.Gz
227	14259	200106192025042003	RANI WIDI ASTUTI, S.Tr.S.I.
228	14260	200011082025042003	SABILA NUR AZKIYAH, S.H.
78	14261	200210022025042003	ANJELIKA OKTAVIA, A.Md
80	14262	199109012025041001	NUR SEPTIAN, A.Md.AB.
81	14263	200007302025042002	SABRINA SYAFA GHINANTIA, S.H.
84	14267	199510302025041001	ASRORI NURROKHIN, S.I.Kom.
85	14268	199412042025041002	RIDHO SURYA PRATAMA, S.E.
14941	16530	199101012025211230	HENDRA FAUZI PRATAMA
457	14280	199909122025042002	AULIA ULHAQ, S.E.
458	14281	199811302025042001	ANNISYA RIZKY NOVALIA, S.E.
10748	14282	199611282025042002	DWI LESTARI, S.Ak.
10724	14283	199811072025041001	REZA PARUHUMAN LUBIS, S.Ak.
10710	14284	199601182025041002	PERTA RAMADHAN SAPUTRA, S.E.
10692	14285	199606022025041003	INDRA PRADANA TANUWIDJAJA, S.M.
10680	14286	199205312025041001	MUHAMMAD RIZKY FADHILLAH, S.E.
10668	14288	199702052025042003	ASYIFA RAHMADINA FAZRIN, S.I.P.
10655	14289	199607232025042001	ANNESYA, S.P.W.K
10639	14290	200202092025041002	SADDAM GALIH ALDERMAND, S.E.
10620	14292	199107032025042001	WINDA, SE
10597	14293	199601092025042001	NUR BELLA AL JANNA, S.Ak.
10579	14294	199406252025042001	SHANTI PUJI ENDRAWATI, S.M.
10555	14295	199809082025042003	SIVA RISTANTIYA, S.Ak.
10526	14296	199306042025041001	ALFIAN PRIYO JATMIKO, S.E.
10515	14297	199905302025042002	SUSI MARDELIANI, S.Ak.
10493	14299	199508232025042002	NUR INDAH PERMATASARI, S.M
10470	14300	199407262025042001	ENDAH SRI WAHYUNI, S.Ak.
10471	14302	199201072025042001	SUSANTI, S.E.
10449	14303	199911062025041004	ILHAM KHALIQ, S.sos.
10436	14304	199406212025041001	ALIFIKRAM MUGHOFIR, S.E.
10407	14305	200204272025042002	NUR ARIZA FIRNA, S.A.P
10391	14306	199008212025042001	RATNA SUMILAR, S.E.
10358	14307	199810242025042001	ANGGI OKTARIANA, S.Sos.
10348	14309	199810262025041002	AHMAD KHAERUMAN NURAZIZI, S.M.
10330	14311	199305192025042002	MERY SULISTIAWATI, S.H.
10315	14312	199601012025041003	APIPUDIN, S.E.
10286	14313	199512092025042001	ERMANATU ROSIDAH, S.I.Kom.
10267	14315	199611122025042001	IDA NUR AFIA, S.Ak.
10249	14316	199811182025042002	NOVIA YOLANDA, S.Ak.
10221	14317	199312082025041001	DIKA ADITYA, S.P.W.K
10206	14318	199401182025042001	ADDIN FADHILAH PUTRI, S.T.
320	14320	199903252025041004	MOHAMMAD ANTHONI, S.T.
321	14322	199810112025041001	AHMAD FAJRI NUR AKBAR, S.T.
322	14323	199808062025041001	DIKI MAULANA, S.Ak.
324	14324	199710122025042002	ANGGRAENA JASMIN, S.A.P.
325	14325	199707272025041003	ADITAMA HAIDIR SIREGAR, S.T.
326	14326	199707102025041006	MOCHAMAD RIFKY MULYAWAN, S.T.
328	14327	199704022025041001	HENDIRWAN JUNIOR WIBOWO, S.T.
329	14328	199611262025041001	FIARJUNA PANGESTU, S.T.
330	14329	199611042025042002	YOSEPHINE TARIGAN, S.T.
331	14330	199610222025042002	FRISKA HUSNUL CHOTIMAH, S.T.
332	14331	199608312025042001	BINTAN AULIA HABIBAH, S.IAN.
333	14332	199607312025042001	UTAMI HIKMAH MAULIA, S.E.
334	14333	199605302025042002	SUHESTI, S.E.
14942	14539	198811052025212048	dr. FANI VERONIKA
335	14334	199511122025042002	NURLAILI, S.Ak
336	14335	199508092025041002	SIROJUDIN, S.E.
275	14336	199311022025042003	DANIA ANGGARININTA, S.E.
276	14337	199301152025042001	NAFSA AZIZAH, S.T.
277	14338	199209042025041001	GALIH DWI SUSANTO, S.T.
278	14339	199208052025042001	ENDANG DWI TITI MUTIA, S.E
279	14340	199203262025042001	NABELLA AULIA, S.T.
280	14341	199002082025042001	HANNA FAUZIAH, S.Sos
9281	14342	199606042025041002	FADLAN AZIZ, S.H.
9283	14343	199412042025042001	SEVILLA PUTRI, S.Sos.
9105	14344	200105292025041002	FAISHAL DEFARY, S.P.W.K
9107	14345	200003132025041001	ZIDAN IRLANA, S.T.
9994	14346	199510042025211014	AHMAD ZAINI RU\\'YAT
4987	14354	200003282025042002	PUTRI LIA SEPTIANI, S.K.M
4996	14355	200011252025042002	DINA ZULFA LAILA, S.K.M.
9206	14400	199807282025041001	RIZAL FIKRI, S.E
5003	14356	199401132025041001	RIAN ISWARA GANESHA, A.Md.Kep.
5010	14357	199807272025042002	SYIFA KAMILA ALLY, S.K.M.
5025	14359	199109062025041002	GURUH ADIRIYADI, S.KM
5034	14360	199804122025042003	SIFA NUR AENI, S.K.M.
5041	14361	199508112025042001	SITI MAULIAWATI, A.Md.AK
5049	14362	199508202025042002	CATUR PRAMITASARI, A.md,Kep
5056	14363	200105022025042001	SOFI NUR FARADILLA, A.Md.Kes.
5065	14364	199504052025042001	IRA HIRNAWATI, A.Md.Kep
5072	14365	200003282025042004	SYAHRA AMARA ROSULLI, A.Md. Kes.
5079	14366	199507072025041002	LOPA HANURA, A.Md.Kep
5087	14367	199708082025041001	IKHWANUL NURIMANSYAH, S.K.M.
5095	14368	199511072025042001	DESI MARIANI, AMd.Gz
9110	14369	199202172025042001	RANI JULINA, S.T
5112	14370	199908042025042002	FLOWERSIA SIAHAAN, A.Md.Kep.
5120	14371	200005032025041002	SUMANTRI, S.K.M.
5127	14372	200103052025042002	ADINDA RAHMANNITA, A.Md. Kes.
5135	14373	200005262025042002	AJENG NURULLIZA, A.Md. Kes.
5144	14374	200101092025041001	ARFIANSYAH AUDAH FAKHRI, S.K.M
5259	14387	199902132025042002	AULIA MUSTIKA WATI, A.Md.Kep
5154	14375	198407232010122001	dr. RORA ASYULIA, M.K.M
5163	14376	199005062025042002	NURISKA, A.Md.Kep.
5171	14377	199709132025042001	TANTI MAJIDAH ROHMAH, A.Md.Kep.
5179	14378	199703062025042001	TRI UTAMI RETNO SARI, Amd. Kep
5268	14388	199903122025041001	ACHMAD HILMY AZIZI, A.Md.Gz.
5188	14379	199706042025042003	MAULIDA ISNA NURHIDAYAH, SKM
5197	14380	199610122025042005	DIAN ARDI SAFITRI, A.Md.AK
5205	14381	199706192025042002	LILIS KURNAENI, A.Md.Kep.
5215	14382	199607212025042004	BAETI BUDIARTI UTAMI, A.Md.Gz
5278	14389	199903132025042001	ANISA DWI CHAIRANI, A.Md. Kes
5224	14383	199909052025042002	AISYAH SALSABILLAH SYAFEI, A.Md.Kes
5233	14384	199109252025042003	DARA SEPTYANA, A.Md.Gz
5240	14385	199907012025042007	SUHARTINI, A.Md.
5250	14386	200210042025042001	SELA WARDATUL AKMAL, A.Md.Kep
8111	14415	199312252025041001	PUTRA RAMA DISA, S.Pt.
5287	14390	200007102025042001	AULIA WULANDARI, S.K.M.
5296	14391	199805292025042002	IBET PUTRI ANDITA PRATAMA, A.Md.Kes
8043	14392	200111032025042001	SALSABILA CHAIRUNNISA, S.H.
5312	14393	200007072025042002	FATHI ATHIRA SEVIJA, A.Md. Farm
8044	14394	200002092025041001	AFIF YULSA SATYATAMA, S.Tr.Sos
9204	14395	199801252025042002	SILVYA RAHMA FITRIANI S, A.Md
5335	14396	199106302025042004	RATIH HERMAS PURNASARI, M.K.M.
9205	14397	200110122025041001	TEUKU MUHAMMAD FAISAL GHOZALI, S.A.P.
5353	14398	199705122025042004	INDRIANI, A.Md. Gz
5361	14399	200104112025042002	ANNISA LUTFIAH UTAMI, A.Md.Kes.
5377	14401	199905012025041004	ROBI PRATAMA, S.K.M.
9208	14402	199701182025042002	RISA NURHASANAH, S.I.P.
5394	14403	199906162025042004	NIDA JUNIKA ARIYANTO, A.Md.Kes
5411	14405	199604132025042001	NURHASANAH, SKM
5421	14406	200011152025042001	ASNAWATI, A.Md.Kes
8106	14407	200210062025042001	AYU HAPSARI, S.Pt.
8107	14408	200205032025042001	WAHYU AJI SEKAR TANJUNG, S.T.P.
8108	14410	200105052025041001	BRYAN, S.Kom.
5458	14411	199305272025042001	EKHA MEILAN BINTANG, A.Md.AK
8109	14412	199710012025041001	ADITYA WIGUNO, S.T.P.
5474	14413	200002232025042003	ANNIDA RAHMADHANI, S.K.M.
8110	14414	199706232025042001	NURULLAH SYAH ULY, S.T.P.
5496	14416	199805042025042003	DEA SOPIANA, A.Md.Kep
5504	14417	199902042025042001	BADRIATUL ILMIAH, S.K.M.
8112	14418	199010102025042001	PANDU PERMATASARI, S.Pt
5526	14420	199804112025041001	MUHAMMAD ANDI RIFAI, A.Md.Kep
5542	14422	199907252025042002	LULU LUTFIA, A.Md.Kes
8881	14423	200202172025042001	PUTRI LATIFA ADNA, S.S.I.
5557	14424	199602122025042001	FAHRUNISA, A.Md.Kep
8882	14425	199806162025042003	ANINDA NURWINDU PRAMESTI, S.Hum
8883	14426	199406122025042002	RISMA INTANI PERTIWI, S.I.Pus.
8825	14427	200108302025042001	AGNIPRISKA VIRDANA YUPAL, S.Hut
5587	14428	199802182025042001	PRATIWI MAASUM, A.Md.Kes
8826	14429	199207042025041001	AHMAD IQBAL, S.Kom
5604	14430	200103282025042002	NADYA HERDINA PUTRI, A.Md.Kes.
8548	14431	199506182025042001	NOURMAYANTI KENCANANINGTYAS, S.I.Kom
8549	14433	199508052025041001	MUHAMMAD MUSTOFA, ST
14943	14502	199209042025211040	AHMED YASSER ZIEHAD AL AMIR AL FAREZZI, S.Kom
8399	14435	200208132025041001	MUHAMMAD FAISAL AVIQURROHMAN, A.Md. T.
8402	14436	199912262025041001	ALDINO RAMADAN, A.Md.PKB
8550	14437	199603122025041001	MUHAMMAD PRAYOGI, S.T.
8405	14438	199908262025042005	SITI ULFA YUSTIKA, A.Md.PKB.
8407	14439	199906152025041002	MUHAMMAD DIKKY WAHYUDI, A.Md.PKB.
8409	14440	199801272025041003	ILHAM RAMADHAN, A.Md.PKB
8411	14441	199401202025041001	MUCHAMAD ANDRI NURLIANSAH, A.Md.PKB
8413	14442	199308032025041002	TRY KUSNAEDY, A.Md. PKB.
8415	14443	199305172025041001	MUHAMMAD YUNUS, A.Md.PKB
8328	14444	199310272025042001	SITI ROHILAH, A. Md.
8329	14445	200208012025042001	ALIFIA AGES PRAMUDITA, S.K.M.
14944	14446	200111202025042004	RATU SALMA CAMILLA FAJRI, S.P.W.K
14945	14447	199704092025042001	MARSELA NABELA, S.T.
5723	14448	198605212015022001	dr. SAVITRI RAHAYU, Sp.OG
5731	14449	199703222025041001	ADITYA DWI LAKSANA PUTRA, S.T.
14946	14450	199312222025041003	INDRA, S.Kom.
14947	14451	199207042025041002	DION FARHAN HARUN, S.T.
9506	14452	199605062025042001	DINA ZULFA LUTHFIYANI, A.md.
9507	14453	200006172025041001	MUHAMMAD NAUFAL FAUZAN, S.M.
9335	14454	200108162025042002	VANIA AUGUSTINE DILIA, S.I.Kom
8563	14460	200103052025041004	SULTAN MUHAMMAD HABIBI, S.Tr.Kom
9336	14455	199811062025042002	JANATU ADNI SALSABILA, S.Tr.Sos
9337	14456	199803122025042001	INTAN MARTHEANA SARI, S.Sos.
9338	14457	199109272025042001	MERIA ULFA SUCIHATI, S.Sos.
8562	14458	199908282025042003	FARDILLA RAHMAWATI, S. Stat.
9371	14459	200009222025042001	AGI ROSMAWARNI AZZAHRA, S.I.Kom
9372	14461	200007222025042002	RIZKY FATWA MAOLIDA, S.E
14948	14558	197212052025211018	AHMAD YANI, S.Sos
8564	14462	200105102025041001	NIZAR FACHRI RABBANI, S.I.Kom.
8734	14463	199707262025042002	INTAN PERMATA SARI HIA, S.T.
8565	14464	200110232025042003	NANA OKTAVIANA, S.Stat.
9462	14465	199406122025041003	HELMI KISWARA CANDRA, S.Kom
9463	14466	199509252025041001	ARIF DARMAWANSYAH, S.E.
9464	14467	199601092025042002	NIA MULYAWATI SUTARVAN, S.Ak
9465	14468	199804022025041002	YU\\'LI DAROJAD HABIBIE, S.T
9466	14469	199907292025042002	FIRYAL FAADHILA HERDIANSYAH, S.M.
9467	14470	199605012025041001	FATHUL WAHAB, A.Md.M.I.D
8743	14471	199002232025042002	AYU FEBRIANI, S.T.
8745	14472	199401032025042001	JUWITA NUR ASTUTI, S.T.
5888	14473	198403202017042005	RUKMINI, SST
10196	14474	198505102014031001	Suher, S.Sos, MAP
9555	14475	199605062018082003	NURUL NISRINA ARMIDA, S.STP
72	14476	199610312018081001	MUHAMMAD ISNA KURNIA, S.STP
14949	14477	197304212003122005	dr. RISNA
14950	14478	198302182008032001	YESSI SUPIANTI, S.E, M.M
14951	14479	198403092014062001	TITIN SUMARNI, A.Md.Kep
14952	14480	199203142017042003	CHELY LESTARI TAMANGGA, A.Md, Keb
14953	14481	198301032011012006	Danik Ricatningsih, S.Farm. ,Apt
14954	14482	198304212010011015	dr. Denie Kartono,, Sp.Rad
14955	14483	198303152014092002	WA ODE ASTUTI, S.I.P
14956	14591	199612132025212029	DEBBY ROZANIA
14957	14484	199407092015072001	TRIADI HARIYANI. S.IP
14958	14485	199705242020082001	DWI MEITA HAPSARI, S.STP
14959	14486	197907092022212011	WAHYUNI, AM.Keb
14960	14487	197308212014122001	dr. NUGRAHENI RATNA PALUPI
14961	14488	197803112010012006	RAHMALIA ASTRIANI, S.Pt
14962	14489	198212202010042002	Yeni Surya Rahman, A.Md.Kep
14963	14490	200211152025101001	RAINALDY CAHAYA PERWIRA JOSUA, S.Tr.I.P.
14964	14491	200303292025101001	MUHAMMAD ROFI, S.Tr.I.P.
14965	14492	200309102025102002	JUAN AILSA VARIAN, S.Tr.I.P.
14966	14493	197007082025211012	AHMAD YADI, S.E
14967	14494	197108112025211012	AGUS HARYADI, S.Sos
14968	14495	197603152025212025	YETI SUSILAWATI, S.M
14969	14496	198106112025212020	JUNI KUSUMAWATI, S.E
14970	14497	198210262025212034	TITIN HERAWATI, S.IP.
14971	14498	198609052025211049	IMAM ABDUL HALIM, S.E.
14972	14499	198801032025212046	EVI WIDIASTUTI, SKM
14973	14500	197105012025211011	dr. ACHMAD JANA MAULANA, Sp.BS
14974	14503	197502082025211020	dr. ABDUL RACHMAN, Sp.B.Subsp.Onk(K)
14975	14504	199311162025211036	ASEP NURYADI, S.M.
14976	14505	197806172025212011	dr. SITI ELKANA NAULI
14977	14506	199501062025212028	IRMAYANTI, S.E.
14978	14507	198103272025211024	dr. AKHMAD KHALIEF EMIR, Sp.OG
14979	14508	199505052025211062	FERDY TRI PUTRA, S.M.
14980	14509	199508062025212039	IKHMALISKA AISHA MAQDIS, S.P.W.K.
14981	14510	199608142025211034	BURHAN LUTHFI PRIMAWAN, S.Ars
14982	14511	199609142025211042	NUR ISWANTO, S.IP
14983	14512	199801222025211028	MUHAMMAD RAFLY MAHMUDI, S.H.
14984	14513	198104092025211036	dr. MUHAMMAD SAMIADJI, SpBP-RE
14985	14514	199801242025212023	SYARIFAH HIDAYAH, ST
14986	14515	198210292025211040	dr. KURNIADI WIRANDHANI, Sp.B.
14987	14516	199805262025211027	RAFID ANNURRIFA, S.Kom.
14988	14517	200202262025212001	SYIFA FAUZIAH, S.E
14989	14518	197904072025211028	DHANDY APRISAR, A.Md
14990	14649	199506142025211028	AGUS SUDARYANA, A.Md. Kep.
14991	14519	198409302025211025	dr. RIZKI AZENDA, Sp.O.G.
14992	14520	198203012025212024	MAYA SUZANA, A.Md
14993	14521	198501052025211056	dr. ADITYA PRAMAVIRI, Sp.U.
14994	14522	198309172025211044	MUPIT SOPYAN, A.Md
14995	14523	198610302025212034	dr. OCSYAVINA, Sp.B.(K)
14996	14524	198411092025211044	MUHAMAD HABIBI, A.Md.
14997	14525	198906022025211046	dr. BUDI PRATAMA, Sp.An.
14998	14526	198502022025212055	TRI HANDAYANI, A.Md
14999	14527	197906282025211016	dr. HILWANI
15000	14533	198708072025212049	dr. RIKA NUR ADHA
15001	14528	198704222025212025	VERINA LUSIATI, A.Md
15002	14529	198903302025211032	DENI AHMAD RAMDANI, A.Md.
15003	14530	198209262025212016	dr. SRI WAHYUNINGSIH
15004	14531	198502242025212034	dr. WIWIK SULISTIYOWATI
15005	14532	198904042025211062	HERLAN APRILIAN, A.Md
15006	14534	199106082025211041	MOHAMAD AAM MULYADI, A.Md
15007	14535	198709212025211037	dr. BAMBANG WIJOKONGKO
15008	14536	199204042025212072	NENENG FITRI YANI, A.Md.Keb
15009	14537	198806172025211039	apt. AHMAD SOPYAN ATSAURI, S,Farm
15010	14538	199209042025211039	RIFKI DARMAWAN, A.Md.
15011	14540	199308082025212060	RIZKY ANNISA PUTRI, A.Md
15012	14541	199705292025211043	TAUFIK PERMANA SUPARMAN, A.Md
15013	14542	198904022025212048	dr. NURBAIT APRILIANI
15014	14543	200003102025212017	NADIA TUZAROH, Amd.A.B.
15015	14544	198911202025212049	dr. NOVA HANDAYANI
15016	14545	197003012025211017	TEGUH AKBAR
15017	14546	199211092025212046	dr. RESTU AYU NOVIANTI
15018	14547	197208232025211016	GROT RIDO HIDAYAT
15019	14548	199211192025212043	dr. REINY MAYAWATI
15020	14549	197612312025211081	MOH FAJAR SODIK
15021	14550	197710112025211018	SYAIFUL BACHRI
15022	14551	197811152025212018	SITI ROMLAH
15023	14552	198208272025212025	LIA AMALIA SANUSI
15024	14553	198212252025211036	ASEP SUJANA
15025	14554	198303012025211052	BUDI GUNAWAN
15026	14555	198306132025211042	LEDY UTOMO
15027	14556	198408262025211029	ERIK FIRMANSYAH
15028	14557	197206242025212006	EVI SRIE YUNIARTY, SE
15029	14559	197601272025212009	YUNIK TRISNAWATI, S.IP.
15030	14560	199411302025212046	AUFA RAHMI, S.Farm.Apt
15031	14561	198109112025212023	SEPTRIANI, SKM
15032	14562	198112052025212026	IDAH NURSANTI, SKM
15033	14563	198703102025212042	NIKI PUTRI LESTARI, SKM
15034	14664	200110202025211001	IRLAN ARDISMA
15035	14564	199111042025211047	ANDI PUTRA REJEKI SEMBIRING, SKM
15036	14565	199611282025212038	INTAN DELVY MAINAH, SKM
15037	14566	199704142025212043	ADE FANY FADILLAH, S.Gz.
15038	14567	197104042025211025	MARJUKI SASTRA WIJAYA, A.Md.Kep.
15039	14568	197208042025211021	AHMAD RAPIUDIN, A.Md.Kep.
15040	14569	197402102025211014	SAHRONI, A.Md.Kep.
15041	14570	197602182025212010	MIMIN HARNIKA, AMK
15042	14571	197703282025212017	SITI NURLAELA, AMK
15043	14572	197706102025212021	EBAH, A.Md.Kep
15044	14573	197901152025211023	MUHAMAD ALI, A.Md.Kep
15045	14574	197905072025212022	SARMAWATI, AMK
15046	14575	197905192025211020	JIMAN, A.Md.A.K
15047	14576	198009012025212022	TUTI ISDAWATI, AMK
15048	14577	198106122025212031	WAWAH WAHYUNI, Amd.Rad
15049	14578	198107132025212038	SITI ZAKIYAH , Amk
15050	14579	198107232025212020	YULIA SYAFAAH, AMAK
15051	14580	198208092025212029	SARI LIDIAWATI, Amd. Kep
15052	14581	198209212025212029	ERNA MARIA RUTMAWATY TAMPUBOLON, AM.Kep
15053	14582	198504092025211046	YOKA TAMAHITA RITONGA
15054	14583	198602132025211031	AULIA RAHMAN
15055	14584	198603082025212031	EFA KASINDA
15056	14585	199012122025211067	HADI JUHADI
15057	14586	199101012025211112	ABSARI
15058	14587	199109032025211034	FIDRA FIRDAUS
15059	14588	199402222025211039	MUHAMAD FIKRI HARIRI
15060	14589	199507032025211031	EKA YULI ANGGRIYANTO
15061	14590	199606242025212036	SINTA PUTRI DEWI
15062	14592	199701062025212025	PURY LARASATI
15063	14593	199710132025211015	FAHRUZI SYIFA ARASYID
15064	14594	199710242025211025	FARIZ ACHMAD TRIANA
15065	14595	199712122025212047	DESTI SOLEHA
15066	14596	199801212025211021	TRISULA ARIZKI
15067	14597	199804212025212027	DHIKA HEFRITA
15068	14598	199805232025211023	ACHMAD PAUJI
15069	14599	199906132025211017	MUHAMMAD ESAR GHIBRAN
15070	14600	199907092025212020	SITI MUDRIKAH
15071	14601	199910012025212017	ROBI\\\\\\'ATUL \\\\\\'ADAWIYAH
15072	14602	199910102025211020	HARITS AL GIBRAN
15073	14603	199912092025211012	RIFKI YADI RAMADAN
15074	14604	200003312025212009	DEWI WULAN SARI
15075	14605	200007122025211006	RIZKI ARDIANSYAH
15076	14606	200012132025211011	ADE AHMAD FAHREZI
15077	14607	199304152025211050	LATIF FITRIARSO NUGROHO, S.Pd
15078	14608	200003142025211017	SETYOKO HERLAMBANG, S.Pd.
15079	14609	200006012025212016	NATASHA SUDIRMAN, S.Pd.
15080	14610	200012282025211010	IKHSAN JODYASTAMA, S.Pd
15081	14611	198305052025211062	SAADUDIN, A.Md.Kep
15082	14612	198307032025211061	JULIANTO, A.Md.Kes
15083	14613	198407082025212034	IDA ROYANI, AMK
15084	14614	198408152025212048	LILIN MUJI RAHAYU, AMAK
15085	14615	198410232025212026	LASTRI ASIH, A.Md.Kep
15086	14616	198503152025211052	JUSRI HARYANTO, AMK
15087	14617	198510222025211031	AHMAD PAWAZ, A.Md.Kep
15088	14618	198606152025212046	DEWI KOMALA, AMK
15089	14619	198609052025212043	INAYATUL, Amd. Kep
15090	14620	198612102025212043	EPHA KRISTINE NATALIA PASARIBU, Amd.Kep
15091	14621	198703052025211049	MOH. IRFAN, AMK
15092	14622	198704072025212037	SITI SOPIYAH, A.Md.Kep
15093	14623	198705252025211071	ANTONI SISWANDI, A.Md.Kep
15094	14624	198709052025211064	MASRONI, AMk
15095	14625	198710112025212035	YUNI MUSTIANA, AMK
15096	14626	198802122025211051	FAIZAL IZMI, A.Md.Kep
15097	14627	198804232025212041	RISKA RAMADHANA, Amd. Kep
15098	14628	198805132025212043	IIN FITRIYANI, AMK
15099	14629	198810232025212041	SITI NURHASANAH, AMK
15100	14630	198902012025211059	GALIH AMARTEN, A.Md.Kep
15101	14631	198904152025211058	ARISTAN, A.md, Kep
15102	14632	198910112025211038	EKO NARIMO, Amk
15103	14633	198911242025211037	ARIF MUNANDAR, AMK
15104	14634	199004132025211044	ASGARI, AMK
15105	14635	199009062025212050	MARYAMAH, AMK
15106	14636	199104182025211045	AFIF IRFAND, A.Md,Kep
15107	14637	199109042025212044	SRI MARYATI, AMK
15108	14638	199109152025212058	SULASIYAH, Amd.Kep
15109	14639	199109252025211036	MUHAMAD NUR, Amd.Kep
15110	14640	199204072025211039	YOGI SETIAWAN, Amd. Kep
15111	14641	199209242025212054	CETY PRIMASARI, AMTG
15112	14642	199311012025211033	NOVRI ANGGA SAPUTRA, A.md.Rad
15113	14643	199311282025212044	SANIMAHWATI, A.Md. Kep
15114	14644	199405182025212051	SITI ROBIAH, Amd.AK
15115	14645	199406042025212049	SITI MASHFUPAH, Amd.Kep
15116	14646	199407172025212048	CINZI IMELDA, A.Md.Kep
15117	14647	199409122025211041	GIN GIN PURNA GINANJAR, A.Md.Kep.
15118	14648	199504132025211048	HAFIZ ZULFIKRI, A.Md.Kep.
15119	14650	199602242025211028	THYSAR MAHYSAR PURBAYU, A.Md.Kep
15120	14651	199603212025212043	LELINA SARI, A.Md.Kep.
15121	14652	199705282025212033	JASMINE RIZKY KENCANA PUTRI, A.Md.AK
15122	14653	199712282025211019	MUHAMAD BERIL FIRDAUS, A.Md.Kep.
15123	14665	200112112025212003	SITI ZAHRA ARJA WULAN
15124	14654	199801112025212021	NENI OKTAVIANI, A.Md.Kep.
15125	14655	199806042025212020	VIDAYATRA, A.Md.Kep.
15126	14656	199907072025211016	HENDRI HARTAWAN, A.Md.Rad
15127	14657	199912302025211010	MUHAMMAD RIZKY FADILLAH HAERUMAN, A.Md.Kes
15128	14658	200005172025212014	RADEN AYU RACHMAWATI, A.Md.Kes
15129	14659	200010102025212016	NYIMAS DAYANTI, A.Md.A.K.
15130	14660	200104112025212008	ALFIYANI MUZAYANAH, A.Md.Kes
15131	14661	200103272025212009	HELEN
15132	14662	200104092025212014	SAFINAH APRILIYANI
15133	14663	200105072025211005	MUHAMAD IKHSAN
15134	14666	200112152025212003	IDHOTUN NAFIAH
15135	14667	200203182025212001	NINA SETYAWATI
15136	14668	200203222025212001	IVIK NURHIDAYAH
15137	14669	200301312025212001	ANINDYA INTAN RISKYKA
15138	14671	199901062021081001	CESA ALIFEARI DASYAH, S.IP
15139	14672	198705072015032003	LANNA EKAMAYDA, A.Md.Keb
15140	14680	197404072025211043	RUJIANA
15141	14681	197208272025212012	SUMARSIH
15142	14682	197608252025211022	SUHAEBIH
15143	14683	199412032025211053	SYAPTIAN DWI PRASETYA
15144	14684	199001142025211067	IMAM ROPI
15145	14685	197809302025211026	AHMAD YUSUP
15146	14686	198605302025211076	ADE ERMAN ZUKI
15147	14687	198708242025212092	ANTI YULIYANTI
15148	14688	200109172025211012	AHMAD PAUJI NASRULLOH
15149	14689	200206142025211011	SADAM USMAN
15150	14690	198909292025211116	AMIRUL MUMININ
15151	14691	199703202025212067	MEGA MARALISA PUTRI
15152	14692	199302152025211059	MIFTAHUL ULUM
15153	14693	198011162025211048	NAUFAL AFGHANI
15154	14694	198608092025211087	DIDIT BAGUS NUGRAHA
15155	14695	199612232025212057	ANISA RAHMAWATI
15156	14696	199708192025211050	MUHAMMAD HAFIS
15157	14697	199902032025211041	IRFAN TAUFICK FEBRIANSYAH
15158	14698	200207142025211014	M. LUTFI ANAS
15159	14699	199310142025211072	MUHAMAD ARDI HARIWIBOWO
15160	14700	199611032025211066	RENALDI GUNAWAN
15161	14701	199706302025211062	FAZA SENO YUSANTYO
15162	14702	199904302025211034	RYAMIZARD RYACUDU
15163	14703	199907042025211049	FATHIR PIJAR KAMAL
15164	14704	200006082025211038	REZZA PUTRA PERDANA
15165	14705	198601232025211058	FANDY ANDRISTA
15166	14706	199707282025211057	RIZKY ALFANI
15167	14707	199708142025211040	YOGA IRWAN WIJAYA
15168	14708	199301252025211067	SUMARNA
15170	14710	200211122025211009	NOVAL RAMADHAN HERWANTO
15171	14711	200211192025211014	ARYA ARDIANSYAH
15172	14712	200212082025211010	NASRUL HIDAYAT
15173	14713	199601032025211074	AHMAD RUMADI
15174	14714	199811132025211043	IVAN AL-FAUZY
15175	14715	200001092025211031	DWIKI ARDIANSYAH
15176	14716	200003242025211038	MUHAMAD JANUDIN
15177	14717	200012242025211024	IRFAN MAULANA PUTRA
15178	14718	199506072025211093	FADHLI KHOIRUL HAMID
15179	14719	199512032025211061	BAY ZAPHUR
15180	14720	200006082025211040	BAYU SETIAWAN
15181	14721	199404262025211081	TOMI SUHADA
15182	14722	198801102025211102	IDRIS GOZALI
15183	14850	197304072025211046	ALEX
15184	14851	197304152025211047	DADI WIJAYA
15185	14852	197607252025211022	TOMI FAHMI
15186	14853	198005202025211092	HUDI MULYONO
15187	14854	198008202025211082	AHMAD SUGIYANTO
15188	14855	198208082025211113	ARIE FIRMANSYAH
15189	14856	198303222025211065	YUDI YUDHARI
15190	14857	198410062025211088	ABDUL JAMAL
15191	14858	198505282025211071	RIKI SUKMADIRAGA
15192	14859	198509012025212051	YENNY HENDRIYANI
15193	14860	198604032025211104	ABDUL ROSYID SHIHAB
15194	14861	198801162025211069	IMAR RIDWAN
15195	14862	198806152025211121	ROMY JUNIAR KURNIAWAN
15196	14863	198812022025211080	ADITYA WICAKSANA NUGROHO
15197	14864	198901152025211103	AFIF
15198	14865	198902202025211085	TB RIAN FIRDAUS
15199	14866	198911102025211119	ZAENAL ABIDIN
15200	14867	199004012025211103	REZA APRIANSYAH
15201	14868	199004042025212118	YUSTIA ETIKA LESTARI
15202	14869	199005152025211140	REZA DWI SANTOSA
15203	14870	199008272025212080	GESSYE GUSTIANE
15204	14871	199105192025212067	SISKA MIRARA DEWI
15205	14872	199109052025211080	AMKA IRAWAN NASUTION
15206	14873	199110032025212077	EDITH TRI OKTAVIANI
15207	14874	199204152025212094	SHITA INDAH APRIANI
15208	14875	199205122025212128	SYAKHSYIYYAH THOYYIBAH
15209	14876	199207212025211083	SUPRIYADI
15210	14877	199209242025211090	EGI HERMAWAN
15211	14878	199301192025211056	SALMAN ALFARISYI
15212	14879	199304032025212073	ALVA WULANDARI KARTIKA FITRI
15213	14880	199304062025211086	RYAN ARIES MUNANDAR
15214	14881	199305132025211079	RENDI DWI PAMUNGKAS
15215	14882	199306172025212085	LYDIA ANNISA
15216	14883	199306272025211074	REMON AFANDI JUNIOR SIMBOLON
15217	14884	199709202025212067	LUZIYYIL JANNAH
15218	14885	199309012025211087	MUHAMMAD ADIE HAKIM
15219	14886	199309032025211075	DWI DEVA DASEPTHIO
15220	14887	199406092025212077	WENY BUNIATI WULANYUNI
15221	14888	199501112025212070	RISKY NADIA DEVINI
15222	14889	199506222025211067	GILANG FIRHAN ANANDA
15223	14890	199511142025211064	REDI NOPRIZAL
15224	14891	199605082025212086	LULU FIRDARACHMA
15225	14892	199605302025212100	SRI LESTARI
15226	14893	199608092025211065	AL IDRUS
15227	14894	199911172025211041	MOH. FARHAN NUSHHI
15228	14895	200002102025211030	YOGA TIO PANGESTU
15229	14896	200010192025212041	AMANDA PITALOKA
15230	14897	200405102025211001	FAIRUZ ZAHRAN ZENOFAN
15231	14898	199805132025211032	MUHAMAD RAFLI
15232	14899	198910012025211116	FUAD HASAN
15233	14900	197812202025211039	SUPRIATNA
15234	14901	199308202025212097	PUTRI ASTUTI AHMADI
15235	14902	199006062025211121	YUNIAR IBRAHIM
15236	14903	198312212025211065	DEVI SASMITA
15237	14904	199312232025211093	WELLY WIJAYA
15238	14905	199505242025212077	AMALIA WULANDARI
15239	14906	199511232025212080	YESI DESTIANA
15240	14907	199605012025212093	HALIMATUS SYA DIAH
15241	14908	199805312025211038	PANJI PRANGGONO
15242	14909	199902222025211037	MUHAMMAD FAHMI WIRADHIKA
15243	14910	200005252025211039	IQBAL HASAN
15244	14911	200006172025212041	SALMA LISTIAWATI
15245	14912	200106292025211023	RIFQI ALFAREZ
15246	15598	197601012025211092	CAHYADINATA
15247	14913	199110202025211113	AZHAR IDZATUL FIRDAUS
15248	14914	199703122025211058	IMAM MAHDI
15249	14915	199804032025211045	YOUMA ADHA PRIANDANU
15250	14916	197208042025211046	MUHAMAD ELI SUNDAR
15251	14917	198502272025211089	IDANG
15252	14918	198401232025211056	M FIRDAUS
15253	14919	197901012025211172	UJANG
15254	14920	198305112025211076	AHMAD BUCHORI
15255	14921	199408072025212113	ILMI WAHYUNI
15256	14922	199105302025212073	POPON NURSAMSIAH
15257	14923	197603112025211035	THOYIB KOMARUDIN
15258	14924	198602032025211084	MUHAMMAD ABDULLAH
15259	14925	198305152025211086	HERI GUNAWAN
15260	14926	198306102025211092	ALFIAN
15261	14927	199011152025212090	NURNINGSIH
15262	14928	198211202025211095	ANDRIES GUNAWAN A.S
15263	14929	197203142025211036	ASPURI
15264	14930	197706042025211056	JAKARIA
15265	14931	197804182025211048	SUHEMI
15266	14932	198602242025211041	NANANG LATIF MUADOM
15267	14933	197205032025211039	MARNIN
15268	14934	199401292025211061	VISKARDIAN PRATAMA
15269	14935	199102042025211099	PRAYOGI RENALDY IRIANDY
15270	14936	197906142025211074	HERMAWAN
15271	14937	197110172025211014	TOMAS JAYA
15272	14938	197405102025211075	ALI
15273	14939	197508252025211044	SUPARDI
15274	14940	197906042025211057	YUNUS
15275	14941	196802102025211035	ALWANI
15276	14942	196805122025211031	MARHAYA
15277	14943	196806042025211022	ASWI SUPRIANTO
15278	14944	196807072025211016	SUMANTRI
15279	14945	196807072025211019	JAMIAN
15280	14947	197002142025211028	SUPARMAN
15281	14948	197006072025211032	YAHYA
15282	14949	197006142025211027	AMINUDIN DASIR
15283	14950	197104052025211025	SAJIDI
15284	14951	197105172025211019	ASRUDIN
15285	14958	197405022025211039	AHMAD HIDAYAT
15286	14952	197106052025211039	SADJA
15287	14953	197205032025211050	MARUP
15288	14954	197210052025211053	SUGANDI
15289	14955	197211072025211031	SAPRUDIN
15290	14956	197211172025211021	YAKUB
15291	14957	197304112025211044	MISTA
15292	14959	197405062025211045	MARWAN BIN MANAP
15293	14960	197405212025211047	MUHAMAD USMAN
15294	14961	197409112025211029	JOJO SARJONO
15295	14962	197409112025211031	DARTO
15296	14963	197502082025211049	ABDUL MUIS
15297	14974	197605192025211032	SUDIRMAN
15298	14964	197411192025211020	SYARIF HIDAYAT
15299	14965	197504012025211072	IDUP ABDULAH
15300	14966	197507032025211042	NURHADI
15301	14967	197509192025211044	ABDULLAH
15302	14968	198008022025211065	MOHAMAD ATIB
15303	14995	198204232025211083	MADSURO
15304	14969	197601202025211039	ENGKAI SARKOI
15305	14970	197602012025211078	EDI
15306	14971	198009132025211031	AA SUNJANA
15307	14972	197602042025211041	HENDRA KUSWARA
15308	14973	198205062025211094	SLAMET
15309	15067	199009102025211134	MUHAMAD WAHYU SOIMIN SM
15310	15068	199010122025211107	ROZAK
15311	15069	199301112025211074	ISMETULLAH
15312	15070	199010212025211078	USEP NAWAWI
15313	15071	199011112025211084	HIDAYAT
15314	14975	198010182025211054	AHMAD HERWANDI
15315	14976	197607042025211063	SANAR
15316	14977	197607152025211066	M. AGUS MUHEMIN
15317	14978	197608102025211066	DEDI WAHYUDI
15318	14979	197701102025211076	MULYADI
15319	14980	197702152025211037	HEVVI HENRIZAN
15320	14981	197705012025211059	ENDANG
15321	14982	198103152025211071	DRAJAT GANTINA
15322	14983	197710102025211079	NUROHMAN
15323	14984	197802012025211067	SUHENDI
15324	15072	199012032025212077	DWI DESTRIYANTI
15325	15073	199301132025211074	AWALUDIN
15326	14985	198104152025211080	FAHRUR ROJI
15327	14986	197805032025211047	YANA RISYANA
15328	14987	197805302025211035	RUSMIYADI
15329	14988	198108092025211058	MUHAMAD HARIS UDIN
15330	15074	199012102025212087	FITRI KUSMIYATI
15331	15075	199012212025211072	DEDI RENDI JANUAR
15332	15076	199301272025211063	ANDRIANA
15333	15077	199101132025211061	PERDI ARDIANSYAH
15334	15078	199102262025211072	SOLIHIN
15335	15079	199303062025212094	NURUL INSAHIDAH
15336	15080	199104012025212099	SUTINI
15337	14989	198109112025211081	NARMIN
15338	14990	197903202025211051	BAMBANG HERMANSYAH
15339	14991	197904082025211039	JAYA
15340	14992	198206262025211094	IRWAN ADIGUNAWAN
15341	14993	198110182025211085	MUKHLIS
15342	14994	198201032025211078	HERMAN
15343	15081	199104152025211126	MUHAMAD RAGIL BAHRAEN
15344	14996	197906162025211061	RESIN
15345	14997	197910172025211058	TODDY ADITYA SURYAWAN KUSUMA
15346	14998	198208052025211079	SUHERMAN
15347	14999	198208142025211071	WAKHID AMAR HUDIN
15348	15000	198208252025211072	ADE AHMAD SOPIYAN
15349	15082	199105052025211148	JAKA PUSAKA
15350	15083	199107312025211065	ARIF IMAM TAUFIK
15351	15084	199303292025212099	SITI ROHMI NURAINI
15352	15085	199112202025211067	AKHMAD FAUZI
15353	15086	199201112025211089	ZAZAT ZATNIKA AJIE
15354	15087	199304092025211076	ABDUL MUTI
15355	15088	199203172025211090	FABELAN FURQON
15356	15001	198209172025211086	SEPI HIDAYAT
15357	15002	198603062025211084	ANGGA NUGRAHA
15358	15003	198209222025211055	AGUS PRASTIYO
15359	15004	198209272025211074	SEPTAMIAJI
15360	15005	198605282025211072	DANNY PRAYUDI
15361	15089	199207072025211134	MUHAMAD IKBAL
15362	15090	199207102025211100	TAUFIK HIDAYAT
15363	15091	199208042025211087	JAMALUDIN
15364	15092	199208062025211097	ARIEF FIRMANSYAH
15365	15093	199304172025211081	ANGGA
15366	15094	199211272025212136	DEDEH ISMAWATI
15367	15095	199305102025212109	DIYAH INAYAH
15368	15096	199610182025212066	OKTAVIA GLADY FAUZIAH
15369	15097	199307192025212081	DIAN YULIANTI
15370	15006	198211112025211146	ANDI
15371	15007	198606292025211072	RYAN KURNIAWAN
15372	15008	198301112025211069	DONI ARIANTO
15373	15009	198610092025211069	ALAN BUDI KUSUMA
15374	15010	198703182025211123	ADE IRAWAN
15375	15011	198610182025211083	ASEP KURNIA
15376	15012	198305242025211054	ACHMAD PURWANDOKO
15377	15013	198611272025211067	SATA WIJAYA
15378	15014	198402052025211084	FARIZ ADITA FATULLAH
15379	15015	198612082025211098	AHMAD ARJUI
15380	15098	199308222025212080	RESTI MAULIDIAH
15381	15099	199309062025211093	PURNOMO SATRIA NUGROHO
15382	15100	199311052025211078	AHMAD RIKY MAULANA
15383	15101	199311162025211061	MUHAMAD ARFAN
15384	15102	199312082025211080	LAZUARDI AL LUTHFI
15385	15016	198402142025211074	SUDIN
15386	15017	198409212025211073	IIP IMARAT
15387	15018	198411202025211065	MADSAI
15388	15019	198701162025211069	MAULANA SUKMA WIJAYA
15389	15020	198501292025211052	ABDUL RAHMAN
15390	15021	198502282025211074	MUHAMAD RIDWAN
15391	15022	198504042025211100	HADORI
15392	15023	198505022025211124	SUKMA WINATA
15393	15024	198506062025211106	SURYANA
15394	15025	198510102025211161	FRANKY ADE ANGGARA
15395	15026	198702082025211080	BAGUS ANDRI WAHYUDI
15396	15027	198511252025211075	ABDUL GANI
15397	15028	198601292025211066	RONI HELYADI
15398	15029	198704152025211079	MOHAMAD JUNAEDI
15399	15030	198909082025211094	MUHAMAD RIFKI ABDULLAH
15400	15031	198705172025211125	RUDI SUWARNO PUTRA
15401	15032	198705282025211066	R. DANY HARYADI
15402	15033	198706082025211110	MUHAMAD ARIF SOLEH
15403	15034	198706202025211121	NASRURI FAJRI
15404	15035	198712172025211090	FAUZI NUR HARIS
15405	15036	198712192025211074	ACHMAD FAJRIANSYAH
15406	15037	198801202025211081	DENI PERMANA
15407	15038	198802252025211090	AHMAD KUSAERI
15408	15039	198910012025211115	AHMAD BEBEN BAHROWI
15409	15040	198802262025211081	FADILAH ARSYAD
15410	15041	199003012025211099	MUHAMAD KOMARUDIN
15411	15042	198803022025211103	MUHIDIN
15412	15043	198804072025211094	FAJAR HARIZAL
15413	15044	198804182025211110	HENDRIK
15414	15045	198806162025211102	AJI SULAEMAN
15415	15046	198912182025211071	SUTARMIN
15416	15047	198808252025212058	BUDHI AGUSTI INDRIA DRUPADI
15417	15048	198809272025211078	MUJAINI HAROM
15418	15049	198810162025211051	KOMARUDIN
15419	15050	198811182025211083	JEMMY SUSILO
15420	15051	198901112025211071	EGA ALFALA
15421	15052	198901282025211068	GESSYA GUSTIAN
15422	15053	198902192025211099	DANI WIRDIANI
15423	15054	198903252025211080	DANDY ABDULLAH
15424	15055	198905012025211139	AKHMAD SATIBI
15425	15056	199001262025211078	ANWAR SUTISNA
15426	15057	198906032025211098	DEDI
15427	15058	198908212025211089	DEDE
15428	15059	198909022025212075	REZQI MARTHA UTAMY
15429	15060	198909072025211104	SOPIAN WAHYUDI
15430	15061	199007062025211086	FADLY FADILLAH
15431	15062	199007292025211083	ARDI DEWANTARA
15432	15063	199008102025212092	SITI NURHAYATI
15433	15064	199301012025211217	KARYADI
15434	15065	199009022025211073	ANDRI SALOSA
15435	15066	199009022025211075	MUHAMAD IMRON ROSADI
15436	15190	199707202025212089	TRIANA JULI WAHYUDIANTI
15437	15191	200207042025211015	ADZANDRI OKA WIBAWA
15438	15192	199606122025212089	RETNO WIDYA PRAMESTI
15439	15193	199606172025212091	ALIFIA CHINDY ASIH
15440	15194	199901232025212051	ANISA ADMAUDY PUTRI
15441	15195	199704122025212078	DESTI MEGAN APRIYANDINI
15442	15196	199609202025211070	EGI FERDIANSYAH
15443	15197	199609082025211044	MUHAMAD DIDIT ALFARISYI
15444	15198	199707072025211088	MUHAMAD YOPI
15445	15199	200111132025212024	UMDATUL FAUZIYAH
15446	15200	199704122025212080	SYIFA ANNISA FUADI
15447	15201	199712222025211053	RIVA DWI CAHYA
15448	15202	199801062025212067	SILVIA RIZKI RAMADANTI
15449	15203	199606162025212113	NURUL BAITUROHMAH
15450	15204	200209172025212012	NANI SUNINGRAT
15451	15205	198503252025211093	SANDY NUGRAHA
15452	15206	199705132025212078	SHIVA FIRDAWATI PRATAMI
15453	15207	199610302025211065	KURNAEDI
15454	15208	200208072025212009	SRI SUSILAWATI
15455	15227	199603172025211062	CANDRA GUNAWAN
15456	15209	199702242025211050	SUHANUR TAWWABIN
15457	15210	199907282025212055	LELI RAHMAWATI
15458	15211	199802262025212058	NURWAHYUNI
15459	15212	200010092025212037	WIDAH WATI
15460	15213	199709262025211050	ABDUL QODIR AL ZAELANI
15461	15214	199711292025211059	TIDAR HERDIANA
15462	15215	199706092025211052	ANGGI PRAYOGA
15463	15216	199703252025211057	MOCHAMAD HAFIEZ ABDULLAH
15464	15217	200101192025212030	SILVYA FADYA KARMILA
15465	15218	200101262025212025	ZAHRA FITRIYANI MULYANA
15466	15219	199709162025212063	RIA NUR MUNIROH
15467	15220	199804062025211040	AGUNG RAHMAT ANDRIANSYAH
15468	15221	199712272025211053	MOCHAMAD DONNY ROMANSYAH
15469	15239	199403192025211074	MOCHAMAD LUTHFI SUMARDIANA
15470	15222	199708232025212065	SITI MAESAROH
15471	15223	198712262025211075	IKSAN ROBIANSYAH
15472	15224	199808052025212062	MONIKA SARI
15473	15225	199812042025211042	MUHAMAD NANA NILHAM MAULANA
15474	15226	199611202025212082	SRI YULIANA
15475	15228	200308102025211007	MUHAMMAD NAZIF NASTYAR
15476	15229	200002202025211045	BAYU IZZATUL ISLAM
15477	15230	200004262025212052	MIFTAHUL JANAH
15478	15231	200001092025212042	AL FITRI MELLIYANI YULIYANTO
15479	15232	199410022025212083	SELI FITRIYANI
15480	15233	199606202025212088	SUKMA ARYANI
15481	15234	199007022025212095	SUSI SUSANTI
15482	15235	199901212025211044	AYUDA PRATAMA
15483	15236	199911152025211034	MOCHAMAD RUDINI
15484	15237	199701312025212063	ANGGY FATILLAH
15485	15238	199904252025212049	AAP APRIYANI
15486	15240	199712272025212077	MAISHA AZKA FADILLA
15487	15241	199701012025212120	ATIKAH ROSALINA
15488	15242	199312122025211122	MARYASIN
15489	15243	199410082025212085	SITI SUMIATI
15490	15244	199311042025211074	MUHAMMAD FAUZAN NUR HERTADI
15491	15245	199410312025212083	SITI JUHAERIYAH
15492	15246	199408272025211091	DICKY ADIANSYAH
15493	15247	199711082025211058	AHMED BIMA FACHRUROUZI ZAQI AL-FIQRI
15494	15248	197404192025211035	ANJAT SUDRAJAT
15495	15249	197811032025211049	EDO NOVRY
15496	15250	198302072025211069	KURNIAWAN
15497	15251	198403142025211076	ENIL FAHMI SUTISNA
15498	15252	198405282025211067	SAMSURI
15499	15253	198709112025212070	PIPIH LUSPIA
15500	15254	198811062025211078	HERIANTON
15501	15255	198908112025212079	SITI HARDIANTI
15502	15256	198810242025211085	PANJI HERDIANA
15503	15257	198901312025211071	RIZKY INDRA NURBAYU
15504	15258	198905072025211104	ADITYA AWALLUL PUTRA
15505	15259	198806092025211109	GUNAWAN
15506	15260	199006052025211110	FAHMI HAYATULLAH
15507	15261	199012282025211103	AHMAD JAYADI
15508	15262	199012292025211081	IFQHI FAISAL BISRI
15509	15263	199104082025212077	NINDA AYU PUSPASARY
15510	15264	199112102025211098	MUHAMAD NURUL HIDAYAT
15511	15265	199203092025211087	KHOTIB NUR IMAM
15512	15266	199204102025211109	ALBADRU
15513	15267	199306142025211078	ANDRI PERMANA
15514	15268	199309012025211086	MAULANA GHOZALI
15515	15269	199401062025212085	SITI HELMALIA EKA HABIBAH
15516	15270	199405062025211098	MUHAMAD RENALDI
15517	15271	199407042025211070	ILHAM SUPRIATNA
15518	15272	199407062025211101	ARIJAL
15519	15273	199407062025212107	RIA YULIDASARI
15520	15284	199508212025211066	SYEINA BAHTIAR
15521	15274	199408302025212071	AGISTA AMALIA MAULIDINA
15522	15275	199410142025212080	EKA DIAH YUSTINA SHOFUROH
15523	15276	199410262025211076	ASEP SYAEROZI
15524	15277	199412272025211076	ADE DORIS NOVAL
15525	15278	199501092025211070	MUHAMAD RIZKI FAUZI
15526	15290	199601082025212080	TRISNAWATI
15527	15279	199504062025211075	HAPID KURNIADI
15528	15280	199504202025211071	RIBKI ABDUL GANI
15529	15281	199504262025211065	IRMANSYAH
15530	15282	199504282025211067	DEFI FIRDAUS
15531	15283	199507082025211055	MUHAMMAD ALIAZMI
15532	15328	198101202025211046	ANDI SETIAWAN
15533	15329	198306172025212036	ROCHI MAWATI
15534	15285	199509162025212056	SITI FATIMAH
15535	15286	199510032025212077	SITI JUHERIAH
15536	15287	199510152025211078	REDI SUZANA
15537	15288	199605162025211082	MUHAMAD NAZWAR NURUL FAZRI
15538	15289	199511252025211078	AGUNG RAJIB FAZRULLAH
15539	15381	198801032025212096	SISKA ELISTIA RAMADANI
15540	15382	199405212025212089	SITI JUMALIYAH
15541	15291	199602182025212075	NOVIA NURDIYANTI
15542	15292	198704022025212077	MAGFIROTUL IHROM
15543	15293	199712232025211048	MUHAMAD ANWAR
15544	15294	198805092025212091	DELLA FARADILAH
15545	15295	199303182025211076	MOCHAMAD RONI
15546	15383	199406152025211069	ARIF BUDIONO
15547	15384	198610012025211098	JAENAL ABIDIN
15548	15296	198912042025212078	EVA PUSPITA SARI
15549	15297	199709192025211052	RIDWAN
15550	15298	199703052025212064	RINAWATI
15551	15299	199306122025212074	IKA RISKAWATI
15552	15300	198510082025212046	ENENG SARIMANAH
15553	15418	199006102025211108	PARLI
15554	15419	199008122025212088	SUSI RASWATI
15555	15420	199104172025211118	AHMAD MUHTAROM
15556	15301	200111012025212026	PRISCA DWI PUSPA KHASANAH
15557	15302	197205312025211012	IRIN PRIONO
15558	15303	198411272025211060	ALAN FAHMI MAULANA
15559	15304	199309012025211090	ISMAIL
15560	15305	197004062025212009	SUTINI
15561	15306	199109182025212083	RISKY GUSTIANI PURNAMASARI
15562	15307	197203232025211034	H.MOCHAMAD SADIR
15563	15308	198501192025211057	KRISNA RAMANDA PUTERA
15564	15309	198508122025211090	YAYAT FATUROHMAN
15565	15310	197808302025211031	HAERUL SOLEH
15566	15311	198005282025211072	HISAM
15567	15312	198306162025211064	HARIS SETIAWAN
15568	15313	197308182025211022	MUNIRI
15569	15314	198106052025211110	DIDI NURHADI
15570	15315	198306092025212044	MASYHUDA
15571	15316	197105242025211020	SUHELMI
15572	15317	198103272025211050	EDWIN WIJAYA
15573	15318	196902202025211009	TEGUH HIDAYAT IMAM SAMPURNO
15574	15319	198104242025211064	ARIF KAMALUDIN
15575	15320	198007062025211060	NURFIAN ARDHANA
15576	15321	197902022025212047	KUSWIRANINGSIH
15577	15322	197504032025211035	ADIH
15578	15323	197301202025211036	SUPARMAN
15579	15324	197905032025211067	AHMAD BILALUDIN
15580	15325	197211022025211033	IMAM SYAHRONI
15581	15326	198606282025211073	BAHRUL ULUM
15582	15327	199301252025212076	ASTUTI BATARA RANDA
15583	15330	197106152025211045	TARMAN
15584	15331	197902152025211079	HUDAYA
15585	15332	197510142025212014	NURUL ANDRIYANI
15586	15333	197404022025211045	TISNO
15587	15334	197402222025211030	DEDI SUPRIADI
15588	15335	197206152025211083	RAMDANI
15589	15336	198208012025211067	ASRI
15590	15337	198705102025211241	TISMAN
15591	15338	198901232025212063	MULYATI
15592	15339	199308052025212076	EMA KARMILA
15593	15340	198204252025211066	ANGGA EKA PURNAMA
15594	15341	198004152025211091	SUHERNA
15595	15342	197508242025211034	SUHANDA
15596	15343	196910062025211027	MOHAMMAD AQSHO
15597	15344	198307172025212056	HERNI
15598	15345	197506062025211076	AKHMAD
15599	15346	198206012025211098	PARTA
15600	15347	198312102025211056	ANANG KHUNAEFI
15602	15349	198108162025212047	DEWI RATNA SARI
15603	15350	197402072025211038	MGS. FADLY ALFARISI
15604	15351	198109222025212035	KOMARIAH
15605	15352	198407112025212053	DIAN SRI MULYANI
15606	15353	198608142025212066	LINDA ADAWIYAH
15607	15354	198506262025211092	SAEPUL ANWAR
15608	15355	198610032025211058	HASAN
15609	15356	198607072025211110	FAHMI
15610	15357	199504242025211121	APRIYANTO
15611	15358	196807022025211010	SARYADI
15612	15359	199406062025211105	SUTRIYANTO
15613	15360	198707212025211130	DEDI ISKANDAR
15614	15361	198807272025211176	DEDE IRWAN
15615	15362	198601212025211065	MUNANDAR
15616	15363	198410102025211159	YAYAT HIDAYAT
15617	15364	199704152025212065	METI DIAH PURWANTI
15618	15365	198111192025211050	AHMAD SOLIHIN
15619	15366	199309112025212092	SITI SULASTRI
15620	15367	198305252025212055	SITI ROPIAH
15621	15368	199409232025211072	MUHAMMAD FUAD DZULKARNAIN
15622	15369	199202112025211065	ABDUL WASI
15623	15370	199811062025212031	DIAN HANDAYANI
15624	15371	197807302025211040	HERI PURNOMO
15625	15372	198010202025211095	KARSIMAN
15626	15373	197905082025211058	AAN
15627	15374	197708172025212051	ISOH KHOLISOH
15628	15375	196809232025211021	MOCHAMMAD SALIM
15629	15376	200006292025212038	SHERLY SEKAR JULIANI
15630	15377	198704022025211079	MEDY AKTO YUSUF
15631	15378	197306222025212023	SUHARTI
15632	15379	197007232025211013	ADANG SUHENDAR. S
15633	15380	198608292025212061	SRI MULYATI
15634	15385	198412222025211072	ADEN
15635	15386	197403182025211026	TUKIMIN
15636	15387	198712282025212075	DEWI RETNOSARI
15637	15388	198712292025212050	DESI LISNAWATI
15638	15389	198803262025212078	TIKA SARASWATI
15639	15390	198904292025211134	MUHAMAD DIDING SUPRIYADI
15640	15391	198804092025211085	WAWAN HERMAWAN
15641	15392	198805162025211104	KOMARUDIN
15642	15393	198805312025212056	MAYA SURINA
15643	15394	198806162025211098	VICKY ZULVIKAR
15644	15395	198807112025212076	SARYUNAH
15645	15396	198905252025211109	MAELUDIN
15646	15397	198611022025211060	CHAIRUDDIN
15647	15398	198612062025211087	MUHAMMAD SYAFEI
15648	15399	198810112025212096	IMAS SUMIRAT
15649	15400	198701092025212050	NILA UTAMA
15650	15401	198905302025211076	MUHAMAD NAHROWI
15651	15402	198812102025211077	SYARDALI
15652	15403	198701252025211072	JAYA LESMANA
15653	15404	198704132025212064	INDAH NUR PRATIWI
15654	15405	199509082025211061	ALAUDY SETIAWAN WIJAYA
15655	15406	198710252025211092	LAYGI OKTAPIAN
15656	15407	199507142025212084	SITI SUPAHEAH
15657	15408	198710292025212045	ELIYANI
15658	15409	199206122025211113	AHMAD FAUZI RIDWAN
15659	15410	198908082025211175	AVIAN NOER AM
15660	15411	198908092025211108	IHSAN ALANSHORI
15661	15412	198909222025211074	YAYAN SEPTIAN DARMA PRATAMA
15662	15413	198912052025211096	ANDI SETYAWAN
15663	15414	199001032025212090	NURITA WAHYUNI
15664	15415	199003282025211068	ADITYO RAMADHONI
15665	15416	199003312025211060	RIEVKY ADHITYA RAMADHAN
15666	15417	199207252025211114	MUHAMAD ANSORI
15667	15454	199805302025211070	NURUL SETIAWAN
15668	15455	199506112025211085	MUHAMAD HERIS ARDIANSYAH
15669	15456	199508112025211075	SULAEMAN
15670	15457	199508192025211086	KATON BRAMARA KRAMA
15671	15458	199508292025211058	ABDUL MALIK AZIZ
15672	15459	199509172025212082	SAYIDATI AHDA SABILA
15673	15460	199510182025211064	REONALD SONGGOT
15674	15461	199807102025212068	HASNA RAUDYA
15675	15462	199511122025212084	NURUL KHOMSAH
15676	15463	199511122025212085	NOVILIANA DIATY PUTRI
15677	15464	199511282025211085	AHMAD ALBAROKAH
15678	15465	199512142025212086	YETI FAJRIATI
15679	15466	199512182025211053	MUHAMMAD SYAHRUL ANAN
15680	15467	199512222025212093	CAHAYA REMBULAN
15681	15468	199601102025212071	LILI YULYATI
15682	15469	199604102025212086	DEVI RAHMAWATI
15683	15470	199609072025212080	KUSNASARI
15684	15471	199809182025211056	SANDIKA
15685	15472	199609102025211052	MUHAMMAD RIFAI
15686	15473	199609272025212073	DEWI ANGRAENI
15687	15474	199612102025211056	ADAM RIDWAN
15688	15475	199705202025212058	DINI INDRIANI
15689	15476	199706152025212074	GITA VARELA
15690	15477	199709062025211067	TEGUH MAULANA CAKRA BUANA
15691	15478	199711162025212059	KHAIRUNNISA
15692	15479	199802142025211080	FARRIZ FADILLAH
15693	15480	199802242025211093	MUHAMMAD FEBRYANTO FIRMANSYAH
15694	15481	199803032025211040	DAVID CHALIK
15695	15482	199803062025212049	NANDA INTAN SARI
15696	15483	199803162025212081	EKA PUSPITASARI
15697	15491	199908142025211036	RIZKY
15698	15492	199908182025212084	NANI ROHAENI
15699	15493	199910222025211038	HABIB HIDAYATULLAH
15700	15494	199910242025211032	GUNAWAN
15701	15495	199910272025212054	AMANDA OKTAVIANA
15702	15496	199911242025212045	AYU ANDINI
15703	15497	199912122025211099	DONI UBAIDILLAH ROMDONI
15704	15498	200001022025212058	ASNAH
15705	15499	200004192025211026	MOH ISMAIL
15706	15500	200005122025212049	DITA KANIA DEWI
15707	15501	200008012025212040	SITI HANIYYAH
15708	15502	200009172025211038	MUHAMAD FAHNUR RIZAL
15709	15503	200009212025212037	HIDAYATUL FANI
15710	15504	200102102025212026	NOVA SIFATUL JANNAH
15711	15505	200109282025211011	FATHULLAH
15712	15506	200112272025212020	ANNISA FEBIYANTI
15713	15507	200211152025211007	RAFLI RAMANDHANI
15714	15508	200302152025212009	INA RAHMATUN NISA
15715	15509	198006212025212044	ANITA WIDYANINGRUM
15716	15510	199405312025212074	NURLIANA PERMATA FADILLAH
15717	15547	199401162025211074	HENDRIAN
15718	15548	199202112025211067	WAHYU ABADI
15719	15549	199704222025211056	DHANU REKZA POERNAMA SH
15720	15550	199610042025212072	GHEA CYNTHIA DEVI
15721	15551	199505202025212083	DIYEN NUR KUSUMAWARDHANI
15722	15552	199201092025211063	SAEFUL BAHRI
15723	15553	199102022025211094	FEBRIAN KUSUMAJAYA
15724	15554	199207102025212072	PUTRI IVI IRVIDA
15725	15555	197004262025211013	A. ADE SYAFRUDDIN
15726	15556	198107302025212031	ENGGRIYETI
15727	15557	198804292025211098	DEDE APRIYUDIN
15728	15558	198905052025212150	MULARNI EKOWATI
15729	15559	198911142025211059	ADE GUNAWAN
15730	15560	199008222025211066	FAUZAN NURRACHMAN
15731	15561	199304112025211063	ANDRI HARISTIAWAN
15732	15562	199110302025211079	ANDRI HERMANSYAH
15733	15563	199409022025211057	DIKA AZHAR SETIAWAN
15734	15564	199608302025212058	SYLVIA IRAWAN WINATA PUTRI
15735	15565	199612122025212071	INA SHAFA MARWAH
15736	15566	199705022025211042	ARI PUTRA PERDANA
15737	15567	199804192025211038	ADITYA ARIEF PERMANA
15738	15568	199903142025212061	FENIA DANISCA
15739	15569	199905082025211066	MOHAMMAD RISKY AWALUDDIN
15740	15570	199206132025211064	FAJAR SIDIQ PRATAMA
15741	15571	199208282025211075	JANAR GUSTIAN HAKIM
15742	15572	199207062025212086	LINGGAR GURNITA
15743	15573	198304132025211044	FADLI FERDIANSYAH
15744	15574	199304282025211090	SUHERDI
15745	15575	199105052025211112	BISMO PURNA SAPUTRA
15746	15576	198110102025211091	JAYANUDIN
15747	15577	198207172025211073	RAMADHANI SAPUTRA
15748	15578	198906042025211084	AHMAD NURHIDAYATULLOH
15749	15579	199105092025211073	IMAM MACHDI
15750	15580	199303302025212071	PARAS KIRANA SARI
15751	15581	199408292025212055	HILYA NURUL FADHILAH
15752	15582	199605092025212062	WINDA
15753	15583	200110282025212023	DIRA RAHAYU
15754	15584	199910272025211047	MUHAMMAD TAUFIK NURHIDAYAT
15755	15585	199911052025211039	MUHAMAD BISRI IRVAN MUCHTAR
15756	15586	198010082025211045	MOHAMD ARIPIN
15757	15599	198402222025211070	KHAIRUL ANHAR
15758	15587	199001212025211068	ABDUL FATAH
15759	15588	200402242025211003	MUCHAMAD FERDI KURNIAWAN
15760	15589	200108312025211021	DAPID GINOLA
15761	15590	197612042025211033	YANTO
15762	15591	200008162025211029	BILLY SETIADI
15763	15593	200109282025211019	MUHAMAD ARI SANDIKA
15764	15594	198401172025212038	ARI SUTRISMI
15765	15595	200110032025211018	MUHAMMAD FACHMI HUSEN SIKNUN
15766	15596	197504152025211054	ARSUDIN
15767	15597	200105122025212027	WULAN SAFITRI
15768	15600	198603182025211082	ROMLI
15769	15601	198808312025211076	MAD SOLEH
15770	15602	196908302025211011	SUDARNO
15771	15603	200412092025212003	DESVA  AUDY
15772	15609	198712012025211059	MUHAMAD SAEPUL ANWAR
15773	15604	199203222025211074	FAJAR RIPQI HAMAMI
15774	15605	199005292025211068	IMAN FATUROHMAN
15775	15606	198409192025211067	BAYU PRABOWO
15776	15607	197508032025211050	DAHLAN
15777	15608	198807012025212119	WIDI LUMBAN BATU
15778	15610	198211012025211058	SUPRIATNA
15779	15611	198104162025211064	MADHASAN
15780	15612	197412202025211046	KASIRIN
15781	15613	197505132025211023	KOMARUDIN
15782	15614	200004302025211043	ADAM ACHMAD HAMDALAH
15783	15630	196812262025211008	SARIPUDIN
15784	15615	198708252025212078	JULAEHA
15785	15616	200003032025211030	ADE SUHENDRA
15786	15617	200101152025211024	MUHTADIN
15787	15618	200006222025211039	MUHAMMAD FAKHRIAN NUGRAHA
15788	15619	199105042025212110	SAEBATUL KHIBTIAH
15789	15832	199410222025212095	LINDA KURNIYATI
15790	15620	198702122025211097	GILANG PRAMADHAN
15791	15621	198507192025211040	ANAM
15792	15622	200002282025211039	MUHAMMAD SHUBHAN FAUZI
15793	15623	197907172025211091	EDI
15794	15624	198405122025211085	EMAN
15795	15625	198809142025211107	JAENUDIN
15796	15626	198210072025211079	ATANG SULAEMAN
15797	15627	197509192025211037	AHMAD ROMDANI
15798	15628	196807062025211041	CHAIRULLAH
15799	15629	196808242025211021	ADI SUHADI
15800	15631	196907062025211049	ABDUL MUNIR
15801	15632	197006112025211028	YUSUP SUPRIYADI
15802	15633	197008072025211043	NANA SURYANA
15803	15634	197009052025211025	ARIA
15804	15635	197101062025211019	SUKANTA
15805	15636	197101262025211021	SUKARNO
15806	15637	197103182025211023	WASNO
15807	15638	197106132025211028	FIRMANSYAH
15808	15639	197107052025211078	RUSTAMAN
15809	15640	197202092025211024	ADJI PRAYITNO
15810	15651	197505162025211032	JARKASIH
15811	15641	197205222025211026	AHMAD SYAKUR
15812	15642	197207222025211024	SAIPUL LAHNUR
15813	15643	197303212025211046	MAJA SUGIAT
15814	15644	197306102025211064	ENDANG RAHMAT
15815	15645	197308032025211026	SUYATNA
15816	15646	197310212025211032	MULYADI
15817	15647	197405262025211016	LOMBRIH
15818	15648	197409122025211039	ABDUL GOFUR
15819	15649	197503172025211027	NURDIN KURNIAWAN
15820	15650	197505042025211083	EDY SUNANDAR
15821	15652	197507132025211029	UJANG
15822	15653	197604022025211071	MISNAR
15823	15654	197605282025211032	MUHAMMAD ANWARI
15824	15655	197606052025211078	JUNAEDI
15825	15656	197607282025211028	M. SUEB
15826	15657	197701012025211081	SOPIYAN
15827	15658	197703262025211021	ABDUL KARIM
15828	15659	197704082025211060	MAMAN NURHADI
15829	15660	197705152025211088	MOHAMAD ILHAM FIRMANSYAH
15830	15661	197707032025211044	SHOLEH
15831	15970	198108022025211069	SUHERDI
15832	15662	197712172025212023	KIKI HIKMAWATI
15833	15663	197801012025211078	ZAENUDIN
15834	15664	197805152025211075	SUBADRI
15835	15665	197806282025211040	MOHAMAD NUR SOBAH
15836	15666	197807112025211033	MULYADI
15837	15688	198205192025211082	PARTA SUKARTA
15838	15667	197808022025211049	ASMAD
15839	15668	198411112025211085	HENDRA SUPRIADI
15840	15669	197903232025211069	DARSONO
15841	15670	197905152025211099	ASEP INDRA ROMANSYAH
15842	15671	197906072025211075	USEP KUSTIAWAN
15843	15672	197906082025211066	ZAINUDIN
15844	15673	198503022025211076	KUNAEPI
15845	15674	197907202025211047	MOCHAMAD ISNAEDI
15846	15675	197911112025211065	MACHTUM ALKHAERI
15847	15676	197911122025211047	AHMAD REZA PAHLEFI
15848	15677	197912082025211041	A. SAHRONI
15849	15678	198005012025211068	AKHMAD FUDHELY MIZWAR
15850	15679	198005082025211081	BUDI SUHARYANTO
15851	15680	198008102025212063	SUKAESIH
15852	15681	198101102025211096	YAYAN SUNARYA
15853	15687	198204022025211099	ANDRI PURNOMO
15854	15682	198104292025211057	SENDY APRILIAN SUTRISNO
15855	15683	198110032025212031	ARYETI
15856	15684	198110272025211056	ARIS SUTRISNO
15857	15685	198112112025211043	BAHRUDIN
15858	15686	198203132025211084	ROMLI
15859	15689	198206062025211121	RUDI WIJAYA
15860	15690	198209082025211060	ENDANG SUTRISNA
15861	15691	198209282025211047	OTONG
15862	15692	198212222025211069	WARNO
15863	15693	198301022025211078	KHAERUL FALAH
15864	15694	198412082025211066	SYARIP MAULANA
15865	15695	198302102025211151	DEDEN
15866	15696	198303052025211074	RIZKY SURYADI ARFAN CH
15867	15697	198303122025211112	ROHIM
15868	15698	198303152025211088	SAHRILANA
15869	15699	198303182025211085	MUHAMAD
15870	15700	198304052025211160	ALI UMAR
15871	15701	198304242025211084	SURYADI
15872	15702	198305222025212038	LINDA NUGRAINI
15873	15703	198307072025211103	ABDULLAH
15874	15704	198308222025211067	ROBI UMBARA
15875	15705	198309232025211086	MUKTAMAL
15876	15706	198401012025211166	ERIS RUSTAM
15877	15707	198502012025211076	KEMAL MALIKHUL KUDUS
15878	15708	198403202025212058	INDRIYANI
15879	15709	198407012025211112	RIDWAN FAUZI
15880	15710	198408192025211071	MUHAMAD SUDIRMAN
15881	15712	198410122025211070	ENDANG SUTISNA HASAN
15882	15713	198503032025211114	NURUL KOMAR
15883	15714	198504022025212060	SUSINA
15884	15715	198504102025211122	AHMAD SIDIK
15885	15716	198506102025211184	AZIS SUGIANTO
15886	15717	198507082025211100	MUKTAR
15887	15718	198508142025211089	DEDI IRAWAN
15888	15719	198512302025211085	IRWAN SETIAWAN
15889	15720	198604062025211087	MUNANDAR MULYA KUSUMA
15890	15721	198604122025211084	HAERUDIN
15891	15722	198605262025211085	DEDE SUPRYADI
15892	15723	198609202025211086	TAJUDIN SUKKI
15893	15724	198701022025211066	RISMANA
15894	15725	198702052025211098	KURNIA TRIWIDODO
15895	15726	198702172025211076	MASRIPUDIN
15896	15727	198706172025211144	ARIP
15897	15728	198704122025211114	ARIE GUNARA SOEMANTRI
15898	15729	198707192025211088	MUSTAKWAN
15899	15730	198708272025211107	DULHADI
15900	15731	198709152025211086	RIJALUL HAQ
15901	15732	198710262025211073	GILANG EKA PUTRANTO
15902	15733	198711162025211073	ASEP IRPAN SUDRAJAT
15903	15734	198712202025212090	SOLEHA
15904	15735	198803152025211078	MARJUKI NYAMAT
15905	15736	198804052025211093	UDIN SOBARUDIN
15906	15737	198806022025211068	RIDWAN MALIKI
15907	15738	198806072025211124	CECEP BACHTIAR
15908	15739	198807252025211089	IMAM IRFAN ISLAMY
15909	15740	198808202025211079	MUHAMAD HOLIB
15910	15741	198810102025212148	SAFRINA JAMALIAH SUDIASIH
15911	15742	198811112025211130	EGIE GUNTARA SYAHRIAL
15912	15743	198902142025211100	ISWAHYUDI TEGUH PRAMUDYA
15913	15744	198902222025212080	AYU AZZAHRA
15914	15745	198904032025211096	SAMSUDIN
15915	15746	198905042025211161	ANDRY FITRIYADI
15916	15747	198905132025211099	ANGGA ARDIANSYA
15917	15748	198906092025211103	IKHSAN KURNIAWAN
15918	15749	198906182025211103	ABDUL MUNIP
15919	15750	198907192025211089	SAPTO DWI MULYANA
15920	15751	198909042025211081	AGUN GUNAWAN
15921	15752	198909182025211092	ADI JAYA
15922	15753	198910112025211078	SUKARNO
15923	15754	198910172025211082	JAYADI
15924	15755	198912202025211067	A.SYAHRUDIN
15925	15756	199001152025211102	AKMAL SM
15926	15757	199001192025211062	DANU JANUAR PUTRA
15927	15758	199002052025211074	ABDUL RIZAL
15928	15759	199003222025211081	WAWAN KURNIAWAN
15929	15760	199005302025211088	HAEROBI
15930	15761	199006182025211063	RIDWAN NURSOLEH
15931	15762	199007032025211102	MUHAMAD YUNUS
15932	15763	199203092025212142	RIVA ANISA
15933	15764	199008072025211086	RIEFKI AGUS SETIADI
15934	15765	199009052025211080	AHMAD MAHBUB
15935	15766	199011112025212104	NURMALA
15936	15767	199012022025211084	BAMBANG EKO RUDIYANTO
15937	15768	199012152025211103	TRI UGI PRASETIO
15938	15769	199112122025211100	A. HAFIDZ
15939	15770	199101102025211094	MUCHAMAD IRVAN HIDAYAT
15940	15771	199101252025211102	MUHAMAD ABDUL MUTHOLIB
15941	15772	199112312025211167	DEDE IRAWAN
15942	15773	199102062025211128	RIYADUS SOLIHIN
15943	15774	199102132025211099	MADSIDIK
15944	15775	199105152025211139	SUHAMAD
15945	15776	199106012025211092	AHMAD HARDIANSAH
15946	15777	199106132025211060	ADE KURNIA
15947	15778	199106232025211092	MUHAMAD UCI
15948	15779	199202222025211089	FEBRI RAHMANDANI
15949	15780	199107122025211111	ABI MAYU
15950	15781	199108022025211086	ADE PERMANA PUTRA
15951	15782	199108052025211126	NURUL RUMAWAN
15952	15783	199108142025211078	ENDUNG SUBANDI
15953	15784	199108162025211094	SUHUL AKBAR
15954	15785	199108192025212095	EVITA LELI AGUSTIANINGSIH
15955	15786	199108252025212096	SILVINA
15956	15787	199203252025211071	MUHAMMAD RIZKIYAWAN
15957	15788	199204042025211136	WAWAN HERMAWAN
15958	15789	199204192025211071	RUSLAN
15959	15790	199205022025211197	MUHAMMAD HASBULOH
15960	15791	199206282025211085	MAD HADI
15961	15792	199207122025212109	SITI ALFIATUN NISA
15962	15793	199304072025211097	HAPRI YOGI PRATAMA
15963	15794	199207142025211095	MUHAMMAD SYADIDA
15964	15795	199207252025212075	FRISCA KUMALA SARI
15965	15796	199207272025212127	RIYANTI
15966	15797	199208112025212074	PENY KARFINA AGUSTIAN
15967	15798	199304082025211075	SUNARTO
15968	15799	199209162025211068	AKMAD
15969	15800	199209242025211087	SEPTRIANDY WIDHA KURNIA
15970	15801	199210172025212086	LIA BADRIYAH
15971	15802	199211032025211053	SAMSUDIN
15972	15803	199304282025211092	MUHAMAD SOLEH
15973	15804	199301252025211064	MUHAMAD REZA AMARULLAH
15974	15805	199302092025211062	ADE NAWAWI
15975	15806	199302252025211075	SIDIK UTOMO
15976	15807	199305172025212105	SAROPAH
15977	15808	199302252025211107	DENI PERMANA SETIA PUTRA
15978	15809	199303212025211087	ASEP RAMADHAN
15979	15810	199305262025211083	RIZKY IBNU HADJAR
15980	15811	199306112025211078	DENI YUDIANSYAH
15981	15812	199307042025212080	NISWATUS SHOOLIKHATH
15982	15813	199308192025212107	ANIDITA AGUSTIARA
15983	15814	199308262025212089	DINDA GUSTIANA
15984	15815	199501262025211048	AHMAD PAHRONI
15985	15816	199311202025211061	MOHAMAD NURUL FAUZI
15986	15817	199402222025211082	GUNTUR DARMAWAN
15987	15818	199404102025211080	SINGGIH AFRIADIKTI
15988	15819	199404282025211071	NURDIN
15989	15820	199502072025212086	SITI MURNAWATI
15990	15821	199405102025211068	DIKDIK EKA RAHMAYADI
15991	15822	199405282025212088	FAUZIAH
15992	15823	199406022025211114	SONI
15993	15824	199406282025211053	DIKI RIPAI ALAMSYAH
15994	15825	199502212025211056	FAJAR RAMADHAN
15995	15826	199503092025211065	REZA HAKIKI
15996	15827	199408022025211066	ABDUL AZIS SALIM
15997	15828	199408112025211072	MUHAMAD RIDWAN
15998	15829	199503202025212085	DEWI UKRAINA
15999	15830	199410092025211086	ANDRI ANRITA
16000	15831	199410122025211066	YUSUF BACHTIAR
16001	15833	199503272025211076	MUHAMMAD DINNIYATI
16002	15834	199411132025211071	DAMYATI
16003	15835	199411212025211058	AHMAD FAHMI
16004	15836	199411262025211071	ADE WAHYUDIN
16005	15837	199412202025211082	AHMAD HARYADI
16006	15838	199412212025211053	MUHAMAD KURSIDI
16007	15839	199501042025212083	ANDINIA WAHYUADI
16008	15840	199501052025211094	MOCHAMAD ARIEF MARDIANSAH
16009	15841	199501162025212075	ASTRI NURWAHYUNI
16010	15842	199505062025211062	EDY YUSUP
16011	15843	199505202025211085	MUHAMAD FARID GUMELAR
16012	15844	199506172025211065	DWI SETYO NUGROHO
16013	15845	199704252025211046	WILDAN AVISENA
16014	15846	199706192025212062	MELI HASANAH
16015	15847	199507062025212087	ASRI EKA JULIANTI
16016	15848	199507192025211080	ARIF EGIE FAHROJHI
16017	15854	199512042025212087	TRI ASTUTI
16018	15849	199508162025211117	AHMAD ANDI SUBANDI
16019	15850	199510302025212080	MERRIN OCTAVIANY
16020	15851	199705312025212057	RIZKY AMELIA
16021	15852	199511122025211065	ACHMAD BAIHAKI
16022	15853	199511192025211065	AJI DARMAWAN
16023	15855	199512112025212088	SITI WINTARSIH
16024	15856	199601202025211049	DEDI NURHAYADI
16025	15857	199602022025211090	ILHAM RAMADAN
16026	15858	199602102025211045	RAMDANI
16027	15874	199611252025211081	SUMARNA
16028	15859	199603012025212080	NENENG KURNIASIH
16029	15860	199603082025211075	SOLIHIN
16030	15861	199604092025211057	SURYADI
16031	15862	199704252025211049	MUHAMAD ADI NUROCHMAN
16032	15863	199605042025211095	ROBI CAHYADI
16033	15864	199605212025212058	SITI NUFUS ISTIKOMAH
16034	15865	199606092025211044	SYARIF HIDAYAT
16035	15866	199608102025211145	EDI SUPRIADI
16036	15867	199609042025212083	RATU ARINDA NURSYIFA
16037	15868	199705292025211080	SYAHRUL AMAMI
16038	15869	199609232025211062	IKRAM RIADHI
16039	15870	199610082025211068	DHIKA KAMESWARA
16040	15871	199610102025211129	NANDA ALPIAN
16041	15872	199610102025212144	SULTONIYAH
16042	15873	199610242025211068	EMIR MUHAMMAD ASYAFIRA
16043	15875	199702122025212082	SRI AWALIA AGUSTIN
16044	15876	199707192025211051	WAHYU ABIYOTO
16045	15877	199707302025211041	DEDEN FUAD MUZAROVIC
16046	15878	199709102025211056	MUHAMAD YOGA AL ANSORI
16047	15879	199708112025212061	MARISA SONNIA SAPUTRI
16048	16881	198612062025211137	EKA PRIYATNA
16049	15880	199709032025211052	MUHAMAD SOPIAN
16050	15881	199709212025212077	NINING SUPRIYANTI
16051	15882	199709292025211089	AHMAD NULHAKIM
16052	15883	199710222025211047	MUHAMAD KIRGIS OKTARIAN
16053	15894	199810112025211045	ADHITYA DEDEN BAEHAQI
16054	15884	199710232025211052	KHAERUL HUDA
16055	15885	199712102025212041	SITI NUR FADHILAH SABANAH
16056	15886	199803222025211067	MUFHID MUZAKKY
16057	15887	199804072025211041	DIKI ADRIANSYAH
16058	15888	199805262025211054	MUHAMAD ATHARIQ SUHERMAN
16059	15902	199906272025211043	AHMAD ABDUL AZIZ RIPAI
16060	15889	199808202025211063	RUSLI AGUSMAN NUGRAHA
16061	15890	199807232025211052	RIZAL MANTO FANNI
16062	15891	199809072025211028	M. SEPTIADI
16063	15892	199809232025211053	AHMAD MUHENDI
16064	15893	199903282025211034	ALDO MARDIANSYAH
16065	15895	199906202025211039	ILHAM ALMAULUDI
16066	15896	199810292025211045	DIAZ VIERY AZTIZA
16067	15897	199906222025212054	ZAKIYATUL MUNA
16068	15898	199811112025212084	NOVIYANTI SAFITRI
16069	15899	199901072025211048	ANDIKA ZAMZAMI RAMADHAN
16070	15900	199906282025211044	MUHAMMAD HASBY FAUZI
16071	15901	199904202025211047	FIKRI TAUFIKURROHMAN
16072	15904	199909122025211024	TURMUJI
16073	15905	199910042025211027	TITAN PURBA ANGGARA
16074	15906	199910262025211043	ARDAN GILANG PERMANA
16075	15907	200001042025211036	MUHAMAD ABDULLATIP
16076	15908	200002252025211031	SULTHAN NAUFAL
16077	15909	200001042025212045	DIAN LESTARI
16078	15910	200002122025211040	WAHYU GUNAWAN
16079	15911	200004252025211049	ANDRI YANTO
16080	15912	200006032025211031	MUHAMMAD RANGGA JUNIOR G
16081	15913	200008062025212021	ANNISYA ZAHWA FARADILLA
16082	15914	200011162025211036	MARTIN ABRAHAM YASIER
16083	15915	200101102025211029	AHMAD KHORIZI
16084	15916	200410042025211004	AHMAD SONHAJI
16085	15917	200409092025211006	NURHIDAYAT
16086	15918	200102162025211011	IKBAL
16087	15919	200103032025211022	ACHMAD ALBI
16088	15920	200401132025211003	RADIT PIRMANSYAH
16089	15921	200311142025211002	MUHAMAD ABDUL FIKAR SABIT
16090	15922	200105152025211015	WAWAN SETIAWAN
16091	15923	200311062025211002	SYAHRUL ARYA RAMADHAN
16092	15924	200105152025211032	DEDE IKHSAN FAHREZI
16093	15925	200306132025211011	DHIKI KURNIAWAN
16094	15926	200107022025212020	SYIFAURROHMAH
16095	15927	200108272025212015	MIA MURTAFIAH
16096	15928	200303132025211014	ADITYA YUDHA PERMANA
16097	15930	200210192025211004	TEGAR DENI PRATAMA
16098	15931	200207282025212014	ISAURA ZAHRATUSSITA
16099	15932	200207222025211013	ALDI FAHRIZA ARRAHMAN
16100	15933	200111222025211008	DZIKRI SYAHRUL RAMADHAN
16101	16312	198909222025211095	HERIYANTO
16102	15934	200111302025212019	TARISA LAYLA RAHMADIAN
16103	15935	200204242025211016	MUHAMAD APJAN ANDREAN
16104	15936	200112132025211020	ZUL FITRI ADITYA
16105	15937	200204032025211027	RICKY AFRIYOGI LIZARDI
16106	15938	200203222025211015	RIAN HIDAYAT
16107	15940	198608232025211074	AHMAD ALYANI
16108	15941	197103292025211008	SYAMSUDIN
16109	15942	198703072025211077	KARIS
16110	15943	196912292025211016	YUDA LESMANA
16111	15944	196912302025211025	KUSYANTO
16112	15945	199109182025211045	DEDE ARIS SUNANDAR
16113	15946	197512132025211051	LISTON SAKKALONG
16114	15947	197511072025211038	BAGUS RIO ADIUTAMA
16115	15948	197811092025211057	MAJAT
16116	15949	198701122025211094	HERI LATIF
16117	16418	199307052025211123	NURDIANSYAH HERNAWAN
16118	15950	197606182025211041	SARNATA SURYA
16119	15951	198811192025211073	OCIP
16120	15952	200011192025211017	SIDIK
16121	15953	199201272025211063	SEPTIAN NUR MUTTAQIN
16122	15954	198009032025211080	SUKANTA
16123	15955	199010072025211112	OYAT
16124	15956	199512142025211085	DIMAS IRIANSYAH
16125	15957	199707302025211051	ARIEF BUDIARTO
16126	15958	199402252025211077	SUZAIMI IFNUDDIN
16127	15959	199411022025211066	SUHANDA
16128	15971	199806062025211030	ENCUN SUNJAYA
16129	15960	199212262025211056	TATA SUHARTA
16130	15961	198406122025211098	MADRONI
16131	15962	198804152025211114	SUPENDI
16132	15963	200011162025211031	AZIS SUSENO
16133	15964	199504042025211072	MUHAMAD SOPIAN
16134	16012	199106242025212064	BELLY ADHIA SALSABILLA
16135	16013	199009272025212082	PRAPTI DWI LESTARI
16136	16014	199009252025212096	ULFI RAHAYU
16137	16015	198702272025211089	BUJI MAHATHIR
16138	16016	198611162025211074	MAS AHMAD RIFKI PRATAMA
16139	16017	198508162025211078	AGUS TAHRI
16140	15965	197709052025211062	KANTA
16141	15966	199206272025211082	ADITYA FERDIANSYAH
16142	15967	199103122025211102	ENDANG SAPUTRA
16143	15968	199509052025211063	SUPANDI
16144	15969	199407292025211049	PUJI JULIANSYAH RAHAYU
16145	16018	198005052025211178	DUDI HOLIDI
16146	16019	197908072025211054	NUR IMAN FIRDAUS
16147	15972	198103302025211043	RONI ABDUL HADI
16148	15973	197408102025211072	UDI
16149	15974	197805052025211116	EBI SYARIF
16150	15975	197608102025211042	DARMAWAN
16151	15976	200304172025211004	LASMANA PUTRA
16152	15977	199209252025211074	RADI MAULANA
16153	15978	199403192025211082	ANDA SUHANDA
16154	15979	198509262025211054	EKA ARDIANA
16155	15980	197507012025211063	MARSUDIN
16156	15981	197902042025211045	HENDRIANI
16157	15982	199011092025211096	ANGGA NENDI SAPUTRA
16158	15983	199302262025211085	LUTFHI HARIRI
16159	15984	199408302025211087	ALAN MAULANA
16160	15985	199707302025211048	AHMAD HAERULLOH
16161	15986	199706232025211055	DIMAS YUSTIA
16162	15987	199407082025212075	VERA DWI YULIANTI
16163	15988	199604202025211060	PRINGGO DIGDO
16164	15989	199412022025212076	SITI NURHAYATI
16165	15990	199312202025212092	SELAWATI
16166	15991	199112272025211077	EKA MAULANA
16167	15992	199111152025211096	ACHMAD BILLY WINDIAGIRI
16168	15993	199109112025211068	ALAN FIRMANSYAH
16169	15994	199007012025211086	SAMSUL HIDAYAT
16170	15995	198903202025211093	RANGGA MAULANA FADILAH
16171	15996	198811052025211096	DENI HAMSADI
16172	15997	198501072025211067	KARNO
16173	15998	199801182025211028	MOHAMMAD ASRUL RAMADHAN
16174	15999	199710152025212085	YOLA NANDA SARI
16175	16000	199103272025211088	RIAN ANDRIAN
16176	16001	198706082025211091	ILHAMSYAH
16177	16020	197804042025211054	AHMAD RIDWAN
16178	16002	200311282025212006	NOVIANTI MARCHI OROH
16179	16003	199801092025211064	RAMADHAN ANGGA PRAYOGA
16180	16004	199403192025211072	ILHAMULLAH
16181	16005	198808062025212077	ROSIANA AGUS SAPUTRI
16182	16006	199206072025211094	AHMAD SYAEFULLAH
16183	16007	197507072025211053	ADI SURYADI
16184	16008	197410092025212015	ETI SUPRIATI
16185	16009	199409142025212086	ARNI ANDIRA SEPTIYANTI
16186	16010	199311042025211076	MOCH. IRWAN BAWAZHIR
16187	16011	199309152025211057	ILHAM RHAMDANI
16188	16022	199306172025212083	NOVIANTI
16189	16023	197709092025212025	SUSILAWATI
16190	16024	199111072025211108	ANTON NURARIANSAH
16191	16025	199112102025211101	ARIF HIDAYAT
16192	16026	199303062025211072	HERWINSYAH
16193	16027	199611252025212079	ARRUM NOVALGINA
16194	16028	199707022025212078	YETTI ALVIANA NURCAHYA
16195	16029	197802272025211031	HAERUL MUSLIM
16196	16030	197807222025211045	PIAT RUSDIANA
16197	16031	199107152025211109	WISNU ARIS
16198	16032	199111122025211113	ALFAN NOFRIANSYAH
16199	16033	199007212025211089	DONNY ARDIANSYAH
16200	16034	199111022025211080	MAHESA ANAS
16201	16035	198507152025211119	PEGI RINGGANA
16202	16036	199002282025211073	NIKO FATUROHMAN
16203	16037	197909132025211053	HENDRA APRIANSYAH
16204	16038	198311182025212036	LINDA TRISNAWULAN
16205	16039	199105042025211107	AKHMAD FURQON HASAN
16206	16040	197906212025211053	RUSDIANTO
16207	16041	199502062025212072	ELSA FRANSISKA AMALIA
16208	16042	197901212025211043	MUHAMAD HAMJAH
16209	16043	198210032025211074	ENDANG YULIANA
16210	16044	198803152025211105	RIKI MARHAN
16211	16045	197806112025211058	TETEN SUTENDI
16212	16046	198301012025211172	HELMI
16213	16047	198005312025211043	ENDAR YULI PURWANTO
16214	16048	198101062025211072	ARI KOESBIYANTO CUCU KASUMA
16215	16049	198606202025211096	NANA SURYANA
16216	16050	198809122025211103	MUKRI KATIL UMMAH
16217	16051	198804152025211136	KOKO SATRIA NURYADIN
16218	16052	198410282025211101	YULYANA
16219	16053	198505102025211146	ROBI ADE SUGARA
16220	16054	198707192025211133	ASNAWI
16221	16055	197902282025211047	LUKMAN
16222	16056	198301032025211064	IIM IBRAHIM ER
16223	16057	198302012025211062	MUHAMAD AL YAMAN
16224	16058	197901132025211035	DEDE GUNAWAN
16225	16059	198202142025211065	RAGIL NURKHOLIS
16226	16060	198309182025211054	SANWANI
16227	16061	198305122025211080	DEDI GUNAWAN
16228	16062	198608302025211069	RIZKI RAMDANI
16229	16063	198508192025211069	AGUS SUBAGJA
16230	16064	198805252025211133	ANGGI SYAWALLUDIN
16231	16065	198609122025211073	WILLIAM MARRA SEPTA
16232	16066	198203032025211094	MANTOYA
16233	16067	197805022025211058	MUHIDIN
16234	16068	198104112025212030	NENI WIDIARTI
16235	16069	199007052025211083	ANTON
16236	16070	198608312025211071	AGUS TRIONO
16237	16071	199104232025212089	ASTI UTAMI
16238	16072	198804222025212073	NINDA FUJI SETIAWATI
16239	16073	197808242025211035	SYARIP HIDAYAT TULLOH
16240	16074	198110282025211053	AGA SUMARGA
16241	16075	197902032025212015	KOKOM KOMARIAH
16242	16076	197804072025211060	ABDUL PAKAR
16243	16077	198811122025211094	HERI
16244	16092	198904112025211089	AHMAD RANDHY
16245	16093	199206302025212096	YUNI HADIANTI
16246	16094	198712192025211076	AHMAD AWALUDIN
16247	16095	199503022025211083	AHMAD BUDIYANTO
16248	16096	197809062025211042	ROSIANDY ROSIHAN
16249	16097	198302012025211059	MUHAMAD TAUFIK
16250	16098	198305142025212049	SITI ROHMAH
16251	16099	198504092025211091	MUCHDINI BIN MULYADI
16252	16100	198707162025211075	HARDI PANJI SATRIA
16253	16101	197907222025211057	MUHAMAD YUNUS
16254	16102	197807032025211062	UMAN SUMANI
16255	16103	199511172025211086	ASARI IRAWAN
16256	16104	196904042025211028	MUHAMMAD SUBUR
16257	16105	197108292025211015	DINDIN
16258	16106	197208202025211036	AGUS MIYADI
16259	16107	198508072025211088	DEDE SUWANDI
16260	16108	199306182025211104	ZULHIYANDA NUR ROCHMAN
16261	16109	199304082025211061	TONI EKA PRASETIA
16262	16110	198004072025211063	KOSEPI
16263	16111	199610302025211067	FAHRUL HUZAENI
16264	16112	199104232025212088	DEVI APRILIAWATI
16265	16113	198507212025211100	ARMAN BADRU JAMAN
16266	16114	197106282025211017	ICHWAN SUHERWAN
16267	16115	199009022025212077	ATIKAH
16268	16116	199804122025211055	BILAL ZUL AKBAR
16269	16117	199202282025211081	RIFDATUL HISAN
16270	16118	199304052025212099	FITRY NURHAYATI
16271	16119	198808182025211159	ESA SYAIFUL ROCHMAN
16272	16120	198111232025211038	ADE WIJAYA
16273	16121	198306112025211110	RAMA SABROMALISI
16274	16122	198009262025211049	ASEP KASWANDI
16275	16123	198509232025211072	MAHMUDIN
16276	16124	198501132025211050	RIZQI DWINATA SIDIQ
16277	16125	198505062025211090	MULYADI
16278	16126	198802052025211098	FIRMAN
16279	16127	197907172025211076	KHAIRUL MUNIR
16280	16128	199104082025211107	SUTAR
16281	16129	199710062025212063	LITA AMELIA
16282	16130	198809122025211105	ABDUL HADI
16283	16131	199610032025211061	ADHYAKSA INDRAPRASABA
16284	16132	196804012025211017	AHMAD LAILANI
16285	16133	199005152025211142	FRANK YULEFNU
16286	16134	199206192025211072	M.SLAMET BUDI RAHARJO
16287	16135	199307112025211085	MUHAMAD IRPAN
16288	16136	199307272025211117	AHMAD HAIRUL HAWAJIR
16289	16137	199312032025212077	NOVI ANDRIANI
16290	16138	199401102025211086	MUHAMMAD FIKRI FAHRIALDIE
16291	16139	199402122025211062	SUHADA
16292	16140	199404282025212079	NUR AFIYAH FAUZIYYAH
16293	16141	199405052025211084	JANSEN SAPUTRA SIGALINGGING
16294	16142	199405272025211100	ADE NURMAULANA SHODIKIN
16295	16157	199507112025211074	MUHAMMAD ANDIKA BACHTIAR
16296	16158	199511142025211066	ARI PRIBADI SETYAWAN
16297	16159	199804032025211033	AFRIDAL SYAHRUL TAJRI
16298	16160	199512022025211065	AAN ANJILIR ROHMAT
16299	16161	199512162025211084	HADI RAKSA
16300	16162	199603062025211078	ZERI RIZALDI
16301	16163	199603202025211050	ADAM RIZKI PERDANA
16302	16164	199804032025212048	NADA DWI PUTRI
16303	16165	199603282025212051	NURHILMIAH
16304	16166	199604092025211054	SURYA PERMANA
16305	16167	199605272025211064	MISBAH FAUZI
16306	16168	199607212025212090	LUSIANA SARI
16307	16169	199607222025211053	DEDI SUHENDRA
16308	16170	199608112025211075	RANDY AGUSTIA PERMANA
16309	16171	199608282025211113	MUHAMAD SYAFII
16310	16172	199609192025212076	SINTA ANDRIYANI
16311	16173	199611232025211070	MUHAMMAD SHOBRUN JAMIIL
16312	16174	199704062025211062	ALFIAN FAROBI
16313	16175	199808202025211048	ROSADI
16314	16176	199707122025211039	RIZQY RAY RAKA
16315	16177	199902042025211026	MUGIA WICAKSANA
16316	16178	199909202025211049	MUHAMMAD ARIF
16317	16179	200001162025211036	KURNIA SANDI
16318	16180	200004052025211028	AEP APRIAN
16319	16181	200005262025212024	NUR MALIYAH
16320	16182	200006052025211033	FERRY MAULANA
16321	16241	197702022025211059	ENGKOS KOSWARA
16322	16242	197705052025211099	JAJA JARKASIH
16323	16243	197707302025211037	MUHAMAD ROJI
16324	16244	197711112025212021	TURWATI
16325	16245	199104152025211124	HAERUL HAYATAMI
16326	16246	199104162025211104	AHMAD SOBARI
16327	16247	199112142025211081	HERMAN
16328	16248	199112172025211082	YOFI SEPTIANSYAH
16329	16249	199203162025211084	HERU ABDULLAH
16330	16250	198206062025211118	DADANG ANHARUDIN
16331	16251	198106152025211089	ADE HERMAN
16332	16252	198505042025211107	MASBUDIN
16333	16253	197910102025211125	YULYANI
16334	16254	199010292025211067	ROJALI
16335	16255	198603162025211092	SULAEMAN
16336	16256	198811032025211091	BAHRU ROPIK
16337	16257	198712202025212092	ISTIQOMAH
16338	16258	199608042025211061	M ABDUL AZIS
16339	16259	199903172025211041	SAIRA MADANI
16340	16260	199404252025211089	ARFIATNA
16341	16261	197807152025211066	BAHARUDIN
16342	16262	200409292025211004	DIPPA ARSA LEKSANA
16343	16263	198608202025211104	AJI SUDRAJAT
16344	16264	199201272025211079	MUHAMMAD SYAHRODI
16345	16265	198807102025211142	AMINULLOH
16346	16266	197108012025211022	MAHROMI
16347	16267	197905112025211071	ENDIN
16348	16268	197212052025211035	SUPENDI
16349	16269	198707062025211106	JULI RATNA GUMELAR
16350	16270	199812232025211036	M. RIDWAN
16351	16271	197908202025211049	SUPARJO
16352	16272	199405242025211088	FADLI IBRAHIM
16353	16273	199703172025211053	HARDI SETIAWAN
16354	16274	196909262025211019	DADAN GINANJAR
16355	16275	197901222025212019	HANDAYANI
16356	16276	198503082025211113	SUMARDI
16357	16277	199903042025211038	MUHAMAD RIZKY
16358	16278	198612152025211105	AHMAD ANJAYA
16359	16279	198904072025211086	ABIT ADI SAPUTRO
16360	16280	197202142025211039	AJAT SUMIRAT
16361	16281	199510152025211080	PANJI ISTYO UTOMO
16362	16282	199001042025211059	ARI DWI SUSANTO
16363	16283	198606032025211104	ABDUL GOFUR
16364	16284	199711212025211041	ANGGI ADITYA WIJAYA
16365	16285	198410182025211067	NANANG SUDRAJAT
16366	16287	199704232025211070	AHMAD SAIFUL MILA
16367	16288	197808212025211036	BONI SABRONI
16368	16289	197907032025211074	ISMADI
16369	16290	198005072025212059	AMSIAH
16370	16291	198507122025211129	JIMI CHARTER
16371	16293	198804142025211109	MOHAMMAD RIFAN FADILLAH
16372	16294	198906132025211093	RONI
16373	16295	199204272025212086	NUR FITRI AMELIA
16374	16296	199305112025212085	NITA KIRANA
16375	16297	199406132025211100	M. SAEFULLAH ADZHO
16376	16298	199511282025212074	RENNI NOVITA
16377	16299	199604042025211092	BAMBANG
16378	16300	199710062025211051	TAUFIK HIDAYAT
16379	16301	199803192025211033	MUHAMAD REINALDI CAHYA GUMINTANG
16380	16302	200201122025211020	MUHAMAD RACHMAT WAHYUDIN
16381	16303	200204022025211012	AGUNG MUHARAM BACHTIAR
16382	16304	198005202025211091	AHMAD GINANJAR PUTRA
16383	16305	198209112025211051	ZENI DAHLAN
16384	16306	198306172025211083	TRIHONO
16385	16313	199111162025212103	NOVA DIANA MAHARANI
16386	16307	198508232025211058	ARYS MAULANASYAH
16387	16308	198606102025211180	M.HERUDIN
16388	16309	198109182025211046	AHMAD RUDI
16389	16310	198607122025211114	PARTO
16390	16311	198801242025211053	KOHARUDIN
16391	16314	199112132025211079	ADHITYA NUGRAHA
16392	16315	199208232025211101	RIFAD ZETA FATUROHMAN
16393	16316	199209272025211094	JULFAHMI MUNJIYAN
16394	16317	199312252025212098	DIAN SURYANI
16395	16324	199909302025212066	HANIFAH EKA SAPUTRI
16396	16318	199503062025211069	NUGRAHA RAHMADI
16397	16319	199606022025211084	MUHAMAD RAFI HANIFA
16398	16320	199704072025212068	NORMA RAHAYU
16399	16321	199708222025212069	AYU ARTHA SETIANINGRUM
16400	16322	199709052025211054	MUHAMAD SYAIFULOH
16401	16323	199904262025212052	KARINA DEWI WULANDARI
16402	16346	199006272025211076	MUHAMMAD TIAR RAMZY
16403	16325	200008222025212033	ALVINA DAMAYANTI
16404	16326	200204032025211017	RESNA HANIF RIZQI
16405	16327	198203132025211097	NOR HENDY
16406	16328	198604072025211078	FAIZAL APRIANTO
16407	16329	198508152025212071	RATNA NINGSIH
16408	16330	199506092025211076	CAHYO ARIE PRASETYO
16409	16331	199309182025212088	SUMARTINI
16410	16332	199305232025211074	MUHAMMAD FAISAL
16411	16333	199509102025211088	SAIFUL MILLAH
16412	16334	199305102025211099	ANDI PRANTOSO AFA
16413	16335	199602082025212063	LINDA FHITRIANI
16414	16336	196806072025212008	EDAH FARIDAH
16415	16337	198111132025211051	YANTO
16416	16338	199604162025211081	MUHAMAD ISMU AZIS
16417	16339	198307272025212061	ST SARYANI
16418	16340	198509152025211081	LUTPI ABDILAH
16419	16341	198606182025212067	AAN SOLIHAH
16420	16342	199609012025211055	ACHMAD ANDY RACHMAN
16421	16343	198803232025211109	ACHMAD MAWARDY
16422	16344	198909212025212074	WULAN INDRI HERDIANTI
16423	16345	199004132025212074	SIPA FAUJIAH
16424	16347	199106072025211085	MOHAMAD IQBAL MUTTAQIN
16425	16348	199111192025211078	HARLIAN ACKBAR
16426	16349	199608232025212074	ASTRI AGUSTIN
16427	16350	199112192025211072	MOHAMAD NANA LESMANA
16428	16351	199207202025212107	YULISTIA KARTIKA SARI
16429	16352	199301042025212064	ANNE INDRIANI
16430	16353	199307172025212121	RENNY YULITA HARISTIATI
16431	16354	199308112025211098	IBRAHIM
16432	16355	199310222025211075	MUHAMMAD IQBAL PRIYANDANI
16433	16361	199502162025212065	DIAZ MAWAR SAWITRI
16434	16356	199310282025212099	OKKY PRATIWI SUHERMAN
16435	16357	199401102025211085	REZA  ABDUL ROSYID
16436	16358	199407032025212085	SITI HAJAR YULIANA
16437	16359	199410172025211110	ABDUL HAMDI
16438	16360	199501082025212079	SITI ANNASIAH WIDIAWATI
16439	16362	199508152025212083	INDA ROSALA
16440	16363	199703252025211060	DEDI IRWANDI
16441	16364	199807042025211045	JULYANNAS RACHMADIAN KURNIA SIREGAR
16442	16365	199809052025212042	IDA  PARDILA
16443	16366	199812192025211028	ACHMAD FARRAZ HAIDAR SAM
16444	16367	200404092025212002	MUTIARA SHABINA
16445	16368	198604162025211103	MUKLIS
16446	16369	199702062025212066	MAYSAROH RAHAYU
16447	16370	198804162025211118	ACHMAD RIFAI
16448	16371	199210212025212075	RIKA NURHASANAH
16449	16372	199210232025211091	DANI PERMANA KOSWARA
16450	16373	199612262025212059	DINI HARDIYANTI
16451	16374	199706152025212077	KEMIH ADAWIYAH
16452	16375	200004232025211044	AHMAD SAEFULLOH
16453	16376	199803232025212128	TEUIS PUTRI SULFIANI
16454	16377	200006012025211034	BAYU NUR ASMAWIJAYA
16455	16378	200302092025211004	PRIA MITRA
16456	16379	199109302025212087	EGIE TRI LEGINAWATI
16457	16380	198103032025211093	AJAT SUDRAJAT
16458	16381	199711212025212061	KHILDA LAYYINATUL WIRDA
16459	16382	197506292025211023	SYAHRIL
16460	16383	198701262025211057	TUTUS DWI PRAYOGO
16461	16384	198407122025211100	BRATA MULYA DARMADI
16462	16385	196804122025211033	ROBI
16463	16386	198804222025211089	SURYADANA
16464	16387	198310282025211109	DONY AKBAR
16465	16388	200207152025211013	MUHAMMAD SOLAHUDIN
16466	16389	199410242025211058	ABDUL RAHMAN
16467	16390	196904042025211037	MAHPUD
16468	16391	197210022025211037	DIDI
16469	16392	197306162025211036	SOLIHIN
16470	16393	197401012025211073	ARIP
16471	16394	197508162025211050	SYAHYUDI
16472	16395	197604152025211058	NUSI
16473	16396	197605172025211033	MUHIDIN
16474	16397	197606102025211072	YUSUP TAJIDI
16475	16398	197702012025211054	AKMALUDIN
16476	16399	199209132025211146	HAMZAH MAULANA
16477	16400	197702152025211046	TATA
16478	16401	197801252025211031	USUP SUPRIADI
16479	16402	197804042025211084	RUSDIN
16480	16403	198003102025211101	YASIN
16481	16404	198004012025211064	AON SURYANTO
16482	16405	198108142025211081	HAERUN
16483	16406	198109272025211087	MADHATO
16484	16407	198202032025211056	SUHARDI
16485	16408	198204142025211108	AMIN SYARIFUDIN
16486	16409	198309242025212049	SITI KOMALASARI
16487	16410	198404082025211080	JUANDA
16488	16411	198412022025211072	ASEP SUPRIADI
16489	16412	198501062025212046	ICEU RATNAWATI
16490	16413	199210012025212062	DEVY ELVIYONNITA
16491	16414	198504072025211083	NANANG JUBAEDILAH
16492	16415	198505082025211131	AHMAD JAELANI
16493	16416	198506232025211071	IRFAN ILMANSYAH
16494	16417	198601112025211066	OKA SANTIKA
16495	16419	198707262025211066	PRASSETIA AMBRITA
16496	16420	198805042025212094	ANIS SETIAWATI
16497	16421	198902252025211074	FACHMI AZRAL NASIR
16498	16422	198908132025211086	AGUSTIAR
16499	16423	198909282025211063	WAHYU KOMARA
16500	16424	198910042025212138	MARSANAH
16501	16425	198912212025211046	JAMALUDIN
16502	16426	199212212025211074	BERRY CHRISTIANANDA
16503	16427	199011052025212114	SHIRLEY GEMILANG TRIRAHARJA
16504	16428	199103062025211091	MOHAMMAD AAN ANSHORULLOH
16505	16429	199106042025211110	HADIM
16506	16436	199502272025211068	SANDI FEBRIANSYAH
16507	16430	199307152025211106	REGI TRIAWAN
16508	16431	199310042025211086	NJAI
16509	16432	199311252025211073	ILHAM GUNAWAN
16510	16433	199403032025211133	MUHAMAD RAHMAT
16511	16434	199410192025211077	ADITYA KURNIAWAN
16512	16435	199502122025211092	KAUTSAR RAMADHIANSYAH
16513	16437	199505062025212067	AGNESRIANY MEYDINA
16514	16438	199505182025211082	ADI SUTISNA
16515	16439	199508022025212091	MAULIDA RESTU SALSABILA
16516	16440	199512242025212066	AJIZAH RIA DESTI
16517	16441	199602042025212082	ASRO SOLIHA
16518	16443	199701272025211070	AHMAD JALALLUDIN ALFARIZI
16519	16444	199704192025211065	EKO BUDIANTO
16520	16445	199706042025211059	AGUNG SUPRIYADI
16521	16446	199801112025212051	SARAH RAMADHANTI
16522	16447	199801212025212094	SRI RAHAYU
16523	16448	199811082025211035	FACHRI UTINA
16524	16449	199912222025211046	MUHAMMAD RAMZY YAFI
16525	16450	200401282025211004	MUHAMMAD DZAKY ZAHRAN
16526	16451	200402262025212006	ANIS MUNAWAROH
16527	16452	200408052025211005	MIFTAHUL RIZKI MUTIARA ALAM
16528	16453	198806172025211102	RUSDIANA
16529	16454	199612252025211051	MUHAMAD DENIS ANWAR SOBARI
16530	16455	199709302025212071	OLIVIA ERIKA PUTRI
16531	16456	199410052025211102	RAHMAT MARIU HAKIM
16532	16457	198703142025211081	ISMET MIKAIL ALAYUBY
16533	16458	199409072025212081	ELISA ROSIANAH
16534	16459	197505102025211074	ENWI HADI KUSUMA
16535	16460	199403122025211095	ABDUL MUJID
16536	16461	198505262025211068	AHMAD FAOZI SADILI
16537	16462	198602052025211087	FAJAR PRASETIO HADI
16538	16463	197503052025211034	OMO SETIANA
16539	16464	199203202025212082	RISMA ANJANI
16540	16465	197911072025211039	ATIB BUHORI
16541	16466	199007182025211092	ABDUL MALIK
16542	16467	200301162025211013	AHMAD PADILAH
16543	16468	198903252025211097	ATA
16544	16469	199404302025211046	AHMAD SAROJI
16545	16470	199003072025212094	LISA SILVIA
16546	16471	200011182025211014	ARYARAMDANI
16547	16472	197507202025211078	SARKUM
16548	16473	199705292025211077	AAN ANSORULLAH
16549	16474	199611022025212077	HANA PERTIWI
16550	16475	199903232025212052	RESA MARISA
16551	16476	199710062025212061	NUR AZKIAH
16552	16477	199411242025212075	BUNGA AMELIA
16553	16478	198805162025211086	MAULANA MALIK
16554	16479	199710102025211106	PUAT WALUYO
16555	16480	199904062025212046	ANGGUN KUSTIKA PURANA
16556	16481	197611192025211025	ENCEP ABU BAKAR S
16557	16482	198612292025212053	NISFATUL MA`RIFAH
16558	16483	197007252025211023	DEDE SUMARDI
16559	16484	197210072025212009	DEWI
16560	16485	198601182025211068	HARIS PRAMADITA AMINULLAH
16561	16486	197005042025211054	JUMANI DARWANDI
16562	16487	197608072025211054	H. AGUS SULAEMAN
16563	16488	199202252025211081	PARWIRA KUSUMAH
16564	16489	199207122025211097	MOCHAMMAD AZIS ARDIANUS
16565	16490	199205082025212083	RIKA RAHMAWATI MEIDA
16566	16491	198307202025211079	AHMAD NAJIB
16567	16492	198303072025211101	SYAHBUDIN
16568	16493	199411152025211080	DIDI SON HAJI
16569	16494	199307092025211098	AJI RUDI JULIANSYAH
16570	16495	198911192025211091	MOH. ANDRI ROMAWANSYAH
16571	16496	199605042025211141	ACHMAD SULAIMAN
16572	16503	199312022025211065	SHANDI FRASETRIA PUTRA
16573	16497	199902152025211034	SYAIDINA SYAYOGA
16574	16498	199510102025211125	RIFKI FUADI HANAN
16575	16499	200204292025212018	SALSABILA AINI
16576	16500	199602212025211078	ALBAR EFDAL MUNGGARAN
16577	16501	199302222025212094	NINDY FEBRIANI
16578	16504	198706292025211067	ABDUL GOPUR
16579	16505	198709052025211112	MOH DODY BUDIANA
16580	16506	198308012025211084	HENDERA
16581	16507	197909232025212035	WIWI WIYARSIH
16582	16508	198002092025211038	DONNY SUHARTONO
16583	16509	198310142025211064	ZAENAL MUTAQIN
16584	16510	198107182025211064	TEGUH PURWANTO
16585	16511	198110102025211113	MOCH FIKRI
16586	16512	198206292025211071	DAHLAN SUDAHLAN
16587	16513	198211102025211120	ANTON SUPARNO
16588	16514	198405182025211066	DENI HERIAWAN
16589	16515	198504082025211082	DEDE APRIYANTO
16590	16516	198510082025211086	EKO PRASETIYO
16591	16517	198511262025212039	EUIS NOVALITA
16592	16518	198607012025211098	IIP SARIFFUDIN
16593	16519	198702112025212072	LIA LIANA
16594	16520	198712082025211068	MOCHAMAD DESRYANTINO BAHARSYAH
16595	16521	198803152025212085	ENDANG SARI DEWI
16596	16522	198805262025212060	INTAN WULANDARI
16597	16523	198806292025211075	FAJAR FATUROHMAN
16598	16524	198809022025211075	SHENDIE ARDIANSYAH
16599	16525	198809162025211075	KUMAENI
16600	16526	198902262025211063	NULFI FEBRIANA
16601	16527	198908172025211164	FAJRIAN MAHARDIKA
16602	16528	199002092025211082	ZAEN ZULKARNAEN
16603	16529	199008112025211106	JAMHURI
16604	16531	199102142025211085	FARIS FADIA KISTI
16605	16532	199104292025211088	PRATAMA PUTRA PRILDANIEL
16606	16533	199106072025212110	NISRINA FATMAWATI
16607	16534	199109132025211087	KUSNADI
16608	16535	199204152025211094	KIKI PURWANTO
16609	16536	199206212025211073	ADE ARISANDI
16610	16537	199207242025211078	MATIN RIFAI
16611	16538	199211192025211072	MUHAMAD NAZAR
16612	16539	199302032025211062	AKHFI NURMAIZAR
16613	16540	199306252025212086	SITI HUZAIMAH ASLAMIAH BADRUDJAMAN
16614	16541	199308012025212113	INTAN RATRI AGUSTIN
16615	16542	199307202025211081	UMAR FARUKI
16616	16543	199310062025212090	RESTY FAUZIYAH OCTAVIANY
16617	16544	199312052025212068	ELISA PUSVIYANTI
16618	16545	199501072025211068	AHMAD SABRONI
16619	16546	199505242025212078	MELISA NUR AZIZAH
16620	16547	199510192025211074	ZULFIQIH AZHAR
16621	16548	199511172025211088	FAJRY KAMAL
16622	16549	199603172025211060	ERIK ERDIANSYAH
16623	16550	199604032025212081	DIAH AMANDA AYUNINGTYAS
16624	16580	198210132025211050	MUHAMAD RIZKI NOPIANTO
16625	16551	199605222025211063	RIDHO PUDJI ANUGRAHMANSYAH
16626	16552	199802162025212051	RESTI FAUZIAH
16627	16553	200002142025212046	JUAN VALENTINA LARASATI
16628	16554	200009072025211036	ALIF FIANSYAH
16629	16581	196908062025211018	YAYAT HIDAYAT
16630	16555	197803312025211032	PIPIN FIRMANUDIN
16631	16556	199205252025212137	KARUNIAWATI ASTUTI
16632	16557	198710162025211073	ASEP WAHYUDI
16633	16558	199410062025211060	FAUZI NURGUSTIAN
16634	16559	199110092025211087	MOCHAMAD RIYADI
16635	16560	199407312025212067	ISNA AFDELLA ROHMANIA
16636	16561	198903212025211061	YUSUF ARDABILI
16637	16562	198707272025211178	REZA ANDHIKA
16638	16563	198208112025212042	ADE IRAWATI
16639	16564	199010062025211087	MUHAMAD SUBHAN
16640	16565	199212022025211094	AMIRUDIN
16641	16566	199305032025212100	DANTI DWI SUNDARI
16642	16567	199305142025212089	RATNA EKAWATI
16643	16568	199310142025212070	MUTHMAINNAH NUR SYARIEF
16644	16569	199312102025212085	AFIKAH ZASWANI
16645	16570	199401062025212084	INDAH DWI TIRTA
16646	16571	199412022025212078	MASWATUN ROJATUJUHRO
16647	16572	199512262025212061	DEWI YUNITASARI
16648	16573	199602052025211071	FAZRIAN RAMADHAN
16649	16574	199605262025212085	IDA FARIDA
16650	16575	199609032025212083	EUIS SEPTIYANI
16651	16576	199806082025211048	ADE KURNIAWAN
16652	16577	200008222025211034	ELRYANNO FAUZAN
16653	16578	199406262025212104	RESTIAWATI
16654	16579	197807082025211047	ANDI SUHANDI
16655	16583	198011112025211086	HERTA
16656	16584	199807212025211059	CAHYA NUGRAHA
16657	16585	196907062025211040	SAGIMUN EDIYANTO
16658	16586	197009032025211031	MUHAMAD JEN
16659	16587	197212282025211025	NANA KARTA LESMANA
16660	16728	196911242025211012	ZAINI B.BASIR
16661	16588	197508112025211031	SAHANDI
16662	16589	197903102025212038	LINA SISWANTI
16663	16590	198011072025211051	EMAN SUHERMAN
16664	16591	199905162025211036	DANDI GUNAWAN
16665	16592	198208212025211070	ABDUL QODIR ZAELANI
16666	16593	198209122025211065	TAUFIK NUGRAHA
16667	16594	198212122025211126	AKHMAD NAWAWI
16668	16595	198303292025212044	SITI ANDRIANI
16669	16596	198412032025211048	ACHMAD ISMET ISKANDAR
16670	16597	198508102025211097	ANDRI KUSUMA
16671	16608	198203142025211094	DEDEN
16672	16598	198602022025211154	HADI WAHYUDI
16673	16599	198612252025212102	FAOJAH
16674	16600	198703312025211062	KOKO KODARYANSYAH
16675	16601	199007192025212066	NENENG YUSNIA
16676	16602	199202012025211106	RUDI
16677	16603	199206152025211076	FADILLAH
16678	16604	199308022025211098	MOCHAMAD FIRMAWAN BARKAH
16679	16605	199311252025211088	ANGGA ROMANSYAH
16680	16606	199405082025212088	AYUNINGTYAS FAJARINI
16681	16607	199411232025212066	IMAS LISTIANY
16682	16609	198103022025211095	AMIRUDIN
16683	16610	197805052025212053	YUYUN SUTIKA
16684	16611	198705132025211091	RAVINDRA
16685	16612	198911292025211087	REZA KHAMAL HARIS
16686	16613	199408242025212082	ANGGITA PUTRI MAULIA MARISKHA
16687	16614	198206022025211089	DIDI MIHARJA
16688	16615	197409142025211030	SUROTO
16689	16616	197207022025211026	RIJANTO
16690	16617	197305062025211033	KARTA
16691	16618	197405022025211041	MAHFUDIN
16692	16619	197407092025212015	SOLIHAT
16693	16620	197508152025211065	RAIS
16694	16621	197702162025211035	RAHMAN KURNIAWAN
16695	16622	198011202025211068	SAIRI
16696	16623	198106142025211084	IDRIS APANDI
16697	17012	198607242025211073	ARBI
16698	16624	198207122025212048	USNAH WATI
16699	16625	198305242025212038	TITA HERYANY
16700	16626	198307182025211087	MULYADI
16701	16627	198901032025211075	IMAM MUHAMMAD IQBAL
16702	16628	198903292025211072	AHMAD TOHIRUS SHOBIRIN
16703	16629	198907092025211110	SUHAJI
16704	16630	199002192025212079	DWI TRISTIANTI
16705	16631	199103242025212071	LISTIANTI
16706	16632	199306232025211091	ARDI GUNAWAN
16707	16643	200006092025211037	NASRULLAH JAMALUDDIN
16708	16633	199311202025211063	IQBAL FANSYURI
16709	16634	199603092025212065	TIYANTI INSANI
16710	16635	199704092025211049	IAN RIANSYAH
16711	16636	199908272025211056	ANDIKA FADJRIE SALAM
16712	16644	199012122025211158	MUHAMAD SARI PUDIN
16713	16637	199909112025212058	SALSABIILAA
16714	16638	200003192025212046	INDAH MARYATI
16715	16639	200011202025211033	ADITYA LAKSANA
16716	16640	200103182025212029	DINDA NURSIYAH
16717	16641	198007302025211049	AHMAD SYARIFUDIN
16718	16642	199508222025211086	GUSTIYANA
16719	16645	196907082025211029	RAGANDI PERMANA
16720	16646	197802062025211041	YAYANG WISNU HARTOYO
16721	16647	197809202025211052	BUDDY ISKANDAR
16722	16648	197907042025211065	ROBI
16723	16706	198603012025211099	DADAN SUPRIYADI
16724	16649	197908012025211066	AHMAD ZULKARNAEN
16725	16650	197911042025211059	SUHERMAN
16726	16651	197911302025211039	RIZAL
16727	16652	198104192025211047	PAYUMI
16728	16678	199406032025211104	ERWAN ADITIA
16729	16653	198506032025212059	MARIA ULFA
16730	16654	198506302025211073	SUPRIYADI
16731	16655	198804212025211097	AHMAD SYAHRUDDIN ALHAITAMI SUPRIADI
16732	16656	199110242025211076	OKI FIRMANSYAH
16733	16662	198012242025211045	DEDI SANTOSO
16734	16657	199110262025211081	YOGA KUSUMA WARDHANA
16735	16658	199201232025211069	ADE IRIYANTO
16736	16659	199205092025211090	MALIK IBRAHIM
16737	16660	199811072025211054	DIKA FERMANA
16738	16661	199602092025211114	WAHDI
16739	16663	198102052025211068	RUKMANTA
16740	16664	198503162025211089	DALI
16741	16665	198606182025211081	TONI
16742	16666	199106232025211089	SOBARI
16743	16667	197208272025211035	BAHRUDIN
16744	16668	197209252025211033	SUMINTA
16745	16669	199001182025211069	EDI RIYANA
16746	16670	197304102025212030	SITI RIPAH
16747	16671	197605052025212031	ENOK KARTIKA
16748	16672	197704212025211062	MUHAMAD NUR
16749	16673	197805012025211063	RUSMINTA
16750	16674	197903122025211053	HELI WIJAYA
16751	16675	198005232025211051	KHAIDIR
16752	16676	199110122025212099	REGINA SILVIYANTI
16753	16677	199111162025211079	ANDRI HERMAWAN
16754	16679	199504032025212086	RIKA ARYANTI
16755	16680	199507012025212089	ANDRIANI TRI CAHYANI
16756	16681	199511162025211074	KALLEH NOVIT
16757	16682	199711252025211068	SOFHAL JAMIL
16758	16693	198403142025212059	KUS MERDIANA SARI
16759	16683	200111142025211012	ALDI HIDAYAT
16760	16684	200112102025211011	MUHAMAD RIFKY
16761	16685	200411162025211002	SUFRI SUDENTA
16762	16686	197604052025211089	RUDI HARTONO
16763	16687	198007252025211076	DENI SETIADI
16764	16688	199804062025211041	NANDA HABIBI BAGASWARA
16765	16689	200203082025211020	ARDI SETIARDI
16766	16690	197912062025211056	ENDANG SURYANA
16767	16691	197212082025211035	JAMALUDIN
16768	16692	198202262025211059	ZICO FIRMANSYAH
16769	16694	199601182025212076	DIAN PRATIWI SETYA WAHYUNI
16770	16695	196802252025211014	IWAN
16771	16696	196810112025211018	JAYA SUKARNA
16772	16697	196903022025211032	DIDI MAHPUDI
16773	16698	197204282025211023	UNANG KUSTIAWAN
16774	16699	197408202025211025	ANDY SUHANDI
16775	16700	197606072025212031	YATI KUSMIATI
16776	16701	197705082025211048	IWAN
16777	16702	198209172025211088	MUHAMMAD NURDIN
16778	16703	198401062025211059	MUHAMMAD SHOLEH
16779	16704	198408282025211097	ADHY FIRMANSYAH
16780	16705	198503122025211095	AGUS KURNIAWAN
16781	16707	198710022025211076	TEDY HASWADI
16782	16708	198802292025212064	CHUNURIYAH
16783	16709	198810062025211065	AHMAD MAULANA RUSNADI
16784	16710	199002132025211071	MOCHAMMED FATHIER ALIEF
16785	16711	199202122025211106	HABIBI
16786	16712	199208212025212093	NINA SETIYAWATI
16787	16713	199210092025211107	ADI ROSMANSYAH
16788	16714	199211152025212094	ANNISA DIAN PERTIWI
16789	16715	199304102025211113	ZAENAL MUTAQIN
16790	16716	199402062025212047	SHIVA FAUJIAH
16791	16717	199410262025211077	HUSEN
16792	16718	199907042025211047	ANDIKA WILAYUDHA
16793	16719	200103312025212024	SHELVIA WAHYUDI
16794	16720	200106182025211020	MAULANA AKBAR
16795	16721	197202092025211037	AHMAD SUDARJAT
16796	16722	197710142025211033	AKHMAD WAHYUDIN
16797	16723	197304012025211040	RUDY ARIES BHAYU
16798	16724	198707132025211103	RACHMAT MUTTAQIN
16799	16725	197608102025211064	SAHRUL IMAN
16800	16726	200306222025212003	SYIFA ALYA JUNIAR
16801	16727	198805072025211114	KHOLIL
16802	16729	197207282025211017	SUHAEMI
16803	16730	198808052025212090	ANA NOVIANA
16804	16731	197706072025211060	IBNU SUNAN MAULANA MALIK IBROHIM
16805	16732	197910172025211046	KHAETAMI
16806	16733	198002272025211045	KAMDANI
16807	16769	199312222025211076	DIAN ANDIKA DESRIANA
16808	16734	198207122025211100	RAMLI
16809	16735	198502062025211073	AANG HADIANSYAH
16810	16736	198508172025211154	JONI
16811	16737	198607152025211135	BAKA B KALYUBI
16812	16738	198608072025211098	SARJA
16813	16739	198701142025211075	JUAN KOSASIH
16814	16740	198905212025211085	SAEFUL MILAH
16815	16741	199101202025211092	SANUN
16816	16742	199103132025211175	SARMAN
16817	16743	199105152025211106	ARIS MUNANDAR
16818	16744	199307202025211080	AHMAD MUHARAM
16819	16745	199308052025212090	LIA AGUSTINA
16820	16746	199308302025211088	AKLANI
16821	16747	199505192025211070	AAN SUMARNA
16822	16748	199606182025211075	AHMAD FERI SOLIHIN
16823	16749	199703052025212063	NOVIANA ARI RAHAYU
16824	16750	199809172025211053	LANI ENDANG
16825	16751	199902082025212032	YULIANTI SYAHRUDIN
16826	16752	199904122025211045	BASOPI
16827	16753	200005122025212047	NENGSIH
16828	16754	200010242025212028	AGRIPPINA INGRID PUTRISARI
16829	16755	197510022025211030	HAMBALI
16830	16756	197507032025211055	SUHAEDI
16831	16757	196909272025211023	SUPARMAN
16832	16758	197005152025211043	CECEP
16833	16759	198206092025211069	BANDI
16834	16760	198404062025211094	DIDI
16835	16761	198611112025211126	SUPENDI
16836	16762	198804012025212089	SITI SUHARTINI
16837	16763	198907052025211118	TOPIK KILAH
16838	16764	198911012025211082	ROBI ERMAWAN
16839	16765	199106302025212069	HERLIAWATI
16840	16766	199110202025212095	IKA NURMELIAWATI
16841	16767	199206192025212104	IRMA YUNIA
16842	16768	199305122025211100	AHMAD RIFAI RESA
16843	16770	199504142025211093	RIZKI APRI JUANA
16844	16771	200101122025212045	SERLI MARSELINA
16845	16772	200306142025212009	TAMIMATUL HASANAH
16846	16773	200104162025212030	DINI FADILAH
16847	16774	199103012025212076	RENI ERMAWATI
16848	16775	199311082025211107	KARIM
16849	16801	197308282025211046	AHYANI AGUS
16850	16776	199908092025211051	RANGGA
16851	16777	198602242025212058	IDES PEBRIYANTI
16852	16778	197101012025211100	AHMAD BAI
16853	16779	198207172025211141	ADIL
16854	16780	198305152025211085	PAHYUDIN
16855	16781	198405252025211110	SAMSURUDIN
16856	16782	198501042025211096	SYAEFFUDIN
16857	16783	198804142025212084	DESTA PUSPITASARI
16858	16784	198807202025211152	AZIS
16859	16785	198904172025211126	ASEP
16860	16786	199009212025211102	ISEP SUSPANDI
16861	16787	199009262025211062	ERIS HADI SYAHRANI
16862	16788	199105182025211114	MUHAMAD BENY BURHANUDIN
16863	16789	199301282025212062	HANIFAH RESTU ANJANI
16864	16790	199503042025211094	SANTANA
16865	16817	199708012025211063	AJI FAJAR DEWANTARA
16866	16791	197711052025211030	SARUDIN
16867	16792	198105142025211103	MUHAMAD SURYADI
16868	16793	197103082025212011	ENI NURAENI
16869	16794	199609222025211054	REY ZIYA RAHMAN
16870	16795	199503132025212094	KONITA LUTFIAH
16871	16796	198810042025211093	JUMANTA
16872	16797	196808172025212018	GUSNAWATI
16873	16798	196904302025211016	DEDI HAERUDIN
16874	16799	197106202025211025	URI
16875	16800	197211022025212012	TITIN SARTINAH
16876	16802	197505122025211071	OPIH
16877	16803	197505252025212025	YENI SUSILAWATI
16878	16804	197508062025211052	MAMUN
16879	16805	197705132025211048	SATRIA
16880	16806	197902112025212027	HAMIDAH
16881	16807	198202272025212041	NENENG MULYANAH
16882	16808	198607252025211066	ABDULLAH
16883	16809	198701092025211083	CHEPY JANUAR SAPUTRA
16884	16810	198704102025212085	RESTI NARULITA
16885	16811	199102102025211101	HERI SETIAWAN
16886	16812	199209282025211089	MUHAMAD YUHDI PRADANA
16887	16813	199303092025212108	FATIMAH RAHMAWATI
16888	16814	199307062025211069	MUHAMMAD RENDY MARANTIKA
16889	16815	199407272025212097	NIA RAHAYU
16890	16816	199508232025211062	AGUS ISKANDAR YUSUP
16891	16818	199802212025212074	ATIKA SARI
16892	16819	199811152025211049	MOCHAMAD EDI SYAIRIL ANWAR
16893	16820	199906252025211045	MOCHAMAD RAFLI ADIYANSYAH
16894	16821	200105242025212034	SUSI MARSELA
16895	16822	197206032025211041	SARONI
16896	16823	197806052025211102	AOS
16897	16824	198609122025212064	JAMILAH
16898	16825	199108142025212093	ANIS CHOIRONNISA HERMANTO
16899	16826	198309242025211063	AZWAR HANNAS
16900	16827	198207232025211055	HUMENI
16901	16828	198811242025211069	DYCHA CASANOVA
16902	16829	199904102025212057	ERLINA MAESITA
16903	16830	197807012025211134	RUHI APANDI
16904	16831	198104112025211066	PAHRUDIN
16905	16832	198108082025211088	SAJIDIN
16906	16833	198307072025212050	TATU ZULFAH
16907	16834	198312172025212043	SITI RAKHMAWATI
16908	16835	198406022025211100	ENDI SUHENDI
16909	16836	198506052025212074	EVI NURUL HAYATI
16910	16837	198812172025211080	HAPIDZ MUHAFIDIN
16911	16838	199105302025211088	IMAM BUCHORI
16912	16839	199408022025212087	RUKIYAH
16913	16840	199804072025211055	NUR DIKI ANGGA SAPUTRA
16914	16841	199812142025212057	DEWI MELYANASARI
16915	16842	200001122025211037	YUSRIL IHJA FITRIANA
16916	16843	200304212025212007	DILA KARMILA
16917	16844	199005092025211094	MUHAMAD SUJAI
16918	16845	198804102025212097	BASRIAH
16919	16846	199508172025211079	AGUS MAHARDIKA
16920	16847	198206212025211089	UNIN SUHAWIJAYA
16921	16848	199207012025211091	MUHAMAD RIYANTO
16922	16849	196811132025211007	NURASIN BIN H. UMAR
16923	16850	197307162025211036	SAPUTRA
16924	16851	198212192025211058	RAJAN
16925	16852	198811202025211091	AHMAD FIKRY ZUL AZIEZ
16926	16853	198904102025211140	SUTRISNO WIDIYANTO
16927	16859	197106132025211034	DARMAN
16928	16854	199001102025211082	GANJAR MAULANA
16929	16855	199009102025211136	RUDI YANTO
16930	16856	197904252025211068	MARJUKI
16931	16857	197302172025211016	NAWAWI
16932	16858	199703162025212075	SILVA AYU LESTARI
16933	16860	197110142025212003	EMPIT KUSNIAWATI
16934	16861	197111252025211019	MADI
16935	16862	197205032025212019	OMAS MASPUPAH
16936	16863	197305042025211057	RUSMAN
16937	16864	197502092025211042	SURYADI
16938	16865	197508142025211071	NURDIN
16939	16866	197605302025211022	ENDING SURYADI
16940	16867	197607012025211083	ANDAN
16941	16868	197608072025212017	SAADAH
16942	16869	197612272025211032	MULYADI
16943	16870	197612302025211027	MANGSUR FIRMANSYAH
16944	16871	197906112025211044	JOHAN SETIAWAN
16945	16872	197908052025211072	SUKANDI
16946	16873	197908282025211085	IMAM SYAFII
16947	16874	198110082025211087	ASMAN
16948	16875	198111222025211061	KOSASIH
16949	16876	198206132025211073	AHMAD SUBENDI
16950	16877	198210042025211054	NANA KOMARA
16951	16878	198305122025211073	MUHAMAD ANUN
16952	16879	198411012025211065	ABDUL ROPIK
16953	16882	198711062025212070	MARAHTUN SOLEHA
16954	16883	198904212025211078	RAHMAT RAMDANI
16955	16884	199108052025211095	AHMAD KOMARUDIN
16956	16885	199112212025211079	AGUS
16957	16886	199208122025211103	YOGA AGUSTIAN PRATAMA HIDAYAT
16958	16887	199304092025211090	RIANSYAH PRATAMA PUTRA
16959	16888	199608022025212062	FITRI AYU RAHMAWATI
16960	16889	199608152025211042	MOCH. HARIS KOESWARA
16961	16890	199701072025211093	ROHMAN
16962	16891	199701102025211067	LUBIS KURNIAWAN
16963	16892	199712292025211049	HERDIANSYAH RUCKMANA
16964	16893	199808052025212065	VIENA BALQIES
16965	16894	200204102025211012	FAHMI ALAMSYAH
16966	16895	197709162025211055	MAHMUDIN
16967	16896	198012192025211068	MARZUKI BIN MARSIN
16968	16897	198205112025211091	SAIDIN
16969	16898	197209202025211020	NASAN
16970	16899	197003142025211018	SUHENDRA
16971	16900	196903132025211015	ANGGI AHMAD HIDAYAT
16972	16901	197912252025212043	NURHAENY
16973	17185	197807272025212041	LELIYAH
16974	16902	197802012025211066	AHMAD KURTUBI
16975	16903	199602142025211043	MUHAMAD AZIZ MUBARAK
16976	16904	198401132025212028	NANIN IRYANI. S
16977	16905	197812072025211033	SUGANDA
16978	16906	196802052025211026	UJANG
16979	16907	198302062025212042	TARMAH WIDIA NINGSIH
16980	16908	197908072025211056	ARIEF HIDAYAT
16981	16909	198307072025211071	FAKHRUROJI
16982	16910	199408182025212077	KARMILA DEWI
16983	16911	199502262025212107	MIFTAHUL JANAH
16984	16912	199602222025211047	DONI ANDIKA DARMAWAN
16985	16913	199612312025211066	SARDI WINATA
16986	16914	198603032025212063	METI
16987	16915	198703102025212067	WARDATUL HAYAT
16988	16916	198809102025211071	QOMARUDIN
16989	16917	199003222025211049	DADING
16990	16918	199008132025211135	SULAEMAN
16991	16919	199203042025212125	EMILIA
16992	16920	199208142025211149	ASEP SARIPUDIN LUBIS
16993	16921	199407122025212068	NUR INTAN HUSAENI
16994	16922	199301052025212101	NURASIAH
16995	16923	200009122025211056	ANGGA TRI MAULANA
16996	16924	197606072025211043	MASRUDIN
16997	16925	199511062025211057	MUHAMAD ITAN RUSTANDI
16998	16926	196712162025211002	SUWARDI
16999	16927	197301202025211027	EFFENDI SUDARNO
17000	16928	199603042025212079	EKA FITRI WINDAYU
17001	16929	197812012025211076	AHMAD HP
17002	16930	197906012025211101	JAJANG HENDRA
17003	16931	198501052025211109	PEPEN SUPENI
17004	16932	199901082025211031	ADE KURNIAWAN
17005	16933	198511212025211071	SARIPUDIN
17006	16934	199911042025212046	RATIH DARMAWATI
17007	16935	200004102025211027	FIKRI RIZQIANANDA
17008	16936	200207012025211004	HERU PRASETYO
17010	16938	198810152025211118	BACHRUL ARIPIN
17011	16939	199603022025212067	IDA FARIDATUL FAUZIAH
17012	16940	199803232025212045	NOPIANI
17013	16941	198304042025212062	WIWI SULASTRI
17014	16942	198405202025211098	EDWAN DARMAWAN
17015	16943	197312012025211037	SLAMET
17016	16944	199105052025211145	MOCH SOFYAN
17017	16945	196810142025211010	ERKANDA SANI
17018	16946	197207052025211057	MOCHAMAD SUBADRI
17019	16947	198103062025211088	SUHENDRA
17020	16948	198203112025212044	RENI INDAH LUKITANIA
17021	16949	198208272025211055	YUDI RAHMAT NUGRAHA
17022	16950	198709302025211066	MOCHAMAD MUTTAQIEN
17023	16951	198807172025212108	YULI HANDAYANI
17024	16952	198907232025211089	JOKO HERMANTO
17025	16953	198907252025211082	INDRA LUKMANA
17026	16954	199006222025211082	AHMAD SUHENDI
17027	16955	199201022025211097	ADE SUMARNA
17028	16956	199204232025212061	RATIH KURNIATI PUTRI
17029	16957	199302122025212119	IKA ROIHATUL ZANAH
17030	16958	199310182025212069	DEVI NURMILA
17031	16965	199610102025211103	RUBI NUR ABAS
17032	16959	199402282025211065	SUPIAN
17033	16960	199503272025212051	PUTRI INDAH SARI
17034	16961	199607152025212072	FIKA YULIANI SAPUTRA
17035	16962	199709222025212068	SITI DWI RACHMAH
17036	16963	199710202025211068	ACHMAD SOPIAN AMILUDIN
17037	16964	200212062025212007	NURAIDA FITRIA
17038	16966	199111072025211079	ARDI WIRANATA
17039	16967	199510022025211103	HERU RULLIYANTO
17040	16968	199003042025211084	KHAERUL IHYA
17041	16969	198310132025212036	NUHYATUL MALIYAH
17042	16970	198912192025211087	RADEN MUHAMAD HANDRI NUGRAHA
17043	16971	199305202025211090	AHMAD REVAUZI RAKASIWI
17044	16972	199004052025211103	MUHAMAD OJAJI
17045	16973	200011242025211020	MUHAMMAD SYARIF HIDAYATULLAH
17046	16974	199009152025212141	EKA SEPTIANAH
17047	16975	199402022025212078	PIPIT ANGGITA
17048	16976	196809302025212007	NUNUNG NURHAYANI
17049	16977	197208062025211075	MUJA
17050	16978	199510252025212080	RESA TRIASTUTI
17051	16979	197603222025211030	AHMAD BAHTIAR
17052	16980	197803112025212025	APIPAH
17053	16981	197805222025211021	HAELANI
17054	16982	199606282025211040	HUSEN MAKKI
17055	16983	198303232025211092	YOGI NANDANI
17056	16984	198511282025211059	ANGGAU AHRONI
17057	16985	199807202025212064	MOULIDYA RIZKIANTI
17058	16986	198601082025211097	MUHAMMAD APIT WAHYUDY
17059	16987	198803252025211069	ASEP SAEPUL
17060	16988	198808202025211112	ADI AGUS SETIAWAN
17061	16989	198811162025212074	NOVIYANTI
17062	16990	198901012025211219	JARJANI
17063	17186	197706082025211043	NANDAR SUNANDAR
17064	16991	198903142025212070	LIA NURJANAH
17065	16992	199504062025212084	MIRATUN NIQOYAH
17066	16993	198004062025211055	MUHAMMAD AL AMIN
17067	16994	198410162025211042	MUHAMMAD ABDUL GAPUR
17068	16995	198908132025211083	AYATULLAH KHUMAENI
17069	16996	198908042025211091	SAMUN
17070	16997	197507272025211036	CECEP
17071	16998	197604022025211060	SYAHRANI
17072	16999	198002012025212041	IIS SITI MUNAWAROH
17073	17000	198309282025211047	RUKHBI ANSORI
17074	17001	198311152025211119	JUNEDI
17075	17002	200301192025212004	REGINA RESTA TRIE ANJANIE
17076	17003	198405092025211077	IWAN SETIAWAN
17077	17004	199509062025211058	KUSNI
17078	17005	198408202025211085	WAWAN IRWAN
17079	17006	199507172025212109	HAYATI NUFUS
17080	17007	198410112025212054	JAMSIYAH
17081	17008	199405182025212103	CHICHI FAIDAH
17082	17009	198502072025211090	SUPRIADI
17083	17010	199208252025211081	CECEP NANANG SOPIYAN
17084	17011	198601052025211086	SUKRIYAN
17085	17013	198702042025211075	KUSNADI
17086	17014	199106212025212081	LEVINA PANDARIYAH KILY KILY
17087	17015	198912042025211093	JAMSURI
17088	17016	199007062025211085	IMAM MAWARDI HAKIM
17089	17017	199110272025211102	HAMID
17090	17018	198608282025211087	DEDY PERMANA
17091	17019	199204082025211099	FIKRI JAMAL
17092	17020	198506192025212057	FITRIYAH
17093	17021	200311142025212006	LOLA ANJELIKA
17094	17022	199603012025211071	IQBAL MAULANA
17095	17023	199609292025211104	MUHAMAD ILHAMMI
17096	17024	199606052025211099	FACHRY SAMIL HIBATULLAH
17097	17025	198511112025212074	NURLAELA
17098	17026	199601042025212073	HIKMAH WATI
17099	17027	199511152025211062	AHMAD RIZKY RENALDI
17100	17028	199305122025211103	AHMAD JAENUDIN
17101	17029	199202212025211083	FEBRIYANTO
17102	17030	199110232025211082	ANDRI SETIAWAN
17103	17031	199004092025212080	MUNIROH VIVIH APRILIANTI
17104	17032	198803142025211121	SUGIH CHANDRA ADITIA
17105	17033	199901052025211050	YUDI KURNIAWAN
17106	17034	199611142025211058	RANDJES
17107	17035	198202152025211079	AHMAD NURIJAL
17108	17036	197810052025211077	RURI ANDRIYANI
17109	17037	197706042025211078	WANDI
17110	17038	197604242025211046	ADE FAIZAL
17111	17039	198510202025212072	ERNA RUKMANA
17112	17040	199906212025212084	RAHAYU PEBRIANI EKA PUTRI
17113	17041	197905102025211092	BASUNI
17114	17042	199712092025212072	MUTIARA NABILLA
17115	17043	199811012025212056	DINI HERMAWATI
17116	17044	199712172025212047	NANI SUHARTINA
17117	17045	199609062025211059	IRFAN MAHMUD
17119	17047	199206302025211094	ARI MUKTI PRASETYO
17120	17048	199110152025211083	INDRA ANWARI
17121	17049	199006052025211113	FERI AGUSMA
17122	17050	198803272025211062	ANTON
17123	17051	198604202025211086	AKHMAD SOLEHAN HARDIANSYAH
17124	17052	198408202025211087	ABDULLOH
17125	17053	198206032025212053	IDA HANDAYANI
17126	17054	197609162025211035	AJA
17127	17055	197504242025211035	JAKARIA S
17128	17056	197307212025211037	LILI SUMANTRI
17129	17057	197211132025212011	KARYATI
17130	17058	197210082025211050	SUGIMAN
17131	17059	196905152025211034	SUHANDI
17132	17060	196805202025211028	SUTAHIR
17133	17061	199801192025211044	MOHAMAD FAJAR RAMADHAN
17134	17062	199602172025211091	FEBRY KURNIAWAN
17135	17286	197712302025211034	HADADI
17136	17063	199705192025211049	DICKI ANDRIAS SAPUTRA
17137	17064	199211072025212117	ITA SETIAWATI
17138	17065	198006082025211059	MUHAMAD SUMARLIN
17139	17066	197802132025211033	SUANTO SUTISNA
17140	17067	198702022025212099	ANA FEBRIYANTI
17141	17068	200002012025212049	WANDA EKA PUTRI
17142	17069	197705072025211063	AHARI
17143	17070	197304062025212016	ACIH SUARSIH
17144	17071	198809202025211091	NURRAHMAN HIDAYAT
17145	17072	199508212025212076	RIRIN ROS AGNESTIANA
17146	17073	199505092025211075	DHIKA DWINANDA PUTRA
17147	17074	199309142025212082	DUWI WORO NASTITI
17148	17075	199104032025212095	DENA RACHMAYANTI
17149	17076	199102272025211082	EMAN SULAEMAN
17150	17077	200207172025212012	ELI YULIYANTI
17151	17078	199511032025212094	AIDA NUFUS SUBAGIO
17152	17079	198509092025211106	ADHAR
17153	17080	198504172025212058	DEWI ROSVITA
17154	17081	198504092025211089	AHMAD KOSASIH
17155	17082	198503052025211106	HANDI HIDAYAT
17156	17083	198406142025211090	JUMHAYA
17157	17084	198204052025211123	SUMARNA
17158	17085	198104222025211038	NANA MARDIANA
17159	17086	198007072025211088	CECEP SUPRIADI
17160	17087	197803122025211071	DEDI RUSWANDI
17161	17088	197507262025211026	IKHWAN
17162	17089	197507152025211054	AKHMAD SUHENDI
17163	17090	197502122025211055	AKUB
17164	17091	197403052025211075	ARIS MUNANDAR
17165	17092	197111302025211016	HARYANTO
17166	17093	198103082025211068	DIAN ANDRIAN
17167	17094	198610232025211080	DEDE KHAERI
17168	17095	197612242025211021	DENI MARDIANA
17169	17096	199506272025212075	LOLLA SRIYUNIARTI
17170	17097	199603242025212070	INU LOVIANITA
17171	17098	199709152025211064	SUKRON MAMUN
17172	17109	200001202025212055	AULIA DHEA SHAPIRA
17173	17099	199011112025211083	M. SOLEH ISWAHYUDI
17174	17100	199006152025211141	ABDUL MUHIT
17175	17101	198909242025211086	MUHAMAD NOVAL MUSTAKIM
17176	17102	199601262025212064	ANDINI RAHMAWATI ISWAHYUDI
17177	17103	199403032025212112	RIZKA ALVIMA
17178	17104	198906142025212078	RENI JUNIATI
17179	17105	197803312025211030	DEDE AHMAD SULIANA
17180	17106	198509242025211072	ERWIN ERLANGGA
17181	17107	199410042025211068	MOHAMAD RIVALDI ADI WIGUNA
17182	17108	200007252025211028	MUHAMMAD RIZKY
17183	17110	199812232025211037	ALVIN AGUNG SAPUTRA
17184	17111	199809172025211051	MUHAMAD AZIZUL HAKIM
17185	17112	199801282025211053	AHMAD NABAWI
17186	17113	199709162025211059	IRHAM HERMAWAN
17187	17114	199706232025212072	AYU RIZKIYANI
17188	17115	199605032025211094	ACHMAD DIAN AMINUDIN
17189	17116	199703132025211067	AHMAD RESNU AMRIYADZI
17190	17117	199502212025212067	PIPIT PATMAWATI
17191	17118	199406252025212085	ANGGI YULYANI
17192	17129	198902172025211090	JOHN FAHRUL SYARIFUDIN
17193	17119	199404182025212123	LILIS HERDIYANTI
17194	17120	199402232025212077	RESTI DWI KUSTIAWATI
17195	17121	199307142025212092	ATIK RAHAYUNINGSIH
17196	17122	199305212025211074	GUNAWAN
17197	17123	199212302025211097	AMIR ROSYIDIN
17198	17124	199206292025212083	RANNI SEFTILIANI
17199	17125	199102072025211097	FEBRI SYAHRIDAL
17200	17126	199012162025211075	DICKY RIO SANJAYA
17201	17127	199001262025211074	JAUHAR WAHID
17202	17128	198911222025211079	BARA PERKASA
17203	17130	198402122025212037	SUNARIAH
17204	17131	198308082025211089	RUYADI
17205	17132	198304282025211067	HABIBIE
17206	17133	198205012025211075	SUPRIYADI
17207	17134	197306132025211033	SARIFUDIN
17208	17135	198209092025211107	IWAN
17209	17136	197301212025211025	AHYADI
17210	17137	197202142025211032	FAQIH ILYAS
17211	17138	196801252025211019	BADRI
17212	17139	197904022025211053	JUNAEDI
17213	17140	198204242025212103	SISILIA WITARSIH
17214	17141	198302072025211084	MAMAN
17215	17142	199405072025211077	TAJUS SOBARI
17216	17143	198304052025211103	ASMAR
17217	17144	200303122025211004	MUHAMAD IKHSAN MUSTOPA
17218	17145	200111032025211029	FADHIL SABANI
17219	17146	200004202025212043	DESTY ANANDA RIANTY
17220	17147	199807192025212059	SITI YULIANA NINGSIH
17221	17148	199807122025211051	SAHRUL GUNAWAN
17222	17149	199301012025211176	ERWIN ARRASYD
17223	17150	199212072025211131	BAHRI
17224	17151	199005012025212080	NURBAYANI
17225	17152	198207072025211108	MUHAMAD ASMUNI
17226	17153	198007162025211074	MUZIB
17227	17154	199003212025211077	HERMAWAN
17229	17156	198807182025212060	ADE USWATUL JAMILIYAH
17230	17157	198707052025211123	DEVI YANI
17231	17158	198702022025211123	MUHAMAD SANUSI
17232	17159	198608032025211112	ANSORUDIN NUR
17233	17160	198605102025211123	H. ABDUL GOPUR
17234	17161	197803052025211059	MURSID
17235	17162	197711172025211029	HAERUDIN
17236	17163	197607222025211031	AOLANI
17237	17164	197407012025211058	BAMBANG YULIANTO
17238	17165	197404102025211050	DEDI SETIADI
17239	17166	197209292025212014	JUHARIYAH
17240	17167	197201082025212010	HJ ADE ELANGSARI
17241	17168	197110202025211035	AHMAD SUHERI
17242	17169	197006082025211028	ANDI
17243	17170	196811102025211042	AHMAD PATONI
17244	17171	199103102025211088	SURYADI HARJA
17245	17172	199712232025212073	ULFI AYUNDA RINI
17246	17173	198408172025212091	SITI MALTUFAH
17247	17174	197002132025211015	SAIN WAHYUDI
17248	17175	198910102025211165	GEDE BERRY HERMAWAN
17249	17176	198909292025211117	AHMAD BAINURI
17250	17177	199703052025212067	SULASIAH
17251	17178	199609282025211058	GERY RAYNALDI
17252	17179	198908082025211149	REGI KOMARUDIN
17253	17180	198712262025211077	KAHFI TOHIBIN
17254	17181	198610142025211067	HAIRUDDIN
17255	17182	198007042025212037	FITRI
17256	17183	198006122025212054	FATIMAH
17257	17184	197808032025211057	RUSDI HARTONO
17258	17187	197606122025211107	MAMAT S.ATTA
17259	17188	197507102025211058	CUCUP SUBHAN
17260	17189	197401192025212010	NENENG NURNANENGSIH
17261	17190	197305052025212041	ARSIAH
17262	17191	197303152025211059	AKA BASONI
17263	17192	197006012025212014	IDA WAHYUNI
17264	17193	196911112025211036	TAJUDIN
17265	17194	199204152025212093	WIWIN ERNALISA
17266	17195	199004272025211104	ACENG
17267	17196	199412222025212074	DESY NUR PRIHATINY
17268	17197	199207072025211131	JOKO
17269	17198	199807142025212067	NURHAPIPIH
17270	17199	200104282025212026	SITI ROBIYATUL ADAWIYAH
17271	17200	199810062025211040	DIO PRASETIO ADHI
17272	17201	199803132025212062	RESTIANTI RIADIATMI
17273	17202	199605212025212073	TAMAMI HUDAYAH
17274	17203	198807292025211077	HENDRI JUMANTRI
17275	17204	198807202025211120	AHMAD SAEFULLAH
17276	17205	198805152025211153	HUDZAIFAH FIKRI
17277	17206	198606072025212075	YUNI MAESAROH
17278	17207	198311182025211052	MAHYUDIN
17279	17208	198307142025211092	SYARIP
17280	17209	198302132025211062	USEP BUDIYANA
17281	17210	198110062025211065	ACHMAD SARBINI
17282	17211	197312252025211030	ASEP SAIFULLOH
17283	17212	197301292025211019	LUKMAN HAKIM
17284	17213	197008122025211040	M. MISBAH
17285	17214	196801082025211016	AHMAD ARJUMAN
17286	17215	197611052025211043	SOPIN
17287	17216	199005172025211106	DONY PARAMITA KURNIAWAN
17288	17217	199010232025211073	MUHAMAD ABU NURSALAM
17289	17218	199201262025211082	ZAENUDIN ZAENAL
17290	17219	196812282025212007	HUSNAYAH
17291	17220	198806252025211092	ROINI ZEN
17292	17221	198610282025211101	ADE ROCHYATNA
17293	17222	198607302025211069	FAIZAL ANWAR
17294	17223	198512152025211075	UBADILLAH
17295	17224	200011072025211044	MUHAMAD ORYZA SATIVA
17296	17225	198605282025211070	TOPIK HIDAYAT
17297	17226	200010022025211033	REZA TRI NUGRAHA
17298	17227	199505062025212087	REDA ESTU WIDIARTANTI
17299	17228	198405072025212056	KAPSAH
17300	17229	199403082025211075	FADZRIE MAULANA
17301	17230	199301152025211085	MOHAMAD FAHMI
17302	17231	199203022025212101	SITI RIKAWATI
17303	17232	199005082025211105	OPIK PAUJI
17304	17233	198201052025211102	DEDI SUPRIADI
17305	17234	198006062025211083	SAEPUL BAHRI
17306	17235	197702212025211030	MUHAMAD NAWAWI
17307	17236	197012082025211018	SUPRIYAN
17308	17237	197301102025211025	SAMSURI
17309	17238	197606122025211070	ANDI WIJAYA
17310	17239	199907102025212058	SRI MULYANI
17311	17240	199507062025211127	MUNAWAR
17312	17241	198806022025211093	ACAK
17313	17242	198002192025211035	SURYADI SUSANTO
17314	17243	200311072025211004	ANGGI ANDRIANSAH
17315	17244	200203312025211015	AKBAR SUSENO TRI MAULANA
17316	17245	200111262025211020	DENI TISNA FADILAH
17317	17246	200012242025211027	ALDI RAMADHAN
17318	17247	199902042025211042	NOVAL HERDIYANSAH
17319	17248	199612092025212068	MARISA
17320	17249	199603232025211066	BAMBANG PURNOMO
17321	17250	199603162025211067	MOCH IKHSAN FAUZI
17322	17251	199601052025211080	JANUARIS SAMSUFAMI
17323	17252	199512082025212083	DEWI MARLENI
17324	17253	199507052025211111	IBNU MAWARDI
17325	17254	199501302025211059	MAMAN
17326	17255	199207122025211095	NENDA SUHENDA
17327	17256	198906162025211130	AHMAD HAERUDIN
17328	17257	198710212025212049	MARTINA PURWITASARI
17329	17258	198604172025211089	DODI ROSADI
17330	17259	198501112025211064	WAHYUDIN
17331	17260	198301212025212033	SRI TATI KUDRATI
17332	17261	198002062025211041	KOMARUDIN
17333	17262	197205072025211066	WARTA
17334	17263	197111272025211022	HERMAN
17335	17264	199408092025211110	DIKY MAULANA HAMSADI
17336	17265	199709202025211055	SYAHRUL
17337	17266	197012122025211050	NURDIN
17338	17267	198810032025212082	TIA ROSLIANA RAHAYU
17341	17270	198707022025212065	YULI PURWANTI
17342	17271	199103202025211073	AHMAD JALALUDIN
17343	17272	196911152025211020	AHMAD. BM
17344	17273	200204022025212013	AMANDA NURUL SAFITRI
17345	17274	200108012025212021	LILIS AGUSTIA NINGSIH
17346	17275	199712152025212041	PUTRI MEGA WIJAYANTI
17347	17276	199706212025211035	RISFIYADI
17348	17277	199611112025211085	ANWAR HAMUDI
17349	17278	199502122025212091	DEA EARLY FEBRINA
17350	17279	199302182025212083	DEWI PURNAMASARI
17351	17280	199111052025211104	HERI SUSANTO
17352	17281	198711262025212061	LILIS FITRIYANI
17353	17282	198503072025211078	MAMAK AHMAD KOSIM
17354	17283	198404102025211143	SARDANI
17355	17284	198202012025211079	SIGIT PRAYITNO
17356	17285	198101072025211062	MUHAMAD SYAEFUL
17357	17287	197604042025211071	KUSWOYO
17358	17288	197406132025211025	DUWI SANTOSO
17359	17289	197211072025212010	DEDE JUMINAH
17360	17290	197109102025211029	SUKANTA
17361	17291	196801112025211009	USMAN
17362	17292	199908102025212067	DEA MAUDINA
17363	17293	199008032025212078	YAYAH JUMRIAH
17364	17294	200104142025211015	NURDIANA
17365	17295	199401102025211066	MASHUDI
17366	17296	199802172025211038	MUHAMAD HOLID
17367	17297	199605042025211067	HASAN MUSANA
17368	17298	199506102025211067	UMARUDIN
17369	17299	199505102025212093	ANIS PRATIWI
17370	17300	199108282025211165	MOHAMAD RIJALUL AJIZ
17371	17301	198809302025211079	ASEP SEPTIAWAN
17372	17302	197809142025211034	JAMSURI
17373	17303	197604092025211024	AKHMAD NURJAINAL
17374	17304	197409122025211026	ROBANI
17375	17305	197812152025211080	MASRANI
17376	17306	198510122025211075	TAOPIKILAH
17377	17307	198303092025211055	HERA PRAHARA
17378	17308	197208162025211042	HAMBALI
17379	17309	198509112025211071	ANDRIYANI
17380	17310	198907122025211192	HERMAN
17381	17311	199104032025211066	RIKI RIYANA
17382	17312	198308202025211056	MULYADI
17383	17313	199007142025211080	SAEPI
17384	17314	199003082025211075	JUNAEDI
17385	17315	198904042025212100	NURLAILAH
17386	17316	198706082025212056	INDA YANTI
17387	17317	198702142025211078	DENNY RUHYANDI
17388	17318	198608132025211067	ILHAM KHOLIK
17389	17319	200110072025211010	SIGIT SUHARYADI
17390	17320	199701272025211055	BAMBANG ARI MURTI
17391	17321	199603112025211049	WINO WIJAYA
17392	17322	199601232025211073	DUDI RIDZKIADINATA
17393	17323	199303082025211078	IRVAN RUSDIANSYAH
17394	17324	199202262025212058	RIKA RAHMAWATI
17395	17325	199005222025211072	MARUDIN
17396	17326	198107102025211051	ABDUL MUKTI ALI
17397	17327	197701102025211094	ASAN BASRI
17398	17332	198302082025211062	BUDIMAN
17399	17328	197108032025211018	UDIN JAMALUDIN
17400	17329	197507292025211030	ENDANG JULIYAWAN
17401	17330	198611182025211076	AHMAD SOLEH
17402	17331	197003032025211019	ENCUP
17403	17333	199908012025211035	ASEP MAULANA
17404	17334	198305242025211051	ENDANG WAHYUDI
17405	17335	197912052025211031	WAWAN SUTRISNA
17406	17336	200001012025212113	MILENIA CHAERUNNISSA
17407	17337	199804092025211056	REDY MUDILLA HERMAWAN
17408	17338	199411102025211115	MOHAMAD GALIH ALIANDRO
17409	17339	199405172025212074	SITI NINGSIH
17410	17340	199310122025212080	NUR SARI
17411	17341	199303072025211075	TOMI ANDRIANTO
17412	17342	199209072025211072	MUHAMAD MAULANA SUBHAN
17413	17343	199208302025211088	AGUS KUSUMA
17414	17344	199208302025211086	BAGUS KUSUMA
17415	17345	199108182025211088	ARIS SUTRISNO
17416	17346	199012222025212080	PUJIYANTI
17417	17347	198909122025211098	MUHAMAD RIDWAN MAULANA
17418	17348	198812092025211069	HALIYANA
17419	17349	198712062025212061	NENG ANGGI DAESITA
17420	17350	198502102025211091	AHMAD SUMANTRI
17421	17351	198411252025211062	MOHAMAD HASAN BASRI
17422	17352	198409102025211099	SOLEH ISKANDAR
17423	17353	198310012025211073	MARYANTO
17424	17354	198308042025211058	SUKMAWAN
17425	17355	198211302025211071	NURHANDA
17426	17356	198209122025211062	SUHENDRA
17427	17357	198204172025211067	NURMANSYAH
17428	17358	197504052025212022	EKA SUHARYANI
17429	17359	197206252025211024	MUH ROFIK
17430	17360	196805052025211057	ZUL YAN HENDRI
17431	17361	199710052025212082	SITI MUNAWAROH
17432	17382	199411112025211108	MUHAMAD ICHSAN KAMIL
17433	17362	198211202025211073	AHMAD ROHEDY
17434	17363	199702122025212062	IBAY SUMARNI
17435	17364	198912012025211073	MOHAMAD SYAEPUL BAHRI
17436	17365	199008132025211087	ERWIN HIDAYAT
17437	17366	198202212025211062	FARIZ
17438	17367	198209292025211118	ARIS SUGIANTO
17439	17368	199009132025211070	LUKMANUL HAKIM
17440	17369	198208232025211075	SUPRATNO
17441	17370	198202072025211117	MUHAMAD YAHYA AMIRULAH
17442	17371	198203062025211077	BAMBANG PURNAMA ALAM
17443	17372	198110152025211073	MAHRUF RIYADI
17444	17373	199208062025211098	MUHAMAD ANDRIYANSYAH
17445	17374	199110252025211103	MUHAMAD AMINUDIN
17446	17375	199001022025212079	SARTIKA
17447	17376	198902252025211093	IMRON ROSADI
17448	17377	198202192025212038	IIS
17449	17378	199608042025211059	YUDI
17450	17379	199104052025211105	LUKMAN FAUJI
17451	17380	198212132025211055	DEDI FIRMANSYAH
17452	17381	198506272025211086	AHMAD SAEPUDIN
17453	17383	198201052025212056	HAYANAH
17454	17384	198606122025211111	JAENUDIN
17455	17385	197806222025211032	MOKHAMAD ATIK
17456	17386	199204152025212091	RENASARI
17457	17387	197902112025211043	HENDI KURNIAWAN
17458	17388	198002052025211065	DIMYATI
17459	17389	198003022025212029	TUTI SUTIASARI
17460	17390	198006242025211053	RINTO NAKA
17461	17391	198011062025211047	WAHYU HIDAYAT
17462	17392	198102242025211033	TAUFIQ HIDAYAT
17463	17393	198112052025211067	SUKMAJAYA
17464	17394	197203112025211047	ANJAS
17465	17395	197208022025211040	HERWANTO
17466	17396	197212042025211011	DENI ARISANDI
17467	17397	197309162025211024	ACEP SOLEHUDIN
17468	17398	197602032025211039	SARIYOTO
17469	17399	197608172025211061	AHMAD SOPIYAN
17470	17400	197702242025211031	ANDA
17471	17401	197804262025211034	AGUS SALIM
17472	17402	197812272025211044	AMBRULLAH
17473	17414	198408122025211110	ABDUL ROHIK
17474	17403	198210102025211158	NASRUL WAHID
17475	17404	198210162025211057	YAYAN SOFIYAN
17476	17405	198511032025211072	ANDI
17477	17406	198212252025211073	SUHENDI ALATAS
17478	17407	198304102025211097	ADANG
17479	17408	198511112025211089	SUMITRA
17480	17409	198306162025211086	MULYADIH
17481	17410	198311132025211033	ROBY SUGARA
17482	17411	198402252025211059	EBI NURDIANSYAH
17483	17412	198511172025211072	EDI IRAWAN
17484	17413	198403212025211070	ILMI TURAHMI
17485	17415	198605162025211079	IRSAN KAUSAR
17486	17416	198609272025211080	IRMAN
17487	17417	198412262025211067	DEDI MAMAN PATURAHMAN
17488	17418	198606072025211107	HERI ALAMSYAH
17489	17419	198505042025211105	SUPRIATNA
17490	17420	198506022025211093	FAJRI WAHYUDIN
17491	17421	198506112025211076	JULIANTO
17492	17422	198507072025211121	SARNAJA
17493	17423	198608052025211119	MUHAMAD HERMAN
17494	17424	198611212025212054	DEDE NURHAYATI
17495	17425	198612012025211094	VIKKI DESWANDY SURYA
17496	17426	198702012025211087	JAMALUDIN
17497	17427	198704022025211073	MOH SOPIAN JAMHURI
17498	17428	198704072025211075	YAYAT SUPRIATNA
17499	17429	198705172025211103	HERNAWAN
17500	17430	198905182025212096	SITI KOMARIYAH
17501	17431	198705242025211093	ZAEPUDIN
17502	17432	198706182025211091	SUHENDRA SAPUTRA
17503	17433	199001182025211071	SAPARUDIN
17504	17434	198707272025211138	ANDI SUANDI
17505	17435	198712272025211094	HARI SUDARMA
17506	17436	198906022025211097	BAMBANG HARUMAN
17507	17437	198804282025212076	KOKOM
17508	17438	198805272025211102	AHMAD JAELANI
17509	17439	198806022025211091	ABDUL MAKSUM
17510	17440	198907102025211135	AGUNG GARNA
17511	17441	198807042025211098	JUMHADI
17512	17442	198807302025211085	JAMAL SUPRIYONO
17513	17443	198808152025211104	RUDI HARTONO
17514	17444	198811252025211091	MUHAMAD AMIRUDIN
17515	17445	198812282025212092	SITI NURAENI
17516	17446	198901012025211218	ACEP
17517	17447	198901222025211067	RADEN IYAN PERMANA
17518	17448	199002032025211091	AMIRUDIN
17519	17449	199003072025211118	ADE SOPYAN
17520	17450	199004162025211100	APRI HERMAWAN
17521	17451	199005062025211074	AHMAD AAN GUNAWAN
17522	17452	199006282025211073	TAUFIK IMRON
17523	17453	199007032025211101	ASEP HIDAYAT
17524	17454	199008122025211109	NUR AHYADI
17525	17455	199206032025211098	VOVO AL CHOHIR
17526	17456	199009272025211089	EGI SEPTIANA
17527	17457	199010112025211092	MUHAMAD TOFANI
17528	17458	199011252025211086	NIKO ARIANDY
17529	17459	199206102025211109	ERWIDI
17530	17460	199102082025211080	MUHAMAD IRFATUL HILMI
17531	17461	199103282025212069	ZAHROTUN NISA
17532	17462	199207062025211090	EKA JULIANA
17533	17463	199104052025211108	HENDRA
17534	17464	199104092025211093	MASHUDI
17535	17465	199104102025211118	ROMI AFRIZAL
17536	17466	199104132025211082	RIZKI SUHENDAR
17537	17467	199105012025212097	INTAN PURNAMASARI
17538	17468	199210052025212117	NURUL ULFAH DWI OCTAVIYANI
17539	17469	199105192025211083	SARJANI
17540	17470	199112012025211096	MUHAMMAD SOBAR
17541	17471	199211062025212086	SITI KHADIJAH
17542	17472	199112052025211092	SODIKIN
17543	17473	199112192025211070	MUHAMAD DIKI WAHDIAT
17544	17474	199112202025212068	DITA ZAHROTUL DINIAH
17545	17475	199112282025211087	YAYAN BASTIAN
17546	17476	199212222025211075	AHMAD PATONI
17547	17477	199201182025212070	DEWI TANIA
17548	17478	199201192025211082	AHMAD HAFIYUDIN
17549	17479	199202122025211108	UWES KURNI
17550	17480	199301122025211083	DIAN HADIANSAH
17551	17481	199204092025211086	BARDAN SOLIKHAN
17552	17482	199301222025212059	FITRI YANI DEWI
17553	17483	199303302025211084	SAEPUL MAMUN
17554	17484	199305062025211099	NURBAHRI
17555	17485	199305232025212091	MELIYA PUSPITASARI
17556	17486	199306012025211104	FADHOL ARAFAH
17557	17487	199306192025211076	AHMAD BERI HERLAMBANG
17558	17488	199307112025211089	ABDUL JALIL
17559	17489	199307262025212087	VIVI JULIA MONIKA
17560	17490	199309012025211083	ERWIN ARIWIYANTO
17561	17491	199309132025211075	YOSEF KRISNADITYA
17562	17492	199311192025211070	SURYADI
17563	17493	199312152025211108	MOHAMAD FERDIANSYAH
17564	17494	199402242025211075	MULYONO
17565	17495	199403242025211074	ELFAN FAIZAL RIVANY
17566	17496	199408152025211107	MUHAMAD MAHPUJI
17567	17502	199508082025211079	MUHAMAD RIFAN
17568	17497	199504012025211083	HOMARUDI
17569	17498	199506012025211085	RENDI EKA SUHADA
17570	17499	199506032025211070	NUNU
17571	17500	199507072025211093	YEGA APRIANDA
17572	17501	199507232025212089	DINI KURNIAWATI
17573	17503	199508122025212075	MARLIA
17574	17504	199509302025211061	MUHAMAD ALAMSYAH
17575	17505	200108162025211017	REGGI AUDYA NIMATULLAH
17576	17506	199601182025211049	SARKOWI
17577	17507	199912022025211034	AKHMAD RIFAI
17578	17508	199605162025211077	NURSAHADI
17579	17509	199905072025211044	MAHFUD SURYANA
17580	17510	199607132025211072	SIROJUDIN
17581	17511	199606212025211056	HIDAYATUL MAARIF
17582	17512	199606272025211082	RIKI ADE SAPUTRA
17583	17513	199606222025211059	MUHAMAD KHAERUL ANWAR
17584	17514	198605022025211084	FERDIAN KUSUMA
17585	17515	199606022025211082	SUPRIATNA
17586	17516	199504142025211095	CAHYUDIN KUSUMATIKA BADRI
17587	17517	198803072025212087	NOVIYANTI
17588	17519	198601222025211057	DEDE BURNIAT
17589	17520	198804172025211087	ENDAR APRIYATNA
17590	17521	200008172025212046	SILPIYAH
17591	17522	199809292025212050	ANIS CHAIRUNNISA
17592	17572	198711062025212067	NASIMAH
17593	17523	199706102025211066	FAKHRI ADHIGUNA
17594	17524	199611102025212114	SRI SULATIPAH
17595	17525	199610082025211066	ANDRIS SUSANTO
17596	17526	199606072025211093	MUHAMAD ARIYANA
17597	17527	199602282025212077	NYIMAS VEBY VIONITA NUROTUDDINIYAH A
17598	17528	199504042025211100	KHALID AL FIKRI
17599	17529	199303242025211090	TRIO AKBAR
17600	17530	199303102025212094	HAYATIN NUFUS
17601	17531	199206022025212112	SHELLA ANDELICA
17602	17532	199111152025211097	ERWIN SUMARDI
17603	17533	199106242025211074	AZHAR MUTTAQIEN
17604	17534	199002082025211068	MUHAMAD ISEP NURHAMID
17605	17535	198904022025211103	JAMSURI WIJAYA
17606	17536	198811062025211079	NOFEMBRI GOPINDA PUTRA
17607	17537	198708022025211091	MOH. AGUS ACE
17608	17538	199608132025211060	AHMAD MASDUKI MAFTUH
17609	17539	199903272025212032	CSELYA YOHADA
17610	17540	200111132025212021	ANITA WIDIA ASTUTI
17611	17541	200110132025212032	SITI AZIZA NURALIKA KURNIADI
17612	17542	199809182025211053	REZA SEPTIA HAKIM
17613	17543	199710202025211069	GIKA WIJAYA PRATAMA
17614	17544	199608272025211062	ANGGA TYAS PRATAMA
17615	17545	199312012025212120	LIA
17616	17546	199109062025211070	IMRON ROSYADI
17617	17547	199108172025212146	ANI SUSANTI
17618	17548	199108172025212118	EKA MULIYA SARI
17619	17549	198904122025211124	MUHAMAD BULDAN FAHMI
17620	17550	198809052025212105	YAYAN MULYANAH
17621	17551	198808222025212079	ERNIH
17622	17552	198701072025211086	TUBAGUS WIMBI ABINERI PRIYATNA
17623	17553	198607272025211150	HENDRA
17624	17554	198306142025212049	EGI PUSPITASARI
17625	17555	198109202025211060	ASEP KURNIAWAN
17626	17556	198007022025211094	PAHROJI
17627	17557	197906172025211091	SUHENDRA
17628	17558	197804012025211068	DEDI YANTO
17629	17559	197708102025211063	SIGIT KUAT BASIONO
17630	17560	198607032025211126	WAWAN KUSMAWAN
17631	17561	199606282025212101	RENISA MAWARDI
17632	17562	199609042025212081	NURAINI PUSPA DEWI
17633	17563	199510112025212084	GHINA SHIDQIYAH SUDA
17634	17564	198711022025211084	MUHAMAD HUSEN
17635	17565	197805062025212025	MAESAROH
17636	17566	198710142025212063	HAYUSNI SOLEHAH
17637	17604	199309262025212078	ANNISA PRATIWI
17638	17567	198806142025212074	OOM SITI ROHMAWATI
17639	17568	199009142025212077	WAFIQOTUL UMMAH
17640	17569	198906142025212081	YUYUN MUSLIHAH
17641	17570	198803012025212069	PUTRI RETNO LENGGOGENI
17642	17571	199012262025212081	RISA RACHMA DIANTI
17643	17573	198807102025212099	SITI MUNIROH
17644	17574	199502202025212086	EVI RAHMAYANTI
17645	17575	199602022025212117	HUMASIAH
17646	17576	199306102025212093	ASRI UTAMI DEWI
17647	17582	198905202025211123	ACHMAD RIFAI FACHRUDIN
17648	17577	199111282025212092	EKA SULASTIYANINGSIH
17649	17578	199402032025212064	SITI MAESAROH
17650	17579	198707162025212066	NANI YULIARFANI
17651	17580	198804102025212095	ELFRIDA
17652	17581	198909242025212077	EUIS HERLINA
17653	17583	199509072025212090	RINA OKTAPIANI
17654	17584	199212072025212080	LULU FAUZIAH
17655	17585	199111032025212079	YOPI WULAN SARI
17656	17586	199504162025212074	SUCI KHAIRUNISA
17657	17587	199501192025212058	ILA ROHMATIKA
17658	17588	198411032025212039	LIA THERESIA TAMPUBOLON
17659	17589	199101162025212071	HETY PUJIASTUTI
17660	17590	199309022025212093	NUR HIFZIAH HIDAYATI
17661	17591	199506042025212091	IRNI AULIDA
17662	17592	199608182025212078	DITA WIDIA HASTUTI
17663	17593	199608072025212093	SITI ROHMAH
17664	17594	199611052025212069	DIAH AMBARINI
17665	17595	199406022025212090	ANTI SRIWIYANTI
17666	17596	199403292025212078	TIFFANI RIZKI AMALIA
17667	17597	198612192025212047	DARLINA EKAPUSPITASARI
17669	17599	198706142025212070	IMAS SUPRIYATI
17670	17600	198707092025212065	ESTI HANDAYANI
17671	17601	199308242025212094	RIZKA ANGGRAINI
17672	17602	199309192025212082	RIRI ROSDIANA
17673	17603	199509022025212069	INTAN FADHILAH
17674	17605	199303162025212094	IRMA FAUZIAH RAHMAH
17675	17606	199201202025212069	EKA DAMAYANTI
17676	17607	198808082025212148	NIKEN PRATIWI
17677	17608	198901212025212079	HARTINING PUJIRAHAYU
17678	17609	199302062025212076	PEBRIANA HERTAMINIKA
17679	17610	199204292025212091	MELINDA APRILIANI
17680	17611	199108272025212084	ELYAWATI
17681	17612	199009282025212084	RIRIN ARYANTI
17682	17613	198802042025212069	IIN ANDRIYANI
17683	17614	199007212025212098	CINDI LIANA
17684	17615	199602272025212069	RAIZITA FEBRIANTI
17685	17616	199504092025212083	RINA PUTRI SUSANTI
17686	17617	199601182025212078	RIKA NAPRINA
17687	17618	199603122025212082	INDAH VILIAL NABILA
17688	17619	199408092025212068	IIN SUCIANA
17689	17620	199212122025212142	RIFATUL MAHFUDHOH
17690	17621	198706122025212089	SUHARTI WAHYUNINGSIH
17691	17622	198712282025212080	DITA WAHYUNI
17692	17623	198807032025212085	DINI IRMANIAR
17693	17624	199008092025212100	SILVA ULFIAH
17694	17625	198811272025212086	NOVITA YULISTIANA
17695	17626	199307202025212101	IKA JULIANTIKA
17696	17627	199408252025212110	YAYUK HARTATI
17697	17628	198710192025212054	SITI MASITOH
17698	17629	199505152025212105	SITI NONI
17699	17630	199709092025212100	TOYIBAH
17700	17631	199408142025212078	JUNENAH
17701	17632	198208122025212060	EMAH IRIANTI
17702	17633	199302092025212077	RUHMINI
17703	17634	199109212025212095	AINIL MARDIYAH
17704	17635	199107132025212102	NANDA MELISSA
17705	17636	199009242025211058	NURUL HUDA
17706	17637	199006192025212073	PATIMAH
17707	17638	198808152025212101	TINAH
17708	17639	199408022025212089	IIK MUSTIKA
17709	17640	199001122025212095	APIAH
17710	17641	199305052025212141	EMA FITRIANI
17711	17642	198705242025212039	SITI LINA
17712	17643	199108042025212087	LISTIA AGUSTINA
17713	17644	198902062025212090	VIVI LESTARI
17714	17645	198109162025212042	AFIATNI RULLIAS
17715	17646	199701082025212066	ERLITA
17716	17647	199809062025212067	HENI HARIYANAH
17717	17648	198204122025212080	VONI SUSANTY
17718	17649	198503242025212050	NITA SRI HARYUNI
17719	17650	199008032025212081	SILFIA ADISMAN
17720	17935	198111152025211070	INDRAJIT TRI PURWONO
17721	17651	199304292025212072	SUSI HOLILAH
17722	17652	199511232025212083	LIA AMBARWATI
17723	17653	199212092025212088	MEGAWATI
17724	17654	199112182025212060	DESNA SUPRIYATININGSIH
17725	17655	198708262025211070	DWIYO SUGONDO
17726	17656	199107222025212075	LIYA ANDIANA
17727	17657	199106022025212086	EKA NASITOH
17728	17658	199103172025212073	SULAENI
17729	17659	197206232025212009	KURNIA ALAM
17730	17660	199508162025212082	MONICA NURWULAN
17731	17670	199001102025212089	MUDRIKAH
17732	17661	199506262025212120	SANIAH
17733	17662	199707092025212071	AINI CAHYA RIZKIKA
17734	17663	199907282025212056	SITI RAHMAWATI
17735	17664	199402172025212058	ELISHA
17736	17665	199305082025212097	LAILY DININGTYAS TIKA PUTRI
17737	17666	198608182025212084	TETY RAHMAWATY
17738	17667	199112272025212082	DEWI SUHAETI
17739	17668	199105232025212064	SITI NASIHAH
17740	17669	199104232025212086	NIA LISTIANI
17741	17671	198909182025212094	ARIYANTI SELVIAH
17742	17672	199211052025212101	SITI HAMIDAH
17743	17673	199507042025212156	EULIS RAHMAWATI
17744	17674	199504062025212087	SITI NURLATIFAH
17745	17675	198310132025212043	ICE OKTE DIANA
17746	17676	199303152025212119	NURUL ADILLAH
17747	17677	199207222025212095	SUTIHAT
17748	17678	199206122025212104	VIVIN HARVIANTI
17749	17679	198702282025212083	NUNUNG
17750	17680	198909072025212108	DEVI DAMAYANTI
17751	17681	198705072025212087	AMELIYAWATI
17752	17682	199105142025212096	SITI PATIMAH
17753	17683	198903062025212070	IXORA REGIA
17754	17684	199507272025212113	AAN YULIYANTI
17755	17685	199605102025212090	AISHA HILDA ADRIANA
17756	17686	199706212025212064	YULIANI DEWI
17757	17687	199407032025212083	YULIA ANDRIANI
17758	17688	198205182025212039	JULAEHA  AMELIA
17759	17689	199205022025212129	HAERUNISA
17760	17690	198412052025212073	HENI HANDAYANI
17761	17691	199210242025211081	WAHYU NUGROHO
17762	17692	198509022025212056	WINDA SESWITA
17763	17693	198605012025212065	MARHAMAH
17764	17694	199012052025212116	RUSTIANAH
17765	17695	199101252025211092	IWAN SUTRISNO
17766	17696	199001242025212076	INDRIYANI
17767	17697	198907062025212093	ENOK MUTIAWATI
17768	17698	197310222025211015	MUHAMAD HASIM
17769	17699	199408252025212112	EVI NURJANAH
17770	17700	199302032025212098	AYU FATMAWATI
17771	17701	198408102025212074	SITI KHODIJAH
17772	17702	199507112025212100	ROFAH SYIHAB
17773	17703	199506182025212078	SUNDARI SUKOCO
17774	17704	199610082025212074	ALFIAH OKTAVIANI
17775	17705	198306142025211077	ILHAM
17776	17706	199211252025212064	HENI HIDAYANI
17777	17707	198611022025212054	ROUDOHTUL JANAH
17778	17708	198609252025212058	SOFI ERMAWATI
17779	17709	199204232025212107	SRI APRIANI
17780	17710	199201292025212065	USWATUN HASANAH
17781	17711	199008092025212098	KARTIKA LARASATI
17782	17712	199012292025212083	SARIPAH
17783	17713	198905102025212099	HIKMAWATI
17784	17714	197707282025211047	YUSUF
17785	17715	197812122025211071	ADE SUHARDI
17786	17716	199406242025212095	YUYUN NAILUFAR
17787	17717	199206132025212077	WIDYA DEWI UTAMI
17788	17718	199112212025212075	YAYAN RATNA SUMINAR
17789	17719	198710282025211098	AHMAD LAELI
17790	17720	199509262025212077	RINA RISMAYANTI
17791	17721	198706052025211171	SULEDI
17792	17722	199010052025212116	SITI NURENDAH
17793	17723	197605202025211050	ALI NAJUDIN
17794	17724	198912042025211095	MUHASYI
17795	17725	199607292025212068	MEGA SURYA SUKMA JAYA
17796	17726	199311052025212092	DINI DWI  MAYANGSARI
17797	17727	198609112025212069	DEVA LUSIANA
17798	17728	199203112025212080	RINA KASTUTI PANDUWATI
17799	17729	198906052025212104	MIMI MULYANI
17800	17730	198609122025211101	HERDY YUDHISTIRA
17801	17731	200108302025212028	GITA NAULI
17802	17732	198806222025212064	AYU ANJANI
17803	17733	199408142025212080	DEWI IRMAWATI
17804	17734	199309252025212085	SUSANTI
17805	17735	198808282025212094	SITI ROMLAH
17806	17736	198903282025212088	RIRIN NITA SUSANTI
17807	17737	198206122025212048	NINING HERDIYANAH
17808	17738	199305162025212097	TAMI SABERINA SEMBIRING KELOKO
17809	17739	199508192025211080	ANDRIANUS PINEM
17810	17740	199511122025212087	EVA NOVITASARI
17811	17741	199610092025212058	SISCA MELINDA
17812	17747	199104012025212097	ANGGITA ROHMASINTIA
17813	17742	198204132025212050	YANTI APRIYANTI
17814	17743	199206022025211105	VILLI PERMANA
17815	17744	199210052025212119	LINA AMALIA SOLEHA
17816	17745	199201092025212086	WA ODE NOVIYANA DELANI
17817	17746	198711122025211078	IRWAN WINANDAR
17818	17748	198901302025212085	SITI MUSTIAH
17819	17749	199211082025212092	ELIN KANIA AUDIYAWATI
17820	17750	198007242025212034	TITA SETIATI
17821	17751	199506272025212078	HANA YUNIA
17822	17752	198903272025211095	JUHAEDI
17823	17753	199908042025212047	TAZKIYATUN NUHYA
17824	17754	198210192025212037	ALAWIYAH
17825	17755	198401132025212031	SULAEKHAH
17826	17756	198507122025212064	RUKSOH
17827	17757	198704012025212082	AIJAH
17828	17758	199110032025212078	NOPI OKTAPIANI
17829	17759	199001302025212070	SINDY HIDAYAH
17830	17760	198911212025212063	NENENG NUR AISAH
17831	17761	198310242025211058	R. TIDAR SURAHMAT IRIANTO
17832	17762	199105082025212063	MEILINA VITRIANI
17833	17763	197905212025212033	EKA ENDRAYANI
17834	17764	199705192025212064	ANGGIT ALIFA
17835	17765	197806012025212027	ALIEH YULIANASARI
17836	17766	198604232025212067	RENNY DWI ZAYANTI
17837	17767	199005142025212082	ANITA ALFITRI
17838	17783	199210072025212086	NUR FITRIANA EL HAPIDI
17839	17768	199206092025212072	DEVI NOVIA ELSARA
17840	17769	199511102025212115	NOVI HAERIYAH
17841	17770	199907062025212039	SUSAN SULVIA
17842	17771	198007072025212055	SITI AISYAH
17843	17772	199402162025212086	DEWI LAILA RAMDONA
17844	17773	198411012025212074	SITI MAESAROH
17845	17774	198701162025212063	IHDA WAHDATUL WALADIYAH
17846	17775	198809192025212085	RISMAWATI
17847	17776	198901162025212059	MARYATI
17848	17777	199405062025212090	NURRUL ROHMA
17849	17778	199507282025212087	NURAENI
17850	17779	199505282025211075	BUDI SUYANTO
17851	17780	198108112025211069	DAVI SULAKSMONO SBROONG
17852	17781	199310012025212099	LINDRISMA EMALIA PARDOSI
17853	17782	198304042025212074	MIRA AFRIANI
17854	17784	199206092025212074	FUJI JULFAIJAH
17855	17785	199203052025212109	LARINDA SIPAYUNG
17856	17786	198809092025212101	ADE NURHIDAYATI SUBHAN
17857	17787	199102192025212066	SITI RISNIAWIASIH
17858	17788	199605162025212094	HAJIZAH
17859	17789	199605242025212066	LULU QATRUN NADA SOFFA
17860	17790	199809112025212066	SITI ROBIATUL ADAWIYAH
17861	17791	199411152025212080	ANDINY INTAN RIFTARIANY
17862	17792	199410202025212088	NADHROTUL MANZILAH
17863	17798	199701122025212068	PUNGKY PURNISA
17864	17793	199409152025212096	NAJILATUL PAUJIAH
17865	17794	199406072025212094	POETRI JARSETYANA
17866	17795	199307172025212124	ISTI NURMALA
17867	17796	198303022025212060	ARSETA
17868	17797	199301162025212068	LIFIA ESA
17869	17799	198704072025212083	UCU LATIPAH
17870	17800	199506102025212116	TITIN JULAEHA
17871	17801	197912202025212021	YAYAH FADLIYAH
17872	17802	199410042025212078	DIAN OCTAVIANI
17873	17803	199409242025212080	MAISYATUL MUNAWAROH
17874	17804	199212142025212071	SITI HAYATI MUNAWIROH
17875	17805	199001032025212087	DHEWI UNTARI RETNONINGSIH
17876	17806	198902132025212077	MAYASARI
17877	17807	199405302025212070	DIAN MEISI NORAMITA
17878	17808	197710232025212029	ELAH NURLELAH
17879	17809	199504282025212074	WIDYA MUTAALIFAH
17880	17810	199110312025212062	RIKA PURNAMASARI
17881	17811	199510272025212072	EMIL MILKIYAH
17882	17812	199402042025212078	NURUL ENDAH PRATIWI
17883	17813	198305092025212063	ROHIMAH
17884	17814	199210152025212101	YOSSY ROSMALASARI HIDAYAT
17885	17815	199204042025212130	NURFITRIANINGSIH
17886	17816	198703282025212060	CICI SRI RAHAYU
17887	17817	198711132025212069	HAYATI NUPUS
17888	17818	198005142025212040	AJENG IRMADEWI
17889	17819	199508232025212073	TITI GUSTIAH
17890	17820	199012042025212067	SITI YUSNIA WATI
17891	17821	198805222025212054	DIANAH
17892	17822	199012312025212119	DIAN SUSANTI
17893	17823	199001012025211269	MUHAMMAD SAEFULLAH
17894	17824	198106272025212049	EVI DAMAYANTI
17895	17825	199609252025212078	SITI HAMIDAH
17896	17826	199504272025212097	SITI NURUL MAGHFIROH
17897	17837	199502062025212074	SITI NELI
17898	17827	197902132025211051	SARTA
17899	17828	199411212025212074	YANI
17900	17829	197912142025212017	YANI SRIHANDAYANI
17901	17830	199408152025212081	SUMI HANDAYANI
17902	17831	198501222025211064	ANGGUN NAMSAH K
17903	17838	198910032025212077	IRA PUSPASARI
17904	17832	198510282025212056	ASTRI OKTAVIYANTI
17905	17833	199108242025212081	POPPY NOVALIA
17906	17834	199106012025212111	PIDIYATUL HASANAH
17907	17835	198908202025212095	SITI ULPIPAH
17908	17836	198906292025212077	RATMINI
17909	17853	199302062025212078	FITRI HARDIYANTI
17910	17839	198808172025212117	AYU ALAWIYAH
17911	17840	199407112025212086	ERWINA KEMALAWATI
17912	17841	199001212025212081	MAHROJIAH
17913	17842	198811242025212056	EKA YULIA WULANDARI
17914	17843	198909092025212128	RENI RUSNIAWATI
17915	17844	198606022025212067	IIK KOMARA
17916	17845	199011012025212084	MERY NOVELA ROSTIANSYAH
17917	17846	197808252025211047	AHMAD JALALU SAYUTI
17918	17847	198004042025212044	NOVIYANTI
17919	17848	199209012025212092	DIAH AYU RAHMAWATI
17920	17849	199109212025212098	SITI NURTAFIAH
17921	17850	198903132025212086	HENI ROFIANI
17922	17851	198402062025212035	SARI SULASTRI
17923	17852	197904252025212027	AAN HERAWATI
17924	17854	198606232025211072	AL IHSAN
17925	17855	198411062025212046	NURHAYATI
17926	17856	198503132025212059	KASMERI
17927	17857	199208042025212101	RATIH AGUSTIN
17928	17858	198610122025212086	SRI WIDIARTI
17929	17859	199207232025212084	SRI YULIA RAHAYU NINGSIH
17930	17860	198606122025211114	RUDI SUANDANA
17931	17861	198707102025212103	NENY YUNINGSIH
17932	17862	199005202025212120	DEDE SUMYATI
17933	17863	198810112025212079	YUYUN WAHYU NENGSIH
17934	17864	198908202025212093	IKA MUSTIKA SARI
17935	17865	199503182025212060	FITRI SULISTIAWATI
17936	17866	199702232025212066	MUTIA FITRIYANI
17937	17867	199704252025212072	IIN SUHARNI
17938	17868	199412242025212088	ROSDIANA
17939	17869	199310172025212086	RESTIA AMALY
17940	17870	199305112025212087	NURHAYATI
17941	17871	199307262025212085	RADEN AJENG ROBIAH AL ADAWIYA
17942	17872	199507152025212106	SITI HAERIAH
17943	17873	197501152025212025	ROPIKOH
17944	17874	198211052025212050	NENENG
17945	17875	199501242025212067	NIDA NURUSY SYIFA
17946	17876	199501142025212057	LISNAWATI
17947	17877	199206222025212073	SAMIATI INTEN PAMELA
17948	17878	199107022025212083	INDRIANTIKA
17949	17879	198105132025212048	MUNAWATI
17950	17880	197908232025212037	ENI NURMAYANI
17951	17881	199310222025212082	RIRIN MUTIARAWATI
17952	17882	198312292025212044	RIRIN WISTIRINI
17953	17883	199110252025212085	KOMALASARI
17954	17884	199406242025212098	DEWI AMANATIAH
17955	17885	199007072025212094	MILATUSSOLIHAH
17956	17886	198807152025212106	MARFUAH
17957	17887	199507142025212087	NURSYAMSIAH
17958	17899	199208192025212102	KHURIYAH
17959	17888	199406302025212090	NINDI
17960	17889	198407302025212037	SARI CINTAMI HANANTO PUTRI
17961	17890	199008172025212129	IRMA GUSTIANAH
17962	17891	199007292025211080	DEDEK BAYU PRASETYA
17963	17892	199003152025212075	SITI ARTIKA
17964	17893	199001222025212064	YANTI PRASETYOWATI
17965	17894	199002052025212126	SITI SYARIPAH ZAMZAMI
17966	17895	198310292025212033	SITI HAMIDAH
17967	17896	199510092025212076	SARIPAH
17968	17897	199403302025212077	DEDE TRIRIJIANTI
17969	17898	199307212025212077	HAYATI NUPUS
17970	17900	199203022025212099	YESSI LESTARI
17971	17901	199012262025212079	SILVIANA LESTARI
17972	17902	199407062025212104	DEA RATNA SARI
17973	17903	198812062025212073	YESI DESRIYANI
17974	17904	198808012025212080	AAM SUMINARSIH
17975	17905	199509082025212093	WINA NURBAINA
17976	17906	199505022025212109	NAJUAH
17977	17907	199512042025211064	DEDE SUBHANI
17978	17908	199501212025211054	ASEP SUPRIYADI
17979	17909	198202152025211077	DJAZULI
17980	17910	198206242025211065	HANAPI
17981	17911	198401262025211062	INDRAYANA GUNAWAN
17982	17912	199303142025212085	RATU FACHRUNNISSA
17983	17913	199403282025211066	ARI AGUS PRATAMA
17984	17914	199601132025212064	WINDA ARIYANTI
17985	17915	198411242025212057	SITI PATLIAH
17986	17916	199601122025211065	NANA RUDIATNA
17987	17917	199503062025212081	EEN MARLINA
17988	17918	199208212025211087	ABDUROHMAN
17989	17919	199804152025211055	DANI HARJANA MALIK
17990	17920	198606102025212085	LIYA EMILIYAH
17991	17921	199712242025212068	RENIA MUMINATIN
17993	17923	199310032025212097	DIANA OCTAVIANIS
17994	17924	198612052025212081	DWI NURFAZRIANTI
17995	17925	199211022025212089	DEDE SETIA WARDANI
17996	17926	199107052025211086	JAMALUDIN
17997	17927	199007022025211074	AHMAD NURSAMSU
17998	17928	198901242025212068	RESTI ARIYANTI
17999	17929	198710042025212075	SRI WAHYUNI
18000	17930	198608272025212057	APRIDA
18001	17931	198510042025211065	MOHAMAD ARKIM
18002	17932	198309052025211069	SARYUDIN
18003	17933	198210122025212040	ILALASARI
18004	17934	198208072025212053	SURYANI
18005	17936	198109192025211058	MOH. SAEPUR ROHIM
18006	17937	198011122025211074	MUSTAMI
18007	17938	197508182025211050	AGUS SETIAWAN
18008	17939	197508172025211085	RUDI GUSTONO
18009	17940	198710012025212088	SITI BARIATUL FAJRIYAH
18010	17941	199109152025212096	SUDASIYAH
18011	17942	197009222025212007	EMA HAERIAH
18012	17943	199108272025211075	FIDIAN HERDHIANTO
18013	17944	199107272025211149	TRIO FAHMI NUGRAHA
18014	17955	199410222025212093	SUHARYANTI DWI KURNIASARI
18015	17945	198711192025212066	NOVI DERPITA
18016	17946	199007052025212085	KARTINA
18017	17947	198812122025212104	RENI ANGGRAENI
18018	17948	198903062025212073	SITI YAYU RATNASARI
18019	17954	198312192025212034	ALIA TUDAHLIA
18020	17949	198905102025212101	INDI KUSDIANI
18021	17950	198905072025211106	EGI GUSTAMAN
18022	17951	199709162025212060	CICI NURDIANTI
18023	17952	197312232025211023	ACHMAD SYARKONI
18024	17953	199405122025212083	NURAENIYAH
18025	17956	198909142025212078	TRIA SUSANTI
18026	17957	199306042025211069	IMAN FIRDAUS
18027	17958	198811062025211081	AHMAD RIFAI
18028	17959	198803182025211073	ERWIN SAPUTRA
18029	17960	199201242025212073	WIDIA PUTRI UTAMI
18030	17961	199610232025212072	NURMILA
18031	17962	197709142025212030	FITRIAH
18032	17963	198310232025212046	OKTARIA
18033	17964	198201092025212039	UMIYANI
18034	17965	197806262025212040	SITI ROCHANI
18035	17966	197411242025212020	SITI SUHAYA
18036	17967	198312102025211087	ADE IRWAN
18037	17968	197711182025211024	KUSEN
18038	17969	199202132025211079	WAFINALA
18039	17979	198310062025211055	YOSSE OCTAQUINO
18040	17970	197406082025212022	UCU SITI ROGAYAH
18041	17971	197508272025212009	TITIN AGUSTINA
18042	17972	197607272025211059	SUDARMAN
18043	17973	197606232025212017	ETRINA DESFI
18044	17980	198212312025212097	KURNIASIH SETIAWATI
18045	17974	197803082025211032	BUDI NURCAHYO
18046	17975	197409232025211028	ABDUL AZIS
18047	17976	198208172025212077	SULISTIANAH
18048	17977	197711022025211036	ABDUROHMAN
18049	17978	198105082025211063	RUDI JAKARIANTO
18050	17981	199301172025212063	YAYAH MARDHIAH
18051	17982	198512122025211129	AAN SUPRIANDI
18052	17983	200002092025212058	ANNISA FEBRIANA
18053	17984	198607312025212057	RIA IRPIYANTI
18054	17985	197811142025212016	DIAN NOVIANTI
18055	17986	197808162025211063	AGUS SUPRIYADI
18056	17987	197608182025211053	AGUS SUPRIADI
18057	17988	199402112025211080	DJODI HUTOMO
18058	17989	198403032025212091	HENY EVANDARI
18059	17990	199410302025212085	LUVI NURVIANI
18060	17996	199806192025212062	DESI LESTARI
18061	17991	197903292025212020	WIWIK WINARTI
18062	17992	198102012025212048	SRIYATI
18063	17993	197405072025212023	SUSIANI
18064	17994	199508172025212145	KAMINAH
18065	17995	199708172025212144	RIZKA AULIYAA RENU WIHARJA
18066	17997	199804022025211053	ACHMAD NURHADI
18067	17998	199705312025211061	SYAHRUL UMAM EFFENDI
18068	17999	199705132025211058	KRISNA
18069	18000	199704282025211057	RIZKY AULIA MUBAROK
18070	18001	199705142025212068	MAHARANI YUNITA
18071	18003	200010212025212033	FITRIYANI
18072	18004	199705142025211063	MUHAMMAD RAKHA PRATAMA
18073	18005	200008052025212034	ADELIA NURUL PUTRI
18074	18006	199910292025211040	PAISAL
18075	18007	199908152025212062	SAFITRI
18076	18008	199907142025211045	M FIKRI ALAMSYAH
18077	18009	199901202025211037	LINGGAR TOFANY SETIAWAN
18078	18010	199812132025211036	M. ALFARIZI KOMARRULLAAH
18079	18011	199810222025211046	AGUNG WINARSO
18080	18037	198812062025212070	NIA KURNIASIH
18081	18012	199809302025212060	SRI ASTUTI
18082	18013	199805062025211041	MUCHAMAD FARCHAN ALDIANSYAH
18083	18014	199701122025211056	AHMAD BAHRU RAHMATULLAH
18084	18015	199608102025212095	NOVIANA SARI
18085	18016	199511302025211069	MUHAMAD BASIR
18086	18017	199510202025211081	IRWAN NURHIDAYAT
18087	18018	199509032025211079	AHMAD SLAMET
18088	18019	199306272025212091	NUR AZIZAH
18089	18020	199212282025212082	DENISSA
18090	18021	199211092025212090	SITI RAHMAWATI
18091	18022	199208022025211080	FAISHAL FAHMI PRASETYA
18092	18023	199207102025212092	JULIAWATI
18093	18024	199204252025212087	NILA AYU AFRIANI
18094	18025	199204062025212089	WITRI FITRIYA
18095	18026	199111162025212101	RENI ANGGRAENI
18096	18027	199111142025212080	FUJI LESTARI
18097	18028	199110142025211090	RIYAN GUNAWAN
18098	18029	199012282025211100	RAMDANI
18099	18030	199006262025212094	ESTI RAHAYU
18100	18031	199005232025211082	REY ZETAMA KAPISA
18101	18032	198210022025211074	ENDANG SURATMAN
18102	18033	198910042025211072	MUHAMAD ISWANDI
18103	18034	198908052025211108	RAY SAPUTRA
18104	18035	198905312025212062	NIMAS MAFTUHA RAHMAH
18105	18036	198905112025211079	EKO CAHYO NUGROHO
18106	18038	198808022025211078	FERY FIRMANSYAH
18107	18039	198807042025212085	IYAN HARIYANTI
18108	18040	198806242025211097	PERDIANSYAH
18109	18041	198803222025211055	INDRA KUSUMA WARDANY
18110	18047	198611112025211127	MUHAMMAD LUTHFI KOMARUDIN
18111	18042	198712092025212061	SIPAH PAUJIAH
18112	18043	198709292025212065	FAJARIAH ARDIANA
18113	18044	198709162025211085	ARI HANDOKO
18114	18045	198705242025212035	MEGAWATI
18115	18046	198612042025212079	DESSY KURNIAWATI
18116	18048	198607032025211104	FERI UTAMA PUTRA
18117	18049	198601272025212055	FAUZIAH WULANSARI
18118	18050	198209152025211087	AHMAD DAHLAN
18119	18051	198601072025211076	NANANG JANU HENDRO ISMOYO
18120	18052	198511082025212053	IRMA PRATIWI
18121	18054	198507312025212040	TITIK RAHAYU
18122	18055	198506162025212074	NDARI SETIANINGSIH
18123	18056	198506162025211108	RAHMAT SOLEH
18124	18057	198506152025212063	FITRIYA UTAMI
18125	18058	198409292025212054	SITI HUSNIAH
18126	18059	198405262025211063	WILLI HANDANI
18127	18060	198404052025211097	MUHAMMAD MANSUR
18128	18061	198404012025212057	DEWI PRASTIWI
18129	18062	198402072025211072	BARKAH EKO SUSANTO
18130	18087	197807022025211053	MUHAMAD ZUMRI
18131	18063	198312302025212037	DESY INDRAYATI
18132	18064	198310082025212052	SITI ROSYIDAH
18133	18065	198306172025212035	SRI HAYATI
18134	18066	198305142025212046	ROSYANTI PURNAMASARI DEWI
18135	18067	198303252025212060	MARYATI
18136	18068	198208022025212057	SITI DEWI ROUDHOTUL JANAH
18137	18069	198204282025212045	SRI MULYANI
18138	18070	198202012025211078	SUBUR
18139	18071	198201182025211066	HARUN AL GURUH
18140	18072	198112212025212035	RENI HIYANTI
18141	18073	198110252025211039	AJIS MUHSIN
18142	18074	198102252025212031	WIWIN SETIYAWATI
18143	18075	198101292025212029	YENNI PUSPITA
18144	18076	198009012025212035	DESI PIRGI HASTUTI
18145	18112	197412102025212025	TITIN SUHAEBAH
18146	18077	198007312025211053	KASMIN
18147	18078	198007112025211058	EDDI FIRMAN SUKATON
18148	18079	198006292025212027	TETY YUNIARSIH
18149	18080	198004092025212031	ELIYAWATI
18150	18081	197910302025211042	DHANI KURNIAWAN
18151	18082	197904182025212037	DEDE SITI JUBAEDAH
18152	18083	197904122025212043	SITI ANISAH
18153	18084	197811262025212022	SRI HARTATI
18154	18085	197808012025211063	MOHAMAD DENNY RAMADHAN S
18155	18086	197202122025212011	SRI JURIASIH
18156	18088	197805252025212044	DEFRINA
18157	18089	197804052025211067	ABDURACHMAN WAHIDIN
18158	18090	197801072025211040	SURYA ALAM
18159	18091	197710232025212026	NINING ROHANI
18160	18105	197509082025212022	SRI MURNI
18161	18092	197709192025212019	LISA
18162	18093	197708292025211038	ABDUL ROHMAN KURNIA
18163	18094	197708252025212021	ELA KOMALASARI
18164	18095	197701012025211102	UJANG HILMAN
18165	18106	197508062025211050	PURWANTO
18166	18096	197612072025212024	SRI SUPRIHATINI
18167	18097	197505052025212054	YOHANAH
18168	18098	197609252025212011	NURLAELA
18169	18099	197509112025212018	DINI TRIANA
18170	18100	197607152025212035	POPON ROHAYATI
18171	18101	197701102025212024	LITA SUHITA FATIMAH
18172	18102	197606152025211079	ANDRI PURWANTO
18173	18103	197604172025212017	HERNAWATI
18174	18104	197512092025212017	DESI SUSANTI
18175	18213	198907112025211099	TEGUH SANTOSA
18176	18107	197507282025212017	ANAH SUTIANAH
18177	18108	197505272025212024	MINTARSIH
18178	18109	197505052025212052	MELLIA SUNDARI
18179	18110	197505042025211081	HERIYANTO
18180	18111	197501012025212041	MUNIROH
18181	18214	198907072025211114	AAN DWI YULIANTO
18182	18113	197411152025211019	NOVI HERMAWAN
18183	18114	197907012025212047	INDAH KOMALASARI
18184	18115	197409062025211033	IWAN SETIAWAN
18185	18116	197409032025212013	SOPIAH
18186	18122	197405212025212011	ENNY TRIASTUTY
18187	18117	198001122025212042	SITI SAFAAH
18188	18118	197407222025212017	NOORMALA
18189	18119	197406232025212014	HERIYATI
18190	18120	198001132025212023	NURHASANAH
18191	18121	198004042025212043	ROFIQOH
18192	18123	198004142025212042	KHUSNUL KHOTIMAH
18193	18124	198005242025212033	SITI RODIAH
18194	18125	198008192025212023	DESSY MAHRANI LUBIS
18195	18126	198011062025212033	NANA MUJAYANAH
18196	18127	198109212025212044	MIDAH FRIDA
18197	18128	198110242025212033	RITA
18198	18129	198006012025211072	MOHAMMAD HASAN BAHRI
18199	18130	199404242025212128	ANISA SHOLIKHAH
18200	18131	197307012025211076	SUTRISNO
18201	18150	197207152025212019	ENENG KARTINI
18202	18132	199308112025211081	AGUS PANDAMULYA
18203	18133	197207052025212015	SRI SUHARTI
18204	18134	198207302025211046	MUHAMMAD AFIFUDIN
18205	18135	197304232025212010	ADRI SUSANTI
18206	18136	197209272025212008	DEDEH RIMASARI
18207	18137	198208172025212080	PURNAWATI
18208	18138	197209272025212005	MINTARSIH
18209	18139	197206202025212012	ADE ARIYANTI AR.
18210	18140	197208302025211017	AGUS SUROSO
18211	18141	199308292025212068	MUTIARA RAHAYU ANJANI
18212	18142	198303112025212057	NENENG SOVIA DININGSIH
18213	18143	197208122025212015	RITA
18214	18144	198305212025212042	NENIH LINGGASARI
18215	18182	196901162025211011	H. ASDA
18216	18145	197404152025212021	SRIKANTI
18217	18146	197403072025212011	NURLAELAH
18218	18147	198306252025212053	MAS LARASSARI
18219	18148	197310122025211034	USEP SAPARUDIN
18220	18149	198308032025212040	INDAH AGUSTRIANI
18221	18151	197308152025212026	HOLILAH HAMJAH
18222	18152	197307122025212019	SUPIYATI
18223	18153	198401192025211049	EKO BAMBANG CHRISTIAWAN
18224	18154	197205132025212017	HERLINA
18225	18155	197202022025211053	EDI PRAYITNO
18226	18156	198404112025212047	YULIANAH
18227	18157	197111182025212010	SRI MULYANI
18228	18158	197111162025211011	FITRIANA BERLIAN
18229	18159	198407192025212048	IRDA JULIANIDA
18230	18160	197110242025212008	INDOIYAH
18231	18161	197110112025212008	FITRIYAH
18232	18162	197106102025211028	MUCHAMAD DJAMALUDIN
18233	18163	198408282025212051	ULUMUL AZMIATI
18234	18164	199301012025212170	LAELA RIZKI AMALIYAH
18235	18165	197104062025212017	HASTUTI
18236	18166	197103032025212008	HALIMAH
18237	18167	197010062025211031	ENDANG JAENUDIN
18238	18168	197010032025212004	PURWATININGSIH
18239	18169	198501092025212071	DEDEH NURHAENI
18240	18170	197009052025212010	SUKARIAH
18241	18171	199210272025212072	ISMAYANTI
18242	18172	198502182025211056	HEPRI HUTASOIT
18243	18173	197007222025211012	ANDI LUKMAN
18244	18174	197005232025211017	SUHENDRA
18245	18175	198505292025211075	ADE HILMAN
18246	18176	196908182025212016	SUCARTI
18247	18177	198508032025212055	LASTRI ASNINGSIH
18248	18178	196907262025211013	HERIYANTO TANTOMO
18249	18179	196907032025211020	ERKIN
18250	18180	198510022025212055	LIDYA SEREFINA TRISTANTI
18251	18181	196905242025212003	TATI SUMYATI
18252	18183	198603132025211108	MARTIN RIANTIARNO
18253	18184	196901082025212004	YOYOH JUBAEDAH
18254	18185	199207082025212088	ARUM TRESNOWATI
18255	18186	198603162025212062	SITI POPI FAUZIAH
18256	18187	196806212025211017	RAHMAT SETIAWAN
18257	18189	199206122025212102	ENENG SITI NURSAADAH
18258	18190	198611292025211075	TRI YUDHIARTO
18259	18191	199201262025212072	NENENG HASANAH
18260	18192	198702082025211077	SIGIT SETIAWAN
18261	18193	198703202025211080	AHMAD SUHERI NASUTION
18262	18194	198704292025212053	YANTI NURHAYATI
18263	18195	198803102025212071	KRISTINA RANING
18264	18196	199112052025212080	NINING SULASTIYA
18265	18197	199012162025212068	YURINA NDRURU
18266	18198	199110142025212085	UPI SARIPAH
18267	18199	199011122025211090	FENDI CATUR NUGROHO PRIAMBONO
18268	18200	198805152025212120	LIA RIANTI
18269	18201	199010102025211173	NUGROHO TRI ARGIYANTO
18270	18202	198710232025212064	HENI MAIELA SARI
18271	18240	198303262025211061	SUHERMAN
18272	18203	198806292025211078	AGUNG CAHYA PURNAMA
18273	18204	198808042025212077	YETI NURAENI
18274	18205	199005232025212094	NURPUSPA ASMARAHANI MEIDAYANTI
18275	18206	199004162025212094	FRANCISCA PUTRI RETNO SETIOWATI
18276	18207	198810102025211218	WAHYUDIN
18277	18208	199001192025212081	ELA NURMALASARI
18278	18209	199001192025211074	MUHAMAD NUR
18279	18210	198811262025212071	MUGI PRATIWI
18280	18211	198908142025211107	FAUZI AHMADI
18281	18212	198908022025211095	WAHYUDI FEREAN
18282	18215	198902252025211096	DWI SETIYONO
18283	18216	198906242025211092	TRI PRASETIO
18284	18217	198905252025212130	DESAK MADE PURNA TIRTAWATI
18285	18218	198904052025211119	ENDANG JATMIKA
18286	18219	198904082025212086	SUHAEMI
18287	18220	198904222025212084	KHOIRUNISA
18288	18221	197901142025211041	KUSMANA
18289	18222	198811302025211075	NINDYA ADI PUTRA
18290	18223	197309072025212010	MARKHAMAH
18291	18224	197908102025211081	AGUS TIARAWAN
18292	18225	198405182025212055	RAHMAWATI
18293	18226	198306092025212055	ANNISA YUNI HERMAWATI
18294	18227	198510122025212063	NENENG WAHYU SOLIHAT
18295	18228	198901042025211096	EDI PAMUNGKAS
18296	18229	197102272025212008	ELIH
18297	18230	200006052025212042	RACHMI RODIANTY AMALIA
18298	18231	198807102025211143	HENDRIK GUNAWAN
18299	18232	198805042025212091	SITI MUNAWAROH
18300	18233	197103282025211018	AGUS SUTRISNO
18301	18234	199509292025211078	SABRI
18302	18235	197408052025211058	NURHADI
18303	18236	198609162025212054	NIRMA HESTARISA
18304	18237	199403072025212070	TUTI AMALIAH
18305	18238	197404272025211027	RUDI
18306	18239	196909122025212008	MARLENA
18307	18241	198304052025212062	EVI SUPIYATI
18308	18242	198711172025212059	INDAH PERMATA PRAMUSHINTA
18309	18243	199707112025211048	MUHAMAD RISALDI
18310	18244	199903262025212049	SITI HARIYATUL HAFIFAH
18311	18293	198910152025211071	AHMAD HAPIPI
18312	18245	199911142025211023	MUHAMAD RIFKY KUSUMA HADI
18313	18246	199608092025212062	IDA FARIDAH
18314	18247	199611042025212065	ARIFANI CHOIRUNISA
18315	18248	199611222025212082	MARIFATUL ULFA
18316	18249	199807072025212061	DHEA JULIYANA
18317	18250	199912242025212041	NUR AIDAH
18318	18251	198904042025212115	LIDIA MARSIH
18319	18252	199501202025211067	AHMAD TURMUZI
18320	18253	199504252025212091	SITI WULANDARI
18321	18254	199711012025212068	EUIS DINI NOVIYANTI
18322	18255	199509102025211091	EKO SEPTIADI
18323	18256	199504302025212075	ARYUSNI NOVITA SARI
18324	18257	199508212025212105	PUTRI DEWI ASTUTI
18325	18258	199509222025212075	SITI YULIYANAH
18326	18259	199510182025212071	NI MADE MEGA CHRISTINA DAMAYANTI
18327	18260	199511142025212077	WARDAH CHUMAIRAH
18328	18261	199303272025211096	RICKY ELVYANDRI
18329	18262	199402262025212065	SITI SAMROTUL PUADAH
18330	18263	199502252025211066	RIZKI FEBRIANSYAH
18331	18264	199609272025212075	ROPIATUL HUJAJIAH
18332	18265	199602182025211045	MUHAMAD IQBAL WAHIB
18333	18266	200009152025212032	NADIYA FAUZIAH
18334	18267	199912042025212045	ANGGUN MAELATUL FAUZIAH
18335	18268	199706032025212079	AZIZAH ASRI FAUZIAH
18336	18269	199708302025212054	DIAH ASWINDA BAYU R
18337	18270	200011232025211034	AINU FIJAR
18338	18271	197604132025211040	ADE SONJAYA
18339	18272	199504192025212085	SRI AULIA APRIANI
18340	18273	199410072025212083	JUNARIAH
18341	18274	199408182025212096	RIRIN PUTRIANI MAWADDAH
18342	18275	199406102025211083	OKA MUHAROM PADILAH
18343	18276	199403182025212090	AZIZA ISMI MARGIYAN NINGSIH
18344	18277	199308082025212108	SRI ULANDARI
18345	18278	198301112025212038	USNIYAH
18346	18279	199308232025212101	SITI RODIAH
18347	18280	199307022025212073	ISTIANATUN NAMIROH
18348	18281	198405132025212062	PUTRI UTAMININGSIH
18349	18282	198407232025212052	ELFRIDA
18350	18283	199205272025211081	ALDY AYATULLAH
18351	18284	199211162025211090	JAMALUDIN AL AFGANI
18352	18285	199209112025212076	MARLENI
18353	18286	198610172025212065	EVI SOLIHATUN FADILAH
18354	18287	199112122025212118	OMSAH
18355	18305	199205272025211080	HIMAWAN JAJANG PURNAMA
18356	18288	199111022025211078	DADAN
18357	18289	199105292025212072	ALIF CAHAYA MARIAM SABATINI
18358	18290	198711102025211131	IWAN FIRMANSAH
18359	18291	199104022025212099	OIS MIATI HOLISOH
18360	18292	199005152025212096	SITI WULANDARI
18361	18294	198902042025211075	INDRA LESMANA
18362	18295	198906052025212101	ASTUNAH
18363	18296	199710012025212082	ULFA SARI
18364	18297	197803142025211041	SARIFUDIN
18365	18298	199207082025211095	HAERUL ULUM
18366	18299	198112202009012008	IDHA FARIDA, S.M
18367	18300	199001012025212244	BAETUN NUPUS
18368	18301	197507102025212049	SUMIATI
18369	18302	199303232025211137	GANJAR AGUNG PRABOWO
18370	18303	198904282025212071	SITI MARTINI MELANI
18371	18304	199905042025211029	DIKI DARMAWAN, S.M
18372	18306	197302252025211020	SAMSUDIN
18373	18307	197010052025211032	AYI RUSNENDAR
18374	18308	198602252025211075	AHMADI
18375	18309	198807172025211136	JAMAT
18376	18310	199706132025211055	MOCHAMAD AZI HAETAMI
18377	18311	198606072025211104	YUNANTO RIYADI, S.IP
18378	18312	198504132025212041	DEVI RACHMAWATI, SH
18379	18313	199509292025211077	PUJA SAKTI RAHAYU, S.Kom.
18380	18314	199011042025211087	BAMBANG ARDY NUGROHO, S.H
18381	18315	198602072025211059	JOKO WASISTO, S.Kom
18382	18317	198812232025212067	TISA DESIANA, S.Pd
18383	18318	200007202022081001	Muhamad Rizal Yulianto, S.Tr.IP
18384	18319	198711092006021003	IRWAN, S.STP
18385	18320	198201232010012001	SARI LESTARI, S.E
18386	18321	199911062022081001	ANTONIUS BARNABAS ALA WOHUNG, S.Tr.IP.
18387	18322	199908282022082001	Tika Kramelia,, S.Tr.IP.
18388	18323	199801072022081001	SYARIF HIDAYAH RAMADHAN, S.Tr.IP.
18389	18324	200002182022081001	DAVA FEBRATAMA, S.Tr.IP.
18390	18325	198509262014031002	JORANG ERIC GILERMI, S.H
18391	18326	200005192021082002	DWI MEILINDA AYU NINGSIH, S.IP.
18392	18327	198705222011012005	CATUR MULYASARI, A.Md.Keb.
18393	ADM-031188	admin01.diskominfo@kabtangerang.go.id	Muhamad Tarekh
\.


--
-- Data for Name: devices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.devices (sn, name, device_name, mac_address, ip_address, fw_version, platform, last_activity, timezone, verified, initial_sync_completed, user_count, transaction_count, opd_id, registered_by, anti_spoofing_enabled) FROM stdin;
BP2A.250605.031.A3	Absensi Diskominfo	samsung SM-X526B	\N	10.10.10.42	\N	Android 16	2026-06-08 11:18:19	Asia/Jakarta	t	f	0	1	1	4	f
RKQ1.201112.002	Mesin Kiosk Anak magang	Kiosk Mobile	\N	10.10.10.121	\N	Android	2026-11-27 17:22:39.117242	Asia/Jakarta	t	f	0	18	1	4	f
BE4B.251210.005	Mesin Kiosk	Kiosk Mobile	\N	10.0.2.15	\N	Android	2026-08-27 14:59:28.275783	Asia/Jakarta	t	f	0	0	1	4	t
AE3A.240806.046.T1	Mesin Kiosk	google Pixel Tablet	\N	10.0.2.16	\N	Android 15	2026-08-27 20:14:46.194791	Asia/Jakarta	t	f	0	0	1	4	t
\.


--
-- Data for Name: hari_libur_custom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hari_libur_custom (id, tanggal, keterangan, created_at) FROM stdin;
1	2026-06-19	Cuti Test Diskominfo	2026-06-18 10:34:13.793797
\.


--
-- Data for Name: jadwal_kegiatan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jadwal_kegiatan (id, nama_kegiatan, keterangan, alamat_lokasi, latitude_target, longitude_target, radius_toleransi, tanggal_mulai, tanggal_selesai, opd_id, created_by, created_at, is_global, jam_mulai, jam_selesai) FROM stdin;
2	Rapat Uji coba 02	test	smart building Tigaraksa	-6.268584	106.48549	100	2026-06-17	2026-06-20	1	4	2026-06-15 08:59:52.944525	f	\N	\N
7	Rapat Gabungan	Test Rapat Gabungan	smart building Tigaraksa	-6.268528	106.485586	100	2026-06-15	2026-06-15	\N	1	2026-06-15 13:23:36.280615	t	13:45:00	15:30:00
8	Rapat Besok	Test Rapat	Kantor Bupati Tangerang	-6.269854	106.484351	100	2026-06-17	2026-06-20	\N	1	2026-06-15 15:02:14.878705	t	08:00:00	15:00:00
9	Test Jadwal kegiatan	Rapat koominfo pmindahan data	Diskominfo Kabtangerang	-6.268549	106.485645	100	2026-09-01	2026-09-01	1	4	2026-09-01 09:20:15.238027	t	09:20:00	10:00:00
1	Rapat Uji coba	mencoba fitur baru	smart building Tigaraksa	-6.274325	106.485349	100	2026-06-15	2026-06-17	1	1	2026-06-15 07:11:58.024898	f	07:00:00	17:00:00
\.


--
-- Data for Name: master_jam_kerja; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.master_jam_kerja (id, nama_shift, jam_masuk, jam_pulang, mulai_scan_masuk, akhir_scan_masuk, mulai_scan_pulang, akhir_scan_pulang, menit_toleransi, is_lintas_hari, abaikan_libur, opd_id, created_at) FROM stdin;
2	Shift Pagi Operasional	07:00:00	15:00:00	05:30:00	10:00:00	14:00:00	18:00:00	15	f	t	\N	2026-10-28 15:45:56.144133
3	Shift Siang Operasional	14:00:00	22:00:00	12:30:00	17:00:00	21:00:00	23:59:00	15	f	t	\N	2026-10-28 15:45:56.144133
4	Shift Malam (Lintas Hari)	21:00:00	06:00:00	19:30:00	23:59:00	05:00:00	09:00:00	15	t	t	\N	2026-10-28 15:45:56.144133
1	Reguler	07:30:00	16:00:00	06:00:00	12:00:00	15:00:00	20:00:00	30	f	f	\N	2026-10-28 15:45:56.144133
6	JK Anak Magang	08:00:00	15:00:00	07:00:00	10:00:00	15:00:00	19:00:00	15	f	f	\N	2026-10-29 11:24:53.727957
\.


--
-- Data for Name: master_opd; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.master_opd (id, nama_opd, kode_opd, alamat_opd, created_at) FROM stdin;
1	Dinas Komunikasi dan Informatika	OPD-001	\N	2026-03-30 09:03:43
2	TEST	OPD-999	\N	2026-04-02 02:58:15
3	Dinas Sosial	OPD-002	\N	2026-06-12 07:25:37.465712
4	Test Opd 003	OPD-003	\N	2026-07-07 09:00:56.500787
5	Test lagi	OPD-992	\N	2026-09-01 11:43:57.594617
\.


--
-- Data for Name: presensi_asn; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.presensi_asn (log_id, user_id, nip, user_pin, nama_lengkap, opd_id, jam_kerja_id, tanggal_tugas, waktu_scan, tipe_absen, status_kehadiran, keterlambatan_menit, device_sn, foto_presensi, spot_sync_status, spot_synced_at, spot_response) FROM stdin;
37	42	200103052025041004	14460	sultan muhammad habibi	1	1	2026-10-21	2026-10-21 09:33:10.75991	IN	ON_TIME	0	RKQ1.201112.002	\N	synced	2026-11-17 13:06:13.080802	HTTP 200: OK
41	24	199407272022031007	12458	FAJAR YULIYANTO	1	1	2026-11-27	2026-11-27 16:44:55.84223	OUT	ON_TIME	0	RKQ1.201112.002	/static/uploads/presensi/2026/11/27/199407272022031007_OUT_164455.webp	synced	2026-11-27 16:44:56.625513	HTTP 200: OK
42	23	199111042022031002	12166	Syafrizal Riony	1	1	2026-11-26	2026-11-26 07:45:00	IN	ON_TIME	0	RKQ1.201112.002	/static/uploads/presensi/2026/11/26/199111042022031002_IN_074500.webp	synced	2026-11-27 16:49:20.845538	HTTP 200: OK
23	10	198507172020121004	11612	Budi Kurniawan	1	1	2026-06-08	2026-06-08 11:18:19	IN	LATE	198	BP2A.250605.031.A3	\N	synced	2026-11-19 13:28:23.16997	HTTP 200: OK
43	23	199111042022031002	12166	Syafrizal Riony	1	1	2026-11-27	2026-11-27 07:45:00	IN	ON_TIME	0	RKQ1.201112.002	/static/uploads/presensi/2026/11/27/199111042022031002_IN_074500.webp	synced	2026-11-27 16:51:22.209481	HTTP 200: OK
44	25	199412022022032011	12046	Deroshinta Dwi Ning Tias	1	1	2026-11-27	2026-11-27 07:45:00	IN	ON_TIME	0	RKQ1.201112.002	/static/uploads/presensi/2026/11/27/199412022022032011_IN_074500.webp	synced	2026-11-27 16:52:54.989983	HTTP 200: OK
20	10	198507172020121004	11612	Budi Kurniawan	1	1	2026-05-11	2026-05-11 11:52:11	IN	LATE	232	RKQ1.201112.002	\N	synced	2026-11-17 13:02:04.398977	HTTP 200: OK
45	25	199412022022032011	12046	Deroshinta Dwi Ning Tias	1	1	2026-11-25	2026-11-25 07:45:00	IN	ON_TIME	0	RKQ1.201112.002	/static/uploads/presensi/2026/11/25/199412022022032011_IN_074500.webp	synced	2026-11-27 17:22:39.308771	HTTP 200: OK
\.


--
-- Data for Name: presensi_kegiatan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.presensi_kegiatan (id, kegiatan_id, nip, waktu_scan, device_sn, latitude_scan, longitude_scan) FROM stdin;
1	9	admin01.diskominfo@kabtangerang.go.id	2026-09-01 09:20:29.362251	RKQ1.201112.002	-6.2684988	106.4857229
\.


--
-- Data for Name: presensi_non_asn; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.presensi_non_asn (log_id, non_asn_id, nik, nama_lengkap, opd_id, jam_kerja_id, tanggal_tugas, waktu_scan, tipe_absen, status_kehadiran, keterlambatan_menit, device_sn, foto_presensi) FROM stdin;
35	57	1234567860864315	rizky	1	6	2026-08-27	2026-08-27 11:31:28.374456	IN	LATE	91	RKQ1.201112.002	\N
36	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-02	2026-04-02 11:05:45	IN	ON_TIME	0	WEB_APP_01	\N
37	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-07	2026-04-07 11:41:06	IN	ON_TIME	0	WEB_APP_01	\N
38	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-08	2026-04-08 11:52:46	IN	LATE	232	WEB_APP_01	\N
39	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-08	2026-04-08 18:24:39	OUT	ON_TIME	0	WEB_APP_01	\N
40	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-09	2026-04-09 10:16:24	IN	LATE	136	WEB_APP_01	\N
41	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-10	2026-04-10 15:41:32	OUT	ON_TIME	0	WEB_APP_01	\N
42	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-11	2026-04-11 18:18:23	OUT	ON_TIME	0	WEB_APP_01	\N
43	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-14	2026-04-14 10:25:45	IN	LATE	145	WEB_APP_01	\N
44	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-15	2026-04-15 09:15:50	IN	LATE	75	HP_Anak_magang	\N
45	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-02	2026-04-02 11:05:45	IN	ON_TIME	0	WEB_APP_01	\N
46	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-16	2026-04-16 09:35:40	IN	LATE	95	HP_Anak_magang	\N
47	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-21	2026-04-21 09:00:13	IN	LATE	60	HP_Anak_magang	\N
48	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-28	2026-04-28 09:38:21	IN	LATE	98	HP_Anak_magang	\N
49	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-29	2026-04-29 09:24:27	IN	LATE	84	RKQ1.201112.002	\N
50	61	0311887910932715	Muhamad Tarekh	1	6	2026-04-30	2026-04-30 11:42:06	IN	LATE	222	RKQ1.201112.002	\N
51	61	0311887910932715	Muhamad Tarekh	1	6	2026-05-04	2026-05-04 15:09:33	OUT	ON_TIME	0	RKQ1.201112.002	\N
52	61	0311887910932715	Muhamad Tarekh	1	6	2026-05-05	2026-05-05 08:34:33	IN	LATE	34	RKQ1.201112.002	\N
53	61	0311887910932715	Muhamad Tarekh	1	6	2026-05-06	2026-05-06 07:15:42	IN	ON_TIME	0	RKQ1.201112.002	\N
54	61	0311887910932715	Muhamad Tarekh	1	6	2026-05-11	2026-05-11 11:07:09	IN	LATE	187	RKQ1.201112.002	\N
55	61	0311887910932715	Muhamad Tarekh	1	6	2026-06-03	2026-06-03 09:48:56	IN	LATE	108	RKQ1.201112.002	\N
56	61	0311887910932715	Muhamad Tarekh	1	6	2026-06-08	2026-06-08 10:00:29	IN	LATE	120	RKQ1.201112.002	\N
57	61	0311887910932715	Muhamad Tarekh	1	6	2026-06-11	2026-06-11 08:39:33	IN	LATE	39	RKQ1.201112.002	\N
58	61	0311887910932715	Muhamad Tarekh	1	6	2026-06-12	2026-06-12 09:09:57	IN	ON_TIME	0	RKQ1.201112.002	\N
59	61	0311887910932715	Muhamad Tarekh	1	6	2026-06-15	2026-06-15 08:36:01.375786	IN	ON_TIME	0	RKQ1.201112.002	\N
60	61	0311887910932715	Muhamad Tarekh	1	6	2026-06-18	2026-06-18 08:48:34.389618	IN	ON_TIME	0	RKQ1.201112.002	\N
61	61	0311887910932715	Muhamad Tarekh	1	6	2026-07-08	2026-07-08 09:21:28.720139	IN	ON_TIME	0	RKQ1.201112.002	\N
62	61	0311887910932715	Muhamad Tarekh	1	6	2026-08-12	2026-08-12 16:00:36.83109	OUT	ON_TIME	0	RKQ1.201112.002	\N
63	61	0311887910932715	Muhamad Tarekh	1	6	2026-08-20	2026-08-20 10:52:20.64545	IN	LATE	52	RKQ1.201112.002	\N
64	61	0311887910932715	Muhamad Tarekh	1	6	2026-08-27	2026-08-27 11:29:41.17778	IN	LATE	89	RKQ1.201112.002	\N
65	61	0311887910932715	Muhamad Tarekh	1	6	2026-09-15	2026-09-15 08:53:47.543288	IN	ON_TIME	0	RKQ1.201112.002	\N
66	61	0311887910932715	Muhamad Tarekh	1	6	2026-10-21	2026-10-21 11:42:45.355646	IN	LATE	102	RKQ1.201112.002	\N
67	61	0311887910932715	Muhamad Tarekh	1	6	2026-10-28	2026-10-28 10:47:04.649039	IN	LATE	47	RKQ1.201112.002	/static/uploads/presensi/2026/10/28/031188791093271576_IN_104704.webp
68	61	0311887910932715	Muhamad Tarekh	1	6	2026-06-30	2026-06-30 08:36:51.601492	IN	ON_TIME	0	RKQ1.201112.002	\N
69	61	0311887910932715	Muhamad Tarekh	1	1	2026-10-29	2026-10-29 09:32:35.889726	IN	ON_TIME	0	RKQ1.201112.002	/static/uploads/presensi/2026/10/29/031188791093271576_IN_093235.webp
\.


--
-- Data for Name: roster_jadwal_shift; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roster_jadwal_shift (id, user_id, tanggal, jam_kerja_id, keterangan, created_at, non_asn_id) FROM stdin;
1	\N	2026-10-03	6	Roster Bulanan	2026-10-29 11:26:20.215429	57
2	\N	2026-10-04	6	Roster Bulanan	2026-10-29 11:26:20.221781	57
3	\N	2026-10-03	6	Roster Bulanan	2026-10-29 11:26:20.224778	58
4	\N	2026-10-04	6	Roster Bulanan	2026-10-29 11:26:20.225779	58
\.


--
-- Data for Name: sn_mesin; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sn_mesin (sn, opd_id, nama_lokasi) FROM stdin;
AE3A.240806.046.T1	1	Kiosk Mobile
BP2A.250605.031.A3	1	Kiosk Mobile
BE4B.251210.005	1	Kiosk Mobile
RKQ1.201112.002	1	L03
\.


--
-- Data for Name: undangan_kegiatan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.undangan_kegiatan (id, kegiatan_id, opd_id) FROM stdin;
1	1	1
2	1	2
\.


--
-- Data for Name: user_admin; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_admin (id, user_id, bound_device_sn, created_at) FROM stdin;
1	51	\N	2026-04-28 16:47:37
4	4	AE3A.240806.046.T1	2026-05-04 06:24:19
5	4	BP2A.250605.031.A3	2026-06-08 03:47:35
3	4	\N	2026-04-29 05:00:59
6	4	\N	2026-06-17 21:54:42.840597
7	4	\N	2026-06-17 21:56:39.212279
8	4	\N	2026-06-17 21:58:02.385299
9	4	RKQ1.201112.002	2026-06-30 08:34:28.493214
10	4	\N	2026-08-27 08:36:53.453385
11	4	\N	2026-08-27 14:01:09.184375
12	4	BE4B.251210.005	2026-08-27 14:43:21.80064
\.


--
-- Data for Name: user_akses_opd; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_akses_opd (id, user_nip, opd_id, approval_status, created_at) FROM stdin;
\.


--
-- Data for Name: users_asn; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users_asn (user_id, nip, pin, nama_lengkap, username, opd_id, role, password_hash, is_face_registered, approval_status, jam_kerja_id, created_at) FROM stdin;
1	admin001@kabtangerang.go.id	PIN-ADMIN-01	Super Admin Diskominfo	admin001@kabtangerang.go.id	1	super_admin	scrypt:32768:8:1$QPNTesUxemr0VBQW$efff8f0d4da745f5f72dbe9108a129d6a01836d250674f3aab6c619e4e8635a1474f2dbd54da9375d36fd1c7e66093e7656e8c0aaa7f3cd5e666ea68d7a9da84	f	approved	\N	2026-03-30 09:56:16
51	admin999@test.go.id	ADM-BBF5BA	Test999	admin999@test.go.id	2	admin_opd	scrypt:32768:8:1$euXMCFzKNrvVSI2z$6cad94f3944189745097a2a5dd67e698ea2a0fa62526f9712d307e158cc2fb7585b96e4f95134172b2421a0f129cbbfcf24b0efd72d7ba5510a1b21d5c5d80b2	f	approved	\N	2026-04-02 04:39:13
7	197110111997031007	4297	heru susanto	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
8	197312152007011007	74	Cecep Hapipi	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
9	198204222025212002	13678	Niar Afridaniah	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
10	198507172020121004	11612	Budi Kurniawan	admin02.diskominfo@kabtangerang.go.id	1	admin_opd	scrypt:32768:8:1$M51DdphAjeOjbxaV$c56d9ad4c76cbc61f199042d3df3b018e05073e227383ca8a1428d00bb8e1d85895373e609bc23e75142183fb9ee13ee59be3c9c59652027f4de3de0a3010bf7	t	approved	1	2026-04-01 07:47:35
11	198510112020121002	11414	Wawan Duwi Lestari	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
12	198705132020122008	11375	Mellisa Edrianingtyas	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
13	198709072022032003	12509	KANIA ZAKIAH	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
14	198801032022032006	11982	DIAN PUJI KRISTIANI	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
15	198801152010011006	102	Ahmad Taufiq Jamaludin	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
16	198810122025211003	13684	Teddy Hermawan	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
17	199001052019032009	11050	Anita Giriyana Yusuf	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
18	199002182022031004	12378	Achmad Setiawan	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
19	199002212019031009	11055	baihaqi yogie prasetyo	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
20	199003212022032004	12507	Ayu windy astuti	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
21	199010272020121014	11311	Khresnario Surya Gumilang	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
22	199107042020122024	11346	Devita Rulyana	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
23	199111042022031002	12166	Syafrizal Riony	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
24	199407272022031007	12458	FAJAR YULIYANTO	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
25	199412022022032011	12046	Deroshinta Dwi Ning Tias	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
26	199504192020122022	11406	Lismayani Usman	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
27	199506182025042001	14431	Nourmayanti Kencananingtyas	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
28	199508052025041001	14433	Muhammad Mustofa	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
29	199603122025041001	14437	Muhammad Prayogi	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
30	199607172020121012	11269	Isnan Asseghaf	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
31	199608162022032016	12404	SWASTESSA DAMAYANTI	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
32	199610192025212003	13681	Nurul Hikmah	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
33	199701222022032011	11994	NUR FITRIANA	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
34	199705272022032016	12234	Windyana Pusparani	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
35	199706172022031007	11951	Ahmad Rifki Firmansyah	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
36	199709022022031008	12262	Maulana Azka	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
37	199803172022032016	11974	Nabila Sita Farky	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
38	199804162022031005	12064	Ardiansyah	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
39	199808022025212001	13682	Nindy Magfirohtul Ulum	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
40	199902052025211001	13683	MUHAMAD RIZKY IQRA BAHARI	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
41	199908282025042003	14458	Fardilla Rahmawati	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
42	200103052025041004	14460	sultan muhammad habibi	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
43	200110232025042003	14464	NANA OKTAVIANA	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
45	199608302025212058	15564	sylvia irawan winata putri	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
6	196704132001121002	97	Diaz Mardiwibowo	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
4	admin01.diskominfo@kabtangerang.go.id	ADM-031188	Muhamad Tarekh	admin01.diskominfo@kabtangerang.go.id	1	admin_opd	scrypt:32768:8:1$ZMc1iy3NS1VbqFXn$6e643d307406faaaec52354fc981de806d99bcaae86c25bf587c6a34834a8df2f261c7b9a1415edd7b45de9a87e2379e48292456e1585dc43fa6932310678f95	f	approved	6	2026-04-01 07:47:35
44	200203182025212001	14667	NINA SETYAWATI	\N	1	asn	\N	t	approved	1	2026-04-01 07:47:35
\.


--
-- Data for Name: users_non_asn; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users_non_asn (non_asn_id, nik, nama_lengkap, opd_id, jam_kerja_id, is_face_registered, approval_status, created_at) FROM stdin;
57	1234567860864315	rizky	1	6	t	approved	2026-07-08 14:22:22.451511
58	2154034943793492	teguh suwandi	1	6	t	approved	2026-08-12 15:58:50.857242
59	1236312161613161	Eko Setyawan	1	1	t	approved	2026-04-01 07:47:35
60	3603084903850004	Triwulan Ambarwati	1	1	t	approved	2026-04-01 07:47:35
61	0311887910932715	Muhamad Tarekh	1	6	t	approved	2026-04-01 07:47:35
\.


--
-- Name: presensi_log_id_seq; Type: SEQUENCE SET; Schema: backup_legacy; Owner: postgres
--

SELECT pg_catalog.setval('backup_legacy.presensi_log_id_seq', 40, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: backup_legacy; Owner: postgres
--

SELECT pg_catalog.setval('backup_legacy.users_user_id_seq', 58, true);


--
-- Name: audit_logs_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.audit_logs_log_id_seq', 176, true);


--
-- Name: data_pegawai_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.data_pegawai_id_seq', 18393, true);


--
-- Name: hari_libur_custom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.hari_libur_custom_id_seq', 1, true);


--
-- Name: jadwal_kegiatan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jadwal_kegiatan_id_seq', 9, true);


--
-- Name: master_jam_kerja_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_jam_kerja_id_seq', 6, true);


--
-- Name: master_opd_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_opd_id_seq', 3, true);


--
-- Name: master_opd_id_seq1; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_opd_id_seq1', 5, true);


--
-- Name: presensi_asn_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.presensi_asn_log_id_seq', 45, true);


--
-- Name: presensi_kegiatan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.presensi_kegiatan_id_seq', 1, true);


--
-- Name: presensi_non_asn_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.presensi_non_asn_log_id_seq', 69, true);


--
-- Name: roster_jadwal_shift_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roster_jadwal_shift_id_seq', 4, true);


--
-- Name: undangan_kegiatan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.undangan_kegiatan_id_seq', 2, true);


--
-- Name: user_admin_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_admin_id_seq', 12, true);


--
-- Name: user_akses_opd_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_akses_opd_id_seq', 2, true);


--
-- Name: users_asn_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_asn_user_id_seq', 51, true);


--
-- Name: users_non_asn_non_asn_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_non_asn_non_asn_id_seq', 61, true);


--
-- Name: users users_nip_unique; Type: CONSTRAINT; Schema: backup_legacy; Owner: postgres
--

ALTER TABLE ONLY backup_legacy.users
    ADD CONSTRAINT users_nip_unique UNIQUE (user_nip);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: backup_legacy; Owner: postgres
--

ALTER TABLE ONLY backup_legacy.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: data_pegawai data_pegawai_nip_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_pegawai
    ADD CONSTRAINT data_pegawai_nip_key UNIQUE (nip);


--
-- Name: hari_libur_custom hari_libur_custom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hari_libur_custom
    ADD CONSTRAINT hari_libur_custom_pkey PRIMARY KEY (id);


--
-- Name: jadwal_kegiatan jadwal_kegiatan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jadwal_kegiatan
    ADD CONSTRAINT jadwal_kegiatan_pkey PRIMARY KEY (id);


--
-- Name: master_jam_kerja master_jam_kerja_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_jam_kerja
    ADD CONSTRAINT master_jam_kerja_pkey PRIMARY KEY (id);


--
-- Name: master_opd master_opd_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_opd
    ADD CONSTRAINT master_opd_pkey PRIMARY KEY (id);


--
-- Name: presensi_asn presensi_asn_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_asn
    ADD CONSTRAINT presensi_asn_pkey PRIMARY KEY (log_id);


--
-- Name: presensi_kegiatan presensi_kegiatan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kegiatan
    ADD CONSTRAINT presensi_kegiatan_pkey PRIMARY KEY (id);


--
-- Name: presensi_non_asn presensi_non_asn_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_non_asn
    ADD CONSTRAINT presensi_non_asn_pkey PRIMARY KEY (log_id);


--
-- Name: roster_jadwal_shift roster_jadwal_shift_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roster_jadwal_shift
    ADD CONSTRAINT roster_jadwal_shift_pkey PRIMARY KEY (id);


--
-- Name: roster_jadwal_shift roster_jadwal_shift_user_id_tanggal_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roster_jadwal_shift
    ADD CONSTRAINT roster_jadwal_shift_user_id_tanggal_key UNIQUE (user_id, tanggal);


--
-- Name: undangan_kegiatan undangan_kegiatan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.undangan_kegiatan
    ADD CONSTRAINT undangan_kegiatan_pkey PRIMARY KEY (id);


--
-- Name: undangan_kegiatan uq_kegiatan_opd; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.undangan_kegiatan
    ADD CONSTRAINT uq_kegiatan_opd UNIQUE (kegiatan_id, opd_id);


--
-- Name: presensi_kegiatan uq_presensi_kegiatan_nip; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kegiatan
    ADD CONSTRAINT uq_presensi_kegiatan_nip UNIQUE (kegiatan_id, nip);


--
-- Name: user_admin user_admin_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_admin
    ADD CONSTRAINT user_admin_pkey PRIMARY KEY (id);


--
-- Name: user_akses_opd user_akses_opd_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_akses_opd
    ADD CONSTRAINT user_akses_opd_pkey PRIMARY KEY (id);


--
-- Name: users_asn users_asn_nip_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_asn
    ADD CONSTRAINT users_asn_nip_key UNIQUE (nip);


--
-- Name: users_asn users_asn_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_asn
    ADD CONSTRAINT users_asn_pkey PRIMARY KEY (user_id);


--
-- Name: users_asn users_asn_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_asn
    ADD CONSTRAINT users_asn_username_key UNIQUE (username);


--
-- Name: users_non_asn users_non_asn_nik_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_non_asn
    ADD CONSTRAINT users_non_asn_nik_key UNIQUE (nik);


--
-- Name: users_non_asn users_non_asn_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_non_asn
    ADD CONSTRAINT users_non_asn_pkey PRIMARY KEY (non_asn_id);


--
-- Name: idx_presensi_pin_waktu; Type: INDEX; Schema: backup_legacy; Owner: postgres
--

CREATE INDEX idx_presensi_pin_waktu ON backup_legacy.presensi USING btree (user_pin, waktu_presensi);


--
-- Name: idx_presensi_tanggal_tugas; Type: INDEX; Schema: backup_legacy; Owner: postgres
--

CREATE INDEX idx_presensi_tanggal_tugas ON backup_legacy.presensi USING btree (tanggal_tugas);


--
-- Name: idx_users_role; Type: INDEX; Schema: backup_legacy; Owner: postgres
--

CREATE INDEX idx_users_role ON backup_legacy.users USING btree (role);


--
-- Name: idx_presensi_asn_nip_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_presensi_asn_nip_tanggal ON public.presensi_asn USING btree (nip, tanggal_tugas);


--
-- Name: idx_presensi_asn_spot_sync; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_presensi_asn_spot_sync ON public.presensi_asn USING btree (spot_sync_status);


--
-- Name: idx_presensi_asn_tanggal_opd; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_presensi_asn_tanggal_opd ON public.presensi_asn USING btree (tanggal_tugas, opd_id);


--
-- Name: idx_presensi_asn_user_pin; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_presensi_asn_user_pin ON public.presensi_asn USING btree (user_pin, tanggal_tugas);


--
-- Name: idx_presensi_kegiatan_nip; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_presensi_kegiatan_nip ON public.presensi_kegiatan USING btree (nip);


--
-- Name: idx_presensi_non_asn_nik_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_presensi_non_asn_nik_tanggal ON public.presensi_non_asn USING btree (nik, tanggal_tugas);


--
-- Name: idx_presensi_non_asn_tanggal_opd; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_presensi_non_asn_tanggal_opd ON public.presensi_non_asn USING btree (tanggal_tugas, opd_id);


--
-- Name: idx_roster_user_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_roster_user_tanggal ON public.roster_jadwal_shift USING btree (user_id, tanggal);


--
-- Name: idx_users_asn_opd_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_asn_opd_id ON public.users_asn USING btree (opd_id);


--
-- Name: idx_users_asn_pin; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_asn_pin ON public.users_asn USING btree (pin);


--
-- Name: idx_users_asn_role; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_asn_role ON public.users_asn USING btree (role);


--
-- Name: idx_users_non_asn_opd_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_non_asn_opd_id ON public.users_non_asn USING btree (opd_id);


--
-- Name: uq_roster_non_asn_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX uq_roster_non_asn_tanggal ON public.roster_jadwal_shift USING btree (non_asn_id, tanggal) WHERE (non_asn_id IS NOT NULL);


--
-- Name: presensi presensi_jam_kerja_id_fkey; Type: FK CONSTRAINT; Schema: backup_legacy; Owner: postgres
--

ALTER TABLE ONLY backup_legacy.presensi
    ADD CONSTRAINT presensi_jam_kerja_id_fkey FOREIGN KEY (jam_kerja_id) REFERENCES public.master_jam_kerja(id) ON DELETE SET NULL;


--
-- Name: presensi presensi_kegiatan_id_fkey; Type: FK CONSTRAINT; Schema: backup_legacy; Owner: postgres
--

ALTER TABLE ONLY backup_legacy.presensi
    ADD CONSTRAINT presensi_kegiatan_id_fkey FOREIGN KEY (kegiatan_id) REFERENCES public.jadwal_kegiatan(id) ON DELETE SET NULL;


--
-- Name: users users_jam_kerja_id_fkey; Type: FK CONSTRAINT; Schema: backup_legacy; Owner: postgres
--

ALTER TABLE ONLY backup_legacy.users
    ADD CONSTRAINT users_jam_kerja_id_fkey FOREIGN KEY (jam_kerja_id) REFERENCES public.master_jam_kerja(id) ON DELETE SET NULL;


--
-- Name: audit_logs audit_logs_actor_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_actor_user_id_fkey FOREIGN KEY (actor_user_id) REFERENCES public.users_asn(user_id) ON DELETE SET NULL;


--
-- Name: devices devices_registered_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.devices
    ADD CONSTRAINT devices_registered_by_fkey FOREIGN KEY (registered_by) REFERENCES public.users_asn(user_id) ON DELETE SET NULL;


--
-- Name: jadwal_kegiatan jadwal_kegiatan_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jadwal_kegiatan
    ADD CONSTRAINT jadwal_kegiatan_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users_asn(user_id) ON DELETE RESTRICT;


--
-- Name: jadwal_kegiatan jadwal_kegiatan_opd_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jadwal_kegiatan
    ADD CONSTRAINT jadwal_kegiatan_opd_id_fkey FOREIGN KEY (opd_id) REFERENCES public.master_opd(id) ON DELETE RESTRICT;


--
-- Name: master_jam_kerja master_jam_kerja_opd_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_jam_kerja
    ADD CONSTRAINT master_jam_kerja_opd_id_fkey FOREIGN KEY (opd_id) REFERENCES public.master_opd(id) ON DELETE SET NULL;


--
-- Name: presensi_asn presensi_asn_jam_kerja_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_asn
    ADD CONSTRAINT presensi_asn_jam_kerja_id_fkey FOREIGN KEY (jam_kerja_id) REFERENCES public.master_jam_kerja(id) ON DELETE SET NULL;


--
-- Name: presensi_asn presensi_asn_nip_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_asn
    ADD CONSTRAINT presensi_asn_nip_fkey FOREIGN KEY (nip) REFERENCES public.data_pegawai(nip) ON UPDATE CASCADE;


--
-- Name: presensi_asn presensi_asn_opd_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_asn
    ADD CONSTRAINT presensi_asn_opd_id_fkey FOREIGN KEY (opd_id) REFERENCES public.master_opd(id) ON DELETE SET NULL;


--
-- Name: presensi_asn presensi_asn_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_asn
    ADD CONSTRAINT presensi_asn_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users_asn(user_id) ON DELETE CASCADE;


--
-- Name: presensi_kegiatan presensi_kegiatan_kegiatan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kegiatan
    ADD CONSTRAINT presensi_kegiatan_kegiatan_id_fkey FOREIGN KEY (kegiatan_id) REFERENCES public.jadwal_kegiatan(id);


--
-- Name: presensi_non_asn presensi_non_asn_jam_kerja_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_non_asn
    ADD CONSTRAINT presensi_non_asn_jam_kerja_id_fkey FOREIGN KEY (jam_kerja_id) REFERENCES public.master_jam_kerja(id) ON DELETE SET NULL;


--
-- Name: presensi_non_asn presensi_non_asn_nik_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_non_asn
    ADD CONSTRAINT presensi_non_asn_nik_fkey FOREIGN KEY (nik) REFERENCES public.users_non_asn(nik) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: presensi_non_asn presensi_non_asn_non_asn_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_non_asn
    ADD CONSTRAINT presensi_non_asn_non_asn_id_fkey FOREIGN KEY (non_asn_id) REFERENCES public.users_non_asn(non_asn_id) ON DELETE CASCADE;


--
-- Name: presensi_non_asn presensi_non_asn_opd_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_non_asn
    ADD CONSTRAINT presensi_non_asn_opd_id_fkey FOREIGN KEY (opd_id) REFERENCES public.master_opd(id) ON DELETE CASCADE;


--
-- Name: roster_jadwal_shift roster_jadwal_shift_jam_kerja_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roster_jadwal_shift
    ADD CONSTRAINT roster_jadwal_shift_jam_kerja_id_fkey FOREIGN KEY (jam_kerja_id) REFERENCES public.master_jam_kerja(id) ON DELETE RESTRICT;


--
-- Name: roster_jadwal_shift roster_jadwal_shift_non_asn_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roster_jadwal_shift
    ADD CONSTRAINT roster_jadwal_shift_non_asn_id_fkey FOREIGN KEY (non_asn_id) REFERENCES public.users_non_asn(non_asn_id) ON DELETE CASCADE;


--
-- Name: roster_jadwal_shift roster_jadwal_shift_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roster_jadwal_shift
    ADD CONSTRAINT roster_jadwal_shift_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users_asn(user_id) ON DELETE CASCADE;


--
-- Name: undangan_kegiatan undangan_kegiatan_kegiatan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.undangan_kegiatan
    ADD CONSTRAINT undangan_kegiatan_kegiatan_id_fkey FOREIGN KEY (kegiatan_id) REFERENCES public.jadwal_kegiatan(id) ON DELETE CASCADE;


--
-- Name: undangan_kegiatan undangan_kegiatan_opd_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.undangan_kegiatan
    ADD CONSTRAINT undangan_kegiatan_opd_id_fkey FOREIGN KEY (opd_id) REFERENCES public.master_opd(id);


--
-- Name: user_admin user_admin_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_admin
    ADD CONSTRAINT user_admin_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users_asn(user_id) ON DELETE CASCADE;


--
-- Name: user_akses_opd user_akses_opd_user_nip_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_akses_opd
    ADD CONSTRAINT user_akses_opd_user_nip_fkey FOREIGN KEY (user_nip) REFERENCES public.users_asn(nip) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: users_asn users_asn_jam_kerja_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_asn
    ADD CONSTRAINT users_asn_jam_kerja_id_fkey FOREIGN KEY (jam_kerja_id) REFERENCES public.master_jam_kerja(id) ON DELETE SET NULL;


--
-- Name: users_asn users_asn_nip_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_asn
    ADD CONSTRAINT users_asn_nip_fkey FOREIGN KEY (nip) REFERENCES public.data_pegawai(nip) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: users_asn users_asn_opd_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_asn
    ADD CONSTRAINT users_asn_opd_id_fkey FOREIGN KEY (opd_id) REFERENCES public.master_opd(id) ON DELETE SET NULL;


--
-- Name: users_non_asn users_non_asn_jam_kerja_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_non_asn
    ADD CONSTRAINT users_non_asn_jam_kerja_id_fkey FOREIGN KEY (jam_kerja_id) REFERENCES public.master_jam_kerja(id) ON DELETE SET NULL;


--
-- Name: users_non_asn users_non_asn_opd_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_non_asn
    ADD CONSTRAINT users_non_asn_opd_id_fkey FOREIGN KEY (opd_id) REFERENCES public.master_opd(id) ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict V7wbaPCsHhAa3KYh3DaukABmfudOcMDhq9B3vbtRvizZ3swTIYLtjc3ULOVHfsq

