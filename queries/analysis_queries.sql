
-- PROJECT: SQL for Data Analysis
-- DATABASE: Chinook Digital Music Store
-- TOOL: SQLite

-- 1. Display all customer records
SELECT * FROM Customer;


-- 2. Filter customers from Brazil
SELECT *
FROM Customer
WHERE Country = 'Brazil';


-- 3. Sort customers alphabetically
SELECT FirstName, LastName, Country
FROM Customer
ORDER BY FirstName ASC;


-- 4. Aggregate functions: COUNT, SUM, AVG
SELECT
    COUNT(*) AS Total_Invoices,
    SUM(Total) AS Total_Revenue,
    AVG(Total) AS Average_Invoice_Value
FROM Invoice;


-- 5. Total revenue by billing country
SELECT
    BillingCountry,
    SUM(Total) AS Total_Revenue
FROM Invoice
GROUP BY BillingCountry
ORDER BY Total_Revenue DESC;


-- 6. INNER JOIN: Customers and their invoices
SELECT
    Customer.FirstName,
    Customer.LastName,
    Invoice.InvoiceId,
    Invoice.InvoiceDate,
    Invoice.Total
FROM Customer
INNER JOIN Invoice
ON Customer.CustomerId = Invoice.CustomerId;


-- 7. LEFT JOIN: All customers and their invoices
SELECT
    Customer.FirstName,
    Customer.LastName,
    Invoice.InvoiceId,
    Invoice.Total
FROM Customer
LEFT JOIN Invoice
ON Customer.CustomerId = Invoice.CustomerId;


-- 8. RIGHT JOIN: All customers and their invoices
SELECT
    Customer.FirstName,
    Customer.LastName,
    Invoice.InvoiceId,
    Invoice.Total
FROM Invoice
RIGHT JOIN Customer
ON Invoice.CustomerId = Customer.CustomerId;


-- 9. Subquery: Tracks priced above average
SELECT
    Name,
    UnitPrice
FROM Track
WHERE UnitPrice > (
    SELECT AVG(UnitPrice)
    FROM Track
);


-- 10. Create a VIEW showing customer revenue
CREATE VIEW IF NOT EXISTS CustomerRevenue AS
SELECT
    Customer.CustomerId,
    Customer.FirstName,
    Customer.LastName,
    SUM(Invoice.Total) AS Total_Revenue
FROM Customer
INNER JOIN Invoice
ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Customer.CustomerId;


-- 11. Display the created VIEW
SELECT *
FROM CustomerRevenue
ORDER BY Total_Revenue DESC;


-- 12. Create an INDEX on Invoice CustomerId
CREATE INDEX IF NOT EXISTS idx_invoice_customerid
ON Invoice(CustomerId);
