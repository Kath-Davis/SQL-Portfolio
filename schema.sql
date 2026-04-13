-- ============================================
-- BudgetSystem Database Schema
-- ============================================

-- Create database
CREATE DATABASE BudgetSystem;
GO

-- Switch to database
USE BudgetSystem;
GO

-- ============================================
-- Categories
-- ============================================
CREATE TABLE categories (
    category_id     INT IDENTITY(1,1) PRIMARY KEY,
    item_name       VARCHAR(100) NOT NULL
);
GO

-- ============================================
-- Budget Items
-- ============================================
CREATE TABLE budget_items (
    item_id         INT IDENTITY(1,1) PRIMARY KEY,
    category_id     INT NOT NULL,
    item_name       VARCHAR(100) NOT NULL,
    budget_amount   DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
GO

-- ============================================
-- Transactions
-- ============================================
CREATE TABLE transactions (
    transaction_id  INT IDENTITY(1,1) PRIMARY KEY,
    item_name       VARCHAR(100) NOT NULL,
    category_id     INT NOT NULL,
    amount          DECIMAL(10,2) NOT NULL,
    transaction_date DATE NOT NULL,
    notes           VARCHAR(255),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
GO

-- ============================================
-- Debt Items
-- ============================================
CREATE TABLE debt_items (
    debt_id             INT IDENTITY(1,1) PRIMARY KEY,
    item_name           VARCHAR(100) NOT NULL,
    minimum_payment     DECIMAL(10,2) NOT NULL,
    actual_payment      DECIMAL(10,2),
    due_date            DATE,
    remaining_balance   DECIMAL(10,2)
);
GO

-- ============================================
-- Income Sources
-- ============================================
CREATE TABLE income_sources (
    income_id       INT IDENTITY(1,1) PRIMARY KEY,
    item_name       VARCHAR(100) NOT NULL,
    amount          DECIMAL(10,2) NOT NULL,
    date_received   DATE NOT NULL
);
GO

-- ============================================
-- Savings
-- ============================================
CREATE TABLE savings (
    savings_id      INT IDENTITY(1,1) PRIMARY KEY,
    item_name       VARCHAR(100) NOT NULL,
    amount          DECIMAL(10,2) NOT NULL
);
GO

-- ============================================
-- Subscriptions
-- ============================================
CREATE TABLE subscriptions (
    subscription_id INT IDENTITY(1,1) PRIMARY KEY,
    item_name       VARCHAR(100) NOT NULL,
    amount          DECIMAL(10,2) NOT NULL
);
GO

-- ============================================
-- Other Items
-- ============================================
CREATE TABLE other_items (
    other_id        INT IDENTITY(1,1) PRIMARY KEY,
    item_name       VARCHAR(100) NOT NULL,
    amount          DECIMAL(10,2) NOT NULL
);
GO

-- ============================================
-- Monthly Summary
-- ============================================
CREATE TABLE monthly_summary (
    summary_id      INT IDENTITY(1,1) PRIMARY KEY,
    month_year      VARCHAR(20) NOT NULL,
    total_income    DECIMAL(10,2),
    total_expenses  DECIMAL(10,2),
    leftover_amount DECIMAL(10,2)
);
GO