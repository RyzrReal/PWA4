CREATE TABLE books (
  BookId INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  genre TEXT NOT NULL,
  releasedate TEXT NOT NULL,
  cover TEXT,
  url TEXT,
  author TEXT
);

INSERT INTO books (BookId, name, genre, releasedate, cover, url, author)
VALUES
(1, 'A Tale of Two Cities', 'Historical Fiction', '1859', '/static/images/dbimage/ATOTC.jpg', 'ATOTC', 'Charles Dickens'),
(2, 'Ballad of Songbirds and Snakes', 'Dystopian Fiction', '2020', '/static/images/dbimage/bosas.jpg', 'BOSAS', 'Suzanne Collins'),
(3, 'Charlotte`s Web', 'Children`s Fiction', '1952', '/static/images/dbimage/CW.jpg', 'CW', 'E.B White'),
(4, 'Dune', 'Science Fiction', '1965', '/static/images/dbimage/dune.jpg', 'Dune', 'Frank Herbert'),
(5, 'Emerald City Of Oz', 'Fantasy Fiction', '1910', '/static/images/dbimage/ECOO.jpg', 'ECOO', 'L. Frank Baum'),
(6, 'Fahrenheit 451', 'Science Fiction', '1953', '/static/images/dbimage/FH451.jpg', 'FH451', 'Ray Bradbury'),
(7, 'Green Eggs and Ham', 'Childrens Classics', '1960', '/static/images/dbimage/GEAH.jpg', 'GEAH', 'Dr. Seuss'),
(8, 'Holes', 'Childrens Fiction', '1998', '/static/images/dbimage/HOLES.jpg', 'HOLES', 'Louis Sachar'),
(9, 'IT', 'Horror Fantasy', '1986', '/static/images/dbimage/IT.jpg', 'IT', 'Stephan King'),
(10,'James and the Giant Peach', 'Childrens Fantasy', '1961', '/static/images/dbimage/JATGP.jpg', 'JATGP', 'Roald Dahl'),
(11, 'Kindred', 'Historical Fiction','1979', '/static/images/dbimage/KINDRED.jpg', 'KINDRED', 'Octavia E. Butler'),
(12, 'Lord of the Flies', 'School Dystopia', '1954', '/static/images/dbimage/LOTF.jpg', 'LOTF', 'William Golding'),
(13, 'Matilda', 'Childrens Classic', '1988', '/static/images/dbimage/MATILDA.jpg', 'MATILDA', 'Roald Dahl'),
(14, 'Neverwhere','Urban Fantasy', '1996', '/static/images/dbimage/NEVERWHERE.jpg', 'NEVERWHERE', 'Neil Gaiman'),
(15, 'Of Mice and Men', 'Historical Fiction','1937', '/static/images/dbimage/OMAM.jpg', 'OMAM', 'John Steinbeck'),
(16, 'Peter Pan','Childrens Adventure', '1911', '/static/images/dbimage/PP.jpg', 'PP', 'J.M. Barrie'),
(17, 'Queen Lucia','Historical Fiction', '1920', '/static/images/dbimage/QL.jpg', 'QL', 'E.F. Benson'),
(18, 'Romeo and Juliet','Classic Fiction', '1590', '/static/images/dbimage/RAJ.jpg', 'RAJ', 'William Shakespeare'),
(19, 'Stardust','Fantasy Romance', '1999', '/static/images/dbimage/STARDUST.jpg', 'STARDUST', 'Neil Gaimen'),
(20, 'The Odyssey', 'Epic Fiction', '8th Cen BC', '/static/images/dbimage/odyssey.jpg', 'odyssey', 'Homer'),
(21, 'Uglies', 'Science Fiction', '2005', '/static/images/UGLIES.jpg', 'UGLIES', 'Scott Westerfeld'),
(22, 'V for Vendetta', 'Science Fiction','1990', '/static/images/VFV.jpg', 'VFV', 'Alan Moore'),
(23, 'Where the Wild Things Are', 'Picture Book', '1963', '/static/images/WTWTA.jpg', 'WTWTA', 'Maurice Sendak'),
(24, 'X', 'Historical Fiction', '2015', '/static/images/X.jpg', 'X', 'Ilyasah Shabazz'),
(25, 'Y is for Yesterday', 'Mystery Thriller', '2017', '/static/images/YIFY.jpg', 'YIFY', 'Sue Grafton'),
(26, 'Zorro', 'Historical Fiction', '2005', '/static/images/ZORRO.jpg', 'ZORRO', 'Isabel Allende');

SELECT * FROM books;

