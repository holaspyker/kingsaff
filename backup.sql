--
-- PostgreSQL database dump
--

-- Dumped from database version 15.13 (Debian 15.13-1.pgdg120+1)
-- Dumped by pg_dump version 15.13 (Debian 15.13-1.pgdg120+1)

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
-- Name: competiciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competiciones (
    id integer NOT NULL,
    nombre character varying(100),
    region character varying(50),
    "año_inicio" integer
);


ALTER TABLE public.competiciones OWNER TO postgres;

--
-- Name: competiciones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.competiciones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.competiciones_id_seq OWNER TO postgres;

--
-- Name: competiciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.competiciones_id_seq OWNED BY public.competiciones.id;


--
-- Name: equipos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.equipos (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    presidente character varying(100),
    competicion_id integer NOT NULL
);


ALTER TABLE public.equipos OWNER TO postgres;

--
-- Name: equipos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.equipos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.equipos_id_seq OWNER TO postgres;

--
-- Name: equipos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.equipos_id_seq OWNED BY public.equipos.id;


--
-- Name: partidos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.partidos (
    id integer NOT NULL,
    fecha date,
    equipo_local_id integer,
    equipo_visitante_id integer,
    cuota_local numeric(5,2),
    cuota_empate numeric(5,2),
    cuota_visitante numeric(5,2),
    competicion_id integer
);


ALTER TABLE public.partidos OWNER TO postgres;

--
-- Name: partidos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.partidos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.partidos_id_seq OWNER TO postgres;

--
-- Name: partidos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.partidos_id_seq OWNED BY public.partidos.id;


--
-- Name: competiciones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competiciones ALTER COLUMN id SET DEFAULT nextval('public.competiciones_id_seq'::regclass);


--
-- Name: equipos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipos ALTER COLUMN id SET DEFAULT nextval('public.equipos_id_seq'::regclass);


--
-- Name: partidos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.partidos ALTER COLUMN id SET DEFAULT nextval('public.partidos_id_seq'::regclass);


--
-- Data for Name: competiciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competiciones (id, nombre, region, "año_inicio") FROM stdin;
1	Kings League España	España	2023
2	Kings League Américas	Latinoamérica	2024
3	Kings League Italia	Italia	2025
4	Kings League Francia	Francia	2025
5	Kings League Brasil	Brasil	2025
6	Kings League Alemania	Alemania	2025
7	Kings World Cup Clubs	Internacional	2024
8	Queens League España	España	2023
9	Queens League Américas	Latinoamérica	2024
\.


--
-- Data for Name: equipos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.equipos (id, nombre, presidente, competicion_id) FROM stdin;
1	1K FC	Iker Casillas	1
2	Aniquiladores FC	Juan Guarnizo	1
3	El Barrio	Adri Contreras	1
4	Jijantes FC	Gerard Romero	1
5	Kunisports	Kun Agüero	1
6	Los Troncos FC	Perxitaa	1
7	PIO FC	Rivers	1
8	Porcinos FC	Ibai Llanos	1
9	Rayo de Barcelona	Spursito	1
10	Saiyans FC	TheGrefg	1
11	Ultimate Móstoles	DjMaRiiO	1
12	xBuyer Team	Hermanos Buyer	1
13	Atlético Parceros FC	Julián Quiñones	2
14	Club de Cuervos	Mariano y Gary Alazraki	2
15	Galácticos del Caribe	Capitán Gato	2
16	Muchachos FC	Sergio Agüero	2
17	Persas FC	Yefferson Cossio	2
18	Los Chamos FC	Marko Pérez	2
19	Olimpo United	Jero Freixas	2
20	Peluche Caligari	Werevertumorro	2
21	Real Titán	Donato	2
22	Raniza FC	AuronPlay	2
23	West Santos FC	JuanSGuarnizo	2
24	Los Aliens 1021	Germán Garmendia	2
25	Stallions	\N	3
26	Gear7 FC	\N	3
27	TRM FC	\N	3
28	Underdogs FC	\N	3
29	Punchers FC	\N	3
30	FC Zeta	\N	3
31	AlpaK FC	\N	3
32	Black Lotus FC	\N	3
33	Boomers	\N	3
34	Zebras FC	\N	3
35	Circus FC	\N	3
36	FC Caesar	\N	3
37	Panam All Starz	\N	4
38	KARASU	\N	4
39	Foot2Rue	\N	4
40	Unit3d	\N	4
41	360 Nation	Jules Koundé	4
42	Furia FC	\N	5
43	Dendele FC	\N	5
44	Desimpedidos Goti	\N	5
45	Fluxo	\N	5
46	Futbolistas Locos FC	\N	6
47	ERA Colonia	\N	6
48	G2 FC	\N	6
49	Annihilators Queens	\N	8
50	Porcinas FC	\N	8
51	Saiyans Queens	\N	8
52	Ultimate Móstoles Queens	\N	8
53	xBuyer Queens	\N	8
54	Rayo Barcelona Queens	\N	8
55	1K Queens	\N	8
56	Jijantas FC	\N	8
57	Kunisports Queens	\N	8
58	El Barrio Queens	\N	8
59	Los Troncos Queens	\N	8
60	PIO Queens	\N	8
61	Atlético Parceras	\N	9
62	Club de Cuervas	\N	9
63	Galácticas del Caribe	\N	9
64	Muchachas FC	\N	9
65	Persas Queens	\N	9
66	Las Chamas FC	\N	9
67	Olimpo United Queens	\N	9
68	Peluche Caligari Queens	\N	9
69	Real Titanas	\N	9
70	Raniza Queens	\N	9
71	West Santos Queens	\N	9
72	Aliens Queens	\N	9
\.


--
-- Data for Name: partidos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.partidos (id, fecha, equipo_local_id, equipo_visitante_id, cuota_local, cuota_empate, cuota_visitante, competicion_id) FROM stdin;
1	2025-07-20	6	4	1.51	1.32	1.95	1
2	2025-11-02	9	2	1.74	1.80	1.31	1
3	2025-03-07	2	6	1.73	1.64	1.22	1
4	2025-03-31	3	9	1.88	1.58	1.10	1
5	2025-02-17	2	12	1.54	1.62	1.78	1
6	2025-10-18	9	7	1.52	1.38	1.64	1
7	2025-09-30	8	2	1.16	1.17	1.20	1
8	2025-06-26	5	1	1.35	1.52	1.99	1
9	2025-08-28	7	2	1.71	1.84	1.70	1
10	2025-09-27	8	3	1.99	1.50	1.55	1
11	2025-03-04	2	7	1.71	1.89	1.66	1
12	2025-09-21	8	5	1.61	1.12	1.48	1
13	2025-03-16	2	3	1.59	1.28	1.41	1
14	2025-06-02	5	10	1.79	1.25	1.38	1
15	2025-01-15	36	35	1.73	1.33	2.63	3
16	2025-01-18	36	35	1.12	2.85	2.40	3
17	2025-01-21	36	35	1.88	1.86	2.30	3
18	2025-01-24	36	35	1.84	2.10	2.23	3
19	2025-01-27	36	35	2.19	2.13	1.69	3
20	2025-01-30	36	35	1.57	2.88	2.60	3
21	2025-02-02	36	35	2.21	2.15	2.36	3
22	2025-02-05	36	35	2.85	2.86	2.03	3
23	2025-02-08	36	35	2.90	2.23	1.44	3
24	2025-02-11	36	35	2.42	1.80	2.27	3
25	2025-02-14	36	35	1.19	1.78	2.29	3
26	2025-02-17	36	35	2.94	1.80	1.64	3
27	2025-02-20	36	35	2.33	1.37	2.94	3
28	2025-02-23	36	35	2.64	1.37	1.82	3
29	2025-02-26	36	35	2.21	1.17	2.84	3
30	2025-03-01	36	35	2.98	1.23	1.31	3
31	2025-03-04	36	35	2.25	2.95	2.14	3
32	2025-03-07	36	35	1.95	1.62	2.53	3
33	2025-03-10	36	35	1.70	2.42	2.23	3
34	2025-03-13	36	35	2.45	2.24	2.52	3
35	2025-03-16	36	35	1.96	1.56	1.81	3
36	2025-03-19	36	35	2.95	1.59	2.03	3
37	2025-03-22	36	35	2.56	2.19	2.39	3
38	2025-03-25	36	35	2.51	1.60	1.40	3
39	2025-03-28	36	35	2.18	2.98	1.93	3
40	2025-03-31	36	35	1.92	1.11	2.70	3
41	2025-04-03	36	35	2.52	1.48	2.06	3
42	2025-04-06	36	35	1.13	1.10	1.36	3
43	2025-04-09	36	35	2.40	2.57	2.84	3
44	2025-04-12	36	35	1.58	2.59	2.98	3
45	2025-04-15	36	35	2.95	1.26	2.97	3
46	2025-04-18	36	35	1.67	1.96	1.28	3
47	2025-04-21	36	35	1.63	1.44	2.45	3
48	2025-04-24	36	35	2.70	1.73	2.13	3
49	2025-04-27	36	35	2.82	2.42	1.97	3
50	2025-04-30	36	35	2.41	2.16	2.55	3
51	2025-05-03	36	35	1.51	2.95	1.19	3
52	2025-05-06	36	35	2.55	1.19	2.56	3
53	2025-05-09	36	35	1.48	2.56	2.55	3
54	2025-05-12	36	35	1.45	2.97	2.13	3
55	2025-05-15	36	35	1.68	2.40	2.16	3
56	2025-05-18	36	35	2.17	1.11	1.59	3
57	2025-05-21	36	35	1.23	1.85	2.46	3
58	2025-05-24	36	35	2.26	1.91	2.66	3
59	2025-05-27	36	35	1.46	1.15	2.09	3
60	2025-05-30	36	35	2.00	2.04	2.17	3
61	2025-06-02	36	35	2.33	1.58	2.50	3
62	2025-06-05	36	35	1.36	2.28	2.86	3
63	2025-06-08	36	35	2.53	1.55	1.72	3
64	2025-06-11	36	35	2.63	1.57	2.20	3
65	2025-06-14	36	35	2.82	2.62	1.30	3
66	2025-06-17	36	35	1.46	1.25	2.31	3
67	2025-06-20	36	35	1.54	1.56	1.42	3
68	2025-06-23	36	35	1.26	1.63	2.02	3
69	2025-06-26	36	35	1.17	2.17	2.38	3
70	2025-06-29	36	35	1.36	1.62	2.98	3
71	2025-07-02	36	35	2.47	2.34	1.85	3
72	2025-07-05	36	35	2.73	1.45	2.84	3
73	2025-07-08	36	35	2.84	1.17	1.53	3
74	2025-07-11	36	35	1.41	2.63	2.83	3
75	2025-07-14	36	35	1.12	1.86	2.60	3
76	2025-07-17	36	35	2.90	2.46	2.33	3
77	2025-07-20	36	35	1.74	2.60	1.38	3
78	2025-07-23	36	35	1.76	2.06	1.74	3
79	2025-07-26	36	35	1.67	1.97	1.58	3
80	2025-07-29	36	35	1.80	2.33	1.70	3
81	2025-08-01	36	35	2.54	1.78	1.28	3
82	2025-08-04	36	35	2.37	2.39	1.34	3
83	2025-08-07	36	35	1.59	1.88	2.26	3
84	2025-08-10	36	35	1.44	2.23	1.89	3
85	2025-08-13	36	35	2.10	2.11	2.41	3
86	2025-08-16	36	35	2.12	1.13	1.28	3
87	2025-08-19	36	35	2.70	2.47	1.69	3
88	2025-08-22	36	35	2.30	2.00	2.20	3
89	2025-08-25	36	35	2.51	2.44	2.30	3
90	2025-08-28	36	35	2.09	1.84	2.03	3
91	2025-08-31	36	35	1.92	2.97	1.96	3
92	2025-09-03	36	35	2.20	1.42	2.94	3
93	2025-09-06	36	35	2.53	1.86	2.19	3
94	2025-09-09	36	35	2.08	2.67	1.70	3
95	2025-09-12	36	35	1.86	1.50	1.91	3
96	2025-09-15	36	35	2.73	2.97	2.49	3
97	2025-09-18	36	35	2.01	2.08	2.09	3
98	2025-09-21	36	35	2.82	1.93	1.98	3
99	2025-09-24	36	35	2.04	2.76	2.01	3
100	2025-09-27	36	35	2.73	1.86	1.97	3
101	2025-09-30	36	35	1.38	1.82	1.64	3
102	2025-10-03	36	35	2.07	1.42	2.85	3
103	2025-10-06	36	35	1.33	1.58	2.82	3
104	2025-10-09	36	35	2.18	1.55	2.04	3
105	2025-10-12	36	35	1.96	2.42	1.15	3
106	2025-10-15	36	35	2.66	1.96	1.84	3
107	2025-10-18	36	35	2.57	2.49	1.47	3
108	2025-10-21	36	35	2.39	2.87	2.55	3
109	2025-10-24	36	35	1.43	2.74	2.69	3
110	2025-10-27	36	35	2.63	2.34	2.61	3
111	2025-10-30	36	35	2.82	1.58	2.19	3
112	2025-11-02	36	35	2.41	1.49	1.88	3
113	2025-11-05	36	35	2.40	1.30	2.72	3
114	2025-11-08	36	35	1.14	2.48	1.95	3
\.


--
-- Name: competiciones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.competiciones_id_seq', 9, true);


--
-- Name: equipos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.equipos_id_seq', 99, true);


--
-- Name: partidos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.partidos_id_seq', 132, true);


--
-- Name: competiciones competiciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competiciones
    ADD CONSTRAINT competiciones_pkey PRIMARY KEY (id);


--
-- Name: equipos equipos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipos
    ADD CONSTRAINT equipos_pkey PRIMARY KEY (id);


--
-- Name: partidos partidos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.partidos
    ADD CONSTRAINT partidos_pkey PRIMARY KEY (id);


--
-- Name: equipos equipos_competicion_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipos
    ADD CONSTRAINT equipos_competicion_id_fkey FOREIGN KEY (competicion_id) REFERENCES public.competiciones(id);


--
-- Name: partidos partidos_competicion_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.partidos
    ADD CONSTRAINT partidos_competicion_id_fkey FOREIGN KEY (competicion_id) REFERENCES public.competiciones(id);


--
-- Name: partidos partidos_equipo_local_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.partidos
    ADD CONSTRAINT partidos_equipo_local_id_fkey FOREIGN KEY (equipo_local_id) REFERENCES public.equipos(id);


--
-- Name: partidos partidos_equipo_visitante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.partidos
    ADD CONSTRAINT partidos_equipo_visitante_id_fkey FOREIGN KEY (equipo_visitante_id) REFERENCES public.equipos(id);


--
-- PostgreSQL database dump complete
--

