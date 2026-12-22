--
-- PostgreSQL database dump
--

\restrict bbxX7bWj6guMC7zscvLtH9bO1DNZNbQU5w11cozRrhko9prv6Wh7eh8lgWNlVip

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: computers; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.computers VALUES (1, 'PC1', 'Windows 11');


--
-- Data for Name: sensors; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sensors VALUES (1, 'pc1-cpu', 1, 'ONBOARD', 'CPU', 85.00);
INSERT INTO public.sensors VALUES (2, 'room', NULL, 'DHT22', 'ROOM', 30.00);


--
-- Name: computers_computer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.computers_computer_id_seq', 2, true);


--
-- Name: sensors_sensor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sensors_sensor_id_seq', 3, true);


--
-- PostgreSQL database dump complete
--

\unrestrict bbxX7bWj6guMC7zscvLtH9bO1DNZNbQU5w11cozRrhko9prv6Wh7eh8lgWNlVip

