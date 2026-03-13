# Jamii Hospital Database Schema Summary

## Overview

The Jamii Hospital database schema is designed to store the main activities of the hospital in a structured MySQL relational database. It connects staff, user accounts, patients, appointments, laboratory reports, billing records, SHA insurance claims, medicine stock, and prescriptions.

The schema follows a central-patient design. This means that most hospital operations are linked back to the patient because appointments, payments, reports, and prescriptions all happen around patient care.

## PK And FK Explained

### Primary Key (PK)

A Primary Key is the unique identifier of each row in a table.

- It cannot be duplicated.
- It should not be NULL.
- It helps the system find one exact record quickly.

Example in this project:

- `patients.patient_id` uniquely identifies each patient.
- `staff.staff_id` uniquely identifies each staff member.

Think of PK as a student's registration number: two students cannot share the same number.

### Foreign Key (FK)

A Foreign Key is a column in one table that points to a Primary Key in another table.

- It creates the relationship between tables.
- It helps keep data consistent (referential integrity).
- It prevents invalid links, for example adding a booking for a patient that does not exist.

Example in this project:

- `bookings.patient_id` is an FK that points to `patients.patient_id`.
- `lab_reports.staff_id` is an FK that points to `staff.staff_id`.

Think of FK as a reference field in a form that must match an existing official record.

## Main Tables

### Staff

This table stores hospital workers such as doctors, nurses, pharmacists, laboratory staff, and administrators. It keeps their names, role, gender, age, and email.

### Users

This table stores login account information. Each user account is connected to a staff member, which means the system can control access based on hospital roles.

### Patients

This table stores patient details such as name, age, gender, and contact. It is one of the most important tables because many other modules depend on it.

### Bookings

This table stores appointments or sessions. It records the patient, the date, the time, the service required, and the current status of the booking.

### Lab Reports

This table stores test reports for patients. Each report is connected to both the patient and the staff member who prepared the report.

### Billing Payments

This table stores payment records. It captures the amount paid, the payment method, status, and date. Every payment belongs to a patient.

### SHA Claims

This table stores insurance claims sent to Kenya SHA (Social Health Authority). It records the SHA member number, claim reference, whether coverage is full or partial, amount claimed, amount approved, and claim status.

Each SHA claim is linked to:

- a patient (`patient_id` FK)
- a payment/bill record (`payment_id` FK)

### Drug Inventory

This table stores medicine stock information. It includes the drug name, expiry date, manufacturer, supplier, quantity, and the staff member responsible for the record.

### Pharmacy Prescriptions

This table stores prescribed medicine information. It connects the patient, the selected drug, the staff member who prescribed it, and the related payment where applicable.

## Key Relationships

- `staff -> users`: 1:N
- `users -> patients`: 1:N
- `patients -> bookings`: 1:N
- `patients -> lab_reports`: 1:N
- `staff -> lab_reports`: 1:N
- `patients -> billing_payments`: 1:N
- `staff -> drug_inventory`: 1:N
- `patients -> pharmacy_prescriptions`: 1:N
- `drug_inventory -> pharmacy_prescriptions`: 1:N
- `staff -> pharmacy_prescriptions`: 1:N
- `billing_payments -> pharmacy_prescriptions`: 1:N (optional from prescription side because `payment_id` can be NULL)
- `patients -> sha_claims`: 1:N
- `billing_payments -> sha_claims`: 1:N

In this version of the model there is no strict 1:1 relationship enforced by a unique foreign key.

## How To Read 1:1 And 1:N

- 1:1 means one record in table A can connect to only one record in table B.
- 1:N means one record in table A can connect to many records in table B.

Practical example from this schema:

- One patient can have many bookings over time, so `patients -> bookings` is 1:N.
- One patient can have many payments, so `patients -> billing_payments` is 1:N.
- One patient can have many SHA claims over time, so `patients -> sha_claims` is 1:N.

## How SHA Coverage Works In This Design

- If SHA covers all the bill, set `coverage_type = 'FULL'`.
- If SHA covers only part of the bill, set `coverage_type = 'PARTIAL'`.
- `amount_claimed` stores what the hospital requested from SHA.
- `amount_approved` stores what SHA accepted after review.
- The remaining balance can still be settled directly by the patient through billing.

## Why The Schema Is Good For The Project

- It separates hospital functions into clear modules.
- It supports common hospital processes from registration to treatment and payment.
- It supports local insurance workflows by including SHA claim tracking.
- It reduces data duplication by using primary keys and foreign keys.
- It makes future expansion easier if more tables such as departments, wards, admissions, or invoices are added later.

## Short Conclusion

This database schema provides a solid foundation for the Jamii Hospital Management System because it organizes the main hospital operations into related tables and ensures that data can move correctly between modules.