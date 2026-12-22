--
-- PostgreSQL database dump
--

\restrict 2uniz0k2LZJipADIGOvNTPZmAsqoHoGgzQ5PnV0I9BwPEeZE3MnztOeXesNC2se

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: alarms; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alarms (
    alarm_id bigint NOT NULL,
    reading_id bigint NOT NULL
);


--
-- Name: alarms_alarm_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alarms_alarm_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alarms_alarm_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alarms_alarm_id_seq OWNED BY public.alarms.alarm_id;


--
-- Name: computers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.computers (
    computer_id integer NOT NULL,
    name text NOT NULL,
    os text
);


--
-- Name: computers_computer_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.computers_computer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: computers_computer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.computers_computer_id_seq OWNED BY public.computers.computer_id;


--
-- Name: readings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.readings (
    reading_id bigint NOT NULL,
    sensor_id integer NOT NULL,
    recorded_at timestamp with time zone DEFAULT now() NOT NULL,
    temperature_c numeric(5,2) NOT NULL,
    humidity_pct numeric(5,2)
);


--
-- Name: sensors; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sensors (
    sensor_id integer NOT NULL,
    code text NOT NULL,
    computer_id integer,
    model text NOT NULL,
    location text NOT NULL,
    max_temp_c numeric(5,2) NOT NULL,
    CONSTRAINT sensors_location_check CHECK ((location = ANY (ARRAY['CPU'::text, 'GPU'::text, 'MOTHERBOARD'::text, 'CASE'::text, 'ROOM'::text]))),
    CONSTRAINT sensors_model_check CHECK ((model = ANY (ARRAY['ONBOARD'::text, 'DS18B20'::text, 'DHT22'::text])))
);


--
-- Name: daily_stats; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.daily_stats AS
 SELECT s.code,
    (r.recorded_at)::date AS day,
    count(*) AS samples,
    round(avg(r.temperature_c), 2) AS average,
    percentile_disc((0.99)::double precision) WITHIN GROUP (ORDER BY r.temperature_c) AS high_1pct,
    percentile_disc((0.999)::double precision) WITHIN GROUP (ORDER BY r.temperature_c) AS high_01pct
   FROM (public.readings r
     JOIN public.sensors s ON ((s.sensor_id = r.sensor_id)))
  GROUP BY s.code, ((r.recorded_at)::date);


--
-- Name: readings_reading_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.readings_reading_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: readings_reading_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.readings_reading_id_seq OWNED BY public.readings.reading_id;


--
-- Name: sensors_sensor_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sensors_sensor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sensors_sensor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sensors_sensor_id_seq OWNED BY public.sensors.sensor_id;


--
-- Name: alarms alarm_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alarms ALTER COLUMN alarm_id SET DEFAULT nextval('public.alarms_alarm_id_seq'::regclass);


--
-- Name: computers computer_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.computers ALTER COLUMN computer_id SET DEFAULT nextval('public.computers_computer_id_seq'::regclass);


--
-- Name: readings reading_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.readings ALTER COLUMN reading_id SET DEFAULT nextval('public.readings_reading_id_seq'::regclass);


--
-- Name: sensors sensor_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensors ALTER COLUMN sensor_id SET DEFAULT nextval('public.sensors_sensor_id_seq'::regclass);


--
-- Name: alarms alarms_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alarms
    ADD CONSTRAINT alarms_pkey PRIMARY KEY (alarm_id);


--
-- Name: alarms alarms_reading_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alarms
    ADD CONSTRAINT alarms_reading_id_key UNIQUE (reading_id);


--
-- Name: computers computers_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.computers
    ADD CONSTRAINT computers_name_key UNIQUE (name);


--
-- Name: computers computers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.computers
    ADD CONSTRAINT computers_pkey PRIMARY KEY (computer_id);


--
-- Name: readings readings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.readings
    ADD CONSTRAINT readings_pkey PRIMARY KEY (reading_id);


--
-- Name: sensors sensors_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensors
    ADD CONSTRAINT sensors_code_key UNIQUE (code);


--
-- Name: sensors sensors_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensors
    ADD CONSTRAINT sensors_pkey PRIMARY KEY (sensor_id);


--
-- Name: alarms alarms_reading_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alarms
    ADD CONSTRAINT alarms_reading_id_fkey FOREIGN KEY (reading_id) REFERENCES public.readings(reading_id);


--
-- Name: readings readings_sensor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.readings
    ADD CONSTRAINT readings_sensor_id_fkey FOREIGN KEY (sensor_id) REFERENCES public.sensors(sensor_id);


--
-- Name: sensors sensors_computer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensors
    ADD CONSTRAINT sensors_computer_id_fkey FOREIGN KEY (computer_id) REFERENCES public.computers(computer_id);


--
-- PostgreSQL database dump complete
--

\unrestrict 2uniz0k2LZJipADIGOvNTPZmAsqoHoGgzQ5PnV0I9BwPEeZE3MnztOeXesNC2se

