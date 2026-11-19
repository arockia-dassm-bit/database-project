
USE clinic_appointment;

-- 1. BASIC SELECT
-- Question: What are all the patients registered at the clinic?
SELECT *
FROM PATIENT;


-- 2. WHERE
-- Question: Which appointments are currently scheduled?
SELECT *
FROM APPOINTMENT
WHERE Status = 'Scheduled';


-- 3. ORDER BY
-- Question: What are the appointments listed from newest to oldest?
SELECT Appointment_ID, Appointment_Date, Appointment_Time, Status
FROM APPOINTMENT
ORDER BY Appointment_Date DESC;


-- 4. MULTI-TABLE JOIN
-- Question: Which patients have appointments, and which doctors are treating them?
SELECT
    p.Patient_ID,
    p.First_Name AS Patient_First_Name,
    p.Last_Name AS Patient_Last_Name,
    d.First_Name AS Doctor_First_Name,
    d.Last_Name AS Doctor_Last_Name
FROM PATIENT p
JOIN APPOINTMENT a
    ON p.Patient_ID = a.Patient_ID
JOIN DOCTOR d
    ON a.Doctor_ID = d.Doctor_ID;


-- 5. THREE-TABLE OR GREATER JOIN
-- Question: Which patients visited which doctors and which departments?
SELECT
    p.First_Name AS Patient_First_Name,
    p.Last_Name AS Patient_Last_Name,
    d.First_Name AS Doctor_First_Name,
    d.Last_Name AS Doctor_Last_Name,
    dep.Department_Name
FROM PATIENT p
JOIN APPOINTMENT a
    ON p.Patient_ID = a.Patient_ID
JOIN DOCTOR d
    ON a.Doctor_ID = d.Doctor_ID
JOIN DEPARTMENT dep
    ON d.Department_ID = dep.Department_ID;


-- 6. GROUP BY
-- Question: How many appointments has each doctor received?
SELECT
    d.Doctor_ID,
    d.First_Name,
    d.Last_Name,
    COUNT(a.Appointment_ID) AS Total_Appointments
FROM DOCTOR d
LEFT JOIN APPOINTMENT a
    ON d.Doctor_ID = a.Doctor_ID
GROUP BY
    d.Doctor_ID,
    d.First_Name,
    d.Last_Name;


-- 7. AGGREGATE FUNCTIONS
-- Question: What is the total, average, highest, and lowest bill amount?
SELECT
    SUM(Amount) AS Total_Revenue,
    AVG(Amount) AS Average_Bill,
    MAX(Amount) AS Highest_Bill,
    MIN(Amount) AS Lowest_Bill
FROM BILL;


-- 8. HAVING
-- Question: Which doctors have received more than one appointment?
SELECT
    d.Doctor_ID,
    d.First_Name,
    d.Last_Name,
    COUNT(a.Appointment_ID) AS Appointment_Count
FROM DOCTOR d
JOIN APPOINTMENT a
    ON d.Doctor_ID = a.Doctor_ID
GROUP BY
    d.Doctor_ID,
    d.First_Name,
    d.Last_Name
HAVING COUNT(a.Appointment_ID) > 1;


-- 9. SUBQUERY
-- Question: Which bills are higher than the average bill amount?
SELECT
    Bill_ID,
    Record_ID,
    Amount,
    Payment_Status
FROM BILL
WHERE Amount > (
    SELECT AVG(Amount)
    FROM BILL
);


-- 10. NULL QUERY
-- Question: Which appointments do not have a reason recorded?
SELECT
    Appointment_ID,
    Patient_ID,
    Appointment_Date,
    Status,
    Reason
FROM APPOINTMENT
WHERE Reason IS NULL;


-- 11. IMPORTANT BUSINESS QUESTION
-- Question: How much money has the clinic collected from paid bills?
SELECT
    SUM(Amount) AS Total_Collected_Revenue,
    COUNT(Bill_ID) AS Number_Of_Paid_Bills
FROM BILL
WHERE Payment_Status = 'Paid';
