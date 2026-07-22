-- Customer Support Ticketing System
-- Schema and sample data

CREATE DATABASE support_system;
USE support_system;

CREATE TABLE Agents (
    AgentID INT AUTO_INCREMENT PRIMARY KEY,
    AgentName VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE
);

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE Tickets (
    TicketID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    AgentID INT,
    Issue VARCHAR(255),
    Status VARCHAR(20) DEFAULT 'Open',
    CreatedAt DATE,
    ResolvedAt DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (AgentID) REFERENCES Agents(AgentID)
);

-- Sample data

INSERT INTO Agents (AgentName, Department, HireDate) VALUES
('James Otieno', 'Technical Support', '2024-01-15'),
('Mary Wanjiru', 'Technical Support', '2023-06-10'),
('Peter Kamau', 'Network Support', '2025-02-20');

INSERT INTO Customers (CustomerName, Phone, Email) VALUES
('Alice Muthoni', '0712345678', 'alice@email.com'),
('Brian Odhiambo', '0723456789', 'brian@email.com'),
('Catherine Njeri', '0734567890', 'catherine@email.com'),
('David Kiprop', '0745678901', 'david@email.com');

INSERT INTO Tickets (CustomerID, AgentID, Issue, Status, CreatedAt, ResolvedAt) VALUES
(1, 1, 'Cannot access mobile money account', 'Resolved', '2026-07-01', '2026-07-01'),
(2, 2, 'SIM card not registering', 'Open', '2026-07-15', NULL),
(3, 1, 'App keeps crashing', 'Resolved', '2026-07-10', '2026-07-12'),
(4, 3, 'Slow network connection', 'Open', '2026-07-18', NULL),
(1, 2, 'Failed transaction refund', 'Open', '2026-07-20', NULL);
