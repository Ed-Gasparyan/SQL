CREATE TABLE Offices (
    Id BIGINT AUTO_INCREMENT PRIMARY KEY,
    State VARCHAR(255),
    Address VARCHAR(255),
    Phone VARCHAR(255)
);

CREATE TABLE Patients (
    Id BIGINT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(255),
    LastName VARCHAR(255),
    Address VARCHAR(255),
    HealthRecordNumber VARCHAR(255),
    DateOfBirth DATETIME
);

CREATE TABLE Doctors (
    Id BIGINT AUTO_INCREMENT PRIMARY KEY,
    OfficeId BIGINT,
    FirstName VARCHAR(255),
    LastName VARCHAR(255),
    Specialization VARCHAR(255),
    ContactPhone VARCHAR(255),
    FOREIGN KEY (OfficeId) REFERENCES Offices(Id)
);

CREATE TABLE Appointments (
    Id BIGINT AUTO_INCREMENT PRIMARY KEY,
    PatientId BIGINT,
    DoctorId BIGINT,
    OfficeId BIGINT,
    AppointmentDate DATE,
    FOREIGN KEY (PatientId) REFERENCES Patients(Id),
    FOREIGN KEY (DoctorId) REFERENCES Doctors(Id),
    FOREIGN KEY (OfficeId) REFERENCES Offices(Id)
);

CREATE TABLE Prescriptions (
    Id BIGINT AUTO_INCREMENT PRIMARY KEY,
    PatientId BIGINT,
    DoctorId BIGINT,
    MedicationDetails TEXT,
    Status VARCHAR(255),
    DateWritten DATE,
    FOREIGN KEY (PatientId) REFERENCES Patients(Id),
    FOREIGN KEY (DoctorId) REFERENCES Doctors(Id)
);

CREATE TABLE MedicalTests (
    Id BIGINT AUTO_INCREMENT PRIMARY KEY,
    PatientId BIGINT,
    DoctorId BIGINT,
    TestType VARCHAR(255),
    OrderDate DATE,
    Results TEXT,
    FOREIGN KEY (PatientId) REFERENCES Patients(Id),
    FOREIGN KEY (DoctorId) REFERENCES Doctors(Id)
);

CREATE TABLE Doctor_Patient (
    DoctorId BIGINT,
    PatientId BIGINT,
    PRIMARY KEY (DoctorId, PatientId),
    FOREIGN KEY (DoctorId) REFERENCES Doctors(Id),
    FOREIGN KEY (PatientId) REFERENCES Patients(Id)
);
