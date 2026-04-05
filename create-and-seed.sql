-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
DROP DATABASE IF EXISTS music_db;
CREATE DATABASE music_db;
\c music_db
-- ============================================================
-- Step 2: Create the table
-- ============================================================
CREATE TABLE music (
    music_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    artist TEXT NOT NULL,
    genre TEXT NOT NULL,
    year INT NOT NULL,
    duration_seconds INT NOT NULL,
    streams INT NOT NULL DEFAULT 0,
    UNIQUE (title, artist)
);


-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================
INSERT INTO music (title, artist, genre, year, duration_seconds, streams) VALUES
('Detrás de los Cerros', 'Jaguares', 'Rock en Español', 1996, 238, 37383945),
('Afuera', 'Caifanes', 'Rock en Español', 1994, 288, 483644848),
('Chemical Bomb', 'The Aquabats', 'Alt Rock', 1999, 188, 4726695),
('Tamale', 'Tyler The Creator', 'Hip-Hop', 2013, 166, 129571724),
('Super Rad', 'The Aquabats', 'Punk Rock', 1997, 182, 15666133),
('Whats Good', 'Tyler The Creator', 'Hip-Hop', 2019, 205, 151975421),
('El Diablo', 'Fobia', 'Rock en Español', 1991, 215, 49451416),
('La Iguana', 'Fobia', 'Rock en Español', 1990, 258, 4773786);


-- Testing Unique Constraint
INSERT INTO music (title, artist, genre, year, duration_seconds, streams) VALUES
('Detrás de los Cerros', 'Jaguares', 'Rock en Español', 1996, 238, 37383945);