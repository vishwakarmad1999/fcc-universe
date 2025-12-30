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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    age_in_million_of_years integer,
    description text,
    god_id integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: god; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.god (
    god_id integer NOT NULL,
    name character varying(20) NOT NULL,
    nature character varying(15)
);


ALTER TABLE public.god OWNER TO freecodecamp;

--
-- Name: god_god_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.god_god_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.god_god_id_seq OWNER TO freecodecamp;

--
-- Name: god_god_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.god_god_id_seq OWNED BY public.god.god_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    planet_id integer,
    description text,
    color character varying(15)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    distance_from_earth integer,
    diameter numeric,
    has_life boolean,
    is_spherical boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    galaxy_id integer,
    description text,
    color character varying(15)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: god god_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.god ALTER COLUMN god_id SET DEFAULT nextval('public.god_god_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 'Our home barred spiral galaxy, containing 100–400 billion stars.', 2);
INSERT INTO public.galaxy VALUES (2, 'Andromeda (M31)', 10000, 'The nearest major spiral galaxy to us, expected to collide with the Milky Way.', 2);
INSERT INTO public.galaxy VALUES (3, 'Triangulum (M33)', 10000, 'A small, spiral galaxy and the third-largest member of the Local Group.', 2);
INSERT INTO public.galaxy VALUES (4, 'Sombrero (M104)', 13200, 'Known for its brilliant white core and thick, dark dust lane.', 2);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool (M51)', 400, 'A classic spiral galaxy interacting with a smaller companion, NGC 5195.', 2);
INSERT INTO public.galaxy VALUES (6, 'Bodes Galaxy (M81)', 13000, 'A grand design spiral galaxy located in the constellation Ursa Major.', 2);


--
-- Data for Name: god; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.god VALUES (1, 'Brahma', 'Creator');
INSERT INTO public.god VALUES (2, 'Vishnu', 'Preserver');
INSERT INTO public.god VALUES (3, 'Mahesh', 'Destroyer');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (26, 'Phobos', 25, 'A small, cratered moon with a lumpy shape.', 'Grey');
INSERT INTO public.moon VALUES (27, 'Deimos', 25, 'The smaller and outermost of the two Martian moons.', 'Reddish-Grey');
INSERT INTO public.moon VALUES (28, 'Io', 26, 'The most geologically active body in the solar system.', 'Yellow');
INSERT INTO public.moon VALUES (29, 'Europa', 26, 'Features an icy surface with a potential subsurface ocean.', 'White-Brown');
INSERT INTO public.moon VALUES (30, 'Ganymede', 26, 'The largest moon in the solar system, even bigger than Mercury.', 'Grey');
INSERT INTO public.moon VALUES (31, 'Callisto', 26, 'The most heavily cratered object in the solar system.', 'Dark Grey');
INSERT INTO public.moon VALUES (32, 'Amalthea', 26, 'An irregularly shaped moon with a deep red color.', 'Red');
INSERT INTO public.moon VALUES (33, 'Adrastea', 26, 'A tiny moon located at the edge of the main ring system.', 'Grey');
INSERT INTO public.moon VALUES (34, 'The Moon', 27, 'Earth''s only natural satellite, affecting tides and stability.', 'Silver-Grey');
INSERT INTO public.moon VALUES (35, 'Titan', 28, 'The only moon known to have a dense atmosphere and liquid lakes.', 'Orange');
INSERT INTO public.moon VALUES (36, 'Enceladus', 28, 'Known for its geysers that spray water ice into space.', 'White');
INSERT INTO public.moon VALUES (37, 'Mimas', 28, 'Famously resembles the "Death Star" due to its massive Herschel crater.', 'Grey');
INSERT INTO public.moon VALUES (38, 'Iapetus', 28, 'Features a dramatic two-tone coloration, half dark and half light.', 'Black and White');
INSERT INTO public.moon VALUES (39, 'Rhea', 28, 'A highly cratered moon composed mostly of water ice.', 'Grey');
INSERT INTO public.moon VALUES (40, 'Dione', 28, 'Features bright cliffs created by tectonic fractures.', 'White-Grey');
INSERT INTO public.moon VALUES (41, 'Titania', 29, 'The largest moon of Uranus, marked by canyons and craters.', 'Grey');
INSERT INTO public.moon VALUES (42, 'Oberon', 29, 'The outermost major moon of Uranus, heavily cratered.', 'Grey');
INSERT INTO public.moon VALUES (43, 'Ariel', 29, 'Has the brightest surface among the moons of Uranus.', 'Light Grey');
INSERT INTO public.moon VALUES (44, 'Umbriel', 29, 'The darkest of the large Uranian moons.', 'Dark Grey');
INSERT INTO public.moon VALUES (45, 'Miranda', 29, 'Features extreme topography including the Verona Rupes cliff.', 'Grey');
INSERT INTO public.moon VALUES (46, 'Triton', 30, 'Orbits in the opposite direction of its planet''s rotation.', 'Pinkish-White');
INSERT INTO public.moon VALUES (47, 'Proteus', 30, 'A large, irregularly shaped moon that is very dark.', 'Dark Grey');
INSERT INTO public.moon VALUES (48, 'Nereid', 30, 'Known for having one of the most eccentric orbits in the solar system.', 'Grey');
INSERT INTO public.moon VALUES (49, 'Charon', 31, 'The largest moon of Pluto, nearly half its size.', 'Grey-Red');
INSERT INTO public.moon VALUES (50, 'Dysnomia', 32, 'The only known moon of the dwarf planet Eris.', 'Grey');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (25, 'Mars', 0, 6779, false, true, 7);
INSERT INTO public.planet VALUES (26, 'Jupiter', 0, 139820, false, true, 7);
INSERT INTO public.planet VALUES (27, 'Venus', 0, 12104, false, true, 7);
INSERT INTO public.planet VALUES (28, 'Saturn', 0, 116460, false, true, 7);
INSERT INTO public.planet VALUES (29, 'Proxima Centauri b', 4, 13000, false, true, 9);
INSERT INTO public.planet VALUES (30, 'Kepler-186f', 582, 14000, false, true, 9);
INSERT INTO public.planet VALUES (31, 'TRAPPIST-1e', 41, 11500, false, true, 9);
INSERT INTO public.planet VALUES (32, 'Gliese 581g', 21, 19000, false, true, 9);
INSERT INTO public.planet VALUES (33, 'HD 209458 b', 159, 197000, false, true, 9);
INSERT INTO public.planet VALUES (34, 'LHS 1140 b', 41, 18000, false, true, 9);
INSERT INTO public.planet VALUES (35, 'K2-18b', 124, 33000, false, true, 9);
INSERT INTO public.planet VALUES (36, '55 Cancri e', 41, 24000, false, true, 8);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (7, 'Sirius', 1, 'The brightest star in Earth''s night sky, located in Canis Major.', 'White');
INSERT INTO public.star VALUES (8, 'Betelgeuse', 1, 'A massive red supergiant nearing the end of its life cycle in Orion.', 'Red');
INSERT INTO public.star VALUES (9, 'Rigel', 1, 'A highly luminous blue supergiant and the brightest star in Orion.', 'Blue');
INSERT INTO public.star VALUES (10, 'Vega', 2, 'A bright blue-white star in the constellation Lyra, used as a zero-point for magnitudes.', 'Blue-White');
INSERT INTO public.star VALUES (11, 'Antares', 3, 'A distinctively reddish star, often called the ''heart of the scorpion''.', 'Red');
INSERT INTO public.star VALUES (12, 'Canopus', 4, 'The second-brightest star in the sky, a bright giant in the constellation Carina.', 'Yellow-White');


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: god_god_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.god_god_id_seq', 3, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 50, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 36, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 12, true);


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
-- Name: god god_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.god
    ADD CONSTRAINT god_name_key UNIQUE (name);


--
-- Name: god god_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.god
    ADD CONSTRAINT god_pkey PRIMARY KEY (god_id);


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
-- Name: galaxy galaxy_god_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_god_id_fkey FOREIGN KEY (god_id) REFERENCES public.god(god_id);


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
