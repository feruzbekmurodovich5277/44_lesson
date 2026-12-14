CREATE DATABASE MILLIY_TAOMLAR; 

CREATE TABLE ovqat(
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    taom_nomi VARCHAR(50) NOT NULL,
    taom_masalliqlari VARCHAR(100) NOT NULL);

INSERT INTO ovqat(taom_nomi, taom_masalliqlari) VALUES 
    ('Osh', 'Guruch, sabzi, go''sht, piyoz, yog'''),
    ('Shashlik', 'Go''sht, piyoz, ziravorlar'),
    ('Somsa', 'Xamir, go''sht, piyoz, yog'''),
    ('Chuchvara', 'Xamir, qiyma, piyoz'),
    ('Mastava', 'Guruch, go''sht, sabzi, kartoshka'),
    ('Sho''rva', 'Go''sht, kartoshka, sabzi, piyoz'),
    ('Norin', 'Xamir, ot go''shti, piyoz'),
    ('Dimlama', 'Go''sht, kartoshka, sabzi, karam, piyoz'); 

SELECT * FROM ovqat WHERE taom_nomi LIKE "%a";

SELECT taom_nomi FROM ovqat WHERE taom_masalliqlari LIKE "%guruch%";