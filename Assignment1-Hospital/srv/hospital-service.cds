using {
  hospital.management.Departments as DB_Departments,
  hospital.management.Doctors as DB_Doctors,
  hospital.management.Patients as DB_Patients,
  hospital.management.Appointments as DB_Appointments
} from '../db/schema';

service HospitalService {

    entity Doctors      as projection on DB_Doctors;
    entity Departments  as projection on DB_Departments;
    entity Patients     as projection on DB_Patients;
    entity Appointments as projection on DB_Appointments;

}