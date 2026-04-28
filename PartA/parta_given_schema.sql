 CREATE TABLE PatientRecords (
  patient_id INT,
  patient_name VARCHAR(100),
  patient_phone VARCHAR(15),
  doctor_name VARCHAR(100),
  doctor_specialization VARCHAR(100),
  appointment_date DATE,
  diagnosis TEXT,
  treatment TEXT,
  prescription_details TEXT,
  medicine_name VARCHAR(100),
  medicine_price DECIMAL(10,2),
  bill_amount DECIMAL(10,2),
  payment_status VARCHAR(20)
);

INSERT INTO PatientRecords VALUES
(1, 'Soniya', '9876543210,7898898989', 'Dr. Ravi', 'Cardiology', '2026-04-20',
 'Chest Pain', 'Medication', 'Take twice daily', 'Aspirin, dolo', 50.00, 500.00, 'Paid');

SELECT * From PatientRecords;

drop table PatientRecords ;