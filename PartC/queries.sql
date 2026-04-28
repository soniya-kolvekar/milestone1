-- 1. Complete Consultation History of a Patient

SELECT 
    p.patient_name,
    c.consultation_id,
    d.doctor_name,
    diag.diagnosis_description,
    m.medicine_name
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Consultation c ON a.appointment_id = c.appointment_id
JOIN Consultation_Doctor cd ON c.consultation_id = cd.consultation_id
JOIN Doctor d ON cd.doctor_id = d.doctor_id
LEFT JOIN Diagnosis diag ON c.consultation_id = diag.consultation_id
LEFT JOIN Prescription pr ON c.consultation_id = pr.consultation_id
LEFT JOIN Prescription_Medicine pm ON pr.prescription_id = pm.prescription_id
LEFT JOIN Medicine m ON pm.medicine_id = m.medicine_id
WHERE p.patient_id = 1;


-- 2. Doctor with Highest Number of Consultations

SELECT d.doctor_name, COUNT(*) AS total_consultations
FROM Consultation_Doctor cd
JOIN Doctor d ON cd.doctor_id = d.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_consultations DESC
LIMIT 1;


-- 3. Patients with Pending Payments + Total Outstanding

SELECT 
    p.patient_name,
    SUM(b.total_amount - IFNULL(pay.amount_paid,0)) AS outstanding_amount
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Consultation c ON a.appointment_id = c.appointment_id
JOIN Bill b ON c.consultation_id = b.consultation_id
LEFT JOIN Payment pay ON b.bill_id = pay.bill_id
WHERE pay.payment_status = 'Pending' OR pay.payment_status IS NULL
GROUP BY p.patient_id, p.patient_name;

--  4. TRANSACTION (Consultation + Billing)

START TRANSACTION;

-- 1. Insert Consultation
INSERT INTO Consultation VALUES (3007, 1001, 'Follow-up visit');

-- 2. Insert Diagnosis
INSERT INTO Diagnosis VALUES (7, 3007, 'Mild fever');

-- 3. Insert Prescription
INSERT INTO Prescription VALUES (4007, 3007);

INSERT INTO Prescription_Medicine VALUES 
(4007, 204, 'Twice daily', '3 days');

-- 4. Generate Bill
INSERT INTO Bill VALUES (5007, 3007, 300, '2026-05-01');

-- 5. Record Payment
INSERT INTO Payment VALUES (6007, 5007, '2026-05-01', 0, 'Pending');

COMMIT;

--Failure Handling
ROLLBACK;