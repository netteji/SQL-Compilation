-- Subquery - Orders; SQLite
DROP TABLE IF EXISTS items;

DROP TABLE IF EXISTS categories;

CREATE TABLE categories(id INTEGER PRIMARY KEY,label TEXT);

CREATE TABLE items(id INTEGER PRIMARY KEY,name TEXT,quantity INTEGER,category INTEGER REFERENCES categories(id));

INSERT INTO categories
VALUES(1,'General'),(2,'Special');

INSERT INTO items
VALUES(1,'Orders A',5,1),(2,'Orders B',9,2),(3,'Orders C',7,1);

SELECT *
FROM items
WHERE quantity > (
    SELECT AVG(quantity) FROM items);
