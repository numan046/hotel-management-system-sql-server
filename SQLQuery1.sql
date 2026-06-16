
-- Create the Hotel Management System database

CREATE DATABASE HotelManagementSystem;

-- Create the Hotels table to store hotel information

CREATE TABLE Hotels (
    Hotel_ID INT IDENTITY PRIMARY KEY,  -- Unique identifier for each hotel
    Hotel_Name NVARCHAR(100) NOT NULL,  -- Name of the hotel
    Hotel_Address NVARCHAR(200) NOT NULL,  -- Address of the hotel
    Hotel_Phone NVARCHAR(15) NOT NULL,  -- Contact phone number of the hotel
    Hotel_Email NVARCHAR(100) NOT NULL  -- Email address of the hotel
);

-- Create the Rooms table to store room details for each hotel

CREATE TABLE Rooms (
    Room_ID INT IDENTITY PRIMARY KEY,  -- Unique identifier for each room
    Hotel_ID INT FOREIGN KEY REFERENCES Hotels(Hotel_ID),  -- Links the room to a hotel
    Room_Type NVARCHAR(50) NOT NULL,  -- Type of room (e.g., single, double, suite)
    Room_Rate DECIMAL(10, 2) NOT NULL,  -- Cost per night for the room
    Room_Status NVARCHAR(20) NOT NULL  -- Current status of the room (e.g., available, booked)
);

-- Create the Guests table to store guest information

CREATE TABLE Guests (
    Guest_ID INT IDENTITY PRIMARY KEY,  -- Unique identifier for each guest
    Guest_Name NVARCHAR(100) NOT NULL,  -- Full name of the guest
    Guest_Address NVARCHAR(200) NOT NULL,  -- Address of the guest
    Guest_Phone NVARCHAR(15) NOT NULL,  -- Contact phone number
    Guest_Email NVARCHAR(100) NOT NULL  -- Email address of the guest
);

-- Create the Reservations table to track room bookings

CREATE TABLE Reservations (
    Reservation_ID INT IDENTITY PRIMARY KEY,  -- Unique identifier for each reservation
    Guest_ID INT FOREIGN KEY REFERENCES Guests(Guest_ID),  -- Links reservation to a guest
    Room_ID INT FOREIGN KEY REFERENCES Rooms(Room_ID),  -- Links reservation to a room
    Check_In DATE NOT NULL,  -- Check-in date
    Check_Out DATE NOT NULL,  -- Check-out date
    Reservation_Status NVARCHAR(20) NOT NULL  -- Status of the reservation (e.g., confirmed, canceled)
);

-- Create the Payments table to store payment details

CREATE TABLE Payments (
    Payment_ID INT IDENTITY PRIMARY KEY,  -- Unique identifier for each payment
    Reservation_ID INT FOREIGN KEY REFERENCES Reservations(Reservation_ID),  -- Links payment to a reservation
    Payment_Method NVARCHAR(50) NOT NULL,  -- Payment method (e.g., credit card, cash)
    Payment_Date DATE NOT NULL,  -- Date of payment
    Payment_Amount DECIMAL(10, 2) NOT NULL  -- Amount paid
);

-- Create the Services table to store additional services offered by the hotel

CREATE TABLE Services (
    Service_ID INT IDENTITY PRIMARY KEY,  -- Unique identifier for each service
    Service_Name NVARCHAR(100) NOT NULL,  -- Name of the service (e.g., spa, laundry)
    Service_Description NVARCHAR(200),  -- Description of the service
    Service_Price DECIMAL(10, 2) NOT NULL  -- Cost of the service
);

-- Create the Service_Usage table to track services used by guests

CREATE TABLE Service_Usage (
    Service_Usage_ID INT IDENTITY PRIMARY KEY,  -- Unique identifier for each service usage record
    Reservation_ID INT FOREIGN KEY REFERENCES Reservations(Reservation_ID),  -- Links service usage to a reservation
    Service_ID INT FOREIGN KEY REFERENCES Services(Service_ID),  -- Links service usage to a service
    Service_Usage_Date DATE NOT NULL  -- Date the service was used
);

-- Create roles for different staff members

CREATE ROLE ReceptionistRole;
CREATE ROLE HousekeepingRole;

-- Create an Admin user with full database control

CREATE LOGIN Admin WITH PASSWORD = '123';
CREATE USER Admin FOR LOGIN Admin;
EXEC sp_addrolemember 'db_owner', 'Admin';

-- Create a Receptionist user with assigned role

CREATE LOGIN Receptionist1 WITH PASSWORD = '123';
CREATE USER Receptionist111 FOR LOGIN Receptionist1;
EXEC sp_addrolemember 'ReceptionistRole', 'Receptionist111';

-- Create a Housekeeping user with assigned role

CREATE LOGIN Housekeeping1 WITH PASSWORD = '123';
CREATE USER housekeeping111 FOR LOGIN Housekeeping1;
EXEC sp_addrolemember 'HousekeepingRole', 'housekeeping111';

-- Grant permissions to ReceptionistRole

GRANT SELECT, INSERT, UPDATE ON Reservations TO ReceptionistRole;
GRANT SELECT, INSERT, UPDATE ON Payments TO ReceptionistRole;
GRANT SELECT, INSERT, UPDATE ON Service_Usage TO ReceptionistRole;

-- Grant permissions to HousekeepingRole

GRANT SELECT, UPDATE ON Rooms TO HousekeepingRole;

-- Query to check the role of Admin

SELECT dp.name AS PrincipalName, dr.name AS RoleName
FROM sys.database_role_members drm
JOIN sys.database_principals dp ON drm.member_principal_id = dp.principal_id
JOIN sys.database_principals dr ON drm.role_principal_id = dr.principal_id
WHERE dp.name = 'Admin';

-- Query to check the role of housekeeping user

SELECT dp.name AS PrincipalName, dr.name AS RoleName
FROM sys.database_role_members drm
JOIN sys.database_principals dp ON drm.member_principal_id = dp.principal_id
JOIN sys.database_principals dr ON drm.role_principal_id = dr.principal_id
WHERE dp.name = 'housekeeping111';

-- Query to check the role of Receptionist user

SELECT dp.name AS PrincipalName, dr.name AS RoleName
FROM sys.database_role_members drm
JOIN sys.database_principals dp ON drm.member_principal_id = dp.principal_id
JOIN sys.database_principals dr ON drm.role_principal_id = dr.principal_id
WHERE dp.name = 'Receptionist111';

-- Query to check permissions of HousekeepingRole

SELECT dp.name AS RoleName, p.permission_name AS PermissionName, p.state_desc AS PermissionState, p.class_desc AS PermissionScope, OBJECT_NAME(p.major_id) AS ObjectName
FROM sys.database_permissions p
JOIN sys.database_principals dp ON p.grantee_principal_id = dp.principal_id
WHERE dp.name = 'HousekeepingRole';

-- Query to check permissions of ReceptionistRole

SELECT dp.name AS RoleName, p.permission_name AS PermissionName, p.state_desc AS PermissionState, p.class_desc AS PermissionScope, OBJECT_NAME(p.major_id) AS ObjectName
FROM sys.database_permissions p
JOIN sys.database_principals dp ON p.grantee_principal_id = dp.principal_id
WHERE dp.name = 'ReceptionistRole';

