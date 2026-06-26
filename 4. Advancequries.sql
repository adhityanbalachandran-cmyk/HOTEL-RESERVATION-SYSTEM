-- Advanced Queries-- 


--INNER JOIN--
SELECT
    B.BookingID,
    C.FirstName,
    C.LastName,
    R.RoomNumber,
    B.CheckInDate,
    B.CheckOutDate
FROM Booking B
INNER JOIN Customer C
    ON B.CustomerID = C.CustomerID
INNER JOIN Room R
    ON B.RoomID = R.RoomID;

--Booking + Payment---
    SELECT
    B.BookingID,
    P.Amount,
    P.PaymentMethod
FROM Booking B
INNER JOIN Payment P
    ON B.BookingID = P.BookingID;

--GROUP BY--
    SELECT
    BookingStatus,
    COUNT(*) AS TotalBookings
FROM Booking
GROUP BY BookingStatus;
--Revenue--
SELECT
    SUM(Amount) AS TotalRevenue
FROM Payment;

--Average Payment--
SELECT
    AVG(Amount) AS AveragePayment
FROM Payment;

--HAVING--
SELECT
    PaymentMethod,
    COUNT(*) AS TotalPayments
FROM Payment
GROUP BY PaymentMethod
HAVING COUNT(*) > 3;

--Subquery--
SELECT *
FROM Payment
WHERE Amount >
(
    SELECT AVG(Amount)
    FROM Payment
);

