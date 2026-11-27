--
-- PostgreSQL database dump
--

\restrict hpvpZa86o1ks6IAc3dzwZVYSVWD3H3ECkhOfuswCnCJxhMrSQlc80faBytbNHMq

-- Dumped from database version 16.15
-- Dumped by pg_dump version 16.15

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
-- Name: asiakkaat; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.asiakkaat (
    id integer NOT NULL,
    nimi text
);


ALTER TABLE public.asiakkaat OWNER TO postgres;

--
-- Name: asiakkaat_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.asiakkaat_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asiakkaat_id_seq OWNER TO postgres;

--
-- Name: asiakkaat_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.asiakkaat_id_seq OWNED BY public.asiakkaat.id;


--
-- Name: asiakkaat id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asiakkaat ALTER COLUMN id SET DEFAULT nextval('public.asiakkaat_id_seq'::regclass);


--
-- Data for Name: asiakkaat; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.asiakkaat (id, nimi) FROM stdin;
1	Jake
2	Matti
\.


--
-- Name: asiakkaat_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.asiakkaat_id_seq', 2, true);


--
-- Name: asiakkaat asiakkaat_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asiakkaat
    ADD CONSTRAINT asiakkaat_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict hpvpZa86o1ks6IAc3dzwZVYSVWD3H3ECkhOfuswCnCJxhMrSQlc80faBytbNHMq

