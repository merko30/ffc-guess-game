--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE postgres;
--
-- Name: postgres; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE postgres WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE postgres OWNER TO postgres;

\connect postgres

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
-- Name: DATABASE postgres; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON DATABASE postgres IS 'default administrative connection database';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_result integer DEFAULT 0
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('merim', 5, 11);
INSERT INTO public.users VALUES ('user_1776851805414', 2, 0);
INSERT INTO public.users VALUES ('user_1776848701638', 0, 0);
INSERT INTO public.users VALUES ('user_1776848701637', 0, 0);
INSERT INTO public.users VALUES ('user_1776854559806', 2, 0);
INSERT INTO public.users VALUES ('user_1776851805415', 5, 0);
INSERT INTO public.users VALUES ('user_1776855847713', 2, 159);
INSERT INTO public.users VALUES ('user_1776854559807', 5, 0);
INSERT INTO public.users VALUES ('user_1776850204911', 2, 0);
INSERT INTO public.users VALUES ('user_1776851836746', 2, 0);
INSERT INTO public.users VALUES ('user_1776850204912', 5, 0);
INSERT INTO public.users VALUES ('user_1776855066917', 2, 0);
INSERT INTO public.users VALUES ('user_1776851836747', 5, 0);
INSERT INTO public.users VALUES ('user_1776850908645', 2, 0);
INSERT INTO public.users VALUES ('user_1776850908646', 5, 0);
INSERT INTO public.users VALUES ('user_1776851880764', 2, 0);
INSERT INTO public.users VALUES ('user_1776854578612', 2, 0);
INSERT INTO public.users VALUES ('user_1776851053217', 2, 0);
INSERT INTO public.users VALUES ('user_1776855066918', 5, 0);
INSERT INTO public.users VALUES ('user_1776851880765', 5, 0);
INSERT INTO public.users VALUES ('user_1776851053218', 5, 0);
INSERT INTO public.users VALUES ('to', 1, 0);
INSERT INTO public.users VALUES ('user_1776854578613', 5, 0);
INSERT INTO public.users VALUES ('user_1776851590958', 2, 0);
INSERT INTO public.users VALUES ('user_1776851590959', 5, 0);
INSERT INTO public.users VALUES ('user_1776855847714', 5, 867);
INSERT INTO public.users VALUES ('user_1776851947371', 2, 0);
INSERT INTO public.users VALUES ('user_1776851684822', 2, 0);
INSERT INTO public.users VALUES ('user_1776851947372', 5, 0);
INSERT INTO public.users VALUES ('user_1776851684823', 5, 0);
INSERT INTO public.users VALUES ('user_1776854699324', 2, 0);
INSERT INTO public.users VALUES ('user_1776853867357', 2, 0);
INSERT INTO public.users VALUES ('user_1776855076281', 2, 0);
INSERT INTO public.users VALUES ('user_1776854699325', 5, 0);
INSERT INTO public.users VALUES ('user_1776853867358', 5, 0);
INSERT INTO public.users VALUES ('user_1776854209183', 2, 0);
INSERT INTO public.users VALUES ('user_1776855076282', 5, 0);
INSERT INTO public.users VALUES ('user_1776854209184', 5, 0);
INSERT INTO public.users VALUES ('user_1776854709745', 2, 0);
INSERT INTO public.users VALUES ('user_1776854263483', 2, 0);
INSERT INTO public.users VALUES ('user_1776854709746', 5, 0);
INSERT INTO public.users VALUES ('user_1776854263484', 5, 0);
INSERT INTO public.users VALUES ('user_1776854434223', 2, 0);
INSERT INTO public.users VALUES ('user_1776854788857', 2, 0);
INSERT INTO public.users VALUES ('user_1776854434224', 5, 0);
INSERT INTO public.users VALUES ('user_1776855178422', 2, 0);
INSERT INTO public.users VALUES ('user_1776854788858', 5, 0);
INSERT INTO public.users VALUES ('user_1776854448492', 2, 0);
INSERT INTO public.users VALUES ('user_1776854448493', 5, 0);
INSERT INTO public.users VALUES ('user_1776855178423', 5, 0);
INSERT INTO public.users VALUES ('user_1776854820854', 2, 0);
INSERT INTO public.users VALUES ('user_1776854820855', 5, 0);
INSERT INTO public.users VALUES ('user_1776855262641', 2, 0);
INSERT INTO public.users VALUES ('user_1776854914033', 2, 0);
INSERT INTO public.users VALUES ('user_1776854914034', 5, 0);
INSERT INTO public.users VALUES ('user_1776855262642', 5, 0);
INSERT INTO public.users VALUES ('user_1776855000783', 2, 0);
INSERT INTO public.users VALUES ('user_1776855000784', 5, 0);
INSERT INTO public.users VALUES ('user_1776855326134', 2, 0);
INSERT INTO public.users VALUES ('user_1776855019607', 2, 0);
INSERT INTO public.users VALUES ('user_1776855326135', 5, 0);
INSERT INTO public.users VALUES ('user_1776855019608', 5, 0);
INSERT INTO public.users VALUES ('user_1776855693896', 2, 0);
INSERT INTO public.users VALUES ('user_1776855693897', 5, 0);
INSERT INTO public.users VALUES ('user_1776855821100', 2, 815);
INSERT INTO public.users VALUES ('user_1776855821101', 5, 404);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (username);


--
-- PostgreSQL database dump complete
--

