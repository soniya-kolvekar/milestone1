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