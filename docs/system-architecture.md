# Jamii Hospital System Architecture

![3D system architecture image](images/system-architecture-3d.svg)

## Layered Architecture Diagram

```mermaid
flowchart TB
    subgraph ClientLayer[Client Layer]
        AdminUI[Admin Dashboard]
        ReceptionUI[Reception / Registration]
        DoctorUI[Doctor Workspace]
        LabUI[Lab Workspace]
        PharmacyUI[Pharmacy Workspace]
        BillingUI[Billing Workspace]
    end

    subgraph AppLayer[Application Layer]
        AuthModule[Authentication Module]
        StaffModule[Staff Management Module]
        PatientModule[Patient Management Module]
        BookingModule[Booking / Scheduling Module]
        LabModule[Laboratory Module]
        BillingModule[Billing / Payments Module]
        InsuranceModule[Insurance / SHA Module]
        InventoryModule[Drug Inventory Module]
        PharmacyModule[Pharmacy Module]
        ReportingModule[Reporting / Records Module]
    end

    subgraph DataLayer[Data Layer]
        UsersDB[(Users)]
        StaffDB[(Staff)]
        PatientsDB[(Patients)]
        BookingsDB[(Bookings)]
        LabDB[(Lab Reports)]
        BillingDB[(Billing Payments)]
        ShaClaimsDB[(SHA Claims)]
        InventoryDB[(Drug Inventory)]
        PharmacyDB[(Prescriptions)]
    end

    AdminUI --> AuthModule
    AdminUI --> StaffModule
    ReceptionUI --> PatientModule
    ReceptionUI --> BookingModule
    DoctorUI --> PatientModule
    DoctorUI --> LabModule
    DoctorUI --> PharmacyModule
    LabUI --> LabModule
    PharmacyUI --> InventoryModule
    PharmacyUI --> PharmacyModule
    BillingUI --> BillingModule

    AuthModule --> UsersDB
    StaffModule --> StaffDB
    PatientModule --> PatientsDB
    BookingModule --> BookingsDB
    LabModule --> LabDB
    BillingModule --> BillingDB
    InsuranceModule --> ShaClaimsDB
    InventoryModule --> InventoryDB
    PharmacyModule --> PharmacyDB
    ReportingModule --> UsersDB
    ReportingModule --> PatientsDB
    ReportingModule --> BillingDB
    ReportingModule --> LabDB

    AuthModule --> StaffModule
    StaffModule --> PatientModule
    PatientModule --> BookingModule
    PatientModule --> LabModule
    PatientModule --> BillingModule
    PatientModule --> InsuranceModule
    PatientModule --> PharmacyModule
    BillingModule --> InsuranceModule
    PharmacyModule --> InventoryModule
    BillingModule --> PharmacyModule
    LabModule --> ReportingModule
    BillingModule --> ReportingModule
    InsuranceModule --> ReportingModule
    PharmacyModule --> ReportingModule
```

## Module Relationships

- Authentication controls access to staff-facing system functions.
- Staff Management provides staff identity and role information used across the system.
- Patient Management is the central operational module and connects to booking, lab, billing, and pharmacy.
- Booking manages patient sessions and scheduling.
- Laboratory creates reports tied to patients and staff.
- Billing records payments and can be linked to prescription fulfillment.
- Insurance/SHA handles full or partial bill claims and links claims to billing records.
- Drug Inventory tracks medicines and supplies the pharmacy module.
- Reporting aggregates data from operational modules for hospital records and analysis.

## Recommended Presentation Explanation

If you are presenting this in class, describe the architecture as a three-layer hospital information system:

1. Presentation layer for hospital users such as receptionists, doctors, lab staff, pharmacists, accountants, and administrators.
2. Application layer containing business modules that process registration, appointments, reports, prescriptions, stock, and payments.
3. Data layer containing relational tables that store all operational records.