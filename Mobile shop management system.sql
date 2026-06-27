---------------------------------------------------------------------Table structure for table `customer`------------------------------------

CREATE TABLE customer (
  customer_id int PRIMARY KEY ,
  customer_name varchar(20) ,
  customer_gender varchar(6) ,
  customer_email varchar(20) ,
  customer_contact_no int,
  customer_address varchar(25) 
);


----------------------------------------------------------------- Dumping data for table `customer`--------------------------------


INSERT INTO customer (customer_id, customer_name, customer_gender, customer_email, customer_contact_no, customer_address) VALUES(1, 'Naeem ', 'male', 'naeem123@gmail.com', 1355566688, 'Islamabad');
INSERT INTO customer (customer_id, customer_name, customer_gender, customer_email, customer_contact_no, customer_address) VALUES(2, 'Usman', 'male', 'usman345@gmail.com', 1311122299, 'Attock');
INSERT INTO customer (customer_id, customer_name, customer_gender, customer_email, customer_contact_no, customer_address) VALUES(3, 'Ali Raza', 'male', 'aliraza39@gmail.com', 1722112211, 'Lahore');
INSERT INTO customer (customer_id, customer_name, customer_gender, customer_email, customer_contact_no, customer_address) VALUES(4, 'Ramsha', 'female', 'ramsha876@gmail.com', 1756565656, 'Karachi');
INSERT INTO customer (customer_id, customer_name, customer_gender, customer_email, customer_contact_no, customer_address) VALUES(5, 'Saad', 'male', 'saad12@gmail.', 1355567777, 'Wah cantt');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE employee (
  em_id int PRIMARY KEY,
  em_name varchar(20) ,
  em_gender varchar(6),
  em_email varchar(20),
  em_contact_no int,
  em_address varchar(25),
  em_salary INT
);

--
-- Dumping data for table `employee`
--


INSERT INTO employee (em_id, em_name, em_gender, em_email, em_contact_no, em_address, em_salary) VALUES(1001, 'Atiq', 'male', 'atiq34@gmail.com', 1921111118, 'Sailkot', 15000);
INSERT INTO employee (em_id, em_name, em_gender, em_email, em_contact_no, em_address, em_salary) VALUES(1002, 'Ubaid', 'male', 'ubaid455@gmail.com', 1825555518, 'Faisalabad', 15500);
INSERT INTO employee (em_id, em_name, em_gender, em_email, em_contact_no, em_address, em_salary) VALUES(1003, 'Zubair', 'male', 'zubair34@gmail.com', 1921133338, 'Peshawar', 14000);
INSERT INTO employee (em_id, em_name, em_gender, em_email, em_contact_no, em_address, em_salary) VALUES(1004, 'Fatima', 'female', 'fatima411@gmail.com', 1311155558, 'Islamabad', 16000);

-- --------------------------------------------------------

--
-- Table structure for table `mobile`
--

CREATE TABLE mobile (
  company_name VARCHAR(15),
  company_series VARCHAR(15),
  model_no VARCHAR(15),
  imei_number INT PRIMARY KEY,
  ram_GB INT,
  rom_GB INT,
  display_size_inch DECIMAL(3, 2),
  display_quality VARCHAR(15),
  processor VARCHAR(30),
  battery_capacity_mah INT,
  color VARCHAR(30),
  price INT
);


--
-- Dumping data for table `mobile`
--


INSERT INTO mobile (company_name, company_series, model_no, imei_number,  ram_GB , rom_GB,  display_size_inch, display_quality, processor, battery_capacity_mah, color, price) VALUES('Xiaomi', 'Redmi', 'Note 8', 121213141, 4, 64, '6.30', 'IPS LCD', 'Snapdragon 665', 4000, 'Crystal Green', 18000);
INSERT INTO mobile (company_name, company_series, model_no, imei_number,  ram_GB , rom_GB,  display_size_inch, display_quality, processor, battery_capacity_mah, color, price) VALUES('Xiaomi', 'Redmi', 'Note 8 pro', 121231188, 6, 64, '6.53', 'IPS LCD', 'Mediatek Helio G90T', 4020, 'White', 19999);
INSERT INTO mobile (company_name, company_series, model_no, imei_number,  ram_GB , rom_GB,  display_size_inch, display_quality, processor, battery_capacity_mah, color, price) VALUES('Samsung', 'Galaxy Note', '20 Ultra 5G', 121298722, 12, 256, '6.90', 'Dynamic AMOLED ', 'Exynos 990', 5020, 'Mystic Bronze', 128000);
INSERT INTO mobile (company_name, company_series, model_no, imei_number,  ram_GB , rom_GB,  display_size_inch, display_quality, processor, battery_capacity_mah, color, price) VALUES('Apple', 'Iphone', '11 pro', 272798845, 8, 128, '6.10', 'Super Retina XD', 'Apple A13 Bionic', 4110, 'Black', 134000);
INSERT INTO mobile (company_name, company_series, model_no, imei_number,  ram_GB , rom_GB,  display_size_inch, display_quality, processor, battery_capacity_mah, color, price) VALUES('Apple', 'Iphone', '11 pro max', 272798847, 12, 128, '6.40', 'Super Retina XD', 'Apple A13 Bionic', 4500, 'Black', 154000);

-- --------------------------------------------------------

--
-- Table structure for table `paymentbill`
--

CREATE TABLE paymentbill (
  pb_id int PRIMARY KEY,
  pb_date varchar(10),
  customer_id int,
  customer_name varchar(20),
  customer_contact_no int,
  purchase_mobile_imei_no int,
  purchase_mobile_company varchar(15),
  purchase_mobile_series varchar(15),
  purchase_mobile_model varchar(15),
  purchase_mobile_price int,
  total_paid_amount int,
  FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
  FOREIGN KEY (purchase_mobile_imei_no) REFERENCES mobile(imei_number)
);

--
-- Dumping data for table `paymentbill`
--


INSERT INTO paymentbill (pb_id, pb_date, customer_id, customer_name, customer_contact_no, purchase_mobile_imei_no, purchase_mobile_company, purchase_mobile_series, purchase_mobile_model,purchase_mobile_price, total_paid_amount) VALUES(222, '22-11-2019', 1, 'Naeem ', 1355566688, 121213141, 'Xiaomi', 'Redmi', 'Note 8 pro', 22000, 22000);
INSERT INTO paymentbill (pb_id, pb_date, customer_id, customer_name, customer_contact_no, purchase_mobile_imei_no, purchase_mobile_company, purchase_mobile_series, purchase_mobile_model,purchase_mobile_price, total_paid_amount) VALUES(333, '18-09-2020', 2, 'Usman', 1311122299, 121231188, 'Asus', 'ROG', 'Phone 3 Strix', 85000, 85000);
INSERT INTO paymentbill (pb_id, pb_date, customer_id, customer_name, customer_contact_no, purchase_mobile_imei_no, purchase_mobile_company, purchase_mobile_series, purchase_mobile_model,purchase_mobile_price, total_paid_amount) VALUES(444, '24-08-2020', 3, 'Ali Raza', 1722112211, 121298722, 'Samsung', 'Galaxy M', 'M31s', 26500, 26500);
INSERT INTO paymentbill (pb_id, pb_date, customer_id, customer_name, customer_contact_no, purchase_mobile_imei_no, purchase_mobile_company, purchase_mobile_series, purchase_mobile_model,purchase_mobile_price, total_paid_amount) VALUES(555, '25-09-2020', 4, 'Ramsha', 1756565656, 272798845, 'Xiaomi', 'Redmi', 'Note 9 pro max', 25999, 26000);
INSERT INTO paymentbill (pb_id, pb_date, customer_id, customer_name, customer_contact_no, purchase_mobile_imei_no, purchase_mobile_company, purchase_mobile_series, purchase_mobile_model,purchase_mobile_price, total_paid_amount) VALUES(666, '28-10-2020', 5, 'Saad', 1355567777, 272798847, 'Apple', 'Iphone', '11 pro max', 154000, 154000);


--
-- Table structure for table `purchase`
--

CREATE TABLE purchase (
  customer_id int,
  purchase_mobile_imei_no int,
  purchase_date varchar(10),
  paid_amount int,
  FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
  FOREIGN KEY (purchase_mobile_imei_no) REFERENCES mobile(imei_number)
);

--
-- Dumping data for table `purchase`
--


INSERT INTO purchase (customer_id, purchase_mobile_imei_no, purchase_date, paid_amount) VALUES(1, 121213141, '22-11-2019', 22000);
INSERT INTO purchase (customer_id, purchase_mobile_imei_no, purchase_date, paid_amount) VALUES(2, 121231188, '18-09-2020', 85000);
INSERT INTO purchase (customer_id, purchase_mobile_imei_no, purchase_date, paid_amount) VALUES(3, 121298722, '24-08-2020', 26500);
INSERT INTO purchase (customer_id, purchase_mobile_imei_no, purchase_date, paid_amount) VALUES(4, 272798845, '25-09-2020', 25999);
INSERT INTO purchase (customer_id, purchase_mobile_imei_no, purchase_date, paid_amount) VALUES(5, 272798847, '28-10-2020', 154000);


-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE stock (
  stock_id int PRIMARY KEY,
  room_number int,
  mobile_imei_number int,
  managed_by_employee_id int,
  FOREIGN KEY (mobile_imei_number) REFERENCES mobile(imei_number),
  FOREIGN KEY (managed_by_employee_id) REFERENCES employee(em_id)
);

--
-- Dumping data for table `stock`
--


INSERT INTO stock (stock_id, room_number, mobile_imei_number, managed_by_employee_id) VALUES(1001, 101, 121213141,1001);
INSERT INTO stock (stock_id, room_number, mobile_imei_number, managed_by_employee_id) VALUES(1002, 101, 121231188,1002);
INSERT INTO stock (stock_id, room_number, mobile_imei_number, managed_by_employee_id) VALUES(1003, 101, 121298722,1003);
INSERT INTO stock (stock_id, room_number, mobile_imei_number, managed_by_employee_id) VALUES(1004, 101, 272798845,1004);


-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE supplier (
  supplier_id int PRIMARY KEY,
  supplier_name varchar(20),
  supplier_email varchar(20),
  supplier_contact_no int,
  supplier_address varchar(30),
  supply_mobile_imei_number int,
  supplied_by_employee_id int,
  supply_date varchar(10),
  supply_total_mobile int,
  FOREIGN KEY (supply_mobile_imei_number) REFERENCES mobile(imei_number),
  FOREIGN KEY (supplied_by_employee_id) REFERENCES employee(em_id)
);

--
-- Dumping data for table `supplier`
--


INSERT INTO supplier (supplier_id,supplier_name, supplier_email, supplier_contact_no, supplier_address, supply_mobile_imei_number, supply_date, supply_total_mobile) VALUES(101, 'Aqib', 'aqib34@gmail.com', 1911111888, 'Rawalpindi',121213141 , '22-10-2019', 25);
INSERT INTO supplier (supplier_id,supplier_name, supplier_email, supplier_contact_no, supplier_address, supply_mobile_imei_number, supply_date, supply_total_mobile) VALUES(103, 'Hassan', 'hassan651@gmail.com', 1321128777, 'Faisalabad', 121231188, '09-05-2020', 15);
INSERT INTO supplier (supplier_id,supplier_name, supplier_email, supplier_contact_no, supplier_address, supply_mobile_imei_number, supply_date, supply_total_mobile) VALUES(104, 'Faizan', 'faizan7676@gmail.com', 1999117788, 'Hyderabad', 121298722, '12-06-2020', 30);
INSERT INTO supplier (supplier_id,supplier_name, supplier_email, supplier_contact_no, supplier_address, supply_mobile_imei_number, supply_date, supply_total_mobile) VALUES(105, 'Zain Rana', 'zain456@gmail.com', 1999222882, 'Mirpur', 272798845, '13-07-2020', 30);
INSERT INTO supplier (supplier_id,supplier_name, supplier_email, supplier_contact_no, supplier_address, supply_mobile_imei_number, supply_date, supply_total_mobile) VALUES(107, 'Fahim Ahmed', 'fahim77566@gmail.com', 1321212121, 'Swat', 272798847, '20-08-2020', 35);


------------------------------Table view-------

SELECT * FROM customer;
SELECT * FROM employee;
SELECT * FROM mobile;
SELECT * FROM paymentbill;
SELECT * FROM purchase;
SELECT * FROM stock;
SELECT * FROM supplier;


-------------------Update in a colume -----
UPDATE customer
SET customer_email = 'ali039@gmail.com'
WHERE customer_id = 3;

--------- Delete in row name--------
DELETE FROM supplier WHERE  supplier_name='Zain Rana';


--------------select row information--------------


SELECT * FROM supplier
WHERE supplier_id = 107;

---------Join ---------

SELECT 
    p.customer_id,
    p.purchase_mobile_imei_no,
    p.purchase_date,
    p.paid_amount,
    m.company_name,
    m.company_series,
    m.model_no,
    m.ram_GB,
    m.rom_GB,
    m.display_size_inch,
    m.display_quality,
    m.processor,
    m.battery_capacity_mah,
    m.color,
    m.price
FROM 
    purchase p
JOIN 
    mobile m ON p.purchase_mobile_imei_no = m.imei_number;

    
    
    
-------Right join-----------------------------------------------------------------------------------
SELECT p.customer_id, p.purchase_mobile_imei_no, p.purchase_date, p.paid_amount, s.stock_id, s.room_number
FROM purchase p
RIGHT JOIN stock s ON p.purchase_mobile_imei_no = s.mobile_imei_number;

-------------Left join----------------------------------------------------------
SELECT 
    p.customer_id,
    p.purchase_mobile_imei_no,
    p.purchase_date,
    p.paid_amount,
    s.stock_id,
    s.room_number
FROM 
    purchase p
LEFT JOIN 
    stock s ON p.purchase_mobile_imei_no = s.mobile_imei_number;
    
-----Full  join--------------------------------
SELECT 
    p.customer_id,
    p.purchase_mobile_imei_no,
    p.purchase_date,
    p.paid_amount,
    s.stock_id,
    s.room_number,
    s.mobile_imei_number
FROM 
    purchase p
LEFT JOIN 
    stock s ON p.purchase_mobile_imei_no = s.mobile_imei_number
UNION
SELECT 
    p.customer_id,
    p.purchase_mobile_imei_no,
    p.purchase_date,
    p.paid_amount,
    s.stock_id,
    s.room_number,
    s.mobile_imei_number
FROM 
    purchase p
RIGHT JOIN 
    stock s ON p.purchase_mobile_imei_no = s.mobile_imei_number;
    
    
    
-----------------------------Drop Table-------------
DROP DATABASE databasename; 
----------------------------Drop Table---------------------


DROP TABLE table_name;

---------------------------Alter table---------------------
ALTER TABLE table_name
RENAME COLUMN old_name to new_name;


ALTER TABLE Customer
DROP COLUMN Email;

ALTER TABLE table_name
ADD column_name datatype;


---------like operater-------------------
SELECT company_name
FROM  mobile
WHERE  company_name LIKE '_i%' ;
--------------------------------------------------------------------------------------------VIVA--------------------------
SELECT  pb_date, customer_name, purchase_mobile_imei_no FROM paymentbill;







ALTER TABLE purchase
ADD Cast varchar(20);

UPDATE purchase
SET paid_amount= 50000
Where customer_id= 3;