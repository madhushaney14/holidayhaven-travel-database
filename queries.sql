-- HolidayHaven analytical queries (MySQL 8)
USE HolidayHaven;

-- Query 1: Top 5 packages by revenue from completed trips ending in November 2025

SELECT P.name AS "Package Name", P.category AS "Category", COUNT(B.bookingID) AS "Total Bookings", 
	   CONCAT('Rs. ', FORMAT(SUM(P.price), 2)) AS "Total Revenue"
FROM Package AS P
JOIN Booking_Package_Inclusion AS BPI 
ON P.packageID = BPI.packageID
JOIN Booking AS B 
ON BPI.bookingID = B.bookingID
WHERE 
    B.bookingStatus = 'Completed' 
    AND B.travelEndDate BETWEEN '2025-11-01' AND '2025-11-30'
GROUP BY P.packageID, P.name, P.category
ORDER BY SUM(P.price) DESC
LIMIT 5;

-- Query 2: Large December 2025 bookings (more than 5 travellers) guided by John Fedric or Peter Marcus,
-- with the assigned driver, vehicle and selected packages

SELECT 
    CONCAT(C.fName, ' ', C.lName) AS "Customer Name",
    B.noOfTravellers AS "Total Travellers",
    CONCAT(DriverStaff.fName, ' ', DriverStaff.lName) AS "Assigned Driver",
    V.vehicleRegID AS "Vehicle ID",
    B.travelStartDate AS "Start Date",
    B.travelEndDate AS "End Date",
    GROUP_CONCAT(P.name SEPARATOR ', ') AS "Package(s) Selected"
FROM Booking AS B
JOIN Customer AS C 
ON B.customerID = C.customerID
JOIN Staff AS GuideStaff 
ON B.tourGuideStaffID = GuideStaff.staffID
JOIN TourGuide AS TG 
ON GuideStaff.staffID = TG.staffID
JOIN Booking_Vehicle_Assignment AS BVA 
ON B.bookingID = BVA.bookingID
JOIN Vehicle AS V 
ON BVA.vehicleRegID = V.vehicleRegID
JOIN Driver AS D 
ON V.driverStaffID = D.staffID
JOIN Staff AS DriverStaff 
ON D.staffID = DriverStaff.staffID
JOIN Booking_Package_Inclusion AS BPI 
ON B.bookingID = BPI.bookingID
JOIN Package AS P 
ON BPI.packageID = P.packageID
WHERE B.noOfTravellers > 5
    AND ((GuideStaff.fName = 'John' AND GuideStaff.lName = 'Fedric') 
              OR 
             (GuideStaff.fName = 'Peter' AND GuideStaff.lName = 'Marcus'))
   -- Taking current date as 2025-12-01
    AND B.travelStartDate BETWEEN '2025-12-01' AND '2025-12-31'
GROUP BY B.bookingID, C.fName, C.lName, DriverStaff.fName, DriverStaff.lName, 
		 V.vehicleRegID, B.travelStartDate, B.travelEndDate;