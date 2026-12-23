/*
Purpose:
    Retrieves all orders belonging to a specified customer.

Parameters:
    @CustomerID - Positive integer identifying the customer.

Behavior:
    Returns explicit order columns ordered by newest order date and OrderID.
    Invalid customer IDs raise an error and are rethrown by the catch block.
*/
USE MyWorkspace;
GO

-- Create a sample customer orders table for demonstration purposes.
IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders
    (
        OrderID     INT           NOT NULL
            CONSTRAINT PK_Orders PRIMARY KEY,

        CustomerID  INT           NOT NULL,
        OrderDate   DATE          NOT NULL,
        TotalAmount DECIMAL(10,2) NOT NULL
    );
END;
GO

-- Create or alter the stored procedure to retrieve customer orders.
CREATE OR ALTER PROCEDURE dbo.GetCustomerOrders
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- Reject null or non-positive IDs before querying the Orders table.
        IF @CustomerID IS NULL OR @CustomerID <= 0
        BEGIN
            ;THROW 50000, 'CustomerID must be a positive integer.', 1;
        END;

        -- Select only the columns required by callers to avoid unnecessary data transfer.
        SELECT
            o.OrderID,
            o.CustomerID,
            o.OrderDate,
            o.TotalAmount
        FROM dbo.Orders AS o
        WHERE o.CustomerID = @CustomerID
        ORDER BY o.OrderDate DESC, o.OrderID DESC;
    END TRY
    BEGIN CATCH
        -- Preserve the original error number, severity, state, and message.
        THROW;
    END CATCH;
END;
GO

/*
Sample demo data:
    Inserts orders for three customers. Existing IDs are removed first to
    keep the demo repeatable when this script is run more than once.
*/
DELETE FROM dbo.Orders
WHERE OrderID IN (1001, 1002, 1003, 1004, 1005, 1006);

INSERT INTO dbo.Orders
(
    OrderID,
    CustomerID,
    OrderDate,
    TotalAmount
)
VALUES
    (1001, 1, '2026-01-15', 125.50),
    (1002, 1, '2026-02-20', 89.99),
    (1003, 2, '2026-03-10', 240.00),
    (1004, 2, '2026-04-05', 75.25),
    (1005, 3, '2026-05-18', 310.75),
    (1006, 3, '2026-06-22', 42.40);
GO

-- Test the stored procedure with a valid customer ID.
EXEC dbo.GetCustomerOrders @CustomerID = 1;
---
EXEC dbo.GetCustomerOrders
    @CustomerID = 2;