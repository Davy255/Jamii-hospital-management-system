CREATE DATABASE IF NOT EXISTS jamii_hospital_ms;

USE jamii_hospital_ms;

CREATE TABLE staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    age INT NULL,
    gender VARCHAR(20) NULL,
    role VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id INT NOT NULL,
    department VARCHAR(100) NULL,
    full_name VARCHAR(150) NOT NULL,
    phone_number VARCHAR(30) NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    CONSTRAINT fk_users_staff
        FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
) ENGINE=InnoDB;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    age INT NULL,
    gender VARCHAR(20) NULL,
    contact VARCHAR(50) NULL,
    CONSTRAINT fk_patients_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

CREATE TABLE billing_payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    CONSTRAINT fk_billing_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
) ENGINE=InnoDB;

CREATE TABLE bookings (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    session_date DATE NOT NULL,
    session_time TIME NOT NULL,
    service VARCHAR(100) NOT NULL,
    status VARCHAR(50) NOT NULL,
    CONSTRAINT fk_bookings_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
) ENGINE=InnoDB;

CREATE TABLE lab_reports (
    lab_report_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    staff_id INT NOT NULL,
    report_date DATE NOT NULL,
    report_detail VARCHAR(500) NOT NULL,
    CONSTRAINT fk_lab_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_lab_staff
        FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
) ENGINE=InnoDB;

CREATE TABLE drug_inventory (
    drug_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id INT NOT NULL,
    drug_name VARCHAR(150) NOT NULL,
    expiry_date DATE NOT NULL,
    manufacturer VARCHAR(150) NULL,
    supplier VARCHAR(150) NULL,
    quantity INT NOT NULL,
    CONSTRAINT fk_inventory_staff
        FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
) ENGINE=InnoDB;

CREATE TABLE pharmacy_prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    drug_id INT NOT NULL,
    staff_id INT NOT NULL,
    payment_id INT NULL,
    dose VARCHAR(100) NOT NULL,
    CONSTRAINT fk_prescription_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_prescription_drug
        FOREIGN KEY (drug_id) REFERENCES drug_inventory(drug_id),
    CONSTRAINT fk_prescription_staff
        FOREIGN KEY (staff_id) REFERENCES staff(staff_id),
    CONSTRAINT fk_prescription_payment
        FOREIGN KEY (payment_id) REFERENCES billing_payments(payment_id)
) ENGINE=InnoDB;

CREATE TABLE sha_claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    payment_id INT NOT NULL,
    sha_member_no VARCHAR(50) NOT NULL,
    claim_reference VARCHAR(100) NOT NULL UNIQUE,
    coverage_type VARCHAR(20) NOT NULL,
    amount_claimed DECIMAL(12, 2) NOT NULL,
    amount_approved DECIMAL(12, 2) NULL,
    claim_status VARCHAR(50) NOT NULL,
    claim_date DATE NOT NULL,
    processed_date DATE NULL,
    CONSTRAINT fk_sha_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_sha_payment
        FOREIGN KEY (payment_id) REFERENCES billing_payments(payment_id),
    CONSTRAINT chk_sha_coverage_type
        CHECK (coverage_type IN ('FULL', 'PARTIAL'))
) ENGINE=InnoDB;