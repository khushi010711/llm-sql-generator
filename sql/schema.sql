-- Employees Table
CREATE TABLE employees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    age INTEGER,
    department TEXT,
    salary INTEGER
);

INSERT INTO employees (name, age, department, salary) VALUES
('Rahul Sharma', 25, 'HR', 40000),
('Priya Verma', 28, 'IT', 65000),
('Amit Patel', 32, 'Finance', 55000),
('Sneha Joshi', 30, 'IT', 72000),
('Karan Mehta', 27, 'Marketing', 48000);


-- Students Table
CREATE TABLE students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    age INTEGER,
    course TEXT,
    marks INTEGER
);

INSERT INTO students (name, age, course, marks) VALUES
('Riya', 20, 'BCA', 88),
('Arjun', 21, 'BTech', 76),
('Neha', 19, 'BSc', 91),
('Vikas', 22, 'MCA', 69),
('Pooja', 20, 'BCA', 84);


-- Products Table
CREATE TABLE products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT,
    price INTEGER,
    stock INTEGER
);

INSERT INTO products (name, category, price, stock) VALUES
('Laptop', 'Electronics', 55000, 10),
('Mouse', 'Electronics', 700, 50),
('Keyboard', 'Electronics', 1500, 30),
('Chair', 'Furniture', 3200, 15),
('Notebook', 'Stationery', 80, 100);


-- Orders Table
CREATE TABLE orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_name TEXT,
    product_name TEXT,
    amount INTEGER,
    order_date TEXT
);

INSERT INTO orders (customer_name, product_name, amount, order_date) VALUES
('Rahul', 'Laptop', 55000, '2026-04-20'),
('Priya', 'Mouse', 700, '2026-04-21'),
('Amit', 'Chair', 3200, '2026-04-22'),
('Sneha', 'Keyboard', 1500, '2026-04-23'),
('Karan', 'Notebook', 160, '2026-04-24');

-- Customers Table
CREATE TABLE customers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    city TEXT,
    phone TEXT,
    email TEXT
);

INSERT INTO customers (name, city, phone, email) VALUES
('Rahul Sharma','Nagpur','9876543210','rahul@gmail.com'),
('Priya Verma','Pune','9876543211','priya@gmail.com'),
('Amit Patel','Mumbai','9876543212','amit@gmail.com'),
('Sneha Joshi','Delhi','9876543213','sneha@gmail.com'),
('Karan Mehta','Indore','9876543214','karan@gmail.com');


-- Departments Table
CREATE TABLE departments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    department_name TEXT NOT NULL,
    manager_name TEXT,
    location TEXT
);

INSERT INTO departments (department_name, manager_name, location) VALUES
('HR','Anita Shah','Nagpur'),
('IT','Rohit Jain','Pune'),
('Finance','Vikas Rao','Mumbai'),
('Marketing','Pooja Singh','Delhi'),
('Sales','Arjun Nair','Bangalore');


-- Attendance Table
CREATE TABLE attendance (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    employee_name TEXT,
    date TEXT,
    status TEXT
);

INSERT INTO attendance (employee_name, date, status) VALUES
('Rahul Sharma','2026-04-01','Present'),
('Priya Verma','2026-04-01','Absent'),
('Amit Patel','2026-04-01','Present'),
('Sneha Joshi','2026-04-01','Present'),
('Karan Mehta','2026-04-01','Late');


-- Salaries Table
CREATE TABLE salaries (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    employee_name TEXT,
    basic_salary INTEGER,
    bonus INTEGER,
    total_salary INTEGER
);

INSERT INTO salaries (employee_name, basic_salary, bonus, total_salary) VALUES
('Rahul Sharma',35000,5000,40000),
('Priya Verma',60000,5000,65000),
('Amit Patel',50000,5000,55000),
('Sneha Joshi',68000,4000,72000),
('Karan Mehta',45000,3000,48000);


-- Suppliers Table
CREATE TABLE suppliers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    supplier_name TEXT,
    product_name TEXT,
    city TEXT,
    contact TEXT
);

INSERT INTO suppliers (supplier_name, product_name, city, contact) VALUES
('ABC Traders','Laptop','Mumbai','9876543201'),
('XYZ Suppliers','Mouse','Delhi','9876543202'),
('Modern Goods','Chair','Nagpur','9876543203'),
('Office Mart','Keyboard','Pune','9876543204'),
('Prime Supply','Notebook','Indore','9876543205');


-- Teachers Table
CREATE TABLE teachers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT,
    subject TEXT,
    experience INTEGER,
    salary INTEGER
);

INSERT INTO teachers (name, subject, experience, salary) VALUES
('Anita Maam','Maths',8,50000),
('Rohit Sir','Physics',6,48000),
('Sneha Maam','Chemistry',7,47000),
('Vikas Sir','English',10,52000),
('Pooja Maam','Biology',5,45000);


-- Courses Table
CREATE TABLE courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    course_name TEXT,
    duration TEXT,
    fees INTEGER
);

INSERT INTO courses (course_name, duration, fees) VALUES
('BCA','3 Years',60000),
('BTech','4 Years',120000),
('MBA','2 Years',90000),
('MCA','2 Years',80000),
('BSc','3 Years',50000);


-- Books Table
CREATE TABLE books (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT,
    author TEXT,
    category TEXT,
    price INTEGER
);

INSERT INTO books (title, author, category, price) VALUES
('Python Basics','John Smith','Programming',450),
('SQL Guide','Robert Lee','Database',500),
('AI Future','Mark Brown','Technology',650),
('Business Growth','Sara Khan','Management',400),
('Math Tricks','Riya Das','Education',350);


-- Movies Table
CREATE TABLE movies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT,
    genre TEXT,
    language TEXT,
    rating INTEGER
);

INSERT INTO movies (title, genre, language, rating) VALUES
('Inception','Sci-Fi','English',9),
('3 Idiots','Comedy','Hindi',9),
('Interstellar','Sci-Fi','English',9),
('Dangal','Drama','Hindi',8),
('KGF','Action','Kannada',8);


-- Hotels Table
CREATE TABLE hotels (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    hotel_name TEXT,
    city TEXT,
    rating INTEGER,
    rooms INTEGER
);

INSERT INTO hotels (hotel_name, city, rating, rooms) VALUES
('Royal Stay','Nagpur',4,50),
('Sea Palace','Mumbai',5,80),
('Green Park','Pune',4,40),
('City Inn','Delhi',3,35),
('Sunrise Hotel','Goa',5,60);