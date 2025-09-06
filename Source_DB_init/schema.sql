CREATE TABLE CARS (
    car_id SERIAL PRIMARY KEY,
    car_manufacturer VARCHAR(100) NOT NULL,
    car_model VARCHAR(100) NOT NULL,
    car_type VARCHAR(100) NOT NULL,
    car_manufactured_year INTEGER NOT NULL CHECK(car_manufactured_year>=2000 AND car_manufactured_year<=2025),
    car_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE CUSTOMERS (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50),
    customer_age INTEGER CHECK(customer_age>0)
);

CREATE TABLE SALES(
    sale_id SERIAL PRIMARY KEY,
    car_id INTEGER NOT NULL references CARS(car_id),
    customer_id INTEGER NOT NULL references CUSTOMERS(customer_id),
    sale_date DATE NOT NULL,
    sale_amount DECIMAL(10,2) NOT NULL
);

CREATE TABLE PAYMENTS(
    payment_id SERIAL PRIMARY KEY,
    sale_id INTEGER NOT NULL references SALES(sale_id),
    payment_mode VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL
);

INSERT INTO CARS (car_manufacturer,car_model,car_type,car_manufactured_year,car_price) VALUES 
('Mercedes','GLS','SUV',2024,11000000),
('Mercedes','C-Class','SEDAN',2019,5800000),
('Mercedes','EQS','EV',2023,12500000),
('Mercedes','GLE','SUV',2021,8500000),
('Jaguar','F-Type','SEDAN',2019,9000000),
('Jaguar','XF','SEDAN',2020,7200000),
('Jaguar','I-Pace','EV',2022,9500000),
('BMW','M4','SEDAN',2020,7500000),
('BMW','X5','SUV',2020,7500000),
('BMW','iX','EV',2023,9500000),
('BMW','3 Series','SEDAN',2018,4200000),
('Audi','A6','SEDAN',2018,6500000),
('Audi','Q7','SUV',2020,7500000),
('Audi','e-tron','EV',2022,8800000),
('Audi','A4','SEDAN',2019,4800000),
('Toyota','Corolla','SEDAN',2017,1500000),
('Toyota','Fortuner','SUV',2021,4200000),
('Toyota','Camry','SEDAN',2019,3800000),
('Toyota','Yaris','HATCHBACK',2018,1200000),
('Honda','Civic','SEDAN',2018,1800000),
('Honda','Accord','SEDAN',2020,2800000),
('Honda','CR-V','SUV',2019,2500000),
('Honda','Jazz','HATCHBACK',2017,900000),
('Ford','Mustang','SEDAN',2021,8200000),
('Ford','EcoSport','SUV',2019,1200000),
('Ford','Endeavour','SUV',2020,3800000),
('Hyundai','Creta','SUV',2020,1200000),
('Hyundai','Elantra','SEDAN',2019,1800000),
('Hyundai','i20','HATCHBACK',2018,900000),
('Hyundai','Kona','EV',2022,2500000),
('Kia','Seltos','SUV',2019,1100000),
('Kia','Sonet','SUV',2021,950000),
('Kia','Carnival','MPV',2020,2800000),
('Tesla','Model 3','SEDAN',2022,3500000),
('Tesla','Model S','SEDAN',2023,9500000),
('Tesla','Model X','SUV',2022,10500000),
('Tesla','Model Y','SUV',2021,5200000),
('Jeep','Compass','SUV',2021,2200000),
('Jeep','Wrangler','SUV',2020,4800000),
('Jeep','Cherokee','SUV',2019,3500000);

INSERT INTO CUSTOMERS (customer_name,customer_city,customer_age) VALUES 
('viwin','hyderabad',23),
('kanishk','hyderabad',22),
('deeksha','chennai',23),
('lalith','kurnool',22),
('abhinav','vizag',21),
('rajiv','delhi',28),
('miray','bangalore',23),
('sneha','mumbai',26),
('arjun','pune',30),
('priya','kolkata',27),
('rahul','delhi',24),
('nisha','chennai',29),
('amit','lucknow',32),
('meera','kochi',25);

INSERT INTO SALES(car_id,customer_id,sale_date,sale_amount) VALUES 
(2,2,'2025-01-10',9000000),
(13,1,'2023-05-07',2200000),
(1,1,'2025-05-05',11000000),
(11,5,'2025-01-16',1100000),
(12,4,'2023-12-17',3500000),
(13,7,'2024-04-07',2200000),
(13,6,'2023-02-07',2200000),
(20,8,'2024-06-11',4200000),
(5,9,'2023-03-22',7500000),
(25,10,'2022-11-14',3800000),
(7,11,'2025-02-03',1500000),
(15,12,'2024-08-19',4800000),
(30,13,'2023-09-25',10500000),
(18,14,'2022-05-30',2500000);

INSERT INTO PAYMENTS (sale_id,payment_mode,payment_date,payment_amount) VALUES 
(1,'cash','2025-01-10',9000000),
(2,'credit card','2023-05-07',2200000),
(3,'bank transfer','2025-05-05',11000000),
(4,'cheque','2025-01-16',1100000),
(5,'bank transfer','2023-12-17',3500000),
(6,'cheque','2024-04-07',2200000),
(7,'bank transfer','2023-02-07',2200000),
(8,'credit card','2024-06-11',4200000),
(9,'bank transfer','2023-03-22',7500000),
(10,'cash','2022-11-14',3800000),
(11,'upi','2025-02-03',1500000),
(12,'credit card','2024-08-19',4800000),
(13,'bank transfer','2023-09-25',10500000),
(14,'upi','2022-05-30',2500000);