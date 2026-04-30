-- Ingredients table
CREATE TABLE Ingredients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255), -- Name of the ingredient
    place VARCHAR(255),
    situation VARCHAR(255),
    availability BOOLEAN,
    expire DATE
);

-- Food table
CREATE TABLE Food (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    price DECIMAL(10, 2),
    recipe TEXT
);

-- IngredientFood table (many-to-many relation between Ingredients and Food)
CREATE TABLE IngredientFood (
    ingredient_id INT,
    food_id INT,
    PRIMARY KEY (ingredient_id, food_id),
    FOREIGN KEY (ingredient_id) REFERENCES Ingredients(id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES Food(id) ON DELETE CASCADE
);

-- Customer table
CREATE TABLE Customer (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    phone_number VARCHAR(15),
    email VARCHAR(255) -- Added email
);

-- Orders table
CREATE TABLE Orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    time DATETIME,
    delivery_type BOOLEAN DEFAULT FALSE,
    status ENUM('open', 'pending', 'closed') NOT NULL,
    score INT CHECK (score BETWEEN 0 AND 5),
    get_ready_duration TIME,
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE CASCADE
);

-- FoodOrder table (many-to-many relation between Food and Orders)
CREATE TABLE FoodOrder (
    food_id INT,
    order_id INT,
    PRIMARY KEY (food_id, order_id),
    FOREIGN KEY (food_id) REFERENCES Food(id) ON DELETE CASCADE,
    FOREIGN KEY (order_id) REFERENCES Orders(id) ON DELETE CASCADE
);

-- Payment table
CREATE TABLE Payment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(255),
    date DATE,
    order_id INT UNIQUE, -- One-to-one with Orders
    FOREIGN KEY (order_id) REFERENCES Orders(id) ON DELETE CASCADE
);

-- Discount table
CREATE TABLE Discount (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    amount DECIMAL(5, 2) CHECK (amount BETWEEN 0 AND 1)
);

-- PaymentDiscount table (many-to-many relation between Payment and Discount)
CREATE TABLE PaymentDiscount (
    payment_id INT,
    discount_id INT,
    PRIMARY KEY (payment_id, discount_id),
    FOREIGN KEY (payment_id) REFERENCES Payment(id) ON DELETE CASCADE,
    FOREIGN KEY (discount_id) REFERENCES Discount(id) ON DELETE CASCADE
);

-- Employee table with role as ENUM
CREATE TABLE Employee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    role ENUM('Chef', 'Delivery Driver', 'Manager', 'Cashier'), -- Role as ENUM
    shift ENUM('morning', 'night', 'full'),
    join_date DATE,
    salary DECIMAL(10, 2)
);

-- Duty table
CREATE TABLE Duty (
    id INT AUTO_INCREMENT PRIMARY KEY,
    description TEXT
);

-- EmployeeDuty table (many-to-many relation between Employees and Duties)
CREATE TABLE EmployeeDuty (
    employee_id INT,
    duty_id INT,
    PRIMARY KEY (employee_id, duty_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(id) ON DELETE CASCADE,
    FOREIGN KEY (duty_id) REFERENCES Duty(id) ON DELETE CASCADE
);

-- Create table for mapping Order and Employees (many-to-many)
CREATE TABLE OrderEmployee (
    order_id INT,
    employee_id INT,
    PRIMARY KEY (order_id, employee_id),
    FOREIGN KEY (order_id) REFERENCES Orders(id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES Employee(id) ON DELETE CASCADE
);
