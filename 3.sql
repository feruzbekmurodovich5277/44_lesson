CREATE DATABASE UNIVERSITET;

SHOW DATABASES;

USE UNIVERSITET;

CREATE TABLE talaba(
    id INT NOT NULL AUTO_INCREMENT, PRIMARY KEY,
    talaba_ismi
    varchar(30) not null,
    talaba_kursi int not null,
    talaba_stipendiyasi decimal(10,2) not null);

ALTER TABLE talaba
    ADD CONSTRAINT chk_talaba_kursi
    CHECK (talaba_kursi BETWEEN 1 AND 4);

INSERT INTO talaba(talaba_ismi, talaba_kursi, talaba_stipendiyasi) VALUES ('Ali', 1, 500000),
    ('Vali', 2, 650000),
    ('Sardor', 3, 800000),
    ('Madina', 1, 500000),
    ('Aziza', 4, 1000000),
    ('Jasur', 2, 650000),
    ('Malika', 3, 800000),
    ('Bekzod', 1, 500000),
    ('Dilshod', 4, 1000000),
    ('Shahnoza', 2, 650000);

DELETE FROM talaba where talaba_kursi=4;

UPDATE talaba
    SET talaba_kursi=talaba_kursi+1;

SELECT COUNT(*) FROM talaba GROUP BY(talaba_kursi);
