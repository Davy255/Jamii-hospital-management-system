# Jamii Hospital Software Architecture Summary

## Overview

The system uses a three-layer architecture:

1. Client Layer (who uses the system)
2. Application Layer (business logic modules)
3. Data Layer (MySQL database tables)

This separation keeps the project organized and makes it easier to develop, test, and maintain.

## Layer Breakdown

### 1. Client Layer

This is where hospital users interact with the system.

- Admin Dashboard
- Reception/Registration
- Doctor Workspace
- Lab Workspace
- Pharmacy Workspace
- Billing Workspace

Each client view sends requests to the relevant application module.

### 2. Application Layer

This layer contains the core modules that implement hospital workflows.

- Authentication Module: login and access control.
- Staff Management Module: staff profiles and roles.
- Patient Management Module: patient registration and records.
- Booking Module: appointment and session scheduling.
- Laboratory Module: lab test and report management.
- Billing Module: charges and payment processing.
- Insurance (SHA) Module: SHA member validation, claim submission, and claim status tracking.
- Inventory Module: drug stock tracking.
- Pharmacy Module: prescription and dispensing workflows.
- Reporting Module: analytics and records consolidation.

This layer enforces rules and connects multiple modules in one workflow.

### 3. Data Layer

This is the persistent storage layer implemented in MySQL tables.

- users
- staff
- patients
- bookings
- lab_reports
- billing_payments
- sha_claims
- drug_inventory
- pharmacy_prescriptions

All application modules read and write data through this layer.

## How Modules Relate

- Authentication supports every staff-facing module by controlling access.
- Patient Management is central and links to booking, lab, billing, and pharmacy.
- Pharmacy collaborates with inventory to ensure medicine availability.
- Billing can be linked with pharmacy to track payment for dispensed medication.
- Billing integrates with the SHA module so part or full costs can be claimed under insurance.
- Reporting collects data from all operational modules for decision support.

## End-To-End Example Flow

1. Reception registers a patient in Patient Management.
2. Reception or patient creates an appointment through Booking.
3. Doctor reviews record, requests lab tests, and may prescribe medicine.
4. Lab staff publish reports in Laboratory module.
5. Pharmacist dispenses medicine using Pharmacy and Inventory modules.
6. Accountant processes payment in Billing module.
7. Insurance module submits SHA claim for eligible services and tracks approval.
8. Reporting module aggregates these records for management.

## Why This Architecture Is Good For Class Project

- Clear module boundaries for teamwork.
- Easy to explain in software architecture presentations.
- Supports future scaling, such as adding insurance, ward management, or admissions.
- Reduces coupling by keeping UI, business logic, and database concerns separate.