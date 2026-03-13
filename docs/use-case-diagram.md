# Jamii Hospital Use Case Diagram

## Main Use Case View

```mermaid
flowchart LR
    Admin([Administrator])
    Receptionist([Receptionist])
    Doctor([Doctor])
    LabStaff([Lab Staff])
    Pharmacist([Pharmacist])
    Accountant([Accountant])
    Patient([Patient])

    UC1((Manage Staff))
    UC2((Create User Account))
    UC3((Register Patient))
    UC4((Schedule Appointment))
    UC5((View Patient Record))
    UC6((Request Lab Test))
    UC7((Publish Lab Report))
    UC8((Prescribe Medication))
    UC9((Dispense Medication))
    UC10((Manage Drug Stock))
    UC11((Process Payment))
    UC12((Generate Reports))

    Admin --- UC1
    Admin --- UC2
    Admin --- UC12

    Receptionist --- UC3
    Receptionist --- UC4
    Receptionist --- UC5

    Doctor --- UC5
    Doctor --- UC6
    Doctor --- UC8

    LabStaff --- UC7
    LabStaff --- UC5

    Pharmacist --- UC9
    Pharmacist --- UC10
    Pharmacist --- UC5

    Accountant --- UC11
    Accountant --- UC12

    Patient --- UC4
    Patient --- UC11

    UC6 -. depends on .-> UC7
    UC8 -. fulfilled by .-> UC9
    UC9 -. checks .-> UC10
    UC11 -. updates .-> UC12
```

## Use Case Notes

- The administrator manages staff accounts and high-level reporting.
- Reception handles patient intake and appointment booking.
- Doctors read patient records, request laboratory tests, and prescribe medication.
- Laboratory staff publish reports that become part of the patient record.
- Pharmacists verify stock, dispense medication, and update inventory.
- Accountants handle billing and financial reports.