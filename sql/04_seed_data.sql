
USE clinic_appointment;

-- Add 7 new patients
INSERT INTO PATIENT
(Patient_ID, First_Name, Last_Name, Date_of_Birth, Phone, Email, Address)
VALUES
(4, 'Sophia', 'Miller', '1995-03-12', '202-555-0104', 'sophia.miller@email.com', 'Silver Spring MD'),
(5, 'Michael', 'Wilson', '1988-07-25', '202-555-0105', 'michael.wilson@email.com', 'Bethesda MD'),
(6, 'Olivia', 'Garcia', '2002-11-08', '202-555-0106', 'olivia.garcia@email.com', 'Rockville MD'),
(7, 'Daniel', 'Martinez', '1979-04-19', '202-555-0107', 'daniel.martinez@email.com', 'Washington DC'),
(8, 'Emma', 'Anderson', '1992-09-30', '202-555-0108', 'emma.anderson@email.com', 'Fairfax VA'),
(9, 'Noah', 'Thomas', '1983-01-14', '202-555-0109', 'noah.thomas@email.com', 'College Park MD'),
(10, 'Ava', 'Jackson', '2005-06-21', '202-555-0110', 'ava.jackson@email.com', 'Laurel MD');

-- Add 3 new doctors
INSERT INTO DOCTOR
(Doctor_ID, First_Name, Last_Name, Specialty, Phone, Email, Department_ID)
VALUES
(4, 'Robert', 'Harris', 'Cardiologist', '202-555-0204', 'robert.harris@clinic.com', 1),
(5, 'Linda', 'Clark', 'Pediatrician', '202-555-0205', 'linda.clark@clinic.com', 2),
(6, 'William', 'Lewis', 'Neurologist', '202-555-0206', 'william.lewis@clinic.com', 3);

-- Add 3 new medications
INSERT INTO MEDICATION
(Medication_ID, Medication_Name, Description)
VALUES
(4, 'Lisinopril', 'Medication used to treat high blood pressure'),
(5, 'Cetirizine', 'Medication used to relieve allergy symptoms'),
(6, 'Omeprazole', 'Medication used to reduce stomach acid');

-- Add 7 new appointments
INSERT INTO APPOINTMENT
(Appointment_ID, Patient_ID, Doctor_ID, Appointment_Date, Appointment_Time, Status, Reason)
VALUES
(4, 4, 4, '2026-11-15', '09:30:00', 'Completed', 'Blood pressure follow-up'),
(5, 5, 1, '2026-11-16', '10:00:00', 'Completed', 'Heart examination'),
(6, 6, 5, '2026-11-17', '11:00:00', 'Scheduled', 'General health checkup'),
(7, 7, 6, '2026-11-18', '13:30:00', 'Completed', 'Neurological examination'),
(8, 8, 2, '2026-11-19', '14:00:00', 'Scheduled', 'Child health consultation'),
(9, 9, 4, '2026-11-20', '09:00:00', 'Scheduled', 'Heart health consultation'),
(10, 10, 3, '2026-11-21', '15:00:00', 'Scheduled', 'Headache consultation', NULL);

-- Add 5 new medical records
INSERT INTO MEDICAL_RECORD
(Record_ID, Patient_ID, Diagnosis, Treatment, Notes, Record_Date)
VALUES
(4, 4, 'Hypertension', 'Blood pressure monitoring', 'Regular follow-up recommended', '2026-11-15'),
(5, 5, 'Heart rhythm irregularity', 'Cardiac monitoring', 'Additional examination recommended', '2026-11-16'),
(6, 6, 'Seasonal allergies', 'Allergy management', 'Avoid known allergens', '2026-11-17'),
(7, 7, 'Tension headache', 'Rest and prescribed treatment', 'Follow-up if symptoms continue', '2026-11-18'),
(8, 8, 'Acid reflux', 'Dietary changes and treatment', 'Monitor symptoms', '2026-11-19');

-- Add 4 new prescriptions
INSERT INTO PRESCRIPTION
(Prescription_ID, Record_ID, Medication_ID, Dosage, Frequency, Start_Date, End_Date)
VALUES
(4, 4, 4, '10 mg', 'Once daily', '2026-11-15', '2026-12-15'),
(5, 5, 3, '200 mg', 'Twice daily', '2026-11-16', '2026-11-23'),
(6, 6, 5, '10 mg', 'Once daily', '2026-11-17', '2026-11-27'),
(7, 8, 6, '20 mg', 'Once daily', '2026-11-19', '2026-12-03');

-- Add 3 new bills
INSERT INTO BILL
(Bill_ID, Record_ID, Amount, Bill_Date, Payment_Status)
VALUES
(4, 4, 125.00, '2026-11-15', 'Pending'),
(5, 5, 250.00, '2026-11-16', 'Paid'),
(6, 6, 90.00, '2026-11-17', 'Pending');
