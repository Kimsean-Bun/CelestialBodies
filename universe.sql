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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    size_km integer NOT NULL,
    speed_kmh integer NOT NULL,
    composition text NOT NULL,
    is_dangerous boolean NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_millions integer NOT NULL,
    diameter_light_years integer NOT NULL,
    galaxy_type text NOT NULL,
    has_life boolean NOT NULL,
    is_active boolean NOT NULL,
    distance_from_earth numeric(10,2)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days integer NOT NULL,
    composition text,
    is_spherical boolean NOT NULL,
    has_atmosphere boolean NOT NULL,
    distance_from_planet numeric(8,2)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    radius_km integer NOT NULL,
    population integer,
    planet_type text,
    has_water boolean NOT NULL,
    is_habitable boolean NOT NULL,
    gravity numeric(5,2)
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    temperature integer NOT NULL,
    mass integer NOT NULL,
    star_type text,
    is_spherical boolean NOT NULL,
    is_visible boolean NOT NULL,
    luminosity numeric(10,2)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Asteroid A', 500, 50000, 'Rock', false);
INSERT INTO public.asteroid VALUES (2, 'Asteroid B', 300, 60000, 'Metal', false);
INSERT INTO public.asteroid VALUES (3, 'Asteroid C', 100, 80000, 'Mixed', true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Galaxy A', 10000, 90000, 'Spiral', false, true, 1000000.00);
INSERT INTO public.galaxy VALUES (2, 'Galaxy B', 8500, 75000, 'Elliptical', false, true, 2000000.50);
INSERT INTO public.galaxy VALUES (3, 'Galaxy C', 12000, 110000, 'Spiral', false, false, 3000000.75);
INSERT INTO public.galaxy VALUES (4, 'Galaxy D', 6000, 50000, 'Irregular', false, true, 4000000.25);
INSERT INTO public.galaxy VALUES (5, 'Galaxy E', 15000, 130000, 'Spiral', false, true, 5000000.00);
INSERT INTO public.galaxy VALUES (6, 'Galaxy F', 9000, 85000, 'Elliptical', false, true, 6000000.10);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon A', 1, 3000, 20, 'Rocky', true, false, 300000.00);
INSERT INTO public.moon VALUES (2, 'Moon B', 1, 1500, 15, 'Rocky', true, false, 200000.00);
INSERT INTO public.moon VALUES (3, 'Moon C', 2, 1000, 10, 'Rocky', false, false, 100000.00);
INSERT INTO public.moon VALUES (4, 'Moon D', 3, 4000, 25, 'Ice', true, true, 400000.00);
INSERT INTO public.moon VALUES (5, 'Moon E', 3, 1200, 8, 'Ice', false, false, 150000.00);
INSERT INTO public.moon VALUES (6, 'Moon F', 4, 900, 6, 'Rocky', false, false, 90000.00);
INSERT INTO public.moon VALUES (7, 'Moon G', 5, 3500, 18, 'Ice', true, true, 350000.00);
INSERT INTO public.moon VALUES (8, 'Moon H', 5, 2000, 12, 'Ice', true, false, 250000.00);
INSERT INTO public.moon VALUES (9, 'Moon I', 6, 2800, 16, 'Gas', true, true, 320000.00);
INSERT INTO public.moon VALUES (10, 'Moon J', 6, 1100, 7, 'Rocky', false, false, 120000.00);
INSERT INTO public.moon VALUES (11, 'Moon K', 7, 2600, 14, 'Ocean', true, true, 300000.00);
INSERT INTO public.moon VALUES (12, 'Moon L', 7, 1400, 9, 'Ice', true, false, 180000.00);
INSERT INTO public.moon VALUES (13, 'Moon M', 8, 800, 5, 'Rocky', false, false, 80000.00);
INSERT INTO public.moon VALUES (14, 'Moon N', 9, 3100, 21, 'Ice', true, true, 360000.00);
INSERT INTO public.moon VALUES (15, 'Moon O', 9, 1700, 11, 'Rocky', true, false, 210000.00);
INSERT INTO public.moon VALUES (16, 'Moon P', 10, 950, 6, 'Rocky', false, false, 95000.00);
INSERT INTO public.moon VALUES (17, 'Moon Q', 11, 2900, 17, 'Ice', true, false, 330000.00);
INSERT INTO public.moon VALUES (18, 'Moon R', 11, 1300, 8, 'Ice', true, false, 160000.00);
INSERT INTO public.moon VALUES (19, 'Moon S', 12, 2700, 19, 'Ice', true, true, 340000.00);
INSERT INTO public.moon VALUES (20, 'Moon T', 12, 1000, 7, 'Rocky', false, false, 110000.00);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Planet A', 1, 6000, 1000000, 'Rocky', true, true, 9.80);
INSERT INTO public.planet VALUES (2, 'Planet B', 1, 5000, 0, 'Rocky', false, false, 8.70);
INSERT INTO public.planet VALUES (3, 'Planet C', 2, 7000, 0, 'Gas', false, false, 15.30);
INSERT INTO public.planet VALUES (4, 'Planet D', 2, 3000, 0, 'Rocky', false, false, 5.50);
INSERT INTO public.planet VALUES (5, 'Planet E', 3, 8000, 500000, 'Rocky', true, true, 10.10);
INSERT INTO public.planet VALUES (6, 'Planet F', 3, 9000, 0, 'Gas', false, false, 20.40);
INSERT INTO public.planet VALUES (7, 'Planet G', 4, 6500, 0, 'Ocean', true, false, 11.20);
INSERT INTO public.planet VALUES (8, 'Planet H', 4, 4000, 0, 'Cold', false, false, 6.30);
INSERT INTO public.planet VALUES (9, 'Planet I', 5, 7200, 2000000, 'Rocky', true, true, 9.50);
INSERT INTO public.planet VALUES (10, 'Planet J', 5, 5500, 0, 'Desert', false, false, 7.90);
INSERT INTO public.planet VALUES (11, 'Planet K', 6, 8800, 0, 'Large', true, false, 12.00);
INSERT INTO public.planet VALUES (12, 'Planet L', 6, 7600, 0, 'Ice', false, false, 8.20);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Star A', 1, 5000, 1, 'Type 1', true, true, 1.00);
INSERT INTO public.star VALUES (2, 'Star B', 1, 4500, 2, 'Type 2', true, true, 0.80);
INSERT INTO public.star VALUES (3, 'Star C', 2, 6000, 3, 'Type 3', true, true, 1.50);
INSERT INTO public.star VALUES (4, 'Star D', 3, 7000, 4, 'Type 4', true, false, 2.50);
INSERT INTO public.star VALUES (5, 'Star E', 4, 5500, 2, 'Type 5', true, true, 1.20);
INSERT INTO public.star VALUES (6, 'Star F', 5, 6500, 5, 'Type 6', true, true, 3.00);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

