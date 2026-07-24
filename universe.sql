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
-- Name: asteroid_belt; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid_belt (
    asteroid_belt_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer,
    description text,
    estimated_asteroids integer,
    has_dwarf_planets boolean DEFAULT false NOT NULL
);


ALTER TABLE public.asteroid_belt OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_belt_asteroid_belt_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_belt_asteroid_belt_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_belt_asteroid_belt_id_seq OWNED BY public.asteroid_belt.asteroid_belt_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age_in_millions_of_years integer,
    description text,
    has_black_hole boolean DEFAULT false NOT NULL,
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
    name character varying(50) NOT NULL,
    planet_id integer,
    age_in_millions_of_years integer,
    description text,
    is_spherical boolean DEFAULT true NOT NULL,
    diameter_km integer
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
    star_id integer,
    age_in_millions_of_years integer,
    description text,
    has_life boolean DEFAULT false NOT NULL,
    mass_in_earth_masses numeric(6,2)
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
    galaxy_id integer,
    age_in_millions_of_years integer,
    description text,
    is_visible boolean DEFAULT true NOT NULL,
    mass_in_solar_masses numeric(5,2)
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
-- Name: asteroid_belt asteroid_belt_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt ALTER COLUMN asteroid_belt_id SET DEFAULT nextval('public.asteroid_belt_asteroid_belt_id_seq'::regclass);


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
-- Data for Name: asteroid_belt; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid_belt VALUES (1, 'Main Belt', 1, 'Located between Mars and Jupiter', 1900000, true);
INSERT INTO public.asteroid_belt VALUES (2, 'Kuiper Belt', 1, 'Beyond the orbit of Neptune', 100000, true);
INSERT INTO public.asteroid_belt VALUES (3, 'Oort Cloud', 1, 'Spherical shell surrounding the solar system', 2000000, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 'Our home galaxy', true, 0.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 'Nearest major galaxy', true, 2537000.00);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 'Third largest in local group', false, 3000000.00);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 400, 'Classic spiral galaxy', false, 23000000.00);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 9000, 'Has a large central bulge', true, 29350000.00);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 600, 'Face-on spiral galaxy', false, 21000000.00);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 4500, 'Earth''s only natural satellite', true, 3474);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 4500, 'Larger of Mars'' two moons', false, 22);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 4500, 'Smaller of Mars'' two moons', false, 12);
INSERT INTO public.moon VALUES (4, 'Io', 5, 4500, 'Most volcanically active body in the solar system', true, 3642);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 4500, 'Has a subsurface ocean', true, 3121);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 4500, 'Largest moon in the solar system', true, 5268);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4500, 'Most heavily cratered object in the solar system', true, 4820);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 4500, 'Second-largest moon in the solar system', true, 5149);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 4500, 'Has geysers of water ice', true, 504);
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 4500, 'Looks like the Death Star', true, 396);
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 4500, 'Heavily cratered icy moon', true, 1062);
INSERT INTO public.moon VALUES (12, 'Dione', 6, 4500, 'Has bright ice cliffs', true, 1122);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 4500, 'Second-largest moon of Saturn', true, 1527);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, 4500, 'Two-toned moon', true, 1469);
INSERT INTO public.moon VALUES (15, 'Miranda', 7, 4500, 'Has huge canyons', true, 471);
INSERT INTO public.moon VALUES (16, 'Ariel', 7, 4500, 'Brightest of Uranus'' moons', true, 1157);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 4500, 'Darkest of Uranus'' moons', true, 1169);
INSERT INTO public.moon VALUES (18, 'Titania', 7, 4500, 'Largest moon of Uranus', true, 1576);
INSERT INTO public.moon VALUES (19, 'Oberon', 7, 4500, 'Second-largest moon of Uranus', true, 1522);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 4500, 'Largest moon of Neptune, orbits retrograde', true, 2706);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 4500, 'Smallest planet in the solar system', false, 0.06);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 4500, 'Hottest planet in the solar system', false, 0.82);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 4500, 'The only known planet with life', true, 1.00);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 4500, 'The Red Planet', false, 0.11);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 4500, 'Largest planet in the solar system', false, 317.80);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 4500, 'Known for its prominent ring system', false, 95.20);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 4500, 'Ice giant with a tilted axis', false, 14.50);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 4500, 'Windiest planet in the solar system', false, 17.10);
INSERT INTO public.planet VALUES (9, 'Pluto', 1, 4500, 'Dwarf planet in the Kuiper belt', false, 0.00);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 2, 200, 'Super-Earth in habitable zone', false, 3.50);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 3, 500, 'First exoplanet detected transiting its star', false, 0.69);
INSERT INTO public.planet VALUES (12, '51 Pegasi b', 4, 600, 'First exoplanet found around a sun-like star', false, 0.47);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 4600, 'Star at the center of our solar system', true, 1.00);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 242, 'Brightest star in the night sky', true, 2.02);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 10, 'Red supergiant in Orion', true, 11.60);
INSERT INTO public.star VALUES (4, 'Rigel', 1, 8, 'Blue supergiant in Orion', true, 21.00);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 1, 4850, 'Closest known star to the Sun', false, 0.12);
INSERT INTO public.star VALUES (6, 'Vega', 1, 455, 'Brightest star in Lyra', true, 2.14);


--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_belt_asteroid_belt_id_seq', 3, true);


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
-- Name: asteroid_belt asteroid_belt_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_name_key UNIQUE (name);


--
-- Name: asteroid_belt asteroid_belt_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_pkey PRIMARY KEY (asteroid_belt_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy uq_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT uq_galaxy_name UNIQUE (name);


--
-- Name: moon uq_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT uq_moon_name UNIQUE (name);


--
-- Name: planet uq_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT uq_planet_name UNIQUE (name);


--
-- Name: star uq_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT uq_star_name UNIQUE (name);


--
-- Name: asteroid_belt asteroid_belt_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

