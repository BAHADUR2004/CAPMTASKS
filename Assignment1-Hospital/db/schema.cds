namespace hospital.management;

// ---------------- TYPES ----------------

type Email  : String(100);
type Phone  : String(15);
type Amount : Decimal(10,2);

type Gender : String enum {
    Male;
    Female;
    Other;
}

type BloodGroup : String enum {
    APlus;
    AMinus;
    BPlus;
    BMinus;
    OPlus;
    OMinus;
    ABPlus;
    ABMinus;
}

type AppointmentStatus : String enum {
    Scheduled;
    Completed;
    Cancelled;
    NoShow;
}

// ---------------- ENTITIES ----------------

entity Departments {
    key ID      : Integer;
    name        : String;
    floor       : Integer;
    head        : String;
    capacity    : Integer;
    phone       : Phone;
    isActive    : Boolean default true;
}

entity Doctors {
    key ID             : Integer;
    firstName          : String;
    lastName           : String;
    specialization     : String;
    qualification      : String;
    experience         : Integer;
    fee                : Amount;

    // ✅ ASSOCIATION (your main concept)
    department         : Association to Departments;

    phone              : Phone;
    email              : Email;
    availableDays      : String;
    isActive           : Boolean default true;
}

entity Patients {
    key ID               : Integer;
    firstName            : String;
    lastName             : String;
    dateOfBirth          : Date;
    gender               : Gender;
    bloodGroup           : BloodGroup;
    phone                : Phone;
    email                : Email;
    address              : String;
    emergencyContact     : Phone;
    registrationDate     : Date;
}

entity Appointments {
    key ID              : Integer;

    // ✅ DOUBLE ASSOCIATION
    patient             : Association to Patients;
    doctor              : Association to Doctors;

    appointmentDate     : Date;
    appointmentTime     : Time;
    status              : AppointmentStatus default 'Scheduled';
    reason              : String;
    notes               : String;
    fee                 : Amount;
}