USE mini_mpesa;

-- Customer Types
INSERT INTO customer_types (type_name) VALUES
('individual'), ('agent'), ('business');

-- Customers
INSERT INTO customers (id_number, phone_number, display_name, customer_type_id)
VALUES
('ID12345', '0712345678', 'Alice', 1),
('ID67890', '0723456789', 'Bob', 1),
('ID55555', '0799999999', 'Charlie Agents Ltd', 2);

-- Accounts
INSERT INTO accounts (customer_id, account_number, balance)
VALUES
(1, 'ACC1001', 5000.00),
(2, 'ACC1002', 2000.00),
(3, 'ACC2001', 100000.00);

-- Transaction Types
INSERT INTO transaction_types (type_name, description)
VALUES
('deposit', 'Cash deposit to account'),
('withdraw', 'Cash withdrawal from account'),
('transfer', 'Account-to-account transfer');

-- Fees
INSERT INTO fees (transaction_type_id, amount, min_amount, max_amount)
VALUES
(1, 10.00, 0, 100000),   -- Deposit fee
(2, 20.00, 0, 50000),    -- Withdraw fee
(3, 5.00, 0, 200000);    -- Transfer fee

-- Transactions
INSERT INTO transactions (reference_id, sender_account_id, recipient_account_id, transaction_type_id, fee_id, amount, status)
VALUES
('TXN001', 1, 2, 3, 3, 1000.00, 'success'),  -- Alice sends Bob 1000
('TXN002', 3, 1, 1, 1, 2000.00, 'success'),  -- Agent deposits 2000 to Alice
('TXN003', 2, 3, 2, 2, 500.00, 'pending');   -- Bob withdraws 500 (pending)
