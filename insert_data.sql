/*  
    insert_data.sql
    Loads all lookup tables and March 2024 transactions
    for the SQL Budget System project.

    This script is safe to re-run because it deletes
    and reseeds all tables in the correct dependency order.
*/

------------------------------------------------------------
-- 1. Reset tables (FK-safe)
------------------------------------------------------------

-- CHILD TABLES FIRST
DELETE FROM transactions;
DBCC CHECKIDENT ('transactions', RESEED, 0);

DELETE FROM savings;
DBCC CHECKIDENT ('savings', RESEED, 0);

DELETE FROM debt_items;
DBCC CHECKIDENT ('debt_items', RESEED, 0);

DELETE FROM income_sources;
DBCC CHECKIDENT ('income_sources', RESEED, 0);

DELETE FROM other_items;
DBCC CHECKIDENT ('other_items', RESEED, 0);

DELETE FROM subscriptions;
DBCC CHECKIDENT ('subscriptions', RESEED, 0);

DELETE FROM budget_items;
DBCC CHECKIDENT ('budget_items', RESEED, 0);

-- PARENT TABLE LAST
DELETE FROM categories;
DBCC CHECKIDENT ('categories', RESEED, 0);



------------------------------------------------------------
-- 2. Insert lookup table data
------------------------------------------------------------

-- Categories
INSERT INTO categories (item_name) VALUES
('Housing'),
('Utilities'),
('Groceries'),
('Transportation'),
('Insurance'),
('Entertainment'),
('Savings'),
('Debt Payments'),
('Healthcare'),
('Miscellaneous');


-- Budget Items
INSERT INTO budget_items (item_name, category_id, budget_amount) VALUES
('Rent', 1, 1125.00),
('Electric', 2, 100.00),
('Internet', 2, 80.00),
('Phone', 2, 86.00),
('Car Payment', 4, 538.58),
('Car Insurance', 5, 279.36),
('Gas', 4, 150.00),
('Emergencies', 7, 25.00),

('Groceries', 3, 400.00),
('Takeout', 3, 150.00),
('Work Snacks', 3, 40.00),
('Entertainment', 6, 50.00),

('Amazon', 10, 100.00),
('Salon', 10, 45.00),
('Misc', 10, 50.00),

('BotM', 6, 54.00),
('YouTubeTV', 6, 83.00),
('BetterMe', 6, 40.00),
('Ahri', 6, 75.00),

('Car Loan Payment', 8, 538.58),
('Credit Card 1 Payment', 8, 50.00),
('Credit Card 2 Payment', 8, 45.00),
('Student Loan Payment', 8, 75.00);


-- Subscriptions
INSERT INTO subscriptions (item_name, amount) VALUES
('BotM', 54.00),
('YouTubeTV', 83.00),
('BetterMe', 40.00),
('Ahri', 75.00);


-- Other Items
INSERT INTO other_items (item_name, amount) VALUES
('Amazon', 22.23),
('Salon', 45.00),
('Misc', 18.00);


-- Income Sources
INSERT INTO income_sources (item_name, amount, date_received) VALUES
('Comerica Paycheck', 1750.00, '2024-03-08'),
('Comerica Paycheck', 1750.00, '2024-03-22'),
('Side Work', 200.00, '2024-03-15');


-- Debt Items
INSERT INTO debt_items (item_name, minimum_payment, remaining_balance) VALUES
('Car Loan', 538.58, 12000.00),
('Credit Card 1', 50.00, 800.00),
('Credit Card 2', 45.00, 600.00),
('Student Loan', 75.00, 3500.00);


-- Savings
INSERT INTO savings (item_name, amount) VALUES
('Emergency Fund', 500.00),
('Travel Fund', 300.00),
('Car Maintenance', 150.00);



------------------------------------------------------------
-- 3. Insert March 2024 Transactions
------------------------------------------------------------

INSERT INTO transactions (item_name, category_id, amount, transaction_date, notes) VALUES
('Rent',1,1125.00,'2024-03-01','Monthly rent'),
('Electric',2,58.44,'2024-03-17','DTE Energy'),
('Internet',2,80.00,'2024-03-29','Xfinity'),
('Phone',2,86.00,'2024-03-14','AT&T'),
('Car Payment',4,538.58,'2024-03-05','Auto loan payment'),
('Car Insurance',5,279.36,'2024-03-08','Progressive'),
('Gas',4,36.12,'2024-03-10','Shell'),
('Gas',4,41.55,'2024-03-22','BP'),
('Emergencies',7,25.00,'2024-03-19','Unexpected expense'),

('Groceries',3,82.33,'2024-03-03','Meijer'),
('Groceries',3,64.12,'2024-03-11','Kroger'),
('Groceries',3,91.55,'2024-03-20','Meijer'),
('Groceries',3,58.44,'2024-03-28','Aldi'),

('Takeout',3,18.22,'2024-03-02','McDonalds'),
('Takeout',3,27.44,'2024-03-09','Panera'),
('Takeout',3,22.11,'2024-03-23','Taco Bell'),

('Work Snacks',3,6.55,'2024-03-05','Vending machine'),
('Work Snacks',3,8.22,'2024-03-18','Gas station'),

('Entertainment',6,12.99,'2024-03-16','Movie rental'),
('Entertainment',6,9.99,'2024-03-30','Game purchase'),

('BotM',6,54.00,'2024-03-07','Monthly subscription'),
('YouTubeTV',6,83.00,'2024-03-15','Streaming'),
('BetterMe',6,40.00,'2024-03-04','Health app'),
('Ahri',6,75.00,'2024-03-12','Subscription'),

('Amazon',10,22.23,'2024-03-03','Household item'),
('Salon',10,45.00,'2024-03-14','Hair appointment'),
('Misc',10,18.00,'2024-03-26','Small purchase'),

('Car Loan Payment',8,538.58,'2024-03-05','Matches debt_items'),
('Credit Card 1 Payment',8,50.00,'2024-03-12','Paid above minimum'),
('Credit Card 2 Payment',8,45.00,'2024-03-22','Minimum payment'),
('Student Loan Payment',8,75.00,'2024-03-28','Standard payment');