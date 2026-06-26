-- CRUD Operations---

INSERT INTO Customer
(FirstName, LastName, Email, Phone, Address)
VALUES
('Alex','Walker',
 'alex.walker@email.com',
 '9000000020',
 'California');

 SELECT *
FROM Customer;

UPDATE Customer
SET Address = 'Los Angeles'
WHERE CustomerID = 1;


DELETE FROM Customer
WHERE CustomerID = 16;

