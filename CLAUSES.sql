-- clauses in sql

USE COMPANY_1;
SHOW TABLES;
 
 INSERT INTO Departments (Dept_ID, Dept_Name) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');
INSERT INTO Staff (STAFF_ID,Full_Name, Email, Age, City, Dept_ID) VALUES
(1,'Rahul Kumar', 'rahul.kumar@example.com', 28, 'Hyderabad', 1),
(2,'Priya Sharma', 'priya.sharma@example.com', 34, 'Mumbai', 2),
(3,'Amit Singh', 'amit.singh@example.com', 22, 'Hyderabad', 1),
(4,'Sneha Patel', 'sneha.patel@example.com', 29, 'Delhi', 3),
(5,'Kiran Gupta', 'kiran.gupta@example.com', 31, 'Mumbai', 2),
(6,'Anjali Reddy', 'anjali.reddy@example.com', 26, 'Hyderabad', 1),
(7,'Rohan Das', 'rohan.das@example.com', 35, 'Bangalore', 3),
(8,'Sanya Iyer', 'sanya.iyer@example.com', 24, 'Chennai', 2),
(9,'Vikram Joshi', 'vikram.joshi@example.com', 30, 'Hyderabad', 1),
(10,'Neha Mehta', 'neha.mehta@example.com', 27, 'Mumbai', 3);

SELECT * FROM STAFF;

/*Display the Name, Age, and City of all staff members from 'Hyderabad'. 
The results should be sorted from oldest to youngest.
Skip the two oldest members and show only the next five members in the list.
Rename the 'FullName' column as 'Staff Name' in the output.*/
 
 SELECT FULL_NAME AS "NAME",AGE,CITY
 FROM STAFF
 WHERE CITY="HYDERABAD"
 ORDER BY AGE DESC
 LIMIT 5 OFFSET 2;
 
 
 /*List the Email, Age, and City of staff members who live in 'Mumbai'.
Sort the results by Age in ascending order (youngest first).
Skip the youngest staff and display the next 2 staff members.
Rename the 'Email' column as 'Contact Email' in the output.*/

SELECT EMAIL AS CONTACT_EMAIL,AGE,CITY
FROM STAFF
WHERE CITY ="MUMBAI"
ORDER BY AGE ASC
LIMIT 2 OFFSET 1;
