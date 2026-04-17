CREATE DATABASE SHOPMANAGER;
USE SHOPMANAGER;



CREATE TABLE Categories(
	categorieId INT PRIMARY KEY,
	categorieName VARCHAR(50) NOT NULL
);
CREATE TABLE products(
	productId INT PRIMARY KEY auto_increment,
   productName VARCHAR(50) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL,
    categorieId INT,
    FOREIGN KEY (categorieId) REFERENCES Categories(categorieId)
);



insert into Categories(categorieId,categorieName)
value (1,'Điện tử'),
(2,'Thời trang');
INSERT INTO products(productName,price,stock,categorieId) 
value ('iphone 15', 25000000,10,1),
 ('Samsung S23', 20000000 ,15,1),
 ('Áo sơ mi nam',500000 ,50,2),
('Giày thể thao ', 1200000,20,2);




update  products
set price = 26000000 where productName = 'Iphone 15';
update products
set stock = stock+10 where categorieId = 1;


delete from products 
where productId = 4;
delete  from products 
where price < 1000000;


select * from products;
select * from products 
where stock>15;
