-- Join - Books; SQLite
DROP TABLE IF EXISTS items;

DROP TABLE IF EXISTS categories;

CREATE TABLE categories(id INTEGER PRIMARY KEY,label TEXT);

CREATE TABLE items(id INTEGER PRIMARY KEY,name TEXT,quantity INTEGER,category INTEGER REFERENCES categories(id));

INSERT INTO categories
VALUES(1,'General'),(2,'Special');

INSERT INTO items
VALUES(1,'Books A',1,1),(2,'Books B',5,2),(3,'Books C',3,1);

SELECT items.name, categories.label
FROM items
JOIN categories ON items.category=categories.id;
