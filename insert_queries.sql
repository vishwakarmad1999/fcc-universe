insert into galaxy (name, description,age_in_million_of_years, god_id)
values ('Milky Way', 'Our home barred spiral galaxy, containing 100–400 billion stars.', 13600, 2),
('Andromeda (M31)', 'The nearest major spiral galaxy to us, expected to collide with the Milky Way.', 10000, 2),
('Triangulum (M33)', 'A small, spiral galaxy and the third-largest member of the Local Group.',	10000, 2),
('Sombrero (M104)',	'Known for its brilliant white core and thick, dark dust lane.', 13200, 2),
('Whirlpool (M51)',	'A classic spiral galaxy interacting with a smaller companion, NGC 5195.', 400, 2),
('Bodes Galaxy (M81)', 'A grand design spiral galaxy located in the constellation Ursa Major.', 13000, 2);

-- Assuming the table 'star' already exists with columns: name, description, color, and galaxy_id
INSERT INTO star (name, description, color, galaxy_id) VALUES
('Sirius', 'The brightest star in Earth''s night sky, located in Canis Major.', 'White', 1),
('Betelgeuse', 'A massive red supergiant nearing the end of its life cycle in Orion.', 'Red', 1),
('Rigel', 'A highly luminous blue supergiant and the brightest star in Orion.', 'Blue', 1),
('Vega', 'A bright blue-white star in the constellation Lyra, used as a zero-point for magnitudes.', 'Blue-White', 2),
('Antares', 'A distinctively reddish star, often called the ''heart of the scorpion''.', 'Red', 3),
('Canopus', 'The second-brightest star in the sky, a bright giant in the constellation Carina.', 'Yellow-White', 4);

-- Assuming the table already exists, here is the bulk insert
INSERT INTO planet (name, distance_from_earth, diameter, has_life, is_spherical, star_id) VALUES
-- Local Planets (Star ID 1: Assuming Sun/Alpha Centauri proxy)
('Mars', 0.0000005, 6779, FALSE, TRUE, 7),
('Jupiter', 0.000006, 139820, FALSE, TRUE, 7),
('Venus', 0.0000004, 12104, FALSE, TRUE, 7),
('Saturn', 0.000013, 116460, FALSE, TRUE, 7),

-- Exoplanets (Star IDs 2-6)
('Proxima Centauri b', 4.24, 13000, FALSE, TRUE, 9),
('Kepler-186f', 582.0, 14000, FALSE, TRUE, 9),
('TRAPPIST-1e', 40.7, 11500, FALSE, TRUE, 9),
('Gliese 581g', 20.5, 19000, FALSE, TRUE, 9),
('HD 209458 b', 159.0, 197000, FALSE, TRUE, 9),
('LHS 1140 b', 41.0, 18000, FALSE, TRUE, 9),
('K2-18b', 124.0, 33000, FALSE, TRUE, 9),
('55 Cancri e', 41.0, 24000, FALSE, TRUE, 8);

INSERT INTO moon (name, description, color, planet_id) VALUES
-- Planet ID 25 (e.g., Mars proxy)
('Phobos', 'A small, cratered moon with a lumpy shape.', 'Grey', 25),
('Deimos', 'The smaller and outermost of the two Martian moons.', 'Reddish-Grey', 25),

-- Planet ID 26 (e.g., Jupiter proxy)
('Io', 'The most geologically active body in the solar system.', 'Yellow', 26),
('Europa', 'Features an icy surface with a potential subsurface ocean.', 'White-Brown', 26),
('Ganymede', 'The largest moon in the solar system, even bigger than Mercury.', 'Grey', 26),
('Callisto', 'The most heavily cratered object in the solar system.', 'Dark Grey', 26),
('Amalthea', 'An irregularly shaped moon with a deep red color.', 'Red', 26),
('Adrastea', 'A tiny moon located at the edge of the main ring system.', 'Grey', 26),

-- Planet ID 27 (e.g., Earth/Venus proxy)
('The Moon', 'Earth''s only natural satellite, affecting tides and stability.', 'Silver-Grey', 27),

-- Planet ID 28 (e.g., Saturn proxy)
('Titan', 'The only moon known to have a dense atmosphere and liquid lakes.', 'Orange', 28),
('Enceladus', 'Known for its geysers that spray water ice into space.', 'White', 28),
('Mimas', 'Famously resembles the "Death Star" due to its massive Herschel crater.', 'Grey', 28),
('Iapetus', 'Features a dramatic two-tone coloration, half dark and half light.', 'Black and White', 28),
('Rhea', 'A highly cratered moon composed mostly of water ice.', 'Grey', 28),
('Dione', 'Features bright cliffs created by tectonic fractures.', 'White-Grey', 28),

-- Planet ID 29 (e.g., Uranus proxy)
('Titania', 'The largest moon of Uranus, marked by canyons and craters.', 'Grey', 29),
('Oberon', 'The outermost major moon of Uranus, heavily cratered.', 'Grey', 29),
('Ariel', 'Has the brightest surface among the moons of Uranus.', 'Light Grey', 29),
('Umbriel', 'The darkest of the large Uranian moons.', 'Dark Grey', 29),
('Miranda', 'Features extreme topography including the Verona Rupes cliff.', 'Grey', 29),

-- Planet ID 30 (e.g., Neptune proxy)
('Triton', 'Orbits in the opposite direction of its planet''s rotation.', 'Pinkish-White', 30),
('Proteus', 'A large, irregularly shaped moon that is very dark.', 'Dark Grey', 30),
('Nereid', 'Known for having one of the most eccentric orbits in the solar system.', 'Grey', 30),

-- Planet ID 31 & 32 (Misc. / Exoplanet proxies)
('Charon', 'The largest moon of Pluto, nearly half its size.', 'Grey-Red', 31),
('Dysnomia', 'The only known moon of the dwarf planet Eris.', 'Grey', 32);
