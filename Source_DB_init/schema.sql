CREATE TABLE CARS (
    car_id SERIAL PRIMARY KEY,
    car_manufacturer VARCHAR(100) NOT NULL,
    car_model VARCHAR(100) NOT NULL,
    car_manufactured_year INTEGER NOT NULL CHECK(year>=2000),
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