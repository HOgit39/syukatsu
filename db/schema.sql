--
-- PostgreSQL database dump
--

\restrict 7ixX3Cs2A6VVGHlMpci32QcTwoobgDiX7EaP6bmRRabkjWq068U0sOKoVmH9nKO

-- Dumped from database version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: app; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.app (
    id integer NOT NULL,
    student_id integer NOT NULL,
    company_name character varying(200) NOT NULL,
    job_type character varying(100),
    status character varying(10) DEFAULT '検討中'::character varying NOT NULL,
    next_date date,
    next_date_type character varying(10),
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT app_next_date_type_check CHECK (((next_date_type)::text = ANY ((ARRAY['面接'::character varying, '締切'::character varying])::text[]))),
    CONSTRAINT app_status_check CHECK (((status)::text = ANY ((ARRAY['検討中'::character varying, '書類選考'::character varying, '一次面接'::character varying, '二次面接'::character varying, '最終面接'::character varying, '内定'::character varying, '辞退'::character varying, '不合格'::character varying])::text[])))
);


--
-- Name: app_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.app_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: app_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.app_id_seq OWNED BY public.app.id;


--
-- Name: selection_notes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.selection_notes (
    id integer NOT NULL,
    application_id integer NOT NULL,
    questions text,
    reflection text,
    created_at timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: selection_notes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.selection_notes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: selection_notes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.selection_notes_id_seq OWNED BY public.selection_notes.id;


--
-- Name: teacher_notes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.teacher_notes (
    id integer NOT NULL,
    student_id integer NOT NULL,
    teacher_id integer NOT NULL,
    note text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: teacher_notes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.teacher_notes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: teacher_notes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.teacher_notes_id_seq OWNED BY public.teacher_notes.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    role character varying(10) NOT NULL,
    class_name character varying(50),
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['student'::character varying, 'teacher'::character varying])::text[])))
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: app id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app ALTER COLUMN id SET DEFAULT nextval('public.app_id_seq'::regclass);


--
-- Name: selection_notes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.selection_notes ALTER COLUMN id SET DEFAULT nextval('public.selection_notes_id_seq'::regclass);


--
-- Name: teacher_notes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_notes ALTER COLUMN id SET DEFAULT nextval('public.teacher_notes_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: app app_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app
    ADD CONSTRAINT app_pkey PRIMARY KEY (id);


--
-- Name: selection_notes selection_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.selection_notes
    ADD CONSTRAINT selection_notes_pkey PRIMARY KEY (id);


--
-- Name: teacher_notes teacher_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_notes
    ADD CONSTRAINT teacher_notes_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: app app_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app
    ADD CONSTRAINT app_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.users(id);


--
-- Name: selection_notes selection_notes_application_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.selection_notes
    ADD CONSTRAINT selection_notes_application_id_fkey FOREIGN KEY (application_id) REFERENCES public.app(id) ON DELETE CASCADE;


--
-- Name: teacher_notes teacher_notes_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_notes
    ADD CONSTRAINT teacher_notes_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.users(id);


--
-- Name: teacher_notes teacher_notes_teacher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_notes
    ADD CONSTRAINT teacher_notes_teacher_id_fkey FOREIGN KEY (teacher_id) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict 7ixX3Cs2A6VVGHlMpci32QcTwoobgDiX7EaP6bmRRabkjWq068U0sOKoVmH9nKO

