-- Active: 1797014506564@@127.0.0.1@3306@money_tracker
DROP DATABASE IF EXISTS money_tracker ;
create database money_tracker ;
USE money_tracker ;
create table categories (
    id int  AUTO_INCREMENT primary key,
    name varchar (255) not null UNIQUE,
    description varchar (255) 
) ;
create table transactions(
    id int AUTO_INCREMENT primary key,
    amount DECIMAL(10,2) not null ,
    description varchar (255) not null,
    type enum('income','expense') not null,
    transaction_date date not null,
    category_id int not null,
    CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES categories(id),
    CONSTRAINT chk_amount check (amount > 0)
);


-- INSERT INTO categories (name, description) VALUES
-- ('Salary', 'Monthly income from the job'),
-- ('Freelance', 'Extra income from side projects'),
-- ('Food', 'Groceries and restaurants'),
-- ('Transport', 'Bus, taxi and fuel'),
-- ('Housing', 'Rent and household bills'),
-- ('Leisure', 'Cinema, concerts, sport and gifts'),
-- ('Health', 'Pharmacy, doctor and dentist');

-- INSERT INTO transactions (amount, description, type, transaction_date, category_id) VALUES
-- (500.00, 'Monthly salary', 'income', '2026-09-25', 1),
-- (1200.00, 'Rent September', 'expense', '2026-09-01', 5),
-- (450.50, 'Groceries', 'expense', '2026-09-05', 3),
-- (60.00, 'Monthly bus pass', 'expense', '2026-09-03', 4),
-- (800.00, 'Freelance website project', 'income', '2026-09-18', 2),
-- (120.00, 'Cinema and dinner', 'expense', '2026-09-12', 6),
-- (35.00, 'Pharmacy', 'expense', '2026-09-20', 7),
-- (210.75, 'Groceries', 'expense', '2026-09-19', 3),
-- (5000.00, 'Monthly salary', 'income', '2026-10-25', 1),
-- (1200.00, 'Rent October', 'expense', '2026-10-01', 5),
-- (480.20, 'Groceries', 'expense', '2026-10-06', 3),
-- (60.00, 'Monthly bus pass', 'expense', '2026-10-03', 4),
-- (300.00, 'Freelance logo design', 'income', '2026-10-14', 2),
-- (89.90, 'Concert ticket', 'expense', '2026-10-17', 6),
-- (150.00, 'Doctor appointment', 'expense', '2026-10-22', 7),
-- (95.30, 'Taxi', 'expense', '2026-10-28', 4),
-- (5000.00, 'Monthly salary', 'income', '2026-11-25', 1),
-- (1200.00, 'Rent November', 'expense', '2026-11-01', 5),
-- (510.00, 'Groceries', 'expense', '2026-11-04', 3),
-- (60.00, 'Monthly bus pass', 'expense', '2026-11-03', 4),
-- (1500.00, 'Freelance mobile app', 'income', '2026-11-15', 2),
-- (250.00, 'Gym membership', 'expense', '2026-11-08', 6),
-- (45.60, 'Pharmacy', 'expense', '2026-11-12', 7),
-- (180.00, 'Fuel', 'expense', '2026-11-18', 4),
-- (5000.00, 'Monthly salary', 'income', '2026-12-10', 1),
-- (1200.00, 'Rent December', 'expense', '2026-12-01', 5),
-- (430.80, 'Groceries', 'expense', '2026-12-07', 3),
-- (60.00, 'Monthly bus pass', 'expense', '2026-12-03', 4),
-- (600.00, 'Freelance website maintenance', 'income', '2026-12-12', 2),
-- (320.00, 'Holiday gifts', 'expense', '2026-12-14', 6),
-- (70.00, 'Dentist', 'expense', '2026-12-09', 7);

-- UPDATE transactions
-- SET amount = 475.00, description = 'Groceries (corrected amount)'
-- WHERE id = 3;

-- DELETE FROM transactions
-- WHERE id = 7;

-- SELECT * FROM transactions;
-- SELECT * FROM transactions
-- WHERE type = 'income';
-- SELECT * FROM transactions
-- WHERE type = 'expense';
-- SELECT * FROM transactions
-- WHERE amount>500;
-- SELECT * FROM transactions
-- WHERE transaction_date BETWEEN '2026-10-01' AND '2026-11-30';
-- SELECT * FROM transactions
-- WHERE category_id = 4;
-- SELECT * FROM transactions
-- WHERE description LIKE '%Groceries%';
-- SELECT* FROM transactions
-- ORDER BY transaction_date ;
-- SELECT* FROM transactions
-- ORDER BY amount DESC
-- LIMIT 5 ;
-- SELECT * FROM transactions
-- ORDER BY id DESC
-- LIMIT 10;



-- SELECT SUM(amount) AS total_income
-- FROM transactions
-- WHERE type = 'income';

-- SELECT SUM(amount) AS total_expense
-- FROM transactions
-- WHERE type = 'expense';

-- SELECT
--   SUM(CASE WHEN type = 'income' THEN amount ELSE 0 END)
--   - SUM(CASE WHEN type = 'expense' THEN amount ELSE 0 END) AS balance
-- FROM transactions;

-- SELECT COUNT(*) AS total_transactions
-- FROM transactions;

-- SELECT AVG(amount) AS average_expense 
-- FROM transactions
-- WHERE type = 'expense';

-- SELECT MAX(amount) AS max_expense
-- FROM transactions
-- WHERE type = 'expense';  

-- -- SELECT * FROM transactions
-- -- WHERE type = 'expense'
-- -- ORDER BY amount DESC
-- -- LIMIT 1;

-- SELECT MIN(amount) AS min_expense
-- FROM transactions
-- WHERE type = 'expense';

-- -- SELECT * FROM transactions
-- -- WHERE type = 'expense'
-- -- ORDER BY amount ASC
-- -- LIMIT 1;

-- SELECT SUM(amount) AS total_expense_november
-- FROM transactions
-- WHERE type = 'expense'
--   AND MONTH(transaction_date) = 11
--   AND YEAR(transaction_date) = 2026;

-- SELECT SUM(amount) AS total_income_november
-- FROM transactions
-- WHERE type = 'income'
--   AND MONTH(transaction_date) = 11
--   AND YEAR(transaction_date) = 2026;