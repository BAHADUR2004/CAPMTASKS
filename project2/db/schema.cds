namespace edu.university;

// ---------- TYPES ----------
type Email      : String(100);
type Phone      : String(15);
type Percentage : Decimal(5,2);
type GradePoint : Decimal(3,2);
type Semester   : Integer;


// ---------- ENUMS ----------
type Designation : String enum {
    Assistant;
    Associate;
    Full;
}

type EnrollmentStatus : String enum {
    Enrolled;
    Dropped;
    Completed;
}

type Grade : String enum {
    A;
    B;
    C;
    D;
    F;
}

type ExamType : String enum {
    Midterm;
    Final;
    Quiz;
}


// ---------- ENTITIES ----------

entity Departments {
    key code          : String;
    name              : String;
    building          : String;
    establishedYear   : Integer;
}

entity Professors {
    key ID          : UUID;
    firstName       : String;
    lastName        : String;
    email           : Email;
    phone           : Phone;
    departmentCode  : String;
    designation     : Designation;
}

entity Courses {
    key code           : String;
    title              : String;
    credits            : Integer;
    maxStudents        : Integer;
    currentEnrolled    : Integer default 0;
    departmentCode     : String;
    professor_ID       : UUID;
}

entity Students {
    key ID           : UUID;
    rollNumber       : String;
    firstName        : String;
    lastName         : String;
    email            : Email;
    cgpa             : Decimal(3,2);
    departmentCode   : String;
}

entity Enrollments {
    key student_ID : UUID;
    key courseCode : String;

    status        : EnrollmentStatus default 'Enrolled';
    grade         : Grade;
}

entity Exams {
    key ID        : UUID;
    courseCode    : String;
    examType      : ExamType;
    date          : Date;
}