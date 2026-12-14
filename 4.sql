CREATE DATABASE library_db;

create table books(
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(128) NOT NULL,
    author VARCHAR(64) NOT NULL,
    pages INT NOT NULL,
    published_year INT NOT NULL,
    language VARCHAR(32),
    isbn INT NOT NULL);

INSERT INTO books
(title, author, pages, published_year, language, isbn)
VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 180, 1925, 'English', 9780743273565),
('1984', 'George Orwell', 328, 1949, 'English', 9780451524935),
('To''qson To''rt', 'George Orwell', 328, 1950, 'Uzbek', 9780451524942),
('Sariq Devona', 'Chingiz Aytmatov', 212, 1963, 'Uzbek', 9789981001325),
('Alkimyogar', 'Paulo Coelho', 208, 1988, 'Uzbek', 9780061122415),
('Don Quixote', 'Miguel de Cervantes', 863, 1605, 'Spanish', 9788491050897),
('Faust', 'Johann Wolfgang von Goethe', 464, 1808, 'German', 9783150000014),
('Siddhartha', 'Hermann Hesse', 152, 1922, 'German', 9780142437186),
('Les Misérables', 'Victor Hugo', 1463, 1862, 'French', 9782070409182),
('La Peste', 'Albert Camus', 308, 1947, 'French', 9782070360421);

select * from books where author="George Orwell" and pages>=200 and published_year>=1950;

select * from books where published_year between 1900 and 2000 and language="Spanish";

select * from books where language ="Uzbek" or language = "English" order by(isbn);



