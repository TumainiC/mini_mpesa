DROP SCHEMA IF EXISTS mini_mpesa;

-- Database
CREATE DATABASE IF NOT EXISTS mini_mpesa;
USE mini_mpesa;

-- Table: Customer Types
CREATE TABLE customer_types (
    customer_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name ENUM('individual', 'agent', 'business') DEFAULT 'individual'
);

-- Table: Customers
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    id_number VARCHAR(20) NOT NULL UNIQUE,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    display_name VARCHAR(50) NOT NULL,
    status ENUM('active', 'inactive') NOT NULL DEFAULT 'active',
    customer_type_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_customer_type
    FOREIGN KEY (customer_type_id) REFERENCES customer_types(customer_type_id)
    ON DELETE RESTRICT
);

-- Table: Accounts
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    account_number VARCHAR(20) UNIQUE NOT NULL,
    balance DECIMAL(12,2) DEFAULT 0,
    status ENUM('open', 'closed') DEFAULT 'open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_account_customer
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
	ON DELETE RESTRICT
);

-- Table: Transaction Types
CREATE TABLE transaction_types (
    transaction_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(20) UNIQUE NOT NULL,
    description VARCHAR(100),
    status ENUM('active', 'inactive') DEFAULT 'active'
);


-- Table: Fees
CREATE TABLE fees (
    fee_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_type_id INT NOT NULL,
    amount DECIMAL(12,2) DEFAULT 0,
    min_amount DECIMAL(12,2) DEFAULT 0,
    max_amount DECIMAL(12,2) DEFAULT 0,
    status ENUM('active', 'inactive') DEFAULT 'active',
    
    CONSTRAINT fk_fee_transaction_type
    FOREIGN KEY (transaction_type_id) REFERENCES transaction_types(transaction_type_id)
    ON DELETE RESTRICT
);


-- Table: Transactions
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    reference_id VARCHAR(20) NOT NULL UNIQUE,
    sender_account_id INT NOT NULL,
    recipient_account_id INT NOT NULL,
    transaction_type_id INT NOT NULL,
    fee_id INT NULL,
    amount DECIMAL(12,2) DEFAULT 0,
    status ENUM('success', 'pending', 'failed') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_transaction_sender
    FOREIGN KEY (sender_account_id) REFERENCES accounts(account_id)
    ON DELETE RESTRICT, 
    
    CONSTRAINT fk_transaction_recipient
    FOREIGN KEY (recipient_account_id) REFERENCES accounts(account_id)
    ON DELETE RESTRICT,
    
    CONSTRAINT fk_transaction_type
    FOREIGN KEY (transaction_type_id) REFERENCES transaction_types(transaction_type_id)
    ON DELETE RESTRICT,
    
    CONSTRAINT fk_transaction_fee
    FOREIGN KEY (fee_id) REFERENCES fees(fee_id)
    ON DELETE RESTRICT
);

