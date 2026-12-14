 CREATE TABLE about_pc(
    brand VARCHAR(60) NOT NULL,
    model VARCHAR(30) NOT NULL,
    cpu VARCHAR(50) NOT NULL,
    frequency DECIMAL(3,1) NOT NULL,
    ram INT NOT NULL,
    price DECIMAL(10,2) NOT NULL);

INSERT INTO about_pc (brand, model, cpu, frequency, ram, price)
    VALUES
    ('ASUS', 'TUF Gaming F15', 'Intel Core i5', 2.5, 16, 850.00),
    ('ASUS', 'ROG Strix G16', 'Intel Core i7', 2.8, 32, 1500.00),
    ('HP', 'Pavilion 15', 'Intel Core i5', 2.4, 8, 600.00),
    ('HP', 'Victus 16', 'AMD Ryzen 5', 3.2, 16, 950.00),
    ('Lenovo', 'IdeaPad 3', 'AMD Ryzen 5', 3.0, 8, 550.00),
    ('Lenovo', 'Legion 5', 'AMD Ryzen 7', 3.5, 32, 1400.00),
    ('Dell', 'Inspiron 15', 'Intel Core i5', 2.6, 16, 700.00),
    ('Dell', 'XPS 15', 'Intel Core i7', 2.9, 32, 1800.00),
    ('Acer', 'Aspire 5', 'Intel Core i3', 2.1, 8, 450.00),
    ('Acer', 'Nitro 5', 'Intel Core i5', 2.5, 16, 900.00),
    ('Apple', 'MacBook Air M2', 'Apple M2', 3.5, 8, 1100.00),
    ('Apple', 'MacBook Pro M3', 'Apple M3', 4.0, 16, 1900.00),
    ('MSI', 'Modern 15', 'Intel Core i5', 2.5, 16, 750.00),
    ('MSI', 'Katana 15', 'Intel Core i7', 2.8, 16, 1200.00),
    ('Samsung', 'Galaxy Book 3', 'Intel Core i5', 2.4, 16, 850.00),
    ('Samsung', 'Galaxy Book 4', 'Intel Core i7', 2.8, 16, 1100.00),
    ('Huawei', 'MateBook D15', 'Intel Core i5', 2.5, 8, 650.00),
    ('Huawei', 'MateBook X Pro', 'Intel Core i7', 2.9, 16, 1300.00),
    ('Gigabyte', 'G5 Gaming', 'Intel Core i5', 2.5, 16, 1000.00),
    ('Gigabyte', 'AERO 16', 'Intel Core i7', 2.8, 32, 1700.00);

SELECT * FROM about_pc
    WHERE price = (SELECT MAX(price) FROM about_pc);

SELECT *FROM about_pc WHERE price=(SELECT MAX(price) FROM about_pc);

SELECT frequency FROM about_pc WHERE (price BETWEEN 400 AND 1000) AND cpu LIKE "Intel%";

SELECT COUNT(*) FROM about_pc WHERE brand = "Apple";

SELECT * FROM about_pc WHERE brand ="ASUS" and ram=8 ORDER BY price;