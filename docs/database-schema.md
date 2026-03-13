# Jamii Hospital Database Schema

![3D database schema image](images/database-schema-3d.svg)

This schema is designed for MySQL.

## Entity Relationship Diagram

```mermaid
erDiagram
    STAFF {
        int staff_id PK
        string first_name
        string last_name
        int age
        string gender
        string role
        string email
    }

    USERS {
        int user_id PK
        int staff_id FK
        string department
        string full_name
        string phone_number
        string email
        string password_hash
    }

    PATIENTS {
        int patient_id PK
        int user_id FK
        string first_name
        string last_name
        int age
        string gender
        string contact
    }

    BILLING_PAYMENTS {
        int payment_id PK
        int patient_id FK
        decimal amount
        string status
        string payment_method
        date payment_date
    }

    BOOKINGS {
        int session_id PK
        int patient_id FK
        date session_date
        time session_time
        string service
        string status
    }

    LAB_REPORTS {
        int lab_report_id PK
        int patient_id FK
        int staff_id FK
        date report_date
        string report_detail
    }

    DRUG_INVENTORY {
        int drug_id PK
        int staff_id FK
        string drug_name
        date expiry_date
        string manufacturer
        string supplier
        int quantity
    }

    PHARMACY_PRESCRIPTIONS {
        int prescription_id PK
        int patient_id FK
        int drug_id FK
        int staff_id FK
        int payment_id FK
        string dose
    }

    SHA_CLAIMS {
        int claim_id PK
        int patient_id FK
        int payment_id FK
        string sha_member_no
        string claim_reference
        string coverage_type
        decimal amount_claimed
        decimal amount_approved
        string claim_status
        date claim_date
    }

    STAFF ||--o{ USERS : "1:N owns"
    USERS ||--o{ PATIENTS : "1:N registers"
    PATIENTS ||--o{ BILLING_PAYMENTS : "1:N receives"
    PATIENTS ||--o{ BOOKINGS : "1:N books"
    PATIENTS ||--o{ LAB_REPORTS : "1:N has"
    STAFF ||--o{ LAB_REPORTS : "1:N writes"
    STAFF ||--o{ DRUG_INVENTORY : "1:N manages"
    PATIENTS ||--o{ PHARMACY_PRESCRIPTIONS : "1:N receives"
    DRUG_INVENTORY ||--o{ PHARMACY_PRESCRIPTIONS : "1:N supplies"
    STAFF ||--o{ PHARMACY_PRESCRIPTIONS : "1:N prescribes"
    BILLING_PAYMENTS ||--o{ PHARMACY_PRESCRIPTIONS : "1:N covers (optional FK)"
    PATIENTS ||--o{ SHA_CLAIMS : "1:N submits"
    BILLING_PAYMENTS ||--o{ SHA_CLAIMS : "1:N covered by SHA"
```

## Relationship Cardinalities

- `staff -> users`: 1:N (one staff record can be linked to many user records).
- `users -> patients`: 1:N (one user record can register many patients).
- `patients -> bookings`: 1:N (one patient can have many appointments).
- `patients -> lab_reports`: 1:N (one patient can have many lab reports).
- `staff -> lab_reports`: 1:N (one staff member can write many lab reports).
- `patients -> billing_payments`: 1:N (one patient can have many payments).
- `staff -> drug_inventory`: 1:N (one staff member can manage many drug records).
- `patients -> pharmacy_prescriptions`: 1:N (one patient can receive many prescriptions).
- `drug_inventory -> pharmacy_prescriptions`: 1:N (one drug can appear in many prescriptions).
- `staff -> pharmacy_prescriptions`: 1:N (one staff member can prescribe many entries).
- `billing_payments -> pharmacy_prescriptions`: 1:N optional (a payment can cover many prescriptions, and a prescription can temporarily have no payment link).
- `patients -> sha_claims`: 1:N (one patient can have multiple SHA claims over time).
- `billing_payments -> sha_claims`: 1:N (one payment record can be linked to one or more SHA claim records, for claim lifecycle tracking).

## Tables Summary

### 1. Staff

Stores doctors, nurses, pharmacists, laboratory staff, and administrators.

### 2. Users

Stores login and authentication information for staff members.

### 3. Patients

Stores patient registration and demographic details.

### 4. Billing Payments

Stores payment records for services received by patients.

### 5. Bookings

Stores session and appointment scheduling information.

### 6. Lab Reports

Stores test reports prepared for patients by staff.

### 7. Drug Inventory

Stores available medicine stock controlled by authorized staff.

### 8. Pharmacy Prescriptions

Stores issued prescriptions and links them to the patient, the drug, the prescribing staff member, and optional payment reference.

### 9. SHA Claims

Stores SHA insurance claim details for full or partial bill coverage. Links each claim to a patient and the billing payment record being claimed.

## Design Assumptions

- The handwritten schema shows `Patient -> User ID`, so the model keeps an optional `user_id` link in `patients`.
- The pharmacy section appears to connect prescription, patient, drug, staff, and payment, so the final schema preserves all of those relationships.
- Some handwritten field names were standardized for MySQL clarity, such as `payment_method`, `report_date`, and `expiry_date`.