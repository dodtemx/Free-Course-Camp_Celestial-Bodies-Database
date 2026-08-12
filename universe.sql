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
-- Name: decoy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.decoy (
    decoy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    papika boolean
);


ALTER TABLE public.decoy OWNER TO freecodecamp;

--
-- Name: decoy_decoy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.decoy_decoy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.decoy_decoy_id_seq OWNER TO freecodecamp;

--
-- Name: decoy_decoy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.decoy_decoy_id_seq OWNED BY public.decoy.decoy_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_types character(30) NOT NULL,
    has_life boolean,
    brightness integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_star_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_star_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    size_in_km integer,
    color character varying(30),
    distance integer,
    planet_id integer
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
    name character varying(50) NOT NULL,
    distance_from_earth_in_light_years integer,
    size_in_km numeric,
    description text,
    star_id integer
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
    name character varying(50) NOT NULL,
    has_life boolean,
    distance_from_earth_in_light_years integer,
    brightness integer,
    galaxy_id integer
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
-- Name: decoy decoy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.decoy ALTER COLUMN decoy_id SET DEFAULT nextval('public.decoy_decoy_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_star_id_seq'::regclass);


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
-- Data for Name: decoy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.decoy VALUES (1, 'aroy', true);
INSERT INTO public.decoy VALUES (2, 'aroyy', true);
INSERT INTO public.decoy VALUES (3, 'aroyyy', true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milkyway', 'spiral                        ', NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral                        ', false, 85);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral                        ', false, 60);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Spiral                        ', false, 70);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Spiral                        ', false, 55);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Lenticular                    ', false, 40);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3474, 'Grey', 384400, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 'Reddish-brown', 9376, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 'Grey', 23463, 4);
INSERT INTO public.moon VALUES (4, 'Io', 3643, 'Yellow', 421700, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 3121, 'White', 671100, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5268, 'Brown', 1070400, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4820, 'Dark grey', 1882700, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 5150, 'Orange', 1221870, 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 1527, 'Grey', 527108, 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', 1469, 'Two-toned', 3560820, 6);
INSERT INTO public.moon VALUES (11, 'Mimas', 396, 'Grey', 185539, 6);
INSERT INTO public.moon VALUES (12, 'Titania', 1578, 'Grey', 436300, 7);
INSERT INTO public.moon VALUES (13, 'Oberon', 1523, 'Grey', 583500, 7);
INSERT INTO public.moon VALUES (14, 'Miranda', 471, 'Grey', 129900, 7);
INSERT INTO public.moon VALUES (15, 'Ariel', 1158, 'Grey', 190900, 7);
INSERT INTO public.moon VALUES (16, 'Triton', 2707, 'Pink', 354759, 8);
INSERT INTO public.moon VALUES (17, 'Nereid', 340, 'Grey', 5513400, 8);
INSERT INTO public.moon VALUES (18, 'Charon', 1212, 'Grey', 19591, 9);
INSERT INTO public.moon VALUES (19, 'Amalthea', 167, 'Reddish', 181400, 5);
INSERT INTO public.moon VALUES (20, 'Himalia', 140, 'Grey', 11461000, 5);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0, 4879, 'Smallest and closest planet to the Sun', 1);
INSERT INTO public.planet VALUES (2, 'Venus', 0, 12104, 'Hottest planet with thick toxic atmosphere', 1);
INSERT INTO public.planet VALUES (3, 'Earth', 0, 12742, 'The only known planet with life', 1);
INSERT INTO public.planet VALUES (4, 'Mars', 0, 6779, 'The red planet', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 0, 139820, 'Largest planet in the solar system', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 0, 116460, 'Famous for its ring system', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 0, 50724, 'An ice giant that rotates on its side', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 0, 49244, 'Farthest known planet from the Sun', 1);
INSERT INTO public.planet VALUES (9, 'Sirius Prime', 8, 15000, 'Hypothetical planet orbiting Sirius', 2);
INSERT INTO public.planet VALUES (10, 'Betel B', 640, 9000, 'Rocky planet near Betelgeuse', 3);
INSERT INTO public.planet VALUES (11, 'Proxima b', 4, 11000, 'Potentially habitable exoplanet', 4);
INSERT INTO public.planet VALUES (12, 'Rigel I', 860, 20000, 'Gas giant orbiting Rigel', 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'sun', true, 0, 4, 1);
INSERT INTO public.star VALUES (2, 'Sirius', false, 8, 95, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', false, 640, 80, 1);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', false, 4, 30, 1);
INSERT INTO public.star VALUES (5, 'Rigel', false, 860, 88, 2);
INSERT INTO public.star VALUES (6, 'Vega', false, 25, 75, 3);


--
-- Name: decoy_decoy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.decoy_decoy_id_seq', 3, true);


--
-- Name: galaxy_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_star_id_seq', 6, true);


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
-- Name: decoy decoy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.decoy
    ADD CONSTRAINT decoy_pkey PRIMARY KEY (decoy_id);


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
-- Name: moon moon_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key1 UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT name UNIQUE (name);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key1 UNIQUE (name);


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
-- Name: star star_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key1 UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: decoy uk_decoy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.decoy
    ADD CONSTRAINT uk_decoy_name UNIQUE (name);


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
-- Name: star star_galaxy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

