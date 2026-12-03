-- MySQL dump 10.13  Distrib 8.0.46, for Linux (aarch64)
--
-- Host: localhost    Database: clinic_appointment
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.4

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `APPOINTMENT`
--

DROP TABLE IF EXISTS `APPOINTMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `APPOINTMENT` (
  `Appointment_ID` int NOT NULL,
  `Patient_ID` int NOT NULL,
  `Doctor_ID` int NOT NULL,
  `Appointment_Date` date NOT NULL,
  `Appointment_Time` time NOT NULL,
  `Status` varchar(20) NOT NULL,
  `Reason` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Appointment_ID`),
  KEY `fk_appointment_patient` (`Patient_ID`),
  KEY `fk_appointment_doctor` (`Doctor_ID`),
  CONSTRAINT `fk_appointment_doctor` FOREIGN KEY (`Doctor_ID`) REFERENCES `DOCTOR` (`Doctor_ID`),
  CONSTRAINT `fk_appointment_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `PATIENT` (`Patient_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `APPOINTMENT`
--

LOCK TABLES `APPOINTMENT` WRITE;
/*!40000 ALTER TABLE `APPOINTMENT` DISABLE KEYS */;
INSERT INTO `APPOINTMENT` VALUES (1,1,1,'2026-11-12','09:00:00','Scheduled','Heart checkup'),(2,2,2,'2026-11-13','10:30:00','Scheduled','Child health checkup'),(3,3,3,'2026-11-14','14:00:00','Completed','Headache consultation');
/*!40000 ALTER TABLE `APPOINTMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `BILL`
--

DROP TABLE IF EXISTS `BILL`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BILL` (
  `Bill_ID` int NOT NULL,
  `Record_ID` int NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `Bill_Date` date NOT NULL,
  `Payment_Status` varchar(20) NOT NULL,
  PRIMARY KEY (`Bill_ID`),
  KEY `fk_bill_record` (`Record_ID`),
  CONSTRAINT `fk_bill_record` FOREIGN KEY (`Record_ID`) REFERENCES `MEDICAL_RECORD` (`Record_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BILL`
--

LOCK TABLES `BILL` WRITE;
/*!40000 ALTER TABLE `BILL` DISABLE KEYS */;
INSERT INTO `BILL` VALUES (1,1,150.00,'2026-11-12','Paid'),(2,2,75.00,'2026-11-13','Pending'),(3,3,200.00,'2026-11-14','Paid');
/*!40000 ALTER TABLE `BILL` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DEPARTMENT`
--

DROP TABLE IF EXISTS `DEPARTMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DEPARTMENT` (
  `Department_ID` int NOT NULL,
  `Department_Name` varchar(100) NOT NULL,
  `Location` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Department_ID`),
  UNIQUE KEY `Department_Name` (`Department_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DEPARTMENT`
--

LOCK TABLES `DEPARTMENT` WRITE;
/*!40000 ALTER TABLE `DEPARTMENT` DISABLE KEYS */;
INSERT INTO `DEPARTMENT` VALUES (1,'Cardiology','Building A'),(2,'Pediatrics','Building B'),(3,'Neurology','Building C');
/*!40000 ALTER TABLE `DEPARTMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DOCTOR`
--

DROP TABLE IF EXISTS `DOCTOR`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DOCTOR` (
  `Doctor_ID` int NOT NULL,
  `First_Name` varchar(100) NOT NULL,
  `Last_Name` varchar(100) NOT NULL,
  `Specialty` varchar(100) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Email` varchar(255) DEFAULT NULL,
  `Department_ID` int NOT NULL,
  PRIMARY KEY (`Doctor_ID`),
  UNIQUE KEY `Email` (`Email`),
  KEY `fk_doctor_department` (`Department_ID`),
  CONSTRAINT `fk_doctor_department` FOREIGN KEY (`Department_ID`) REFERENCES `DEPARTMENT` (`Department_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DOCTOR`
--

LOCK TABLES `DOCTOR` WRITE;
/*!40000 ALTER TABLE `DOCTOR` DISABLE KEYS */;
INSERT INTO `DOCTOR` VALUES (1,'Emily','Wilson','Heart Specialist','202-555-0201','emily.wilson@clinic.com',1),(2,'James','Taylor','Child Specialist','202-555-0202','james.taylor@clinic.com',2),(3,'Sarah','Davis','Brain Specialist','202-555-0203','sarah.davis@clinic.com',3);
/*!40000 ALTER TABLE `DOCTOR` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MEDICAL_RECORD`
--

DROP TABLE IF EXISTS `MEDICAL_RECORD`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MEDICAL_RECORD` (
  `Record_ID` int NOT NULL,
  `Patient_ID` int NOT NULL,
  `Diagnosis` text,
  `Treatment` text,
  `Notes` text,
  `Record_Date` date NOT NULL,
  PRIMARY KEY (`Record_ID`),
  KEY `fk_medical_record_patient` (`Patient_ID`),
  CONSTRAINT `fk_medical_record_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `PATIENT` (`Patient_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MEDICAL_RECORD`
--

LOCK TABLES `MEDICAL_RECORD` WRITE;
/*!40000 ALTER TABLE `MEDICAL_RECORD` DISABLE KEYS */;
INSERT INTO `MEDICAL_RECORD` VALUES (1,1,'High blood pressure','Regular monitoring','Follow-up recommended','2026-11-12'),(2,2,'Common cold','Rest and fluids','Symptoms improving','2026-11-13'),(3,3,'Migraine','Medication prescribed','Follow-up in two weeks','2026-11-14');
/*!40000 ALTER TABLE `MEDICAL_RECORD` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MEDICATION`
--

DROP TABLE IF EXISTS `MEDICATION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MEDICATION` (
  `Medication_ID` int NOT NULL,
  `Medication_Name` varchar(100) NOT NULL,
  `Description` text,
  PRIMARY KEY (`Medication_ID`),
  UNIQUE KEY `Medication_Name` (`Medication_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MEDICATION`
--

LOCK TABLES `MEDICATION` WRITE;
/*!40000 ALTER TABLE `MEDICATION` DISABLE KEYS */;
INSERT INTO `MEDICATION` VALUES (1,'Paracetamol','Pain relief medication'),(2,'Amoxicillin','Antibiotic medication'),(3,'Ibuprofen','Pain and inflammation relief');
/*!40000 ALTER TABLE `MEDICATION` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PATIENT`
--

DROP TABLE IF EXISTS `PATIENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PATIENT` (
  `Patient_ID` int NOT NULL,
  `First_Name` varchar(100) NOT NULL,
  `Last_Name` varchar(100) NOT NULL,
  `Date_of_Birth` date NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Address` varchar(255) NOT NULL,
  PRIMARY KEY (`Patient_ID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PATIENT`
--

LOCK TABLES `PATIENT` WRITE;
/*!40000 ALTER TABLE `PATIENT` DISABLE KEYS */;
INSERT INTO `PATIENT` VALUES (1,'John','Smith','1990-05-15','202-555-0101','john.smith@email.com','Washington DC'),(2,'Mary','Johnson','1985-08-20','202-555-0102','mary.johnson@email.com','Arlington VA'),(3,'David','Brown','2000-02-10','202-555-0103','david.brown@email.com','Alexandria VA');
/*!40000 ALTER TABLE `PATIENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PRESCRIPTION`
--

DROP TABLE IF EXISTS `PRESCRIPTION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PRESCRIPTION` (
  `Prescription_ID` int NOT NULL,
  `Record_ID` int NOT NULL,
  `Medication_ID` int NOT NULL,
  `Dosage` varchar(100) NOT NULL,
  `Frequency` varchar(100) NOT NULL,
  `Start_Date` date NOT NULL,
  `End_Date` date DEFAULT NULL,
  PRIMARY KEY (`Prescription_ID`),
  KEY `fk_prescription_record` (`Record_ID`),
  KEY `fk_prescription_medication` (`Medication_ID`),
  CONSTRAINT `fk_prescription_medication` FOREIGN KEY (`Medication_ID`) REFERENCES `MEDICATION` (`Medication_ID`),
  CONSTRAINT `fk_prescription_record` FOREIGN KEY (`Record_ID`) REFERENCES `MEDICAL_RECORD` (`Record_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PRESCRIPTION`
--

LOCK TABLES `PRESCRIPTION` WRITE;
/*!40000 ALTER TABLE `PRESCRIPTION` DISABLE KEYS */;
INSERT INTO `PRESCRIPTION` VALUES (1,1,3,'200 mg','Twice daily','2026-11-12','2026-11-19'),(2,2,1,'500 mg','As needed','2026-11-13','2026-11-17'),(3,3,3,'200 mg','Once daily','2026-11-14','2026-11-21');
/*!40000 ALTER TABLE `PRESCRIPTION` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-11 16:31:40
