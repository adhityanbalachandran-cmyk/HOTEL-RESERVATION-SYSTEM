-- Indexes --
CREATE INDEX IX_Booking_CustomerID
ON Booking(CustomerID);

CREATE INDEX IX_Payment_BookingID
ON Payment(BookingID);

CREATE INDEX IX_ServiceBooking_ServiceID
ON ServiceBooking(ServiceID);
