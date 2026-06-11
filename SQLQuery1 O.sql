USE HyperMax_BranchManagementDB;

HyperMax_BranchManagementDB

-- Drop existing tables (order matters due to foreign keys)
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS branch;

-- Now recreate all 4 tables
CREATE TABLE branch (
  branch_id     INT           PRIMARY KEY IDENTITY(1,1),
  branch_name   VARCHAR(100)  NOT NULL,
  location      VARCHAR(150),
  phone_number  VARCHAR(20)
);

CREATE TABLE employee (
  employee_id  INT           PRIMARY KEY IDENTITY(1,1),
  first_name   VARCHAR(50)   NOT NULL,
  last_name    VARCHAR(50)   NOT NULL,
  position     VARCHAR(100),
  salary       DECIMAL(10,2),
  branch_id    INT,
  FOREIGN KEY (branch_id) REFERENCES branch(branch_id)
    ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE product (
  product_id    INT           PRIMARY KEY IDENTITY(1,1),
  product_name  VARCHAR(150)  NOT NULL,
  category      VARCHAR(100),
  price         DECIMAL(10,2)
);

CREATE TABLE inventory ([dbo].[employee]
  inventory_id  INT       PRIMARY KEY IDENTITY(1,1),
  branch_id     INT       NOT NULL,
  product_id    INT       NOT NULL,
  quantity      INT       DEFAULT 0,
  last_updated  DATETIME  DEFAULT GETDATE(),
  FOREIGN KEY (branch_id)  REFERENCES branch(branch_id)
    ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES product(product_id)
    ON DELETE CASCADE
);
-- Insert branches 
INSERT INTO branch (branch_name, location, phone_number) VALUES
('HyperMax Amman',      'Amman -  Marj al hamam',         '06 562 0006'),
('HyperMax Zarqa',      'Zarqa -  Riyati',   '06 562 0006'),
('HyperMax Irbid',      'Irbid -  Razi Circle',    '06 562 0006'),
('HyperMax Aqaba',      'Aqaba - Al Nahda St',      '06 562 0006'),
('HyperMax Madaba',     'Madaba - Al Shahid ST',   '06 562 0006'),
('HyperMax Jerash',     'Amman -  City Mall ',      '06 562 0006');

-- Insert employees
INSERT INTO employee (first_name, last_name, position, salary, branch_id) VALUES
('Ali',     'Hassan',   'Manager',      2500.00, 1),
('Sara',    'Khalil',   'Cashier',      1200.00, 1),
('Omar',    'Nasser',   'Manager',      2500.00, 2),
('Lina',    'Farhan',   'Cashier',      1200.00, 2),
('Khaled',  'Moussa',   'Manager',      2500.00, 3),
('Nour',    'Saleh',    'Stock Clerk',  1100.00, 3),
('Tariq',   'Awad',     'Manager',      2500.00, 4),
('Hana',    'Rimawi',   'Supervisor',   1800.00, 4),
('Yousef',  'Barakat',  'Manager',      2500.00, 5),
('Dina',    'Qasem',    'Cashier',      1200.00, 5),
('Firas',   'Zayed',    'Manager',      2500.00, 6),
('Reem',    'Jaber',    'Stock Clerk',  1100.00, 6);

-- Insert products
INSERT INTO product (product_name, category, price) VALUES
('Mineral Water 1.5L',    'Beverages',    0.75),
('Orange Juice 1L',       'Beverages',    1.50),
('Whole Milk 1L',         'Dairy',        1.20),
('Cheddar Cheese 500g',   'Dairy',        3.80),
('White Rice 5kg',        'Grains',       4.50),
('Pasta 500g',            'Grains',       1.10),
('Chicken Breast 1kg',    'Meat',         6.00),
('Ground Beef 500g',      'Meat',         4.20);

-- Insert inventory
INSERT INTO inventory (branch_id, product_id, quantity) VALUES
(1, 1, 200), (1, 2, 150), (1, 3, 100), (1, 4, 80),
(1, 5, 60),  (1, 6, 90),  (1, 7, 50),  (1, 8, 40),
(2, 1, 180), (2, 2, 120), (2, 3, 90),  (2, 5, 70),
(2, 6, 85),  (2, 7, 45),  (2, 8, 35),
(3, 1, 160), (3, 3, 110), (3, 4, 60),  (3, 5, 55),
(3, 6, 75),  (3, 7, 40),  (3, 8, 30),
(4, 1, 140), (4, 2, 100), (4, 3, 80),  (4, 6, 65),
(4, 7, 35),  (4, 8, 25),
(5, 1, 120), (5, 2, 90),  (5, 4, 50),  (5, 5, 45),
(5, 6, 60),  (5, 7, 30),
(6, 1, 100), (6, 3, 70),  (6, 5, 40),  (6, 6, 55),
(6, 7, 25),  (6, 8, 20);

-- View all tables
SELECT * FROM dbo.branch;
SELECT * FROM dbo.employee;
SELECT * FROM dbo.product;
SELECT * FROM dbo.inventory;





SELECT * FROM dbo.branch;
SELECT * FROM dbo.employee;
SELECT * FROM dbo.product;
SELECT * FROM dbo.inventory;