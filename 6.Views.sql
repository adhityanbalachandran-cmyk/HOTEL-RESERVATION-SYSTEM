-- Views --

CREATE VIEW vw_CustomerBookings
AS
SELECT
    C.FirstName,
    C.LastName,
    B.BookingID,
    B.CheckInDate,
    B.CheckOutDate,
    B.BookingStatus
FROM Customer C
INNER JOIN Booking B
ON C.CustomerID = B.CustomerID;

SELECT * FROM vw_CustomerBookings;

-- Vew 2 --

CREATE VIEW vw_PaymentDetails
AS
SELECT
    B.BookingID,
    P.Amount,
    P.PaymentMethod
FROM Booking B
INNER JOIN Payment P
ON B.BookingID = P.BookingID;

SELECT * FROM vw_PaymentDetails;
