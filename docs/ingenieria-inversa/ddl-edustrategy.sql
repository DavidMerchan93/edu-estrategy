--
-- PostgreSQL database dump
--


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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: administrador; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.administrador (
    id_administrador integer NOT NULL,
    id_credencial integer NOT NULL,
    nombre_completo character varying(100) NOT NULL
);


--
-- Name: administrador_id_administrador_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.administrador ALTER COLUMN id_administrador ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.administrador_id_administrador_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: asignatura; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.asignatura (
    id_asignatura integer NOT NULL,
    id_semestre integer NOT NULL,
    nombre character varying(100) NOT NULL,
    nombre_docente character varying(100) NOT NULL
);


--
-- Name: asignatura_id_asignatura_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.asignatura ALTER COLUMN id_asignatura ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.asignatura_id_asignatura_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: credencial; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.credencial (
    id_credencial integer NOT NULL,
    email character varying(100) NOT NULL,
    password_hash character varying(255) NOT NULL,
    rol character varying(20) NOT NULL,
    intentos_login integer DEFAULT 0 NOT NULL,
    bloqueado boolean DEFAULT false NOT NULL,
    CONSTRAINT credencial_rol_check CHECK (((rol)::text = ANY ((ARRAY['estudiante'::character varying, 'administrador'::character varying])::text[])))
);


--
-- Name: credencial_id_credencial_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.credencial ALTER COLUMN id_credencial ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.credencial_id_credencial_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: estudiante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.estudiante (
    id_estudiante integer NOT NULL,
    id_credencial integer NOT NULL,
    identificacion character varying(20) NOT NULL,
    nombre_completo character varying(100) NOT NULL,
    carrera character varying(100) NOT NULL,
    semestre_actual integer NOT NULL,
    fecha_ingreso date NOT NULL,
    CONSTRAINT estudiante_semestre_actual_check CHECK (((semestre_actual >= 1) AND (semestre_actual <= 12)))
);


--
-- Name: estudiante_id_estudiante_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.estudiante ALTER COLUMN id_estudiante ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.estudiante_id_estudiante_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: hito; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hito (
    id_hito integer NOT NULL,
    id_asignatura integer NOT NULL,
    id_tipo_actividad integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_cierre date NOT NULL,
    horas_dedicadas numeric(5,2) NOT NULL,
    nota numeric(4,2),
    CONSTRAINT chk_fechas_hito CHECK ((fecha_cierre >= fecha_inicio)),
    CONSTRAINT hito_horas_dedicadas_check CHECK ((horas_dedicadas > (0)::numeric)),
    CONSTRAINT hito_nota_check CHECK (((nota >= 0.00) AND (nota <= 5.00)))
);


--
-- Name: hito_id_hito_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.hito ALTER COLUMN id_hito ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.hito_id_hito_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: semestre; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.semestre (
    id_semestre integer NOT NULL,
    id_estudiante integer NOT NULL,
    nombre character varying(30) NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    activo boolean DEFAULT false NOT NULL,
    CONSTRAINT chk_fechas_semestre CHECK ((fecha_fin > fecha_inicio))
);


--
-- Name: semestre_id_semestre_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.semestre ALTER COLUMN id_semestre ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.semestre_id_semestre_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tipo_actividad; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_actividad (
    id_tipo integer NOT NULL,
    nombre character varying(50) NOT NULL,
    descripcion character varying(200)
);


--
-- Name: tipo_actividad_id_tipo_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.tipo_actividad ALTER COLUMN id_tipo ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tipo_actividad_id_tipo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: administrador administrador_id_credencial_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_id_credencial_key UNIQUE (id_credencial);


--
-- Name: administrador administrador_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_pkey PRIMARY KEY (id_administrador);


--
-- Name: asignatura asignatura_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asignatura
    ADD CONSTRAINT asignatura_pkey PRIMARY KEY (id_asignatura);


--
-- Name: credencial credencial_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.credencial
    ADD CONSTRAINT credencial_email_key UNIQUE (email);


--
-- Name: credencial credencial_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.credencial
    ADD CONSTRAINT credencial_pkey PRIMARY KEY (id_credencial);


--
-- Name: estudiante estudiante_id_credencial_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.estudiante
    ADD CONSTRAINT estudiante_id_credencial_key UNIQUE (id_credencial);


--
-- Name: estudiante estudiante_identificacion_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.estudiante
    ADD CONSTRAINT estudiante_identificacion_key UNIQUE (identificacion);


--
-- Name: estudiante estudiante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.estudiante
    ADD CONSTRAINT estudiante_pkey PRIMARY KEY (id_estudiante);


--
-- Name: hito hito_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hito
    ADD CONSTRAINT hito_pkey PRIMARY KEY (id_hito);


--
-- Name: semestre semestre_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.semestre
    ADD CONSTRAINT semestre_pkey PRIMARY KEY (id_semestre);


--
-- Name: tipo_actividad tipo_actividad_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_actividad
    ADD CONSTRAINT tipo_actividad_nombre_key UNIQUE (nombre);


--
-- Name: tipo_actividad tipo_actividad_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_actividad
    ADD CONSTRAINT tipo_actividad_pkey PRIMARY KEY (id_tipo);


--
-- Name: asignatura uq_asignatura_semestre; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asignatura
    ADD CONSTRAINT uq_asignatura_semestre UNIQUE (id_semestre, nombre);


--
-- Name: administrador administrador_id_credencial_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_id_credencial_fkey FOREIGN KEY (id_credencial) REFERENCES public.credencial(id_credencial) ON DELETE CASCADE;


--
-- Name: asignatura asignatura_id_semestre_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asignatura
    ADD CONSTRAINT asignatura_id_semestre_fkey FOREIGN KEY (id_semestre) REFERENCES public.semestre(id_semestre) ON DELETE CASCADE;


--
-- Name: estudiante estudiante_id_credencial_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.estudiante
    ADD CONSTRAINT estudiante_id_credencial_fkey FOREIGN KEY (id_credencial) REFERENCES public.credencial(id_credencial) ON DELETE CASCADE;


--
-- Name: hito hito_id_asignatura_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hito
    ADD CONSTRAINT hito_id_asignatura_fkey FOREIGN KEY (id_asignatura) REFERENCES public.asignatura(id_asignatura) ON DELETE CASCADE;


--
-- Name: hito hito_id_tipo_actividad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hito
    ADD CONSTRAINT hito_id_tipo_actividad_fkey FOREIGN KEY (id_tipo_actividad) REFERENCES public.tipo_actividad(id_tipo) ON DELETE RESTRICT;


--
-- Name: semestre semestre_id_estudiante_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.semestre
    ADD CONSTRAINT semestre_id_estudiante_fkey FOREIGN KEY (id_estudiante) REFERENCES public.estudiante(id_estudiante) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


