-- Queries for the Customer Support Ticketing System

-- 1. Basic SELECT + WHERE
-- Find all open tickets
SELECT * FROM Tickets WHERE Status = 'Open';

-- 2. LIKE / pattern matching
-- Find customers whose name starts with 'C'
SELECT * FROM Customers WHERE CustomerName LIKE 'C%';

-- 3. ORDER BY + LIMIT
-- Most recent 3 tickets
SELECT * FROM Tickets ORDER BY CreatedAt DESC LIMIT 3;

-- 4. INNER JOIN
-- Show ticket details with customer name and agent name
SELECT Tickets.TicketID, Customers.CustomerName, Agents.AgentName, Tickets.Issue, Tickets.Status
FROM Tickets
INNER JOIN Customers ON Tickets.CustomerID = Customers.CustomerID
INNER JOIN Agents ON Tickets.AgentID = Agents.AgentID;

-- 5. LEFT JOIN
-- Customers with no tickets still show up
SELECT Customers.CustomerName, Tickets.Issue
FROM Customers
LEFT JOIN Tickets ON Customers.CustomerID = Tickets.CustomerID;

-- 6. GROUP BY + COUNT
-- How many tickets has each agent handled?
SELECT Agents.AgentName, COUNT(Tickets.TicketID) AS TotalTickets
FROM Tickets
INNER JOIN Agents ON Tickets.AgentID = Agents.AgentID
GROUP BY Agents.AgentName;

-- 7. Aggregate with condition (HAVING)
-- Agents who have handled more than 1 ticket
SELECT Agents.AgentName, COUNT(Tickets.TicketID) AS TotalTickets
FROM Tickets
INNER JOIN Agents ON Tickets.AgentID = Agents.AgentID
GROUP BY Agents.AgentName
HAVING COUNT(Tickets.TicketID) > 1;

-- 8. UPDATE
-- Mark a ticket as resolved
UPDATE Tickets
SET Status = 'Resolved', ResolvedAt = '2026-07-22'
WHERE TicketID = 2;

-- 9. DELETE
-- Remove a test record
DELETE FROM Tickets WHERE TicketID = 5;

-- 10. CONCAT_WS
-- Combine customer name and phone into one readable field
SELECT CONCAT_WS(' - ', CustomerName, Phone) AS ContactInfo
FROM Customers;
