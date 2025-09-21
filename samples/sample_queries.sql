USE mini_mpesa;

-- Get all customer accounts
SELECT c.display_name, a.account_number, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id;

-- View all transactions of a customer
SELECT t.reference_id, tt.type_name, t.amount, t.status, t.created_at
FROM transactions t
JOIN accounts a ON t.sender_account_id = a.account_id OR t.recipient_account_id = a.account_id
JOIN transaction_types tt ON t.transaction_type_id = tt.transaction_type_id
WHERE a.customer_id = 1; -- Example: Alice

-- Total fees collected by type
SELECT tt.type_name, SUM(f.amount) AS total_fees
FROM transactions t
JOIN fees f ON t.fee_id = f.fee_id
JOIN transaction_types tt ON t.transaction_type_id = tt.transaction_type_id
WHERE t.status = 'success'
GROUP BY tt.type_name;

-- Active customer with open accounts 
SELECT c.display_name, a.account_number, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
WHERE c.status = 'active' AND a.status = 'open';



