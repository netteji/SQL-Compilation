-- Join - Students; SQLite
DROP TABLE IF EXISTS items;

DROP TABLE IF EXISTS categories;

CREATE TABLE categories(id INTEGER PRIMARY KEY,label TEXT);

CREATE TABLE items(id INTEGER PRIMARY KEY,name TEXT,quantity INTEGER,category INTEGER REFERENCES categories(id));

INSERT INTO categories
VALUES(1,'General'),(2,'Special');

INSERT INTO items
VALUES(1,'Students A',3,1),(2,'Students B',7,2),(3,'Students C',5,1);

SELECT items.name, categories.label
FROM items
JOIN categories ON items.category=categories.id;
