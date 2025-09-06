CREATE TABLE CARS (
    car_id SERIAL PRIMARY KEY,
    car_manufacturer VARCHAR(100) NOT NULL,
    car_model VARCHAR(100) NOT NULL,
    car_manufactured_year INTEGER NOT NULL CHECK(year>=2000 AND year<=2025),
    car_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE CUSTOMERS (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL,
    customer_age INTEGER CHECK(customer_age>0)
);

CREATE TABLE SALES(
    sale_id SERIAL PRIMARY KEY,
    car_id INTEGER NOT NULL references CARS(car_id),
    customer_id INTEGER NOT NULL references CUSTOMERS(customer_id),
    sale_date DATE NOT NULL,
    sale_amount DECIMAL(10,2) references CARS(car_price)
);

CREATE TABLE PAYMENTS(
    payment_id SERIAL PRIMARY KEY,
    sale_id INTEGER NOT NULL references SALES(sale_id),
    payment_mode VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL references SALES(sale_amount)
);

INSERT INTO CARS (car_manufacturer,car_model,car_manufactured_year,car_price) VALUES 
('Mercedes','GLS',2024,11000000),
('Jaguar','F-Type',2019,9000000),
('BMW','M4',2020,7500000),
('Audi','A6',2018,6500000),
('BMW','X5',2020,7500000),
('Mercedes','C-Class',2019,5800000),
('Toyota','Corolla',2017,1500000),
('Honda','Civic',2018,1800000),
('Ford','Mustang',2021,8200000),
('Hyundai','Creta',2020,1200000),
('Kia','Seltos',2019,1100000),
('Tesla','Model 3',2022,3500000),
('Jeep','Compass',2021,2200000);

INSERT INTO CUSTOMERS (customer_name,customer_city,customer_age) VALUES 
('viwin','hyderabad',23),
('kanishk','hyderabad',22),
('deeksha','chennai',23),
('lalith','kurnool',22),
('abhinav','vizag',21),
('rajiv','delhi',28),
('miray','bangalore',23);

INSERT INTO SALES(car_id,customer_id,sale_date,sale_amount) VALUES 
(2,2,'2025-01-10',9000000),
(13,1,'2023-05-07',2200000),
(1,1,'2025-05-05',11000000),
(11,5,'2025-01-16',1100000),
(12,4,'2023-12-17',3500000),
(13,7,'2024-04-07',2200000),
(13,6,'2023-02-07',2200000),

INSERT INTO PAYMENTS (sale_id,payment_mode,payment_date,payment_amount) VALUES 
(1,'cash','2025-01-10',9000000),
(2,'credit card','2023-05-07',2200000),
(3,'bank transfer','2025-05-05',11000000),
(4,'cheque','2025-01-16',1100000),
(5,'bank transfer','2023-12-17',3500000),
(6,'cheque','2024-04-07',2200000),
(7,'bank transfer','2023-02-07',2200000),