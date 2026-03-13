# Jamii Hospital Class Diagram

## Domain Class View

```mermaid
classDiagram
    class Staff {
        +int staffId
        +string firstName
        +string lastName
        +string role
        +string email
    }

    class User {
        +int userId
        +string department
        +string fullName
        +string phoneNumber
        +string email
        +string passwordHash
    }

    class Patient {
        +int patientId
        +string firstName
        +string lastName
        +int age
        +string gender
        +string contact
    }

    class Booking {
        +int sessionId
        +date sessionDate
        +time sessionTime
        +string service
        +string status
    }

    class LabReport {
        +int labReportId
        +date reportDate
        +string reportDetail
    }

    class BillingPayment {
        +int paymentId
        +decimal amount
        +string status
        +string paymentMethod
        +date paymentDate
    }

    class DrugInventory {
        +int drugId
        +string drugName
        +date expiryDate
        +string manufacturer
        +string supplier
        +int quantity
    }

    class PharmacyPrescription {
        +int prescriptionId
        +string dose
    }

    Staff "1" --> "many" User : owns
    User "1" --> "many" Patient : registers
    Patient "1" --> "many" Booking : books
    Patient "1" --> "many" LabReport : has
    Staff "1" --> "many" LabReport : writes
    Patient "1" --> "many" BillingPayment : receives
    Staff "1" --> "many" DrugInventory : manages
    Patient "1" --> "many" PharmacyPrescription : receives
    Staff "1" --> "many" PharmacyPrescription : prescribes
    DrugInventory "1" --> "many" PharmacyPrescription : suppliedFor
    BillingPayment "0..1" --> "many" PharmacyPrescription : covers
```

## Class Diagram Notes

- The class diagram mirrors the database entities while staying suitable for object-oriented design discussion.
- In implementation, service classes such as `AuthenticationService`, `PatientService`, and `BillingService` would operate on these domain classes.