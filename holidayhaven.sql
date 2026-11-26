-- HolidayHaven travel management database
-- Schema, constraints and sample data (MySQL 8)

CREATE DATABASE IF NOT EXISTS HolidayHaven;
USE HolidayHaven;

CREATE TABLE Customer 
(
    	customerID 		INT,
    	fName 			VARCHAR(50) NOT NULL,
    	lName 			VARCHAR(50) NOT NULL,
    	whatsAppNumber 		VARCHAR(15) NOT NULL,
    	eMail 			VARCHAR(50),
    	address 			VARCHAR(100) NOT NULL,
      CONSTRAINT c_cid_pk PRIMARY KEY (customerID)
);

INSERT INTO Customer (customerID, fName, lName, whatsAppNumber, eMail, address) 
VALUES
(201, 'John', 'Doe', '+14155550100', 'john.doe@gmail.com', '123 Elm Street, NY, USA'),
(202, 'Jane', 'Smith', '+442079460958', 'jane.smith@yahoo.co.uk', '45 High Street, London, UK'),
(203, 'Aravinda', 'Perera', '+94771234567', 'aravinda@gmail.com', '15 School Lane, Nugegoda'),
(204, 'Seetha', 'Anbalagan', '+94719876543', 'seetha.a@yahoo.com', '88 Park Road, Colombo 5'),
(205, 'Michael', 'Schmidt', '+4930123456', 'm.schmidt@outlook.com', '10 Berlin Wall, Germany'),
(206, 'Yuki', 'Tanaka', '+819012345678', 'yuki.t@tokyo.jp', '5 Shibuya Crossing, Tokyo'),
(207, 'Mahesh', 'Babu', '+94765551234', 'mahesh.b@gmail.com', '9, 2nd Cross Road, Batticaloa'),
(208, 'Sarah', 'Connor', '+13105550199', 'sarah.c@la.us', '99 Sunset Boulevard, LA, USA'),
(209, 'Roshan', 'Mahanama', '+94701112223', 'roshan.m@yahoo.com', '22 Main Street, Kurunegala'),
(210, 'Pierre', 'Dupont', '+33123456789', 'pierre.d@paris.fr', '7 Eiffel Tower Rd, Paris'),
(211, 'Emily', 'Blunt', '+447700900077', 'emily.b@yahoo.co.uk', '10 Downing St, London, UK'),
(212, 'Priya', 'Jeyakumar', '+94777888999', 'priya.j@cricket.lk', '100 Beach Road, Jaffna'),
(213, 'Tom', 'Hanks', '+12135550100', 'tom.hanks@hollywood.com', '1 Beverly Hills, LA'),
(214, 'Virat', 'Kohli', '+919876543210', 'virat.k@bcci.in', '10, Coastal Road, Mumbai, India'),
(215, 'Aiden', 'Fernando', '+94775556666', 'aiden.f@outlook.com', '55, Main Street, Colombo 7')
;

CREATE TABLE ResidentC 
( 
    	customerID 		INT, 
   	NICNo 			VARCHAR(15) UNIQUE NOT NULL, 
    	NICIssueDate 		DATE, 
    	CONSTRAINT rc_cid_pk PRIMARY KEY (customerID),
    	CONSTRAINT rc_cid_fk FOREIGN KEY (customerID) REFERENCES Customer(customerID) 
); 

INSERT INTO ResidentC (customerID, NICNo, NICIssueDate) 
VALUES
(203, '199012345V', '2010-05-20'), 
(204, '198567890V', '2005-08-15'),
(207, '200055544433', '2018-01-10'), 
(209, '197511122V', '1995-11-30'),
(212, '196944455V', '1989-06-30'), 
(215, '197022233V', '1990-01-01');


CREATE TABLE InternationalC 
( 
	customerID 			INT, 
	passportNo 			VARCHAR(10) UNIQUE NOT NULL, 
	passportIssueDate 		DATE, 
	passportExpiryDate 		DATE NOT NULL, 
	countryIssued 			VARCHAR(20), 
	CONSTRAINT ic_cid_pk PRIMARY KEY (customerID),
	CONSTRAINT ic_cid_fk FOREIGN KEY (customerID) REFERENCES Customer(customerID) 
);

INSERT INTO InternationalC (customerID, passportNo, passportIssueDate, passportExpiryDate, countryIssued) 
VALUES
(201, 'US1234567', NULL, '2028-02-03', 'USA'),
(202, 'GB1234567', '2019-01-01', '2029-01-01', 'UK'), 
(205, 'DE9876543', '2020-06-15', '2030-06-15', 'Germany'),
(206, 'JP5556667', '2021-09-10', '2031-09-10', 'Japan'), 
(208, 'US1122334', '2018-07-04', '2028-07-04', 'USA'),
(210, 'FR9988776', '2022-02-20', '2032-02-20', 'France'), 
(211, 'UK9988112', '2021-05-05', '2031-05-05', 'UK'),
(213, 'US8885551', '2023-01-01', '2033-01-01', 'USA'), 
(214, 'IN7774441', NULL, '2032-10-10', 'India');

CREATE TABLE Traveller 
(
	travellerID 		INT, 
	travellerFullName 	VARCHAR(100) NOT NULL, 
	nationality 		VARCHAR(30) NOT NULL, 
	dateOfBirth 		DATE NOT NULL,
	CONSTRAINT t_tid_pk PRIMARY KEY (travellerID)
); 

INSERT INTO Traveller (travellerID, travellerFullName, nationality, dateOfBirth) 
VALUES
(501, 'John Blunt Doe', 'American', '1980-01-01'),
(502, 'Jane Eyre Doe', 'American', '1982-05-15'),
(503, 'Charlotte Mitchie Doe', 'American', '2006-09-19'),
(504, 'Elle Evans Doe', 'American', '2008-11-08'),
(505, 'Blair Rosie Doe', 'American', '2014-10-05'),
(506, 'Claire Daisy Doe', 'American', '2014-10-05'),
(507, 'Priya Jeyakumar', 'Sri Lankan', '1990-09-14'),
(508, 'Vikram Jeyakumar', 'Sri Lankan', '2010-08-27'),
(509, 'Hans Mueller', 'German', '1975-10-10'),
(510, 'Greta Mueller', 'German', '1978-02-28'),
(511, 'Kenji Sato', 'Japanese', '1995-07-07'),
(512, 'Emily Cadault', 'French', '1988-11-11'),
(513, 'Pierre Cadault', 'French', '1985-12-25'),
(514, 'Dumas Cadault', 'French', '1978-10-15'),
(515, 'Marie-Claire Cadault', 'French', '2008-08-28'),
(516, 'Valérie Cadault', 'French', '2009-02-05'),
(517, 'Amélie Cadault', 'French', '2012-12-03'),
(518, 'Alexandre Cadault', 'French', '2020-01-14'),
(519, 'Tom Hardy', 'British', '1980-09-15'),
(520, 'Kumara Sangakkara', 'Sri Lankan', '1977-10-27');

CREATE TABLE ResidentT 
( 
	travellerID 		INT, 
	NICNo 			VARCHAR(15) UNIQUE NOT NULL, 
	NICIssueDate 		DATE, 
	CONSTRAINT rt_tid_pk PRIMARY KEY (travellerID),
	CONSTRAINT rt_tid_fk FOREIGN KEY (travellerID) REFERENCES Traveller(travellerID) 
); 

INSERT INTO ResidentT (travellerID, NICNo, NICIssueDate) 
VALUES
(507, '901234895V', '2010-05-20'),  
(520, '771123423V', NULL);

CREATE TABLE InternationalT 
( 
	travellerID 		INT, 
	passportNo 		VARCHAR(10) UNIQUE NOT NULL, 
	passportIssueDate 	DATE, 
	passportExpiryDate 	DATE NOT NULL, 
	countryIssued 	VARCHAR(20), 
	CONSTRAINT it_tid_pk PRIMARY KEY (travellerID),
	CONSTRAINT it_tid_fk FOREIGN KEY (travellerID) REFERENCES Traveller(travellerID) 
);

INSERT INTO InternationalT (travellerID, passportNo, passportIssueDate, passportExpiryDate, countryIssued) 
VALUES
(501, 'US1230001', '2020-01-01', '2030-01-01', 'USA'), 
(502, 'US1230002', '2018-01-01', '2028-01-01', 'USA'),
(503, 'US1230003', NULL, '2031-02-01', 'USA'),
(504, 'US1230004', NULL, '2031-02-01', 'USA'),
(505, 'US1230005', NULL, '2031-02-01', 'USA'),
(506, 'US1230006', NULL, '2031-02-01', 'USA'),
(509, 'GE5550001', '2019-05-05', '2029-05-05', 'Germany'), 
(510, 'GE5550002', '2019-05-05', '2029-05-05', 'Germany'), 
(511, 'JP4440001', '2018-05-02', '2028-05-02', 'Japan'),
(512, 'FR8880001', '2023-08-03', '2033-08-03', 'France'),
(513, 'FR8880002', '2023-08-03', '2033-08-03', 'France'),
(514, 'FR8880003', '2023-08-03', '2033-08-03', 'France'),
(515, 'FR8880004', NULL, '2036-07-02', 'France'),
(516, 'FR8880005', NULL, '2036-07-02', 'France'),
(517, 'FR8880006', NULL, '2036-07-02', 'France'),
(518, 'FR8880007', NULL, '2036-07-02', 'France'),
(519, 'UK6660001', '2021-02-01', '2031-02-01', 'UK');

CREATE TABLE Staff 
( 
	staffID 			INT, 
	fName 			VARCHAR(50) NOT NULL,
	lName 			VARCHAR(50) NOT NULL, 
	companyEmail 		VARCHAR(50) UNIQUE NOT NULL, 
	personalEmail 		VARCHAR(50), 
	address 			VARCHAR(100) NOT NULL,
	CONSTRAINT s_sid_pk PRIMARY KEY (staffID)
); 

INSERT INTO Staff (staffID, fName, lName, companyEmail, personalEmail, address) 
VALUES
(101, 'Arun', 'Ranganathan', 'arun.r@holidayhaven.lk', 'arun99@gmail.com', '10 Galle Road, Colombo 6'),
(102, 'Nimal', 'Silva', 'nimal.s@holidayhaven.lk', 'nimal.silva@yahoo.com', '45 Kandy Road, Kandy'),
(103, 'Sunil', 'Fernando', 'sunil.f@holidayhaven.lk', NULL, '12 Beach Road, Negombo'),
(104, 'Kavitha', 'Venkatesan', 'kavitha.v@holidayhaven.lk', 'kavitha.v@hotmail.com', '89 Flower Road, Colombo 7'),
(105, 'Chathura', 'De Silva', 'chathura.d@holidayhaven.lk', 'chat.ds@gmail.com', '22 School Lane, Kandy'),
(106, 'John', 'Fedric', 'john.f@holidayhaven.lk', 'john.f14@yahoo.com', '55 Main Street, Galle'),
(107, 'Dilani', 'Gamage', 'dilani.g@holidayhaven.lk', 'dilani.g@gmail.com', '33 Temple Road, Matara'),
(108, 'Saman', 'Ekanayake', 'saman.e@holidayhaven.lk', 'sam.eka@yahoo.com', '77 Hill Street, Nuwara Eliya'),
(109, 'Priya', 'Balasubramaniam', 'priya.b@holidayhaven.lk', NULL, '101 Sea Street, Trincomalee'),
(110, 'Madhav', 'Arumugam', 'madhav.a@holidayhaven.lk', 'madhav.a@gmail.com', '5 Station Road, Jaffna'),
(111, 'Amara', 'Weerasinghe', 'amara.w@holidayhaven.lk', 'amara.w@gmail.com', '12 Circular Road, Galle'),
(112, 'Nuwan', 'Pradeep', 'nuwan.p@holidayhaven.lk', NULL, '88 Main Street, Kurunegala'),
(113, 'Ishara', 'Madushan', 'ishara.m@holidayhaven.lk', 'ishara.m@yahoo.com', '45 Park Road, Colombo 8'),
(114, 'Tharindu', 'Lakshan', 'tharindu.l@holidayhaven.lk', NULL, '23 Lake Road, Anuradhapura'),
(115, 'Peter', 'Marcus', 'peter.m@holidayhaven.lk', 'peter576@hotmail.com', '10 Temple Road, Kandy');

CREATE TABLE TravelAgent 
( 
	staffID 			INT, 
	agentRating 		INT NOT NULL, 
	bookingQuota 		INT NOT NULL, 
	officeExtension 		INT UNIQUE NOT NULL, 
	CONSTRAINT ta_sid_pk PRIMARY KEY (staffID),
	CONSTRAINT ta_sid_fk FOREIGN KEY (staffID) REFERENCES Staff(staffID) 
); 

INSERT INTO TravelAgent (staffID, agentRating, bookingQuota, officeExtension) 
VALUES
(101, 5, 50, 4001), 
(104, 4, 40, 4002), 
(107, 5, 60, 4003), 
(111, 3, 30, 4004), 
(113, 4, 45, 4005);

CREATE TABLE TourGuide 
( 
	staffID 				INT, 
	guideLicenseID 			VARCHAR(15) UNIQUE NOT NULL, 
	guideLicenseValidity 		VARCHAR(10) NOT NULL, 
	availabilityStatus 		VARCHAR(12) NOT NULL CHECK (availabilityStatus IN ('Available', 'Unavailable', 'In Service')), 
	CONSTRAINT tg_sid_pk PRIMARY KEY (staffID),
	CONSTRAINT tg_sid_fk FOREIGN KEY (staffID) REFERENCES Staff(staffID)
); 
INSERT INTO TourGuide (staffID, guideLicenseID, guideLicenseValidity, availabilityStatus) 
VALUES
(101, 'TG-2022-001', '2027-12-31', 'Available'),
(102, 'TG-2023-002', '2028-12-31', 'Available'),
(106, 'TG-2024-003', '2029-06-30', 'In Service'),
(108, 'TG-2022-004', '2027-01-01', 'Available'),
(109, 'TG-2021-005', '2026-05-20', 'Unavailable'),
(115, 'TG-2023-006', '2028-10-10', 'Available');

CREATE TABLE Driver 
( 
	staffID 					INT, 
	driverLicenseNo 				INT UNIQUE NOT NULL, 
	driverLicenseValidity 			VARCHAR(10) NOT NULL, 
	driverLicenseType 			VARCHAR(20), 
	availabilityStatus 			VARCHAR(12) NOT NULL CHECK (availabilityStatus IN ('Available', 'Unavailable', 'In Service')), 
	CONSTRAINT d_sid_pk PRIMARY KEY (staffID),
	CONSTRAINT d_sid_fk FOREIGN KEY (staffID) REFERENCES Staff(staffID)
);

INSERT INTO Driver (staffID, driverLicenseNo, driverLicenseValidity, driverLicenseType, availabilityStatus) 
VALUES
(103, 987654321, '2028-10-10', 'Heavy Vehicle', 'Available'),
(106, 876543210, '2027-05-15', 'Light Vehicle', 'In Service'),
(110, 765432109, '2029-01-01', 'Heavy Vehicle', 'Available'),
(112, 654321098, '2026-11-20', 'Light Vehicle', 'Unavailable'),
(114, 543210987, '2028-04-04', 'Heavy Vehicle', 'Available');

CREATE TABLE Booking 
( 
	bookingID 			INT, 
	dateOfBooking 			DATE NOT NULL, 
	travelStartDate 			DATE NOT NULL, 
	travelEndDate 			DATE NOT NULL, 
	noOfTravellers 			INT NOT NULL, 
	specialRequest 			VARCHAR(100), 
	preferredTourGuideLanguage 	VARCHAR(20), 
	bookingStatus 			VARCHAR(15) NOT NULL CHECK (bookingStatus IN ('Booked', 'Confirmed', 'In Progress', 'Completed')), 
	customerID 			INT NOT NULL, 
	travelAgentStaffID 		INT NOT NULL, 
	tourGuideStaffID 		INT NOT NULL, 
	guideAssignedDate 		DATE, 
	CONSTRAINT b_bid_pk PRIMARY KEY (bookingID),
	CONSTRAINT b_cid_fk FOREIGN KEY (customerID) REFERENCES Customer(customerID), 
	CONSTRAINT b_tasid_fk FOREIGN KEY (travelAgentStaffID) REFERENCES TravelAgent(staffID), 
	CONSTRAINT b_tgsid_fk FOREIGN KEY (tourGuideStaffID) REFERENCES TourGuide(staffID)
); 

INSERT INTO Booking (bookingID, dateOfBooking, travelStartDate, travelEndDate, noOfTravellers, specialRequest, preferredTourGuideLanguage, bookingStatus, customerID, travelAgentStaffID, tourGuideStaffID, guideAssignedDate) 
VALUES
(1001, '2025-01-05', '2025-02-15', '2025-02-20', 2, 'Quiet Room', 'English', 'Completed', 208, 111, 108, '2025-01-28'),
(1002, '2025-01-10', '2025-02-01', '2025-02-08', 3, NULL, 'German', 'Booked', 209, 113, 102, NULL),
(1003, '2025-02-01', '2025-02-17', '2025-02-20', 2, 'Extra bed', 'English', 'Completed', 201, 107, 115, '2025-02-02'),
(1004, '2025-03-01', '2025-04-20', '2025-04-24', 4, 'Sea View', 'English', 'Completed', 201, 104, 108, NULL),
(1005, '2025-03-10', '2025-10-20', '2025-10-30', 2, 'Vegetarian Meals', 'Tamil', 'Completed', 212, 111, 106, NULL),
(1006, '2025-04-01', '2025-06-01', '2025-06-07', 2, 'Late Checkout', 'Japanese', 'Booked', 206, 113, 102, NULL),
(1007, '2025-04-12', '2025-05-01', '2025-05-01', 4, NULL, 'English', 'Completed', 209, 113, 109, '2025-04-17'),
(1008, '2025-06-11', '2025-07-15', '2025-07-17', 2, NULL, 'French', 'Completed', 210, 107, 115, '2025-06-20'),
(1009, '2025-07-01', '2025-10-01', '2025-10-06', 3, 'No Peanuts', 'English', 'Confirmed', 208, 107, 115, '2025-09-15'),
(1010, '2025-08-28', '2025-11-01', '2025-11-05', 1, 'Wheelchair', 'German', 'Completed', 205, 104, 108, '2025-10-25'),
(1011, '2025-09-30', '2025-11-07', '2025-11-14', 4, 'Birthday', 'German', 'Completed', 205, 101, 109, '2025-10-14'),
(1012, '2025-10-08', '2025-11-10', '2025-11-15', 3, NULL, 'French', 'Completed', 210, 104, 102, '2025-10-20'),
(1013, '2025-10-12', '2025-11-01', '2025-11-07', 1, 'No heights', 'English', 'Completed', 202, 111, 109, '2025-10-15'),
(1014, '2025-10-16', '2025-11-03', '2025-11-08', 1, 'No gluten', 'English', 'Completed', 202, 113, 101, '2025-10-18'),
(1015, '2025-10-17', '2025-11-07', '2025-11-17', 3, 'Shrimp Allergy', 'English', 'Completed', 202, 104, 108, '2025-10-20'),
(1016, '2025-10-20', '2025-11-11', '2025-11-14', 1, 'Extra pillow', 'English', 'Completed', 202, 111, 115, '2025-10-25'),
(1017, '2025-11-01', '2025-11-20', '2025-11-24', 4, NULL, 'English', 'Completed', 203, 113, 106, '2025-11-05'),
(1018, '2025-10-25', '2025-11-11', '2025-11-15', 1, NULL, 'Japanese', 'Completed', 206, 113, 101, '2025-11-03'),
(1019, '2025-11-15', '2025-12-13', '2025-12-20', 8, 'Vegan', 'English', 'Booked', 203, 101, 109, NULL),
(1020, '2025-11-20', '2025-12-10', '2025-12-10', 1, NULL, 'German', 'Confirmed', 209, 104, 115, NULL),
(1021, '2025-11-15', '2025-12-02', '2025-12-05', 3, NULL, 'English', 'Confirmed', 202, 107, 106, '2025-11-26'),
(1022, '2025-11-18', '2025-12-06', '2025-12-11', 6, 'Lactose allergy', 'English', 'Confirmed', 201, 101, 106, '2025-11-27'),
(1023, '2025-11-15', '2025-12-03', '2025-12-09', 4, 'Baby Cot', 'English', 'Confirmed', 204, 111, 102, '2025-11-30'),
(1024, '2025-11-28', '2025-12-17', '2025-12-20', 7, 'Extra leg space', 'French', 'Booked', 210, 113, 115, NULL),
(1025, '2025-11-30', '2025-12-20', '2025-12-22', 1, NULL, 'English', 'Booked', 207, 107, 109, NULL);

CREATE TABLE Package 
( 
	packageID 		INT, 
	category 		VARCHAR(15) NOT NULL, 
	name 			VARCHAR(20) NOT NULL, 
	duration			VARCHAR(20) NOT NULL, 
	price 			DECIMAL(8, 2) NOT NULL, 
	itinerary 		VARCHAR(150),
	CONSTRAINT pg_pgid_pk PRIMARY KEY (packageID)
);

INSERT INTO Package (packageID, category, name, duration, price, itinerary) 
VALUES
(1, 'Cultural', 'Heritage Tour', '5 Days', 50000.00, 'Kandy -> Sigiriya -> Anuradhapura'),
(2, 'Adventure', 'Hill Country Hike', '3 Days', 35000.00, 'Ella -> Haputale -> Horton Plains'),
(3, 'Leisure', 'South Coast Relax', '7 Days', 80000.00, 'Galle -> Mirissa -> Tangalle'),
(4, 'Wildlife', 'Safari Special', '4 Days', 45000.00, 'Yala -> Udawalawe -> Bundala'),
(5, 'Luxury', 'Honeymoon Bliss', '6 Days', 150000.00, 'Nuwara Eliya -> Ella -> Bentota'),
(6, 'Cultural', 'Ancient Cities', '4 Days', 40000.00, 'Polonnaruwa -> Dambulla'),
(7, 'Adventure', 'River Rafting', '2 Days', 20000.00, 'Kitulgala -> Adam’s Peak'),
(8, 'City', 'Colombo City Tour', '1 Day', 5000.00, 'Museum -> Lotus Tower -> Galle Face'),
(9, 'Leisure', 'East Coast Vibes', '5 Days', 60000.00, 'Trincomalee -> Pasikudah'),
(10, 'Wellness', 'Ayurveda Retreat', '10 Days', 200000.00, 'Anuradhapura Resort'),
(11, 'Eco', 'Rainforest Walk', '3 Days', 30000.00, 'Sinharaja -> Deniyaya'),
(12, 'Pilgrimage', 'Pilgrim Tour', '2 Days', 15000.00, 'Kandy -> Mahiyanganaya');


CREATE TABLE Payment 
( 
	paymentID 		INT, 
	paymentMethod 		VARCHAR(4) NOT NULL CHECK (paymentMethod IN ('Card', 'Bank')), 
	paymentType 		VARCHAR(7) NOT NULL CHECK (paymentType IN ('Advance', 'Final')), 
	amount 			DECIMAL(8, 2) NOT NULL, 
	paymentDate 		DATE NOT NULL, 
	bookingID 		INT NOT NULL, 
	CONSTRAINT py_pyid_pk PRIMARY KEY (paymentID),
	CONSTRAINT py_bid_fk FOREIGN KEY (bookingID) REFERENCES Booking(bookingID)
);

INSERT INTO Payment (paymentID, paymentMethod, paymentType, amount, paymentDate, bookingID) 
VALUES
(1, 'Card', 'Advance', 10000.00, '2025-01-05', 1001), (2, 'Card', 'Final', 40000.00, '2025-01-30', 1001),
(3, 'Bank', 'Advance', 15000.00, '2025-01-10', 1002), (4, 'Card', 'Advance', 10000.00, '2025-02-01', 1003),
(5, 'Card', 'Final', 10000.00, '2025-02-02', 1003), (6, 'Card', 'Advance', 10000.00, '2025-03-01', 1004),
(7, 'Card', 'Final', 25000.00, '2025-04-01', 1004), (8, 'Bank', 'Advance', 20000.00, '2025-03-10', 1005),
(9, 'Bank', 'Final', 30000.00, '2025-10-01', 1005), (10, 'Card', 'Advance', 25000.00, '2025-04-01', 1006),
(11, 'Bank', 'Advance', 5000.00, '2025-04-12', 1007), (12, 'Bank', 'Final', 5000.00, '2025-04-15', 1007),
(13, 'Card', 'Advance', 5000.00, '2025-06-11', 1008), (14, 'Card', 'Final', 15000.00, '2025-07-01', 1008),
(15, 'Card', 'Advance', 20000.00, '2025-07-01', 1009), (16, 'Card', 'Advance', 10000.00, '2025-08-28', 1010),
(17, 'Card', 'Final', 35000.00, '2025-10-15', 1010), (18, 'Card', 'Advance', 10000.00, '2025-09-30', 1011),
(19, 'Card', 'Final', 20000.00, '2025-10-20', 1011), (20, 'Bank', 'Advance', 12000.00, '2025-10-08', 1012),
(21, 'Bank', 'Final', 38000.00, '2025-10-25', 1012), (22, 'Card', 'Advance', 50000.00, '2025-10-12', 1013),
(23, 'Card', 'Final', 100000.00, '2025-10-15', 1013), (24, 'Card', 'Advance', 15000.00, '2025-10-16', 1014),
(25, 'Card', 'Final', 45000.00, '2025-10-18', 1014), (26, 'Card', 'Advance', 40000.00, '2025-10-17', 1015),
(27, 'Card', 'Final', 160000.00, '2025-10-22', 1015), (28, 'Card', 'Advance', 10000.00, '2025-10-20', 1016),
(29, 'Card', 'Final', 25000.00, '2025-10-25', 1016), (30, 'Card', 'Advance', 20000.00, '2025-11-01', 1017),
(31, 'Card', 'Final', 25000.00, '2025-11-05', 1017), (32, 'Bank', 'Advance', 10000.00, '2025-10-25', 1018),
(33, 'Bank', 'Final', 30000.00, '2025-10-25', 1018), (34, 'Card', 'Advance', 25000.00, '2025-11-15', 1019),
(35, 'Bank', 'Advance', 10000.00, '2025-11-20', 1020), (36, 'Card', 'Advance', 25000.00, '2025-11-15', 1021),
(37, 'Bank', 'Advance', 15000.00, '2025-11-18', 1022), (38, 'Card', 'Advance', 20000.00, '2025-11-15', 1023),
(39, 'Bank', 'Advance', 30000.00, '2025-11-28', 1024), (40, 'Card', 'Advance', 10000.00, '2025-11-30', 1025);

CREATE TABLE Vehicle 
( 
	vehicleRegID 		VARCHAR(10), 
	vehicleType 		VARCHAR(15) NOT NULL, 
	seatingCapacity 		INT NOT NULL, 
	availabilityStatus 	VARCHAR(12) NOT NULL CHECK (availabilityStatus IN ('Available', 'Unavailable', 'In Service')), 
	driverStaffID 		INT NOT NULL, 
	CONSTRAINT v_vrgid_pk PRIMARY KEY (vehicleRegID),
	CONSTRAINT v_dsid_fk FOREIGN KEY (driverStaffID) REFERENCES Driver(staffID)
);

INSERT INTO Vehicle (vehicleRegID, vehicleType, seatingCapacity, availabilityStatus, driverStaffID) 
VALUES
('WP-NA-1234', 'Car', 4, 'Available', 103),
('WP-NB-5678', 'Van', 10, 'In Service', 106),
('CP-CA-9012', 'Bus', 40, 'Available', 110),
('SP-CB-3456', 'Mini Bus', 20, 'Available', 103),
('WP-CC-7890', 'Car', 4, 'Unavailable', 106),
('NW-CD-1122', 'SUV', 7, 'In Service', 110),
('WP-CE-3344', 'Van', 12, 'Available', 112),
('SG-CF-5566', 'Bus', 50, 'Available', 114),
('WP-CG-7788', 'Luxury Coach', 45, 'Unavailable', 110),
('CP-CH-9900', 'Car', 4, 'Available', 112),
('WP-JA-1111', 'Jeep', 6, 'Available', 103),
('WP-KA-2222', 'Van', 15, 'Available', 106);


CREATE TABLE LanguageProficiency 
( 
	languageID 		INT, 
	languageName 		VARCHAR(15) UNIQUE NOT NULL,
	CONSTRAINT lp_lid_pk PRIMARY KEY (languageID)
);

INSERT INTO LanguageProficiency (languageID, languageName) VALUES
(1, 'English'),
(2, 'French'),
(3, 'German'),
(4, 'Japanese'),
(5, 'Chinese'),
(6, 'Russian'),
(7, 'Hindi'),
(8, 'Arabic'),
(9, 'Spanish'),
(10, 'Tamil'),
(11, 'Sinhala');

CREATE TABLE Booking_Package_Inclusion 
( 
	bookingID 		INT, 
	packageID 		INT, 
	CONSTRAINT bpi_bid_pgid_pk PRIMARY KEY (bookingID, packageID), 
	CONSTRAINT bpi_bid_fk FOREIGN KEY (bookingID) REFERENCES Booking(bookingID), 
	CONSTRAINT bpi_pgid_fk FOREIGN KEY (packageID) REFERENCES Package(packageID) 
);

INSERT INTO Booking_Package_Inclusion (bookingID, packageID) 
VALUES
(1001, 1), (1002, 3), (1003, 2), (1004, 4), (1005, 10),(1006, 5), (1007, 8), (1008, 7),
(1009, 1), (1010, 6), (1011, 3), (1012, 1), (1013, 5), (1014, 9), (1015, 10),(1016, 2),
(1017, 4), (1018, 6), (1019, 3), (1020, 8), (1021, 2), (1022, 1), (1023, 5), (1024, 11),
(1025, 12);

CREATE TABLE Booking_Vehicle_Assignment 
( 
	bookingID 		INT, 
	vehicleRegID 		VARCHAR(10), 
	pickupLocation 		VARCHAR(50) NOT NULL, 
	assignedDate 		DATE, 
	CONSTRAINT bva_bid_vrgid_pk PRIMARY KEY (bookingID, vehicleRegID), 
	CONSTRAINT bva_bid_fk FOREIGN KEY (bookingID) REFERENCES Booking(bookingID), 
	CONSTRAINT bva_vrgid_fk FOREIGN KEY (vehicleRegID) REFERENCES Vehicle(vehicleRegID) 
);

INSERT INTO Booking_Vehicle_Assignment (bookingID, vehicleRegID, pickupLocation, assignedDate) 
VALUES
(1001, 'WP-NA-1234', 'Airport', '2025-02-15'),(1002, 'WP-NB-5678', 'Airport', '2025-02-01'),
(1003, 'CP-CH-9900', 'Kandy Hotel', '2025-02-17'),(1004, 'NW-CD-1122', 'Negombo', '2025-04-20'),
(1005, 'WP-NA-1234', 'Colombo Hotel', '2025-10-20'),(1006, 'SP-CB-3456', 'Colombo', '2025-06-01'),
(1007, 'WP-NB-5678', 'Negombo', '2025-05-01'),(1008, 'CP-CA-9012', 'Kandy Station', '2025-07-15'),
(1009, 'SP-CB-3456', 'Galle Fort', '2025-10-01'),(1010, 'WP-CC-7890', 'Airport', '2025-11-01'),
(1011, 'NW-CD-1122', 'Airport', '2025-11-07'),(1012, 'WP-CE-3344', 'Colombo', '2025-11-10'),
(1013, 'SG-CF-5566', 'Airport', '2025-11-01'),(1014, 'WP-CG-7788', 'Airport', '2025-11-03'),
(1015, 'CP-CH-9900', 'Kandy', '2025-11-07'),(1016, 'WP-JA-1111', 'Airport', '2025-11-11'),
(1017, 'WP-KA-2222', 'Negombo', '2025-11-20'),(1018, 'WP-NA-1234', 'Airport', '2025-11-11'),
(1019, 'WP-NB-5678', 'Galle', '2025-12-13'),(1020, 'CP-CA-9012', 'Kandy', '2025-12-10'),
(1021, 'SP-CB-3456', 'Airport', '2025-12-02'),(1022, 'WP-KA-2222', 'Airport', '2025-12-06'), 
(1023, 'NW-CD-1122', 'Colombo', '2025-12-03'),(1024, 'WP-CE-3344', 'Airport', '2025-12-17'),
(1025, 'SG-CF-5566', 'Airport', '2025-12-20');


CREATE TABLE Booking_Traveller_Record 
( 
	bookingID 		INT, 
	travellerID 		INT, 
	CONSTRAINT btr_bid_tid_pk PRIMARY KEY (bookingID, travellerID), 
	CONSTRAINT btr_bid_fk FOREIGN KEY (bookingID) REFERENCES Booking(bookingID), 
	CONSTRAINT btr_tid_fk FOREIGN KEY (travellerID) REFERENCES Traveller(travellerID) 
);

INSERT INTO Booking_Traveller_Record (bookingID, travellerID) 
VALUES
(1001, 501), (1001, 502), (1002, 513), (1002, 512), (1002, 503),
(1003, 509), (1003, 510),
(1004, 507), (1004, 508), (1004, 506), (1004, 505),
(1005, 511), (1005, 514),
(1006, 502), (1006, 503),
(1007, 507), (1007, 508), (1007, 519), (1007, 520),
(1008, 510), (1008, 509),
(1009, 519), (1009, 520), (1009, 501),
(1010, 509),
(1011, 509), (1011, 510), (1011, 511), (1011, 512),
(1012, 513), (1012, 514), (1012, 515),
(1013, 502),
(1014, 502),
(1015, 502), (1015, 503), (1015, 504),
(1016, 502),
(1017, 507), (1017, 508), (1017, 519), (1017, 520),
(1018, 511),
(1019, 507), (1019, 508), (1019, 501), (1019, 502), (1019, 503), (1019, 504), (1019, 505), (1019, 506),
(1020, 509),
(1021, 502), (1021, 503), (1021, 504),
(1022, 501), (1022, 502), (1022, 503), (1022, 504), (1022, 505), (1022, 506),
(1023, 507), (1023, 508), (1023, 519), (1023, 520),
(1024, 513), (1024, 514), (1024, 515), (1024, 516), (1024, 517), (1024, 518), (1024, 512),
(1025, 508);


CREATE TABLE Guide_Language_Details 
( 
	staffID 			INT, 
	languageID 		INT, 
	fluencyLevel 		VARCHAR(10), 
	CONSTRAINT gld_sid_lid_pk PRIMARY KEY (staffID, languageID), 
	CONSTRAINT gld_sid_fk FOREIGN KEY (staffID) REFERENCES Staff(staffID), 
	CONSTRAINT gld_lid_fk FOREIGN KEY (languageID) REFERENCES LanguageProficiency(languageID) 
);

INSERT INTO Guide_Language_Details (staffID, languageID, fluencyLevel) VALUES
(101, 1, 'Fluent'), (101, 10, 'Native'), (101, 11, 'Fluent'),
(102, 1, 'Fluent'), (102, 11, 'Native'), (102, 3, 'Basic'),
(106, 1, 'Native'), (106, 11, 'Fluent'), (106, 2, 'Basic'),
(108, 1, 'Fluent'), (108, 11, 'Native'), (108, 3, 'Fluent'), 
(108, 4, 'Basic'),(109, 1, 'Fluent'), (109, 10, 'Native'), 
(109, 5, 'Basic'),(115, 1, 'Native'), (115, 11, 'Fluent'), 
(115, 2, 'Fluent'), (115, 9, 'Fluent');


CREATE TABLE Package_SpecialRequirement 
( 
	packageID 			INT, 
	specialRequirement 		VARCHAR(50), 
	CONSTRAINT psr_pgid_sr_pk PRIMARY KEY (packageID, specialRequirement), 
	CONSTRAINT psr_pgid_fk FOREIGN KEY (packageID) REFERENCES Package(packageID) 
);

INSERT INTO Package_SpecialRequirement (packageID, specialRequirement) 
VALUES
(2, 'Hiking Shoes'), (2, 'Raincoat'),
(3, 'Sunscreen'), (3, 'Hat'),
(4, 'Binoculars'), (4, 'Neutral Clothing'),
(5, 'Formal Wear'),
(7, 'Swimwear'), (7, 'Water Shoes'),
(9, 'Swimwear'), 
(10, 'Medical History'), (10, 'Dietary Restrictions'),
(11, 'Leech Socks'), (11, 'Insect Repellent'),
(12, 'White Clothing'), (12, 'Modest Attire');

CREATE TABLE Package_Inclusion 
( 
	packageID 		INT,
 	inclusion 		VARCHAR(50), 
	CONSTRAINT pi_pgid_i_pk PRIMARY KEY (packageID, inclusion), 
	CONSTRAINT pi_pgid_fk FOREIGN KEY (packageID) REFERENCES Package(packageID) 
); 

INSERT INTO Package_Inclusion (packageID, inclusion) 
VALUES
(1, 'Breakfast'), (1, 'Entrance Fees'), (1, 'Cultural Show Ticket'),
(2, 'Hiking Gear'), (2, 'Lunch Packs'), (2, 'Guide Fee'),
(3, 'Beach Umbrella'), (3, 'Cocktail Voucher'), (3, 'Dinner Buffet'),
(4, 'Jeep Safari'), (4, 'Park Entrance'),
(5, 'Spa Treatment'), (5, 'Candlelit Dinner'), (5, 'Luxury Transfer'),
(6, 'Bike Rental'), (6, 'Archaeological Guide'),
(7, 'Rafting Gear'), (7, 'Safety Briefing'),
(8, 'Museum Ticket'), (8, 'Street Food Tasting'),
(9, 'Whale Watching'), (9, 'Scuba Diving'),
(10, 'Ayurveda Massage'), (10, 'Yoga Session'), (10, 'Herbal Tea'),
(11, 'Nature Guide'), (11, 'Camping Gear'),
(12, 'Temple Offering Basket'), (12, 'Meditation Session'), (12, 'Vegetarian Meals');

CREATE TABLE Package_Exclusion 
( 
	packageID 		INT, 
	exclusion 		VARCHAR(50), 
	CONSTRAINT pe_pgid_e_pk PRIMARY KEY (packageID, exclusion), 
	CONSTRAINT pe_pgid_fk FOREIGN KEY (packageID) REFERENCES Package(packageID) 
); 

INSERT INTO Package_Exclusion (packageID, exclusion) 
VALUES
(1, 'Lunch'), (1, 'Alcohol'),
(2, 'Dinner'), (2, 'Personal Porter'),
(3, 'Water Sports Fees'), (3, 'Lunch'),
(4, 'Tips'), (4, 'Camera Fees'),
(5, 'International Flights'), (5, 'Visa Fees'),
(6, 'Lunch'), (6, 'Dinner'),
(7, 'Dinner'), (7, 'Insurance'),
(8, 'Entrance Fees'), (8, 'Transport to start point'),
(9, 'Lunch'), (9, 'Equipment Damage Fee'),
(10, 'Western Medicine'), (10, 'Alcohol'),
(11, 'Leech Socks'), (11, 'Flashlights'),
(12, 'Accommodation AC'), (12, 'Non-Veg Food');

CREATE TABLE Package_Destination 
( 
	packageID 	INT, 
	destination 	VARCHAR(20), 
	CONSTRAINT pd_pgid_d_pk PRIMARY KEY (packageID, destination), 
	CONSTRAINT pd_pgid_fk FOREIGN KEY (packageID) REFERENCES Package(packageID) 
); 

INSERT INTO Package_Destination (packageID, destination) 
VALUES
(1, 'Sigiriya'), (1, 'Kandy'), (1, 'Anuradhapura'),
(2, 'Ella'), (2, 'Haputale'), (2, 'Horton Plains'),
(3, 'Galle'), (3, 'Mirissa'), (3, 'Tangalle'),
(4, 'Yala'), (4, 'Udawalawe'),
(5, 'Nuwara Eliya'), (5, 'Bentota'),
(6, 'Polonnaruwa'), (6, 'Dambulla'),
(7, 'Kitulgala'), (7, 'Adams Peak'),
(8, 'Colombo Museum'), (8, 'Lotus Tower'),
(9, 'Trincomalee'), (9, 'Pasikudah'),
(10, 'Anuradhapura Resort'),
(11, 'Sinharaja'), (11, 'Deniyaya'),
(12, 'Kandy Temple'), (12, 'Mahiyanganaya');

CREATE TABLE Staff_contactNumber 
( 
	staffID 			INT, 
	contactNumber 		VARCHAR(15), 
	CONSTRAINT scn_sid_cn_pk PRIMARY KEY (staffID, contactNumber), 
	CONSTRAINT scn_sid_fk FOREIGN KEY (staffID) REFERENCES Staff(staffID) 
);

INSERT INTO Staff_contactNumber (staffID, contactNumber) 
VALUES
(101, '0771234567'), 
(102, '0712345678'), 
(103, '0753456789'), 
(104, '0774567890'), (104, '0112567890'), 
(105, '0765678901'), 
(106, '0726789012'), 
(107, '0787890123'), 
(108, '0708901234'),
(109, '0759012345'), 
(110, '0770123456'), (110, '0113476587'),
(111, '0711234567'), 
(112, '0762345678'), 
(113, '0723456789'), 
(114, '0784567890'), 
(115, '0705678901'); 


CREATE TABLE Booking_FlightDetails 
( 
	bookingID 		INT, 
	flightNumber 		VARCHAR(20), 
	airline 			VARCHAR(20) NOT NULL, 
	inboundTime 		VARCHAR(7) NOT NULL, 
	outboundTime 		VARCHAR(7) NOT NULL, 
	CONSTRAINT bfd_bid_fn_pk PRIMARY KEY (bookingID, flightNumber), 
	CONSTRAINT bfd_bid_fk FOREIGN KEY (bookingID) REFERENCES Booking(bookingID) 
);

INSERT INTO Booking_FlightDetails (bookingID, flightNumber, airline, inboundTime, outboundTime) 
VALUES
(1001, 'UL504', 'SriLankan', '08:00', '18:00'), (1002, 'EK650', 'Emirates', '10:30', '22:00'),
(1003, 'QR664', 'Qatar', '14:00', '02:00'), (1005, 'SQ468', 'Singapore', '23:00', '09:00'),
(1006, 'BA2043', 'British Airways', '15:30', '11:00'), (1008, 'UL111', 'SriLankan', '09:00', '20:00'),
(1009, 'EK123', 'Emirates', '12:00', '01:00'), (1010, 'QR555', 'Qatar', '16:00', '04:00'),
(1011, 'QR556', 'Qatar', '16:00', '04:00'), (1012, 'AF777', 'Air France', '11:00', '23:00'),
(1013, 'LH444', 'Lufthansa', '14:00', '06:00'), (1014, 'BA555', 'British Airways', '08:30', '19:30'),
(1015, 'JL123', 'Japan Airlines', '22:00', '10:00'), (1016, 'UL999', 'SriLankan', '05:00', '15:00'),
(1017, 'SQ888', 'Singapore', '18:00', '06:00'), (1018, 'EK999', 'Emirates', '20:00', '08:00'),
(1019, 'QR111', 'Qatar', '13:00', '01:00'), (1020, 'UL222', 'SriLankan', '07:00', '17:00'),
(1021, 'EK333', 'Emirates', '09:00', '21:00'), (1022, 'AF333', 'Air France', '12:00', '22:00'),
(1023, 'BA111', 'British Airways', '10:00', '22:00'), (1024, 'AF444', 'Air France', '11:30', '23:30'),
(1025, 'LH222', 'Lufthansa', '16:00', '04:00');
