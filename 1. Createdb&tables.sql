-- ============================================
-- HOTEL RESERVATION SYSTEM DATABASE
-- ============================================


CREATE DATABASE HotelReservationDB;
GO

USE HotelReservationDB;
GO


CREATE TABLE Customer
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,

    FirstName VARCHAR(50) NOT NULL,

    LastName VARCHAR(50) NOT NULL,

    Email VARCHAR(100) NOT NULL UNIQUE,

    Phone VARCHAR(15) NOT NULL UNIQUE,

    Address VARCHAR(200)
);

CREATE TABLE RoomType
(
    RoomTypeID INT IDENTITY(1,1) PRIMARY KEY,

    TypeName VARCHAR(50) NOT NULL UNIQUE,

    Capacity INT NOT NULL,

    PricePerNight DECIMAL(10,2) NOT NULL,

    CONSTRAINT CHK_RoomType_Capacity
    CHECK (Capacity > 0),

    CONSTRAINT CHK_RoomType_Price
    CHECK (PricePerNight > 0)
);


CREATE TABLE Room
(
    RoomID INT IDENTITY(1,1) PRIMARY KEY,

    RoomNumber VARCHAR(10) NOT NULL UNIQUE,

    RoomTypeID INT NOT NULL,

    FloorNumber INT NOT NULL,

    Status VARCHAR(20)
    DEFAULT 'Available',

    CONSTRAINT FK_Room_RoomType
    FOREIGN KEY (RoomTypeID)
    REFERENCES RoomType(RoomTypeID),

    CONSTRAINT CHK_Room_Status
    CHECK
    (
        Status IN
        (
            'Available',
            'Occupied',
            'Maintenance'
        )
    )
);



CREATE TABLE Staff
(
    StaffID INT IDENTITY(1,1) PRIMARY KEY,

    FirstName VARCHAR(50) NOT NULL,

    LastName VARCHAR(50) NOT NULL,

    Position VARCHAR(50) NOT NULL,

    Salary DECIMAL(10,2) NOT NULL,

    Phone VARCHAR(15) UNIQUE,

    CONSTRAINT CHK_Staff_Salary
    CHECK (Salary > 0)
);



CREATE TABLE Booking
(
    BookingID INT IDENTITY(1,1) PRIMARY KEY,

    CustomerID INT NOT NULL,

    RoomID INT NOT NULL,

    StaffID INT NOT NULL,

    CheckInDate DATE NOT NULL,

    CheckOutDate DATE NOT NULL,

    BookingStatus VARCHAR(20)
    DEFAULT 'Pending',

    CONSTRAINT FK_Booking_Customer
    FOREIGN KEY (CustomerID)
    REFERENCES Customer(CustomerID),

    CONSTRAINT FK_Booking_Room
    FOREIGN KEY (RoomID)
    REFERENCES Room(RoomID),

    CONSTRAINT FK_Booking_Staff
    FOREIGN KEY (StaffID)
    REFERENCES Staff(StaffID),

    CONSTRAINT CHK_Booking_Dates
    CHECK (CheckOutDate > CheckInDate),

    CONSTRAINT CHK_Booking_Status
    CHECK
    (
        BookingStatus IN
        (
            'Pending',
            'Confirmed',
            'Cancelled'
        )
    )
);



CREATE TABLE Payment
(
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,

    BookingID INT NOT NULL,

    Amount DECIMAL(10,2) NOT NULL,

    PaymentDate DATE NOT NULL,

    PaymentMethod VARCHAR(30) NOT NULL,

    CONSTRAINT FK_Payment_Booking
    FOREIGN KEY (BookingID)
    REFERENCES Booking(BookingID),

    CONSTRAINT CHK_Payment_Amount
    CHECK (Amount > 0),

    CONSTRAINT CHK_Payment_Method
    CHECK
    (
        PaymentMethod IN
        (
            'Cash',
            'Card',
            'UPI',
            'Net Banking'
        )
    )
);



CREATE TABLE Service
(
    ServiceID INT IDENTITY(1,1) PRIMARY KEY,

    ServiceName VARCHAR(100) NOT NULL UNIQUE,

    ServiceCost DECIMAL(10,2) NOT NULL,

    CONSTRAINT CHK_Service_Cost
    CHECK (ServiceCost > 0)
);



CREATE TABLE ServiceBooking
(
    ServiceBookingID INT IDENTITY(1,1) PRIMARY KEY,

    BookingID INT NOT NULL,

    ServiceID INT NOT NULL,

    Quantity INT NOT NULL,

    ServiceDate DATE NOT NULL,

    CONSTRAINT FK_ServiceBooking_Booking
    FOREIGN KEY (BookingID)
    REFERENCES Booking(BookingID),

    CONSTRAINT FK_ServiceBooking_Service
    FOREIGN KEY (ServiceID)
    REFERENCES Service(ServiceID),

    CONSTRAINT CHK_ServiceBooking_Quantity
    CHECK (Quantity > 0)
);


SELECT * FROM INFORMATION_SCHEMA.TABLES;