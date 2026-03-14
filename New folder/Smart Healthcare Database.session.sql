-- #####################################################
-- # 1. Drop Tables if they exist (for reset/testing) #
-- #####################################################

DROP TABLE IF EXISTS Billing;
DROP TABLE IF EXISTS Prescription;
DROP TABLE IF EXISTS Appointment;
DROP TABLE IF EXISTS Doctor;
DROP TABLE IF EXISTS Patient;
DROP TABLE IF EXISTS Inventory;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS Clinic;

DROP TABLE IF EXISTS RolePermission;
DROP TABLE IF EXISTS UserRole;
DROP TABLE IF EXISTS Role;
DROP TABLE IF EXISTS AppUser;

-- #####################################################
-- # 2. Table Definitions (DDL)                        #
-- #####################################################

-- 2.1 Clinic
CREATE TABLE Clinic (
    ClinicID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    Address VARCHAR(255),
    Phone VARCHAR(20)
);

-- 2.2 Department
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Description VARCHAR(255)
);

-- 2.3 Doctor
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100),
    HireDate DATE,
    DepartmentID INT,
    ClinicID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID),
    FOREIGN KEY (ClinicID) REFERENCES Clinic(ClinicID)
);

-- 2.4 Patient
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DOB DATE,
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Address VARCHAR(255)
);

-- 2.5 Appointment
CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    AppointmentDate DATETIME NOT NULL,
    Duration INT,
    Status VARCHAR(50),
    DoctorID INT,
    PatientID INT,
    ClinicID INT,
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (ClinicID) REFERENCES Clinic(ClinicID)
);

-- 2.6 Prescription
CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    MedicationName VARCHAR(100) NOT NULL,
    Dosage VARCHAR(50),
    Instructions TEXT,
    DatePrescribed DATE,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- 2.7 Inventory
CREATE TABLE Inventory (
    ItemID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Quantity INT,
    LastRestockDate DATE,
    ClinicID INT,
    FOREIGN KEY (ClinicID) REFERENCES Clinic(ClinicID)
);

-- 2.8 Billing
CREATE TABLE Billing (
    BillID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    Amount DECIMAL(10,2) NOT NULL,
    DateBilled DATE,
    PaymentStatus VARCHAR(50),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- #####################################################
-- # 3. RBAC Tables                                   #
-- #####################################################

CREATE TABLE AppUser (
    UserID INT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL
);

CREATE TABLE Role (
    RoleID INT PRIMARY KEY,
    RoleName VARCHAR(50) NOT NULL
);

CREATE TABLE UserRole (
    UserID INT,
    RoleID INT,
    PRIMARY KEY(UserID, RoleID),
    FOREIGN KEY(UserID) REFERENCES AppUser(UserID),
    FOREIGN KEY(RoleID) REFERENCES Role(RoleID)
);

CREATE TABLE RolePermission (
    RoleID INT,
    Permission VARCHAR(50),
    PRIMARY KEY(RoleID, Permission),
    FOREIGN KEY(RoleID) REFERENCES Role(RoleID)
);

-- #####################################################
-- # 4. Data Insertion (DML)                          #
-- #####################################################

-- 4.1 Departments
INSERT INTO Department (DepartmentID, Name, Description) VALUES
(1, 'Dentistry', 'Treatment and surgery of the mouth, teeth, and jaw.'),
(2, 'Internal Medicine', 'Diagnosis and treatment of diseases affecting internal organs.'),
(3, 'Pediatrics', 'Healthcare for infants, children, and adolescents.'),
(4, 'Ophthalmology', 'Diagnosis and treatment of eye diseases and disorders.'),
(5, 'Radiology & Imaging', 'Performing diagnostic imaging examinations.');

-- 4.2 Clinics
INSERT INTO Clinic (ClinicID, Name, City, Address, Phone) VALUES
(10, 'Al-Noor Central Clinic', 'Amman', 'University Street, Bldg 5', '065551234'),
(11, 'Al-Shifaa Sub-Clinic', 'Irbid', 'Al-Hasan Street, Complex 2', '027775678'),
(12, 'Al-Salam Specialty Clinic', 'Zarqa', 'Main Street, Building 9', '053339012');

-- 4.3 Doctors
INSERT INTO Doctor (DoctorID, FirstName, LastName, Phone, Email, HireDate, DepartmentID, ClinicID) VALUES
(100, 'Ahmad', 'Al-Hasan', '0791234567', 'ahmad.hassan@clinic.com', '2018-05-15', 1, 10),
(101, 'Sara', 'Al-Khaled', '0789876543', 'sara.khaled@clinic.com', '2019-11-20', 2, 10),
(102, 'Mohammad', 'Ali', '0775554433', 'mohammad.ali@clinic.com', '2020-01-10', 3, 11),
(103, 'Reem', 'Jamal', '0794443322', 'reem.jamal@clinic.com', '2021-03-01', 4, 11),
(104, 'Khalid', 'Farouq', '0781112233', 'khaled.farouk@clinic.com', '2017-09-05', 1, 12),
(105, 'Noor', 'Yousef', '0779998877', 'noor.yousef@clinic.com', '2022-07-25', 2, 12),
(106, 'Yousef', 'Omar', '0796667788', 'yousef.omar@clinic.com', '2023-01-15', 3, 10),
(107, 'Layla', 'Majed', '0781231234', 'layla.majed@clinic.com', '2020-10-10', 4, 10),
(108, 'Ali', 'Marwan', '0774321098', 'ali.marwan@clinic.com', '2019-04-01', 5, 11),
(109, 'Fatima', 'Adel', '0790909090', 'fatima.adel@clinic.com', '2023-06-01', 2, 10);

-- 4.4 Patients
INSERT INTO Patient (PatientID, FirstName, LastName, DOB, Phone, Email, Address) VALUES
(200, 'Majed', 'Salem', '1990-01-01', '0791111111', 'majed@example.com', 'Amman, Shmeisani'),
(201, 'Hana', 'Rashid', '1985-05-20', '0782222222', 'hanaa@example.com', 'Irbid, North District'),
(202, 'Samer', 'Adel', '2010-11-15', '0773333333', 'samer@example.com', 'Amman, Jubeiha'),
(203, 'Nadia', 'Amin', '1975-03-10', '0794444444', 'nadia@example.com', 'Zarqa, Commercial Center'),
(204, 'Yahya', 'Omran', '1998-08-28', '0785555555', 'yahya@example.com', 'Amman, Tlaa Al Ali'),
(205, 'Lina', 'Khalil', '2015-12-05', '0776666666', 'lina@example.com', 'Irbid, Housing Street'),
(206, 'Essa', 'Mohammad', '1980-04-12', '0797777777', 'essa@example.com', 'Amman, Sports City'),
(207, 'Buthaina', 'Tariq', '1995-09-09', '0788888888', 'buthaina@example.com', 'Zarqa, Al-Thawra Area'),
(208, 'Saeed', 'Fahad', '2005-02-14', '0779999999', 'saeed@example.com', 'Amman, Abdoun'),
(209, 'Mona', 'Kamel', '1970-07-30', '0790000000', 'mona@example.com', 'Irbid, West District'),
(210, 'Zaid', 'Ghazi', '1992-06-18', '0781234567', 'zaid@example.com', 'Amman, Downtown'),
(211, 'Taghreed', 'Yaser', '1988-11-25', '0772345678', 'taghreed@example.com', 'Zarqa, Officers Area');

-- 4.5 Appointments
INSERT INTO Appointment (AppointmentID, AppointmentDate, Duration, Status, DoctorID, PatientID, ClinicID) VALUES
(300, '2025-12-01 10:00:00', 30, 'Confirmed', 100, 200, 10),
(301, '2025-12-01 11:00:00', 45, 'Confirmed', 101, 201, 10),
(302, '2025-12-01 12:00:00', 20, 'Confirmed', 102, 202, 11),
(303, '2025-12-02 09:30:00', 60, 'Canceled', 103, 203, 11),
(304, '2025-12-02 14:00:00', 30, 'Confirmed', 104, 204, 12),
(305, '2025-12-03 15:30:00', 15, 'Confirmed', 105, 205, 12),
(306, '2025-12-04 10:00:00', 30, 'Confirmed', 106, 206, 10),
(307, '2025-12-04 11:30:00', 40, 'Confirmed', 107, 207, 10),
(308, '2025-12-05 13:00:00', 25, 'Confirmed', 108, 208, 11),
(309, '2025-12-06 09:00:00', 30, 'Confirmed', 109, 209, 10),
(310, '2025-12-06 14:30:00', 50, 'Confirmed', 100, 210, 10),
(311, '2025-12-07 16:00:00', 30, 'Confirmed', 102, 211, 11),
(312, '2025-12-08 10:30:00', 30, 'Confirmed', 104, 200, 12),
(313, '2025-12-08 11:00:00', 20, 'Confirmed', 101, 201, 10),
(314, '2025-12-09 13:00:00', 35, 'Confirmed', 103, 202, 11);

-- 4.6 Prescriptions
INSERT INTO Prescription (PrescriptionID, PatientID, DoctorID, MedicationName, Dosage, Instructions, DatePrescribed) VALUES
(400, 200, 100, 'Amoxicillin', '500mg', 'Twice daily for 7 days', '2025-12-01'),
(401, 201, 101, 'Ibuprofen', '400mg', 'As needed for pain', '2025-12-01'),
(402, 202, 102, 'Paracetamol Syrup', '5ml', 'Three times daily', '2025-12-01'),
(403, 203, 103, 'Eye Drops', '1 drop', 'Twice daily in each eye', '2025-12-02'),
(404, 204, 104, 'Antiseptic Mouthwash', '15ml', 'Once daily before bed', '2025-12-02'),
(405, 205, 105, 'Vitamin D', '1000 IU', 'Once daily with food', '2025-12-03'),
(406, 206, 106, 'Cough Syrup', '10ml', 'Three times daily after meals', '2025-12-04'),
(407, 207, 107, 'Laxative', 'One tablet', 'As needed', '2025-12-04'),
(408, 208, 108, 'Antihistamine', 'One tablet', 'Once before sleep', '2025-12-05'),
(409, 209, 109, 'Antibiotic Z', '250mg', 'Twice daily', '2025-12-06');

-- 4.7 Inventory
INSERT INTO Inventory (ItemID, Name, Quantity, LastRestockDate, ClinicID) VALUES
(500, 'Medical Gloves', 500, '2025-11-20', 10),
(501, 'Surgical Masks', 1000, '2025-11-20', 10),
(502, 'Dental Tools Kit', 50, '2025-11-25', 12),
(503, 'Alcohol Sanitizer', 250, '2025-11-28', 11),
(504, 'Glucose Strips', 100, '2025-11-15', 10),
(505, 'Cotton Swabs', 300, '2025-11-20', 12);

-- 4.8 Billing
INSERT INTO Billing (BillID, PatientID, DoctorID, Amount, DateBilled, PaymentStatus) VALUES
(600, 200, 100, 50.00, '2025-12-01', 'Paid'),
(601, 201, 101, 75.50, '2025-12-01', 'Paid'),
(602, 202, 102, 40.00, '2025-12-01', 'Paid'),
(603, 204, 104, 65.00, '2025-12-02', 'Pending'),
(604, 205, 105, 30.00, '2025-12-03', 'Paid'),
(605, 206, 106, 50.00, '2025-12-04', 'Paid'),
(606, 207, 107, 80.00, '2025-12-04', 'Pending'),
(607, 210, 100, 50.00, '2025-12-06', 'Paid');

-- 4.9 RBAC Example Data
INSERT INTO AppUser (UserID, Username, PasswordHash) VALUES
(1, 'admin', 'hash1'),
(2, 'doctor1', 'hash2'),
(3, 'patient1', 'hash3');

INSERT INTO Role (RoleID, RoleName) VALUES
(1, 'Admin'),
(2, 'Doctor'),
(3, 'Patient');

INSERT INTO UserRole (UserID, RoleID) VALUES
(1,1),
(2,2),
(3,3);

INSERT INTO RolePermission (RoleID, Permission) VALUES
(1,'ManageClinic'),
(1,'ManageUsers'),
(2,'ViewPatients'),
(2,'AddPrescription'),
(3,'ViewOwnRecords');

-- #####################################################
-- # 5. Sample Queries                                 #
-- #####################################################

-- List all user roles
SELECT U.UserID, U.Username, R.RoleName
FROM AppUser U
JOIN UserRole UR ON U.UserID = UR.UserID
JOIN Role R ON UR.RoleID = R.RoleID;

-- List all role permissions
SELECT R.RoleName, RP.Permission
FROM Role R
JOIN RolePermission RP ON R.RoleID = RP.RoleID;
