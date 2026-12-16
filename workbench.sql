-- Pick a guide in the requested language
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.parkguide (id TEXT PRIMARY KEY, lang TEXT, body TEXT);

INSERT INTO unishop.parkguide VALUES ('A', 'en', 'lake opens at eight'), ('B', 'es', 'lago abre a las ocho'), ('C', 'fr', 'lac ouvre a huit');

SELECT id, lang
FROM unishop.parkguide
ORDER BY id;

SELECT id, body
FROM unishop.parkguide
WHERE lang = 'es';
