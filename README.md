## 📘 Mini-Mpesa Database

This project defines a simplified schema for a mobile money system (like M-Pesa).
It models customers, their accounts, transaction types, fees, and transactions.

The schema enforces **data integrity** and **regulatory compliance** by:

- Preventing deletion of customers/accounts if transactions exist ``(ON DELETE RESTRICT)``

- Ensuring unique identifiers for customers, accounts, and transaction references

- Supporting multiple customer types (``individual``, ``agent``, ``business``)

- Tracking fees per transaction type

### ⚙️ Schema Overview

### Tables

- ``customer_types`` → Defines categories of customers (individual/agent/business).

- ``customers`` → Stores registered customer info (ID, phone, status).

- ``accounts`` → Links to a customer; holds balance and account status.

- ``transaction_types`` → Defines types of transactions (deposit, withdraw, transfer).

- ``fees`` → Fee structure per transaction type, with min/max rules.

- ``transactions`` → Records money movement between accounts.

### Key Constraints

- Customers/accounts/transactions **cannot be deleted** once created.

- Unique constraints: ``id_number``, ``phone_number``, ``account_number``, and ``reference_id``.

- Referential integrity across all relations ``(ON DELETE RESTRICT)``.

![Mini-Mpesa Schema](Mini_Mpesa_ERD.png)