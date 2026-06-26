-- Business Queries--

--Query 1 � Customer Booking Details--
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    B.BookingID,
    B.BookingStatus
FROM Customer C
INNER JOIN Booking B
ON C.CustomerID = B.CustomerID;

--Query 2 � Room Occupancy Status--
SELECT
    RoomNumber,
    Status
FROM Room;

--Query 3 � Most Expensive Room Type--
SELECT TOP 1 *
FROM RoomType
ORDER BY PricePerNight DESC;

--Query 4 � Total Revenue Generated--
SELECT
    SUM(Amount) AS TotalRevenue
FROM Payment;

--Query 5 � Revenue by Payment Method--
SELECT
    PaymentMethod,
    SUM(Amount) AS Revenue
FROM Payment
GROUP BY PaymentMethod;

--Query 6 � Number of Bookings per Customer--
SELECT
    CustomerID,
    COUNT(*) AS TotalBookings
FROM Booking
GROUP BY CustomerID;

--Query 7 � Services Used Most--
SELECT
    S.ServiceName,
    COUNT(*) AS TimesUsed
FROM ServiceBooking SB
INNER JOIN Service S
ON SB.ServiceID = S.ServiceID
GROUP BY S.ServiceName
ORDER BY TimesUsed DESC;

--Query 8 � Staff Handling Bookings--
SELECT
    S.FirstName,
    S.LastName,
    COUNT(B.BookingID) AS TotalBookingsHandled
FROM Staff S
LEFT JOIN Booking B
ON S.StaffID = B.StaffID
GROUP BY
    S.FirstName,
    S.LastName;

--Query 9 � Customers With Confirmed Bookings--
SELECT DISTINCT
    C.FirstName,
    C.LastName
FROM Customer C
INNER JOIN Booking B
ON C.CustomerID = B.CustomerID
WHERE B.BookingStatus = 'Confirmed';

--Query 10 � Average Room Price--
SELECT
    AVG(PricePerNight) AS AverageRoomPrice
FROM RoomType;
