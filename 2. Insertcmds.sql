INSERT INTO RoomType (TypeName, Capacity, PricePerNight)
VALUES
('Single', 1, 100.00),
('Double', 2, 180.00),
('Deluxe', 3, 300.00),
('Suite', 4, 500.00);


INSERT INTO Customer (FirstName, LastName, Email, Phone, Address)
VALUES
('John','Smith','john.smith@email.com','9000000001','New York'),
('Emma','Johnson','emma.j@email.com','9000000002','Chicago'),
('Michael','Brown','michael.b@email.com','9000000003','Dallas'),
('Sophia','Davis','sophia.d@email.com','9000000004','Boston'),
('James','Wilson','james.w@email.com','9000000005','Seattle'),
('Olivia','Taylor','olivia.t@email.com','9000000006','Miami'),
('William','Anderson','william.a@email.com','9000000007','Denver'),
('Ava','Thomas','ava.t@email.com','9000000008','Atlanta'),
('Benjamin','Moore','ben.moore@email.com','9000000009','Phoenix'),
('Mia','Martin','mia.m@email.com','9000000010','Houston'),
('Daniel','Jackson','daniel.j@email.com','9000000011','Austin'),
('Charlotte','White','charlotte.w@email.com','9000000012','Orlando'),
('Henry','Harris','henry.h@email.com','9000000013','San Diego'),
('Amelia','Clark','amelia.c@email.com','9000000014','Las Vegas'),
('Lucas','Lewis','lucas.l@email.com','9000000015','Portland');


INSERT INTO Staff (FirstName, LastName, Position, Salary, Phone)
VALUES
('Robert','King','Manager',7000,'8000000001'),
('Sarah','Hall','Receptionist',3500,'8000000002'),
('David','Allen','Receptionist',3500,'8000000003'),
('Linda','Young','Supervisor',5000,'8000000004'),
('Mark','Scott','Administrator',4500,'8000000005');


INSERT INTO Room (RoomNumber, RoomTypeID, FloorNumber, Status)
VALUES
('101',1,1,'Available'),
('102',1,1,'Occupied'),
('103',1,1,'Available'),
('201',2,2,'Available'),
('202',2,2,'Occupied'),
('203',2,2,'Available'),
('301',3,3,'Available'),
('302',3,3,'Maintenance'),
('303',3,3,'Available'),
('401',4,4,'Occupied'),
('402',4,4,'Available'),
('403',4,4,'Available');

INSERT INTO Service (ServiceName, ServiceCost)
VALUES
('Laundry',20),
('Spa',100),
('Room Service',30),
('Airport Pickup',50),
('Gym Access',15),
('Breakfast',25);

INSERT INTO Booking
(CustomerID, RoomID, StaffID, CheckInDate, CheckOutDate, BookingStatus)
VALUES
(1,1,1,'2026-06-01','2026-06-05','Confirmed'),
(2,2,2,'2026-06-02','2026-06-06','Confirmed'),
(3,4,3,'2026-06-03','2026-06-08','Confirmed'),
(4,5,2,'2026-06-04','2026-06-07','Confirmed'),
(5,7,4,'2026-06-05','2026-06-10','Pending'),
(6,10,1,'2026-06-06','2026-06-12','Confirmed'),
(7,3,2,'2026-06-07','2026-06-11','Cancelled'),
(8,6,3,'2026-06-08','2026-06-13','Confirmed'),
(9,8,4,'2026-06-09','2026-06-14','Pending'),
(10,11,5,'2026-06-10','2026-06-15','Confirmed'),
(11,12,1,'2026-06-11','2026-06-16','Confirmed'),
(12,9,2,'2026-06-12','2026-06-17','Pending'),
(13,1,3,'2026-06-13','2026-06-18','Confirmed'),
(14,4,4,'2026-06-14','2026-06-20','Confirmed'),
(15,7,5,'2026-06-15','2026-06-21','Confirmed'),
(1,2,2,'2026-06-16','2026-06-22','Pending'),
(2,5,1,'2026-06-17','2026-06-23','Confirmed'),
(3,10,3,'2026-06-18','2026-06-24','Confirmed'),
(4,11,4,'2026-06-19','2026-06-25','Cancelled'),
(5,12,5,'2026-06-20','2026-06-26','Confirmed');


INSERT INTO Payment
(BookingID, Amount, PaymentDate, PaymentMethod)
VALUES
(1,400,'2026-06-01','Card'),
(2,450,'2026-06-02','UPI'),
(3,900,'2026-06-03','Card'),
(4,540,'2026-06-04','Cash'),
(5,1500,'2026-06-05','Net Banking'),
(6,3000,'2026-06-06','Card'),
(7,400,'2026-06-07','Cash'),
(8,900,'2026-06-08','UPI'),
(9,1200,'2026-06-09','Card'),
(10,2500,'2026-06-10','Net Banking'),
(11,2500,'2026-06-11','Card'),
(12,1500,'2026-06-12','UPI'),
(13,500,'2026-06-13','Cash'),
(14,1200,'2026-06-14','Card'),
(15,1800,'2026-06-15','Net Banking'),
(16,500,'2026-06-16','Card'),
(17,700,'2026-06-17','UPI'),
(18,3200,'2026-06-18','Card'),
(19,2600,'2026-06-19','Cash'),
(20,2800,'2026-06-20','Net Banking');


INSERT INTO ServiceBooking
(BookingID, ServiceID, Quantity, ServiceDate)
VALUES
(1,1,2,'2026-06-02'),
(2,2,1,'2026-06-03'),
(3,3,3,'2026-06-04'),
(4,4,1,'2026-06-05'),
(5,5,2,'2026-06-06'),
(6,6,2,'2026-06-07'),
(7,1,1,'2026-06-08'),
(8,2,1,'2026-06-09'),
(9,3,2,'2026-06-10'),
(10,4,1,'2026-06-11'),
(11,5,3,'2026-06-12'),
(12,6,2,'2026-06-13'),
(13,1,2,'2026-06-14'),
(14,2,1,'2026-06-15'),
(15,3,2,'2026-06-16'),
(16,4,1,'2026-06-17'),
(17,5,2,'2026-06-18'),
(18,6,2,'2026-06-19'),
(19,1,1,'2026-06-20'),
(20,2,1,'2026-06-21');


SELECT COUNT(*) AS Customers FROM Customer;
SELECT COUNT(*) AS RoomTypes FROM RoomType;
SELECT COUNT(*) AS Rooms FROM Room;
SELECT COUNT(*) AS StaffMembers FROM Staff;
SELECT COUNT(*) AS Bookings FROM Booking;
SELECT COUNT(*) AS Payments FROM Payment;
SELECT COUNT(*) AS Services FROM Service;
SELECT COUNT(*) AS ServiceBookings FROM ServiceBooking;

SELECT * FROM Customer;

