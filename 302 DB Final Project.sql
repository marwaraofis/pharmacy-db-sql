CREATE DATABASE PharmacyPrescriptionManagementDB;
Use PharmacyPrescriptionManagementDB;

CREATE TABLE Insurance (
insurance_id INT PRIMARY KEY AUTO_INCREMENT,
insurance_name VARCHAR(100) NOT NULL,
phone VARCHAR(20),
co_pay ENUM('Yes', 'No') NOT NULL
);

CREATE TABLE Patients (
patient_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
date_of_birth DATE NOT NULL,
address VARCHAR(250),
phone VARCHAR(20),
gender CHAR(1) CHECK (gender IN ('M', 'F')),
insurance_id INT,
FOREIGN KEY (insurance_id) REFERENCES Insurance(insurance_id)
);

CREATE TABLE Doctors (
doctor_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
address VARCHAR(250),
phone VARCHAR(20)
);

CREATE TABLE Medications (
medication_id INT PRIMARY KEY AUTO_INCREMENT,
brand_name VARCHAR(100) NOT NULL,
generic_name VARCHAR(100) NOT NULL,
ndc_code VARCHAR(20) UNIQUE NOT NULL,
dosage_mg INT,
expiration_date DATE,
stock_quantity INT CHECK (stock_quantity >= 0),
purchase_price DECIMAL (10, 2),
sell_price DECIMAL (10, 2),
supplier_id INT
);

CREATE TABLE Prescriptions (
prescription_id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT NOT NULL,
doctor_id INT NOT NULL,
medication_id INT NOT NULL,
quantity INT NOT NULL CHECK (quantity > 0),
days_supply INT NOT NULL CHECK (days_supply > 0),
refills INT CHECK (refills >= 0),
status ENUM('filled', 'picked up', 'pending', 'cancelled') DEFAULT 'pending',
issue_date DATE DEFAULT (CURRENT_DATE),
refill_date DATE,
FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
FOREIGN KEY (medication_id) REFERENCES Medications(medication_id)
);

INSERT INTO Insurance (insurance_id, insurance_name, phone, co_pay) VALUES
(1, 'Molina', '(800)890-0909', 'No'),
(2, 'BlueCross', '(800)567-9008', 'Yes'),
(3, 'UnitedHealth', '(800)987-4565', 'No'),
(4, 'BlueShield', '(800)124-0503', 'Yes'),
(5, 'Alliance', '(800)657-9032', 'No');

INSERT INTO Patients (patient_id, first_name, last_name, date_of_birth, address, phone, gender, insurance_id) VALUES
(1, 'James', 'Smith', '1987-01-01', '652 Jill Dr.', '(868)456-9876', 'M', 1),
(2, 'Hillary', 'Stevens', '1999-09-22', '347 Moss Rd.', '(313)459-9226', 'F', 5),
(3, 'Rachel', 'Wilson', '1990-10-22', '210 Fork St.', '(313)654-0989', 'F', NULL),
(4, 'Ally', 'Houston', '2001-12-31', '410 John R. St.', '(564)879-7623', 'M', 2),
(5, 'Mona', 'Berry', '2009-04-23', '354 Colson Ave.', '(313)768-6543', 'F', NULL);

INSERT INTO Doctors (doctor_id, name, address, phone) VALUES
(1, 'Robert Hong', '30055 Northwestern Hwy #101', '(248)865-4444'),
(2, 'Salim Mason', '6840 Greenfield Rd', '(313)846-1700'),
(3, 'Thomas Hussein', '6840 Greenfield Rd', '(789)234-0768'),
(4, 'Raymond Allan', '6840 Greenfield Rd', '(313)846-1700'),
(5, 'Steven Johnson', '6840 Greenfield Rd', '(313)678-5434');

INSERT INTO Medications (medication_id, brand_name, generic_name, ndc_code, dosage_mg, expiration_date, stock_quantity, purchase_price, sell_price, supplier_id) VALUES
(1, 'Aldactone', 'spironolactone', '12365', 25, '2025-12-24', 100, 14.56, 17.88, 1),
(2, 'Amoxil', 'amoxicillin', '17863', 50, '2025-12-25', 45, 12.34, 15.99, 1),
(3, 'Glucotrol', 'glipizide', '23123', 50, '2025-11-23', 80, 9.45, 10.55, 1),
(4, 'Motrin', 'ibuprofen', '23127', 80, '2025-09-22', 150, 2.32, 4.32, 2),
(5, 'Neurontin', 'gabapentin', '23456', 80, '2025-12-22', 90, 35.67, 37.66, 2),
(6, 'Zyprexa', 'olanzapine', '56789', 100, '2026-03-15', 30, 18.75, 22.00, 3);

INSERT INTO Prescriptions (prescription_id, patient_id, doctor_id, medication_id, quantity, days_supply, refills, status, issue_date, refill_date) VALUES
(1, 2, 2, 1, 30, 30, 5, 'picked up', '2025-04-01', '2025-05-01'),
(2, 2, 2, 2, 30, 30, 0, 'picked up', '2025-04-01', NULL),
(3, 2, 2, 3, 60, 30, 5, 'picked up', '2025-04-01', '2025-05-01'),
(4, 4, 1, 4, 30, 30, 2, 'filled', '2025-04-05', NULL),
(5, 5, 5, 1, 15, 15, 0, 'pending', '2025-04-10', NULL),
(6, 1, 1, 3, 15, 15, 1, 'pending', '2024-11-27', NULL),
(7, 5, 1, 5, 30, 30, 0, 'pending', '2024-11-24', NULL),
(8, 2, 2, 5, 60, 60, 0, 'picked up', '2024-12-21', '2025-02-19'),
(9, 5, 4, 2, 30, 30, 4, 'filled', '2024-11-02', '2024-12-02'),
(10, 2, 4, 3, 30, 30, 1, 'pending', '2025-01-26', NULL),
(11, 5, 2, 5, 60, 60, 4, 'pending', '2025-02-01', NULL),
(12, 5, 4, 3, 30, 30, 3, 'filled', '2025-02-14', '2025-03-16'),
(13, 3, 3, 1, 30, 30, 0, 'pending', '2024-11-27', NULL),
(14, 2, 4, 5, 30, 30, 1, 'picked up', '2025-04-17', '2025-05-17'),
(15, 3, 2, 2, 30, 30, 4, 'filled', '2024-12-01', '2024-12-31');

#Retrieves all patient records
SELECT *
FROM Patients;

#Shows medications with stock below 100 units
SELECT brand_name, stock_quantity
FROM Medications
WHERE stock_quantity < 100;

#Joins patients, prescriptions, and doctors to show who prescribed what to whom
SELECT p.prescription_id, pt.first_name, pt.last_name, d.name AS doctor_name
FROM Prescriptions p
JOIN Patients pt ON p.patient_id = pt.patient_id
JOIN Doctors d ON p.doctor_id = d.doctor_id;

#Counts how many prescriptions each doctor wrote
SELECT d.name, COUNT(*) AS total_prescriptions
FROM Prescriptions p
JOIN Doctors d ON p.doctor_id = d.doctor_id
GROUP BY d.name;

#Find the medications expiring before a specfic date
SELECT brand_name, expiration_date
FROM Medications
WHERE expiration_date < '2025-12-31';

#Identify the most frequently prescribed medication
SELECT m.brand_name, COUNT(*) AS times_prescribed
FROM Prescriptions p
JOIN Medications m ON p.medication_id = m.medication_id
GROUP BY m.brand_name
ORDER BY times_prescribed DESC
LIMIT 1;

#List patients without insurance
SELECT first_name, last_name
FROM Patients
WHERE insurance_id IS NULL;

#Show all doctors and the prescriptions they issued
SELECT d.name, p.prescription_id
FROM Doctors d
LEFT JOIN Prescriptions p ON d.doctor_id = p.doctor_id;

#Organize medications by stock status
SELECT brand_name,
	CASE
		WHEN stock_quantity < 50 THEN 'Low Stock'
        ELSE 'In Stock'
	END AS stock_status
FROM Medications;

#Retrieve the prescriptions issued in the last 30 days
SELECT *
FROM Prescriptions
WHERE issue_date >= CURDATE() - INTERVAL 30 DAY;

#Display all distinct insurance providers
SELECT DISTINCT insurance_name
FROM Insurance;

#Show doctors that wrote more than one prescription
SELECT d.name, COUNT(*) AS total_prescriptions
FROM Prescriptions p
JOIN Doctors d ON p.doctor_id = d.doctor_id
GROUP BY d.name
HAVING total_prescriptions > 1;

#Nested subquery that lists the medications that were never prescribed
SELECT brand_name
FROM Medications
WHERE medication_id NOT IN (
	SELECT DISTINCT medication_id
    FROM Prescriptions
);

#Nested subquery that finds patients who picked up at least one script
SELECT first_name, last_name
FROM Patients
WHERE patient_id IN (
	SELECT DISTINCT patient_id
    FROM Prescriptions
    WHERE status = 'picked up'
);

#Displays how many times each medication was prescribed and the avg quantity
SELECT m.brand_name, COUNT(*) AS total_prescribed, AVG(p.quantity) AS avg_quantity
FROM Prescriptions p
JOIN Medications m ON p.medication_id = m.medication_id
GROUP BY m.brand_name;