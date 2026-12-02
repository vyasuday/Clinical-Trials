-- ====================================================================
-- PharmaLink Complete Database Setup & Data Seed Script for SSMS
-- Target Database: PharmaLinkDB
-- Instructions:
--   1. Open SQL Server Management Studio (SSMS)
--   2. Connect to your SQL Server (e.g. localhost, ., or .\SQLEXPRESS)
--   3. Click "New Query", paste this entire script, and click "Execute" (F5)
-- ====================================================================

USE master;
GO

-- 1. Create Database if it does not exist
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'PharmaLinkDB')
BEGIN
    CREATE DATABASE PharmaLinkDB;
    PRINT 'Database PharmaLinkDB created successfully.';
END
ELSE
BEGIN
    PRINT 'Database PharmaLinkDB already exists. Proceeding with table creation...';
END
GO

USE PharmaLinkDB;
GO

-- ====================================================================
-- 2. CREATE TABLES
-- ====================================================================

-- A. USERS & PARTICIPANTS TABLE
IF OBJECT_ID('dbo.UserPrescriptions', 'U') IS NOT NULL DROP TABLE dbo.UserPrescriptions;
IF OBJECT_ID('dbo.UserEnrollments', 'U') IS NOT NULL DROP TABLE dbo.UserEnrollments;
IF OBJECT_ID('dbo.SampleRequests', 'U') IS NOT NULL DROP TABLE dbo.SampleRequests;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;

CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1001,1) PRIMARY KEY,
    UserCode VARCHAR(20) NOT NULL DEFAULT 'USR-1001',
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Password NVARCHAR(255) NOT NULL,
    Role NVARCHAR(50) NOT NULL DEFAULT 'Participant',
    DateOfBirth DATE NULL,
    PhoneNumber NVARCHAR(50) NULL,
    ResidentialAddress NVARCHAR(255) NULL,
    DepartmentFocus NVARCHAR(100) NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Active', -- Active, Pending, Inactive
    IsOnline BIT NOT NULL DEFAULT 0,
    AvatarInitials VARCHAR(5) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- B. ADMINS TABLE
IF OBJECT_ID('dbo.Admins', 'U') IS NOT NULL DROP TABLE dbo.Admins;
CREATE TABLE dbo.Admins (
    AdminId INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeId VARCHAR(20) NOT NULL DEFAULT 'AD-9842',
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Password NVARCHAR(255) NOT NULL,
    Role NVARCHAR(100) NOT NULL DEFAULT 'Chief of Clinical Operations',
    Department NVARCHAR(100) NOT NULL DEFAULT 'Clinical Oversight',
    Phone NVARCHAR(50) NOT NULL DEFAULT '+1 (555) 010-4422',
    AccessLevel NVARCHAR(100) NOT NULL DEFAULT 'Global Administrator',
    ManagedUsersCount INT NOT NULL DEFAULT 12482,
    ActiveTrialsOverseenCount INT NOT NULL DEFAULT 154,
    ImageUrl NVARCHAR(255) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- C. DOCTORS (CLINICAL EXPERTS) TABLE
IF OBJECT_ID('dbo.DoctorExpertise', 'U') IS NOT NULL DROP TABLE dbo.DoctorExpertise;
IF OBJECT_ID('dbo.DoctorContributions', 'U') IS NOT NULL DROP TABLE dbo.DoctorContributions;
IF OBJECT_ID('dbo.Doctors', 'U') IS NOT NULL DROP TABLE dbo.Doctors;

CREATE TABLE dbo.Doctors (
    DoctorId INT IDENTITY(1,1) PRIMARY KEY,
    DoctorCode VARCHAR(20) NOT NULL DEFAULT 'MD-1001',
    FullName NVARCHAR(150) NOT NULL,
    Degrees NVARCHAR(50) NOT NULL DEFAULT 'MD, PhD',
    Specialization NVARCHAR(150) NOT NULL,
    Title NVARCHAR(150) NOT NULL,
    HospitalAffiliation NVARCHAR(200) NOT NULL,
    Location NVARCHAR(150) NOT NULL,
    ContactEmail NVARCHAR(150) NOT NULL,
    ContactPhone NVARCHAR(50) NOT NULL,
    AvailabilityStatus NVARCHAR(100) NOT NULL DEFAULT 'Accepting Participants', -- Accepting Participants, Capacity Full, Reviewing Applications
    IsAvailable BIT NOT NULL DEFAULT 1,
    Bio NVARCHAR(MAX) NULL,
    MDDegreeInfo NVARCHAR(255) NULL,
    PhDDegreeInfo NVARCHAR(255) NULL,
    FellowshipInfo NVARCHAR(255) NULL,
    AffiliationFacility NVARCHAR(200) NULL,
    AffiliationDepartment NVARCHAR(200) NULL,
    AffiliationAddress NVARCHAR(255) NULL,
    AffiliationImage NVARCHAR(255) NULL,
    AvatarInitials VARCHAR(5) NULL,
    ImageUrl NVARCHAR(255) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE dbo.DoctorExpertise (
    ExpertiseId INT IDENTITY(1,1) PRIMARY KEY,
    DoctorId INT NOT NULL FOREIGN KEY REFERENCES dbo.Doctors(DoctorId) ON DELETE CASCADE,
    Tag NVARCHAR(100) NOT NULL
);

CREATE TABLE dbo.DoctorContributions (
    ContributionId INT IDENTITY(1,1) PRIMARY KEY,
    DoctorId INT NOT NULL FOREIGN KEY REFERENCES dbo.Doctors(DoctorId) ON DELETE CASCADE,
    Title NVARCHAR(255) NOT NULL,
    Subtitle NVARCHAR(255) NOT NULL,
    Status NVARCHAR(50) NOT NULL -- Completed, Active Trial, Published
);

-- D. SCIENTISTS (SCIENTIFIC EXPERTS) TABLE
IF OBJECT_ID('dbo.ScientistExpertise', 'U') IS NOT NULL DROP TABLE dbo.ScientistExpertise;
IF OBJECT_ID('dbo.ScientistContributions', 'U') IS NOT NULL DROP TABLE dbo.ScientistContributions;
IF OBJECT_ID('dbo.Scientists', 'U') IS NOT NULL DROP TABLE dbo.Scientists;

CREATE TABLE dbo.Scientists (
    ScientistId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(150) NOT NULL,
    Title NVARCHAR(150) NOT NULL,
    Institution NVARCHAR(200) NOT NULL,
    Location NVARCHAR(150) NOT NULL,
    ResearchFocus NVARCHAR(200) NOT NULL,
    LaboratoryCode VARCHAR(50) NOT NULL DEFAULT 'LAB-A1-402',
    ExperienceYears VARCHAR(20) NOT NULL DEFAULT '20+ Yrs',
    PublicationsCount INT NOT NULL DEFAULT 112,
    ActiveProjectsCount INT NOT NULL DEFAULT 8,
    CitationsCount INT NOT NULL DEFAULT 5890,
    AvailabilityStatus NVARCHAR(100) NOT NULL DEFAULT 'Accepting Collaborators', -- Accepting Collaborators, Project Full
    Status NVARCHAR(50) NOT NULL DEFAULT 'Active', -- Active, On Leave
    Bio NVARCHAR(MAX) NULL,
    PhDInfo NVARCHAR(255) NULL,
    FellowshipInfo NVARCHAR(255) NULL,
    AffiliationLabName NVARCHAR(200) NULL,
    AffiliationLocation NVARCHAR(150) NULL,
    AffiliationImage NVARCHAR(255) NULL,
    AvatarInitials VARCHAR(5) NULL,
    ImageUrl NVARCHAR(255) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE dbo.ScientistExpertise (
    ExpertiseId INT IDENTITY(1,1) PRIMARY KEY,
    ScientistId INT NOT NULL FOREIGN KEY REFERENCES dbo.Scientists(ScientistId) ON DELETE CASCADE,
    Tag NVARCHAR(100) NOT NULL
);

CREATE TABLE dbo.ScientistContributions (
    ContributionId INT IDENTITY(1,1) PRIMARY KEY,
    ScientistId INT NOT NULL FOREIGN KEY REFERENCES dbo.Scientists(ScientistId) ON DELETE CASCADE,
    Title NVARCHAR(255) NOT NULL,
    Subtitle NVARCHAR(255) NOT NULL,
    Status NVARCHAR(50) NOT NULL -- Published, Active Project, Archived
);

-- E. LABORATORIES TABLE
IF OBJECT_ID('dbo.Laboratories', 'U') IS NOT NULL DROP TABLE dbo.Laboratories;
CREATE TABLE dbo.Laboratories (
    LabId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(200) NOT NULL,
    SafetyLevel NVARCHAR(100) NOT NULL DEFAULT 'Level 4 Bio-Safety Facility',
    Location NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX) NOT NULL,
    ImageUrl NVARCHAR(255) NULL,
    Affiliations NVARCHAR(MAX) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- F. MEDICINES & TARGETED THERAPIES TABLE
IF OBJECT_ID('dbo.MedicineSideEffects', 'U') IS NOT NULL DROP TABLE dbo.MedicineSideEffects;
IF OBJECT_ID('dbo.MedicinePharmacies', 'U') IS NOT NULL DROP TABLE dbo.MedicinePharmacies;
IF OBJECT_ID('dbo.Medicines', 'U') IS NOT NULL DROP TABLE dbo.Medicines;

CREATE TABLE dbo.Medicines (
    MedicineId INT IDENTITY(1,1) PRIMARY KEY,
    CompoundId VARCHAR(50) NOT NULL UNIQUE,
    Name NVARCHAR(150) NOT NULL,
    Category NVARCHAR(100) NOT NULL, -- Small Molecule, Monoclonal Antibody, Peptide, Vaccine, Gene Therapy, Antibiotic, Analgesic, Cardiovascular
    PhaseStatus NVARCHAR(100) NOT NULL, -- Phase I, Phase II, Phase III, Phase III Approved, Approved, Suspended, In Production
    NdcCode VARCHAR(50) NULL DEFAULT 'NDC: 12345-678-90',
    Subtitle NVARCHAR(255) NULL,
    OverviewText NVARCHAR(MAX) NULL,
    DosageForm NVARCHAR(100) NULL,
    Administration NVARCHAR(100) NULL,
    Storage NVARCHAR(100) NULL,
    GlobalStock INT NOT NULL DEFAULT 1000,
    Availability NVARCHAR(50) NOT NULL DEFAULT 'Available', -- Available, Limited, Unavailable
    BoxedWarnings NVARCHAR(MAX) NULL,
    MolecularWeight NVARCHAR(50) NULL DEFAULT '384.5 g/mol',
    Bioavailability NVARCHAR(50) NULL DEFAULT '~60%',
    HalfLife NVARCHAR(50) NULL DEFAULT '8.5 hours',
    Metabolism NVARCHAR(100) NULL DEFAULT 'Hepatic (CYP3A4)',
    OriginatingLabName NVARCHAR(200) NULL,
    OriginatingLabLocation NVARCHAR(150) NULL,
    AdvisingDoctor NVARCHAR(150) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE dbo.MedicineSideEffects (
    SideEffectId INT IDENTITY(1,1) PRIMARY KEY,
    MedicineId INT NOT NULL FOREIGN KEY REFERENCES dbo.Medicines(MedicineId) ON DELETE CASCADE,
    EffectName NVARCHAR(100) NOT NULL,
    Percentage NVARCHAR(20) NOT NULL
);

CREATE TABLE dbo.MedicinePharmacies (
    PharmacyId INT IDENTITY(1,1) PRIMARY KEY,
    MedicineId INT NOT NULL FOREIGN KEY REFERENCES dbo.Medicines(MedicineId) ON DELETE CASCADE,
    PharmacyName NVARCHAR(200) NOT NULL,
    Address NVARCHAR(255) NOT NULL,
    StockStatus NVARCHAR(50) NOT NULL DEFAULT 'In Stock' -- In Stock, Low Stock, Out of Stock
);

-- G. SAMPLE REQUESTS TABLE
CREATE TABLE dbo.SampleRequests (
    RequestId INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(150) NOT NULL,
    MedicineName NVARCHAR(150) NOT NULL,
    Category NVARCHAR(100) NULL,
    AdvisedBy NVARCHAR(150) NULL,
    GlobalStock INT NOT NULL DEFAULT 1000,
    Availability NVARCHAR(50) NOT NULL DEFAULT 'Available',
    Status NVARCHAR(50) NOT NULL DEFAULT 'Pending', -- Pending, Approved, Rejected
    RequestedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- H. USER ENROLLMENTS & PRESCRIPTIONS
CREATE TABLE dbo.UserEnrollments (
    EnrollmentId INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    ProtocolNumber VARCHAR(50) NOT NULL,
    ProtocolTitle NVARCHAR(255) NOT NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Active'
);

CREATE TABLE dbo.UserPrescriptions (
    PrescriptionId INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    Medication NVARCHAR(150) NOT NULL,
    Dosage NVARCHAR(100) NOT NULL,
    Frequency NVARCHAR(100) NOT NULL
);

-- I. SYSTEM ALERTS TABLE
IF OBJECT_ID('dbo.SystemAlerts', 'U') IS NOT NULL DROP TABLE dbo.SystemAlerts;
CREATE TABLE dbo.SystemAlerts (
    AlertId INT IDENTITY(1,1) PRIMARY KEY,
    AlertType NVARCHAR(50) NOT NULL, -- Warning, Success, Info
    Title NVARCHAR(150) NOT NULL,
    Description NVARCHAR(255) NOT NULL,
    TimeAgo NVARCHAR(50) NOT NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- ====================================================================
-- 3. INSERT SEED DATA (Matching all 19 image mockups exactly)
-- ====================================================================

-- 1. Insert Admin
INSERT INTO dbo.Admins (EmployeeId, FullName, Email, Password, Role, Department, Phone, AccessLevel, ManagedUsersCount, ActiveTrialsOverseenCount, ImageUrl)
VALUES ('AD-9842', 'Dr. Jordan Vance', 'admin@pharmalink.com', 'Admin@123', 'Chief of Clinical Operations', 'Clinical Oversight', '+1 (555) 010-4422', 'Global Administrator', 12482, 154, '~/images/admin profile page.png');

-- 2. Insert Users
INSERT INTO dbo.Users (UserCode, FullName, Email, Password, Role, DateOfBirth, PhoneNumber, ResidentialAddress, DepartmentFocus, Status, IsOnline, AvatarInitials)
VALUES 
('USR-1002', 'Uday Sharma', 'user@pharmalink.com', 'User@123', 'Clinical Trial Participant', '1992-06-15', '+1 (555) 018-9944', '742 Evergreen Terrace, Boston, MA 02115', 'Phase II Neuro-Research', 'Active', 1, 'US'),
('USR-4921', 'Dr. Nevil Patel', 'nevil@gmail.com', 'User@123', 'Lead Investigator', '1985-04-12', '+1 (555) 019-2834', 'San Francisco, CA', 'Trial P-399 (Phase II)', 'Active', 1, 'NP'),
('USR-4920', 'Rudra Khant', 'rudra@gmail.com', 'User@123', 'Data Analyst', '1990-08-22', '+1 (555) 019-8772', 'Boston, MA', 'General Participant', 'Pending', 0, 'RK'),
('USR-4919', 'Dr. Jay Shah', 'jay@outlook.com', 'User@123', 'Clinical Scientist', '1988-10-12', '+1 (555) 019-3390', 'London, UK', 'Trial Q-102', 'Active', 0, 'JS'),
('USR-4092', 'Alex Rivera', 'arivera.participant@example.com', 'User@123', 'Clinical Trial Participant', '1988-10-12', '+1 (555) 019-2834', '402 Science Park Way, Apt 3B Cambridge, MA 02142', 'Participant', 'Active', 1, 'AR');

-- User enrollments and prescriptions for Alex Rivera (UserId 1004)
DECLARE @AlexUserId INT;
SELECT @AlexUserId = UserId FROM dbo.Users WHERE Email = 'arivera.participant@example.com';

IF @AlexUserId IS NOT NULL
BEGIN
    INSERT INTO dbo.UserEnrollments (UserId, ProtocolNumber, ProtocolTitle, Status)
    VALUES (@AlexUserId, 'Protocol #NR-4092', 'Phase II Neuro-Research', 'Active');

    INSERT INTO dbo.UserPrescriptions (UserId, Medication, Dosage, Frequency)
    VALUES 
    (@AlexUserId, 'Albuterol Sulfate', '90mcg inhaler', 'As Needed (PRN)'),
    (@AlexUserId, 'Loratadine', '10mg tablet', 'Daily');
END

-- 3. Insert Doctors
INSERT INTO dbo.Doctors (DoctorCode, FullName, Degrees, Specialization, Title, HospitalAffiliation, Location, ContactEmail, ContactPhone, AvailabilityStatus, IsAvailable, Bio, MDDegreeInfo, PhDDegreeInfo, FellowshipInfo, AffiliationFacility, AffiliationDepartment, AffiliationAddress, AvatarInitials)
VALUES 
('902A', 'Dr. Sarah Jenkins', 'MD, PhD', 'Senior Oncologist', 'Senior Oncologist & Principal Investigator', 'Mayo Clinic', 'Rochester, MN', 'e.jenkins@pharmalink.com', '+1 (555) 019-8772', 'Accepting Participants', 1, 
'Dr. Sarah Jenkins is a globally recognized authority in thoracic oncology with over 15 years of clinical trial experience. Her research focuses on targeted therapies and immunotherapeutic approaches for non-small cell lung cancer (NSCLC). She has been instrumental in bridging the gap between bench-side molecular discovery and bedside clinical application.',
'MD, Harvard Medical School (Class of 2005)', 'PhD, Molecular Biology (MIT, 2008)', 'Oncology Fellowship (Mayo Clinic, 2011)', 'Mayo Clinic Research Wing', 'Department of Thoracic Oncology', '200 First St. SW, Rochester, MN 55905', 'SJ'),

('411B', 'Dr. Marcus Thorne', 'MD', 'Head of Neurology', 'Head of Neurology', 'Johns Hopkins', 'Baltimore, MD', 'm.thorne@pharmalink.com', '+1 (555) 019-3390', 'Capacity Full', 0,
'Dr. Marcus Thorne specializes in neuro-degenerative disorders, targeted neurotransmitter mapping, and late-stage clinical safety investigations.',
'MD, Johns Hopkins University', 'PhD, Neurobiology', 'Neurology Fellowship, Boston Childrens Hospital', 'Johns Hopkins Medical Wing', 'Department of Neurology', 'Baltimore, MD', 'MT'),

('773C', 'Dr. Elena Rostova', 'MD, PhD', 'Principal Investigator', 'Principal Investigator', 'Dana-Farber', 'Boston, MA', 'e.rostova@pharmalink.com', '+1 (555) 019-2834', 'Accepting Participants', 1,
'Dr. Elena Rostova leads clinical innovation across oncology biomarker mapping and early phase clinical trial design.',
'MD, Columbia University', 'PhD, Molecular Pharmacology', 'Dana-Farber Cancer Institute Fellowship', 'Dana-Farber Research Facility', 'Clinical Discovery Lab', 'Boston, MA', 'ER'),

('105D', 'Dr. James Wilson', 'MD', 'Cardiothoracic Surgeon', 'Cardiothoracic Surgeon', 'Cleveland Clinic', 'Cleveland, OH', 'j.wilson@pharmalink.com', '+1 (555) 019-5511', 'Accepting Participants', 1,
'Dr. James Wilson is a pioneer in cardiovascular surgical trials and novel stent compound integrations.',
'MD, Stanford University', 'MSc, Biomedical Engineering', 'Cleveland Clinic Surgical Residency', 'Cleveland Clinic Cardiovascular Center', 'Cardiology Division', 'Cleveland, OH', 'JW'),

('882E', 'Dr. Amir Hassan', 'MD', 'Immunology Specialist', 'Immunology Specialist', 'UCSF Medical', 'San Francisco, CA', 'a.hassan@pharmalink.com', '+1 (555) 019-9922', 'Reviewing Applications', 1,
'Dr. Amir Hassan leads immunotherapy resistance research and cellular assay development.',
'MD, UCSF School of Medicine', 'PhD, Immunology', 'UCSF Immunotherapy Center', 'UCSF Medical Center', 'Division of Immunology', 'San Francisco, CA', 'AH'),

('MD-4421', 'Dr. Hiren Khant', 'MD', 'Neurology', 'Clinical Neurologist', 'Boston Medical', 'Boston, MA', 'aris.sato@pharmalink.com', '+1 (555) 019-2834', 'Accepting Participants', 1, 'Specialist in central nervous system pharmacology.', 'MD, Boston University', 'PhD, Neuroscience', 'Clinical Fellowship', 'Boston Medical Center', 'Neurology Department', 'Boston, MA', 'HK'),
('MD-8832', 'Dr. Manan Patel', 'MD', 'Oncology', 'Medical Oncologist', 'Dana-Farber', 'Boston, MA', 'e.jenkins@pharmalink.com', '+1 (555) 019-8772', 'Capacity Full', 0, 'Oncology clinical trial coordinator.', 'MD, Harvard Medical School', 'PhD, Biochemistry', 'Oncology Fellowship', 'Dana-Farber Center', 'Oncology Wing', 'Boston, MA', 'MP'),
('MD-1094', 'Dr. Marcus Lin', 'MD', 'Cardiology', 'Lead Cardiologist', 'Mayo Clinic', 'Rochester, MN', 'm.lin@pharmalink.com', '+1 (555) 019-3390', 'Accepting Participants', 1, 'Cardiovascular disease researcher.', 'MD, Johns Hopkins', 'PhD, Physiology', 'Cardiology Fellowship', 'Mayo Clinic', 'Cardiovascular Wing', 'Rochester, MN', 'ML');

-- Doctor Expertise & Contributions for Doctor 1 (Dr. Sarah Jenkins)
DECLARE @DocSarahId INT;
SELECT @DocSarahId = DoctorId FROM dbo.Doctors WHERE FullName = 'Dr. Sarah Jenkins';

IF @DocSarahId IS NOT NULL
BEGIN
    INSERT INTO dbo.DoctorExpertise (DoctorId, Tag)
    VALUES 
    (@DocSarahId, 'Immunotherapy'), 
    (@DocSarahId, 'Thoracic Oncology'), 
    (@DocSarahId, 'Gene Editing'), 
    (@DocSarahId, 'Biomarker Discovery'), 
    (@DocSarahId, 'Phase II/III Trials');

    INSERT INTO dbo.DoctorContributions (DoctorId, Title, Subtitle, Status)
    VALUES 
    (@DocSarahId, 'Lisinopril Efficacy Trials (Phase III)', 'Lead Investigator • 2018-2021', 'Completed'),
    (@DocSarahId, 'Novel Oncology Compound TX-409', 'Co-Author, Initial Safety Profiling • 2022-Present', 'Active Trial'),
    (@DocSarahId, 'Immunotherapy Resistance Markers', 'Published Research, NEJM • 2023', 'Published');
END

-- 4. Insert Scientists
INSERT INTO dbo.Scientists (FullName, Title, Institution, Location, ResearchFocus, LaboratoryCode, ExperienceYears, PublicationsCount, ActiveProjectsCount, CitationsCount, AvailabilityStatus, Status, Bio, PhDInfo, FellowshipInfo, AffiliationLabName, AffiliationLocation, AvatarInitials)
VALUES 
('Dr. Rosalind Franklin', 'Principal Biochemist', 'CERN Life Sciences', 'Geneva, Switzerland', 'Structural Biology, X-ray', 'LAB-A1-402', '20+ Yrs', 112, 8, 5890, 'Project Full', 'Active',
'Dr. Rosalind Franklin is a pioneering principal biochemist specializing in understanding the molecular structures of DNA, RNA, viruses, coal, and graphite. Her extensive research utilizes advanced X-ray diffraction techniques to uncover the foundational building blocks of life, significantly advancing the field of structural biology and biophysics.',
'Ph.D. in Physical Chemistry (University of Cambridge)', 'Postdoctoral Fellowship (King''s College London)', 'CERN Life Sciences Lab', 'Geneva, Switzerland', 'RF'),

('Dr. James Watson', 'Lead Geneticist', 'MIT Media Lab', 'Boston, MA, USA', 'Genomics, CRISPR', 'LAB-B2-115', '18+ Yrs', 95, 6, 4200, 'Accepting Collaborators', 'Active',
'Dr. James Watson focuses on synthetic genomics, gene therapy pathways, and CRISPR precision targeting.',
'Ph.D. in Genetics (Harvard University)', 'Fellowship in Molecular Genetics (MIT)', 'MIT Genomic Center', 'Boston, MA', 'JW'),

('Dr. Akira Tanaka', 'Senior Pharmacologist', 'Pfizer Innovation Labs', 'Tokyo, Japan', 'Drug Discovery, Kinetics', 'LAB-C3-990', '15+ Yrs', 80, 5, 3100, 'Accepting Collaborators', 'Active',
'Dr. Akira Tanaka leads high-throughput pharmacokinetics and medicinal chemistry pipelines.',
'Ph.D. in Pharmaceutical Sciences (University of Tokyo)', 'Postdoc, RIKEN Institute', 'Pfizer Global R&D Lab', 'Tokyo, Japan', 'AT'),

('Dr. Sarah Chen', 'Director of Bioinformatics', 'Stanford Data Science', 'Palo Alto, CA, USA', 'AI Modeling, Genomics', 'LAB-D4-551', '12+ Yrs', 64, 9, 2900, 'Accepting Collaborators', 'Active',
'Dr. Sarah Chen develops deep learning algorithms for protein folding and ligand binding prediction.',
'Ph.D. in Computational Biology (Stanford University)', 'Fellowship in AI Medicine (UC Berkeley)', 'Stanford Bio-X Lab', 'Palo Alto, CA', 'SC'),

('Dr. Marcus Thorne', 'Senior Process Chemist', 'Novartis Synthesis Lab', 'Basel, Switzerland', 'Scale-up, Synthesis', 'LAB-E5-712', '16+ Yrs', 75, 4, 3800, 'Project Full', 'Active',
'Dr. Marcus Thorne oversees chemical compound purity, crystallization, and industrial scale-up.',
'Ph.D. in Organic Chemistry (ETH Zurich)', 'Fellowship in Catalysis (Max Planck)', 'Novartis Central Lab', 'Basel, Switzerland', 'MT'),

('Dr. Elena Rostova', 'Chief Epidemiologist', 'Global Health Institute', 'London, UK', 'Trial Design, Biostats', 'LAB-F6-820', '14+ Yrs', 88, 7, 4500, 'Accepting Collaborators', 'Active',
'Dr. Elena Rostova designs adaptive clinical trial protocols and multi-center demographic analytics.',
'Ph.D. in Biostatistics (Imperial College London)', 'Fellowship in Clinical Trials (Oxford)', 'Global Health Institute', 'London, UK', 'ER'),

('Dr. Marcus Jensen', 'Senior Research Fellow', 'Harvard Medical', 'Boston, MA, USA', 'Neurology - Peptides', 'LAB-B2-115', '10+ Yrs', 45, 3, 1800, 'Project Full', 'On Leave', 'Specialist in neuro-peptide synthesis.', 'Ph.D., Harvard', 'Fellowship, MIT', 'Harvard Life Lab', 'Boston, MA', 'MJ'),
('Dr. Sarah Lin', 'Immunology Researcher', 'Stanford Medicine', 'Palo Alto, CA, USA', 'Immunology - T-Cells', 'LAB-C3-990', '8+ Yrs', 32, 4, 1200, 'Accepting Collaborators', 'Active', 'Specialist in CAR-T cell immunotherapy development.', 'Ph.D., Stanford', 'Fellowship, UCSF', 'Stanford Medical Wing', 'Palo Alto, CA', 'SL');

-- Scientist Expertise & Contributions for Dr. Rosalind Franklin
DECLARE @SciRosalindId INT;
SELECT @SciRosalindId = ScientistId FROM dbo.Scientists WHERE FullName = 'Dr. Rosalind Franklin';

IF @SciRosalindId IS NOT NULL
BEGIN
    INSERT INTO dbo.ScientistExpertise (ScientistId, Tag)
    VALUES 
    (@SciRosalindId, 'Biochemistry'), 
    (@SciRosalindId, 'X-ray Diffraction'), 
    (@SciRosalindId, 'Molecular Biology'), 
    (@SciRosalindId, 'DNA Structure'), 
    (@SciRosalindId, 'Viral Synthesis');

    INSERT INTO dbo.ScientistContributions (ScientistId, Title, Subtitle, Status)
    VALUES 
    (@SciRosalindId, 'DNA Molecular Structure Analysis', 'Biophysics Journal • 240 Citations', 'Published'),
    (@SciRosalindId, 'Viral RNA Mapping', 'Phase II Observation', 'Active Project'),
    (@SciRosalindId, 'Coal & Graphite Porosity Study', 'Materials Science Review', 'Archived');
END

-- 5. Insert Laboratories
INSERT INTO dbo.Laboratories (Name, SafetyLevel, Location, Description, ImageUrl, Affiliations)
VALUES 
('Helix Research Lab', 'Level 4 Bio-Safety Facility', 'Cambridge, MA', 
'Helix Research Lab is a premier Level 4 bio-safety facility dedicated to the advanced discovery, cellular mapping, and synthesis of novel therapeutic compounds. Equipped with next-generation cryogenic storage, automated high-throughput screening pipelines, and an integrated bioinformatics cluster, the facility accelerates the drug discovery lifecycle from target identification to Phase I readiness. Our infrastructure supports rigorous structural biology studies and complex virology research in a sterile, highly controlled clinical environment.',
'~/images/laboratory details page.png',
'Global Health Institute;National Biotech Consortium');

-- 6. Insert Medicines
INSERT INTO dbo.Medicines (CompoundId, Name, Category, PhaseStatus, NdcCode, Subtitle, OverviewText, DosageForm, Administration, Storage, GlobalStock, Availability, BoxedWarnings, MolecularWeight, Bioavailability, HalfLife, Metabolism, OriginatingLabName, OriginatingLabLocation, AdvisingDoctor)
VALUES 
('PL-8842', 'Glucophage-XR', 'Small Molecule', 'Phase III', 'NDC: 44921-102-12', 'Extended-release compound for metabolic glycemic control.', 'Indicated for the management of Type 2 Diabetes Mellitus. Acts by decreasing hepatic glucose production.', 'Oral Tablet (500mg)', 'Once Daily with Evening Meal', '20°C to 25°C', 15400, 'Available', 'Lactic acidosis warning in patients with renal impairment.', '165.62 g/mol', '~50-60%', '6.2 hours', 'Renal clearance', 'Apex BioPharma Labs', 'Cambridge, MA', 'Dr. Sarah Jenkins'),

('PL-104C', 'Atenolol-Beta', 'Monoclonal Antibody', 'Approved', 'NDC: 55219-440-88', 'Targeted beta-blocker for cardiac and cardiovascular efficacy.', 'A beta-blocker primarily used to treat high blood pressure and heart-associated chest pain. Demonstrated high efficacy in recent cardiovascular outcome trials, significantly reducing risks in high-risk demographic clusters.', 'Intravenous Infusion', 'Bi-weekly', '2°C to 8°C (Refrigerated)', 8500, 'Limited', 'Avoid abrupt cessation; risk of exacerbated angina.', '266.34 g/mol', '~50%', '6 to 7 hours', 'Hepatic (~50%)', 'Apex BioPharma Labs', 'Cambridge, MA', 'Dr. Marcus Thorne'),

('PL-991A', 'NeuroRex', 'Peptide', 'Phase I', 'NDC: 88120-301-45', 'Experimental peptide targeting neurodegenerative pathways.', 'Experimental compound targeting neurodegenerative pathways. Early trials show promising biomarker modulation.', 'Subcutaneous Injection', 'Twice Weekly', '-20°C (Frozen)', 420, 'Limited', 'Strict clinical monitoring required for immunogenic response.', '452.1 g/mol', '~35%', '3.5 hours', 'Peptidase hydrolysis', 'CERN Life Sciences Lab', 'Geneva, Switzerland', 'Dr. Rosalind Franklin'),

('PL-104X', 'Vaximune-Z', 'Vaccine', 'Suspended', 'NDC: 90123-112-99', 'Next-generation vaccine platform compound.', 'Development paused pending secondary safety data review from cohort B. Efficacy targets were met in preliminary stages.', 'Intramuscular Dose', 'Two-dose series', '-80°C (Ultra-cold)', 0, 'Unavailable', 'Clinical trial protocol currently on hold for safety audit.', 'N/A', 'N/A', 'N/A', 'N/A', 'Global Health Institute', 'London, UK', 'Dr. Elena Rostova'),

('PL-332X', 'OncoTarget-Alpha', 'Gene Therapy', 'Phase II', 'NDC: 67102-998-01', 'Precision oncology asset targeting specific genetic mutations.', 'Precision oncology asset targeting specific genetic mutations in solid tumors. Showing high selectivity in cellular assays.', 'Targeted IV Perfusion', 'Single cycle', '-150°C (Cryopreservation)', 180, 'Available', 'Cytokine release syndrome monitoring mandatory.', '1250.4 g/mol', '100% IV', '14 days', 'Cellular uptake', 'Stanford Bio-X Lab', 'Palo Alto, CA', 'Dr. Sarah Chen'),

('CMP-1029', 'Amoxicillin', 'Antibiotic', 'Approved', 'NDC: 12345-102-01', 'Broad-spectrum antibiotic.', 'Standard formulary antibiotic for bacterial treatment.', 'Capsule (500mg)', 'Every 8 Hours', '15°C to 30°C', 12500, 'Available', 'Hypersensitivity reactions may occur.', '365.4 g/mol', '~74-92%', '1.0 hour', 'Renal', 'Apex BioPharma Labs', 'Cambridge, MA', 'Dr. Hiren Khant'),

('CMP-8431', 'Lisinopril', 'Cardiovascular', 'Approved', 'NDC: 12345-843-02', 'ACE inhibitor for hypertension.', 'Indicated for hypertension and adjunctive therapy for heart failure.', 'Tablet (10mg)', 'Once Daily', '15°C to 30°C', 850, 'Limited', 'Do not administer during pregnancy.', '405.5 g/mol', '~25%', '12 hours', 'Renal', 'Mayo Clinic Research Wing', 'Rochester, MN', 'Dr. Marcus Lin'),

('CMP-5520', 'Ibuprofen', 'Analgesic', 'Approved', 'NDC: 12345-552-03', 'NSAID analgesic and anti-inflammatory.', 'Nonsteroidal anti-inflammatory drug.', 'Tablet (400mg)', 'Every 4-6 Hours', '15°C to 30°C', 0, 'Unavailable', 'Gastrointestinal bleeding risk with prolonged use.', '206.29 g/mol', '~80%', '2.0 hours', 'Hepatic', 'Apex BioPharma Labs', 'Cambridge, MA', 'Dr. Sarah Jenkins'),

('PL-NVXR', 'NeuroVance XR', 'Small Molecule', 'Phase III Approved', 'NDC: 12345-678-90', 'Extended-release neuro-modulator for chronic neuropathic pain management.',
'NeuroVance XR targets specific voltage-gated calcium channels in the central nervous system, reducing the release of pro-nociceptive neurotransmitters. Demonstrated efficacy in multi-center double-blind placebo-controlled trials across diverse demographics.',
'Oral Capsule (150mg)', 'Once Daily', '15°C to 30°C', 4500, 'Available',
'Risk of respiratory depression when co-administered with CNS depressants. Not approved for pediatric patients under 18 years of age. Monitor for sudden mood alterations or suicidal ideation.',
'384.5 g/mol', '~60%', '8.5 hours', 'Hepatic (CYP3A4)', 'Apex BioPharma Labs', 'Cambridge, MA', 'Dr. Sarah Jenkins');

-- Side effects and pharmacies for NeuroVance XR
DECLARE @MedNeuroVanceId INT;
SELECT @MedNeuroVanceId = MedicineId FROM dbo.Medicines WHERE CompoundId = 'PL-NVXR';

IF @MedNeuroVanceId IS NOT NULL
BEGIN
    INSERT INTO dbo.MedicineSideEffects (MedicineId, EffectName, Percentage)
    VALUES 
    (@MedNeuroVanceId, 'Somnolence', '14.2%'),
    (@MedNeuroVanceId, 'Dizziness', '10.5%'),
    (@MedNeuroVanceId, 'Peripheral Edema', '8.1%');

    INSERT INTO dbo.MedicinePharmacies (MedicineId, PharmacyName, Address, StockStatus)
    VALUES 
    (@MedNeuroVanceId, 'MGH Central Pharmacy', '55 Fruit St, Boston, MA 02114', 'In Stock'),
    (@MedNeuroVanceId, 'Longwood Medical Dispensary', '330 Brookline Ave, Boston, MA', 'Low Stock');
END

-- 7. Insert Sample Requests
INSERT INTO dbo.SampleRequests (Username, MedicineName, Category, AdvisedBy, GlobalStock, Availability, Status)
VALUES 
('John', 'Amoxicillin', 'Antibiotic', 'Dr. Sarah Jenkins', 12500, 'Available', 'Pending'),
('Mark', 'Lisinopril', 'Cardiovascular', 'Dr. Marcus Lin', 850, 'Limited', 'Pending'),
('Richard', 'Ibuprofen', 'Analgesic', 'Dr. Hiren Khant', 0, 'Unavailable', 'Rejected');

-- 8. Insert System Alerts
INSERT INTO dbo.SystemAlerts (AlertType, Title, Description, TimeAgo)
VALUES 
('Warning', 'Location Sync Failed', 'Boston Medical Center API timeout.', '10 mins ago'),
('Success', 'New Protocol Approved', 'Protocol X-789 has been signed off.', '2 hours ago'),
('Info', 'System Update Scheduled', 'Maintenance window at 02:00 EST.', '5 hours ago');
GO

PRINT '====================================================';
PRINT 'PharmaLinkDB database setup & seed completed 100%!';
PRINT '====================================================';
