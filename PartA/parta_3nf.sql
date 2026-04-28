CREATE TABLE Patient (
  patient_id INT PRIMARY KEY,
  patient_name VARCHAR(100),
  patient_phone VARCHAR(15)
);

CREATE TABLE Doctor (
  doctor_id INT PRIMARY KEY,
  doctor_name VARCHAR(100),
  doctor_specialization VARCHAR(100)
);

CREATE TABLE Appointment (
  appointment_id INT PRIMARY KEY,
  patient_id INT,
  doctor_id INT,
  appointment_date DATE,
  diagnosis TEXT,
  treatment TEXT,
  FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
  FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Medicine (
  medicine_id INT PRIMARY KEY,
  medicine_name VARCHAR(100),
  medicine_price DECIMAL(10,2)
);

CREATE TABLE Billing (
  bill_id INT PRIMARY KEY,
  appointment_id INT,
  bill_amount DECIMAL(10,2),
  payment_status VARCHAR(20),
  FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id)
);

CREATE TABLE Prescription (
  appointment_id INT,
  medicine_id INT,
  prescription_dosage VARCHAR(50),
  prescription_duration VARCHAR(50),
  PRIMARY KEY (appointment_id, medicine_id),
  FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id),
  FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id)
);


ALTER TABLE Appointment
ADD appointment_time TIME;

INSERT INTO Patient VALUES
(1, 'Soniya', '9876543210'),
(2, 'Rahul', '9123456780'),
(3, 'Anjali', '9988776655');

INSERT INTO Doctor VALUES
(101, 'Dr. Ravi', 'Cardiology'),
(102, 'Dr. Meena', 'Dermatology'),
(103, 'Dr. Kumar', 'Orthopedics');

INSERT INTO Appointment VALUES
(1001, 1, 101, '2026-04-20', '10:30:00', 'Chest Pain', 'Medication'),
(1002, 2, 102, '2026-04-22', '14:00:00', 'Skin Allergy', 'Ointment'),
(1003, 3, 103, '2026-04-25', '09:15:00', 'Knee Pain', 'Physiotherapy');

INSERT INTO Medicine VALUES
(201, 'Aspirin', 50.00),
(202, 'Cetaphil', 120.00),
(203, 'Ibuprofen', 80.00);

INSERT INTO Billing VALUES
(301, 1001, 500.00, 'Paid'),
(302, 1002, 300.00, 'Pending'),
(303, 1003, 700.00, 'Paid');

INSERT INTO Prescription VALUES
(1001, 201, 'Twice daily', '5 days'),
(1002, 202, 'Once daily', '7 days'),
(1003, 203, 'After meals', '10 days');

SELECT * FROM Patient;
SELECT * FROM Doctor;
SELECT * FROM Appointment;
SELECT * FROM Medicine;
SELECT * FROM Billing;
SELECT * FROM Prescription;
