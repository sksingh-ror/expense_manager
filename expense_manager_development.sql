--
-- PostgreSQL database dump
--

\restrict LrTpX2PQlWOrqGlCWlsNYlgxDYpQvyo1Jm5nGIa0rkidTQFZd1fv6bvkKid63vR

-- Dumped from database version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)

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
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: singh
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.ar_internal_metadata OWNER TO singh;

--
-- Name: budgets; Type: TABLE; Schema: public; Owner: singh
--

CREATE TABLE public.budgets (
    id bigint NOT NULL,
    amount numeric,
    created_at timestamp(6) without time zone NOT NULL,
    month integer,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint NOT NULL,
    year integer
);


ALTER TABLE public.budgets OWNER TO singh;

--
-- Name: budgets_id_seq; Type: SEQUENCE; Schema: public; Owner: singh
--

CREATE SEQUENCE public.budgets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.budgets_id_seq OWNER TO singh;

--
-- Name: budgets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: singh
--

ALTER SEQUENCE public.budgets_id_seq OWNED BY public.budgets.id;


--
-- Name: expenses; Type: TABLE; Schema: public; Owner: singh
--

CREATE TABLE public.expenses (
    id bigint NOT NULL,
    amount numeric,
    category integer,
    created_at timestamp(6) without time zone NOT NULL,
    date date,
    description character varying,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.expenses OWNER TO singh;

--
-- Name: expenses_id_seq; Type: SEQUENCE; Schema: public; Owner: singh
--

CREATE SEQUENCE public.expenses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.expenses_id_seq OWNER TO singh;

--
-- Name: expenses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: singh
--

ALTER SEQUENCE public.expenses_id_seq OWNED BY public.expenses.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: singh
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


ALTER TABLE public.schema_migrations OWNER TO singh;

--
-- Name: sessions; Type: TABLE; Schema: public; Owner: singh
--

CREATE TABLE public.sessions (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    ip_address character varying,
    updated_at timestamp(6) without time zone NOT NULL,
    user_agent character varying,
    user_id bigint NOT NULL
);


ALTER TABLE public.sessions OWNER TO singh;

--
-- Name: sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: singh
--

CREATE SEQUENCE public.sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sessions_id_seq OWNER TO singh;

--
-- Name: sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: singh
--

ALTER SEQUENCE public.sessions_id_seq OWNED BY public.sessions.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: singh
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    email_address character varying NOT NULL,
    name character varying NOT NULL,
    password_digest character varying NOT NULL,
    phone_number character varying NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.users OWNER TO singh;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: singh
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO singh;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: singh
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: budgets id; Type: DEFAULT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.budgets ALTER COLUMN id SET DEFAULT nextval('public.budgets_id_seq'::regclass);


--
-- Name: expenses id; Type: DEFAULT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.expenses ALTER COLUMN id SET DEFAULT nextval('public.expenses_id_seq'::regclass);


--
-- Name: sessions id; Type: DEFAULT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.sessions ALTER COLUMN id SET DEFAULT nextval('public.sessions_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: ar_internal_metadata; Type: TABLE DATA; Schema: public; Owner: singh
--

COPY public.ar_internal_metadata (key, value, created_at, updated_at) FROM stdin;
environment	development	2026-05-01 06:11:16.66504	2026-05-01 06:11:16.665042
schema_sha1	78b9638897b875322d9a7a40fe9c7916ee7e0259	2026-05-01 06:11:16.676013	2026-05-01 06:11:16.676015
\.


--
-- Data for Name: budgets; Type: TABLE DATA; Schema: public; Owner: singh
--

COPY public.budgets (id, amount, created_at, month, updated_at, user_id, year) FROM stdin;
1	35000.0	2026-05-01 06:14:36.374262	5	2026-05-01 06:14:36.374262	1	2026
2	35000.0	2026-06-05 14:35:23.42469	6	2026-06-05 14:35:23.42469	1	2026
3	40000.0	2026-07-03 05:44:01.852343	7	2026-07-03 05:44:01.852343	1	2026
\.


--
-- Data for Name: expenses; Type: TABLE DATA; Schema: public; Owner: singh
--

COPY public.expenses (id, amount, category, created_at, date, description, updated_at, user_id) FROM stdin;
1	1178.0	6	2026-05-01 06:16:22.053619	2026-05-01	Delhi wifi recharge	2026-05-01 06:16:22.053619	1
2	457.0	3	2026-05-01 20:03:01.319527	2026-05-01	blinkit	2026-05-01 20:03:01.319527	1
3	947.0	1	2026-05-02 07:34:00.930985	2026-05-02	TVS Scoty service	2026-05-02 07:34:00.930985	1
4	220.0	7	2026-05-02 07:34:54.022043	2026-05-02	flower, pot	2026-05-02 07:34:54.022043	1
5	340.0	1	2026-05-02 07:35:24.413123	2026-05-02	Scoty Fuel	2026-05-02 07:35:24.413123	1
6	90.0	3	2026-05-02 07:35:48.330649	2026-05-02	cold drink, namkin	2026-05-02 07:35:48.330649	1
7	588.0	6	2026-05-02 11:54:34.775026	2026-05-02	Home Airtel wifi recharge	2026-05-02 11:54:34.775026	1
8	918.0	3	2026-05-02 15:56:19.393176	2026-05-02	cornflex etc	2026-05-02 15:56:19.393176	1
9	400.0	0	2026-05-02 15:56:42.084965	2026-05-02	biryani	2026-05-02 15:56:42.084965	1
10	150.0	7	2026-05-03 15:22:45.703646	2026-05-03	haircut and shaving	2026-05-03 15:22:45.703646	1
11	420.0	7	2026-05-04 12:29:38.736767	2026-05-03	Chhoti Bua medicine	2026-05-04 12:29:38.736767	1
12	899.0	5	2026-05-04 12:40:52.197201	2026-05-04	My Jio Recharge 90 days	2026-05-04 12:40:52.197201	1
13	510.0	3	2026-05-05 14:46:07.148781	2026-05-05	pakdiyar market	2026-05-05 14:46:07.148781	1
14	330.0	7	2026-05-05 14:46:58.206289	2026-05-05	plywood, AC plug, milk	2026-05-05 14:46:58.206289	1
16	706.0	6	2026-05-07 04:30:37.70901	2026-05-07	Home Jio wifi recharge	2026-05-07 04:30:37.70901	1
15	90.0	3	2026-05-07 04:29:59.40338	2026-05-06	onion etc	2026-05-07 04:34:05.469199	1
17	230.0	1	2026-05-07 04:34:27.506518	2026-05-06	scoty petrol	2026-05-07 04:34:27.506518	1
18	1000.0	2	2026-05-14 03:35:55.131421	2026-05-09	jeans	2026-05-14 03:35:55.131421	1
19	230.0	1	2026-05-14 03:37:13.951834	2026-05-07	scoty petrol	2026-05-14 03:37:13.951834	1
20	315.0	3	2026-05-14 03:38:19.862553	2026-05-08	Eggs etc	2026-05-14 03:38:19.862553	1
21	1130.0	7	2026-05-14 03:39:52.508516	2026-05-09	Apple tree, dhoop tree, tezpat tree, etc	2026-05-14 03:39:52.508516	1
22	400.0	3	2026-05-14 03:40:37.497552	2026-05-09	gupta store groceries	2026-05-14 03:40:45.222884	1
23	3000.0	1	2026-05-14 03:41:32.391366	2026-05-10	trip etc	2026-05-14 03:41:32.391366	1
24	299.0	6	2026-05-14 03:41:55.652883	2026-05-13	GKP wifi recharge	2026-05-14 03:41:55.652883	1
25	425.0	0	2026-05-15 13:23:02.384588	2026-05-15	chicken, egg pakdiyar	2026-05-15 13:23:02.384588	1
26	380.0	3	2026-05-18 10:32:34.368524	2026-05-18	blinkit	2026-05-18 10:32:34.368524	1
27	2850.0	7	2026-05-18 11:51:37.138664	2026-05-18	Google redeem	2026-05-18 11:51:37.138664	1
28	14800.0	4	2026-05-19 15:03:08.399791	2026-05-19	GKP room rent	2026-05-19 15:03:08.399791	1
29	237.0	0	2026-05-20 15:26:36.296747	2026-05-18	zomato food	2026-05-20 15:26:36.296747	1
30	491.0	0	2026-05-20 15:27:13.490678	2026-05-20	KFC	2026-05-20 15:27:13.490678	1
31	350.0	1	2026-05-20 15:27:26.849526	2026-05-20	scoty fuel	2026-05-20 15:27:26.849526	1
32	707.0	6	2026-05-21 13:49:00.529561	2026-05-21	Home Airtel Wifi recharge	2026-05-21 13:49:00.529561	1
33	221.0	3	2026-05-21 13:49:14.124805	2026-05-21	snacks	2026-05-21 13:49:14.124805	1
34	534.0	0	2026-05-23 10:11:38.682253	2026-05-21	zomato	2026-05-23 10:11:38.682253	1
35	524.0	0	2026-05-23 10:11:55.324419	2026-05-22	zomato	2026-05-23 10:11:55.324419	1
36	198.0	1	2026-05-25 16:00:55.036892	2026-05-23	scoty petrol	2026-05-25 16:00:55.036892	1
37	538.0	3	2026-05-25 16:01:29.024155	2026-05-24	blinkit	2026-05-25 16:01:29.024155	1
38	437.0	0	2026-05-28 11:02:28.253589	2026-05-27	KFC + Cold drink	2026-05-28 11:02:28.253589	1
39	368.0	3	2026-05-30 03:10:30.579368	2026-05-29	Blinkit	2026-05-30 03:10:30.579368	1
40	130.0	3	2026-05-30 03:11:49.652819	2026-05-29	Patanjali store agarbatti etc	2026-05-30 03:11:49.652819	1
41	860.0	0	2026-05-30 03:12:34.311213	2026-05-29	Zomato biryani etc	2026-05-30 03:12:34.311213	1
42	241.0	3	2026-05-30 03:13:09.843825	2026-05-30	blinkit milk, gluconD	2026-05-30 03:13:09.843825	1
43	50.0	7	2026-06-01 15:47:45.392383	2026-05-23	Youtube premium	2026-06-01 15:47:45.392383	1
44	405.0	0	2026-06-01 15:49:12.379513	2026-05-30	zomato food	2026-06-01 15:49:12.379513	1
45	260.0	1	2026-06-01 15:49:32.219448	2026-05-30	scoty fuel	2026-06-01 15:49:32.219448	1
46	870.0	0	2026-06-01 15:50:04.296245	2026-05-30	dinner dhaba	2026-06-01 15:50:04.296245	1
47	218.0	3	2026-06-01 15:50:52.693919	2026-05-31	blinkit	2026-06-01 15:50:52.693919	1
48	210.0	0	2026-06-01 15:52:12.632676	2026-05-31	mashroom,chai samosa	2026-06-01 15:52:12.632676	1
49	1178.0	6	2026-06-03 16:14:56.956237	2026-06-03	Delhi wifi recharge	2026-06-03 16:14:56.956237	1
50	1400.0	7	2026-06-05 14:34:47.11699	2026-06-05	Zirodha stocks	2026-06-05 14:34:47.11699	1
51	260.0	0	2026-06-05 14:35:12.558672	2026-06-05	zomato momos	2026-06-05 14:35:12.558672	1
52	144.0	3	2026-06-10 06:39:23.672001	2026-06-06	kaptanganj milk	2026-06-10 06:39:23.672001	1
53	20.0	3	2026-06-10 06:39:58.235337	2026-06-06	water	2026-06-10 06:39:58.235337	1
54	2800.0	7	2026-06-10 06:40:29.89889	2026-06-08	AC installation	2026-06-10 06:40:29.89889	1
55	6500.0	7	2026-06-10 06:40:59.205131	2026-06-08	AC stablizer	2026-06-10 06:40:59.205131	1
56	637.0	6	2026-06-10 06:41:22.674026	2026-06-10	GKP Airtel WIFI	2026-06-10 06:41:22.674026	1
57	640.0	0	2026-06-10 06:42:35.683012	2026-06-07	Padrauna Food	2026-06-10 06:42:35.683012	1
58	1000.0	3	2026-06-14 15:41:37.941808	2026-06-11	paneer, cold drink, plastic box etc	2026-06-14 15:41:37.941808	1
59	477.0	0	2026-06-14 15:41:54.180362	2026-06-14	zomato	2026-06-14 15:41:54.180362	1
60	857.0	3	2026-06-17 13:16:21.825982	2026-06-16	yuppi, glass, snacks,soup etc	2026-06-17 13:16:21.825982	1
61	164.0	0	2026-06-19 12:52:26.633966	2026-06-18	zomato food	2026-06-19 12:52:26.633966	1
62	589.0	6	2026-06-19 12:55:21.77167	2026-06-19	Home AirFiber Recharge	2026-06-19 12:55:21.77167	1
63	144.0	3	2026-06-23 17:49:13.943916	2026-06-20	kaptanganj milk	2026-06-23 17:49:13.943916	1
64	280.0	1	2026-06-23 17:49:33.474318	2026-06-20	scoty fuel	2026-06-23 17:49:33.474318	1
65	70.0	0	2026-06-23 17:50:02.353974	2026-06-20	jalebi pakdiyar	2026-06-23 17:50:02.353974	1
66	400.0	0	2026-06-23 17:50:26.297501	2026-06-22	kfc chicken zomato	2026-06-23 17:50:26.297501	1
67	313.0	3	2026-06-23 17:50:54.735812	2026-06-22	cold drink, biscuit, snacks	2026-06-23 17:50:54.735812	1
68	16835.0	4	2026-06-23 17:51:41.700928	2026-06-20	rent + electricity	2026-06-23 17:51:41.700928	1
69	50.0	7	2026-06-23 17:52:02.362932	2026-06-23	YT subscription	2026-06-23 17:52:02.362932	1
70	20500.0	7	2026-06-26 18:39:26.146118	2026-06-25	Laptop RAM 16 GB	2026-06-26 18:39:26.146118	1
71	594.0	0	2026-06-26 18:39:43.695017	2026-06-26	zomato biryani	2026-06-26 18:39:43.695017	1
72	290.0	1	2026-07-03 05:38:04.337762	2026-06-27	scoty fuel	2026-07-03 05:38:04.337762	1
73	899.0	5	2026-07-03 05:38:43.727221	2026-06-28	Airtel Mobile recharge	2026-07-03 05:38:43.727221	1
74	1178.0	6	2026-07-03 05:39:21.222966	2026-06-28	Delhi Jio WIFI Recharge 	2026-07-03 05:39:21.222966	1
75	925.0	7	2026-07-03 05:40:54.83219	2026-06-28	Pakdiyar shooping, milk, paneer, cold drink etc	2026-07-03 05:40:54.83219	1
76	1892.0	6	2026-07-03 05:41:42.872939	2026-06-30	New Airtel WIFI, old WIF recharge	2026-07-03 05:41:42.872939	1
77	100.0	2	2026-07-03 05:42:23.369264	2026-06-30	Half Lower	2026-07-03 05:42:23.369264	1
78	480.0	2	2026-07-03 05:42:50.480345	2026-07-01	Shirt Silayi	2026-07-03 05:42:50.480345	1
79	280.0	7	2026-07-03 05:43:50.153013	2026-07-02	Aakash Watch	2026-07-03 05:43:50.153013	1
80	413.0	1	2026-07-08 04:36:00.154822	2026-07-05	scoty fuel gkp	2026-07-08 04:36:00.154822	1
81	498.0	3	2026-07-08 04:36:46.36286	2026-07-06	blinkit, soyabin, chana, room freshner	2026-07-08 04:36:46.36286	1
82	205.0	0	2026-07-08 04:37:17.152021	2026-07-07	paratha zomato	2026-07-08 04:37:17.152021	1
83	330.0	3	2026-07-08 04:38:13.800516	2026-07-07	blinkit snacks, biscuit, cold drink, ice cream	2026-07-08 04:38:13.800516	1
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: public; Owner: singh
--

COPY public.schema_migrations (version) FROM stdin;
20260429192636
20260429192557
20260429192556
20260429070530
20260428152405
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: singh
--

COPY public.sessions (id, created_at, ip_address, updated_at, user_agent, user_id) FROM stdin;
5	2026-05-02 08:08:49.832755	127.0.0.1	2026-05-02 08:08:49.832755	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36	1
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: singh
--

COPY public.users (id, created_at, email_address, name, password_digest, phone_number, updated_at) FROM stdin;
1	2026-05-01 06:14:24.615314	sksingh5996@gmail.com	Shailaja Kant Singh	$2a$12$c6shufAwaXTCfFDtp1kEF.v0ReNVH2uGUrHaPYFRTM2H8Bm9BGPja	9458706173	2026-05-01 06:14:24.615314
\.


--
-- Name: budgets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: singh
--

SELECT pg_catalog.setval('public.budgets_id_seq', 3, true);


--
-- Name: expenses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: singh
--

SELECT pg_catalog.setval('public.expenses_id_seq', 83, true);


--
-- Name: sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: singh
--

SELECT pg_catalog.setval('public.sessions_id_seq', 33, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: singh
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: budgets budgets_pkey; Type: CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.budgets
    ADD CONSTRAINT budgets_pkey PRIMARY KEY (id);


--
-- Name: expenses expenses_pkey; Type: CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: index_budgets_on_user_id; Type: INDEX; Schema: public; Owner: singh
--

CREATE INDEX index_budgets_on_user_id ON public.budgets USING btree (user_id);


--
-- Name: index_budgets_on_year_and_month; Type: INDEX; Schema: public; Owner: singh
--

CREATE UNIQUE INDEX index_budgets_on_year_and_month ON public.budgets USING btree (year, month);


--
-- Name: index_expenses_on_user_id; Type: INDEX; Schema: public; Owner: singh
--

CREATE INDEX index_expenses_on_user_id ON public.expenses USING btree (user_id);


--
-- Name: index_sessions_on_user_id; Type: INDEX; Schema: public; Owner: singh
--

CREATE INDEX index_sessions_on_user_id ON public.sessions USING btree (user_id);


--
-- Name: index_users_on_email_address; Type: INDEX; Schema: public; Owner: singh
--

CREATE UNIQUE INDEX index_users_on_email_address ON public.users USING btree (email_address);


--
-- Name: index_users_on_phone_number; Type: INDEX; Schema: public; Owner: singh
--

CREATE UNIQUE INDEX index_users_on_phone_number ON public.users USING btree (phone_number);


--
-- Name: sessions fk_rails_758836b4f0; Type: FK CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT fk_rails_758836b4f0 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: expenses fk_rails_c3ee69df61; Type: FK CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT fk_rails_c3ee69df61 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: budgets fk_rails_e708f32fd8; Type: FK CONSTRAINT; Schema: public; Owner: singh
--

ALTER TABLE ONLY public.budgets
    ADD CONSTRAINT fk_rails_e708f32fd8 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict LrTpX2PQlWOrqGlCWlsNYlgxDYpQvyo1Jm5nGIa0rkidTQFZd1fv6bvkKid63vR

