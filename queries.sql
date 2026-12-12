-- Practice queries (formerly "SQL codes used.txt")

UPDATE songs
SET Artist = 'testartist', Title = 'testtitle'
WHERE ID = 1;

UPDATE songs
SET Artist = 'Drivvin', Title = 'Airless'
WHERE ID = 3;

SELECT * FROM songs;

SELECT *
FROM songs
WHERE Artist = 'Dua Lipa';

-- The easiest way to select a song is to select a specific ID,
-- but selecting something random is more fun.
SELECT * FROM songs
ORDER BY RAND()
LIMIT 1;

DELETE FROM songs WHERE Artist = 'Dua Lipa'
LIMIT 2;
