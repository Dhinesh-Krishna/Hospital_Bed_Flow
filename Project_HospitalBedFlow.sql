create database HospitalBedFlow;
GO

use HospitalBedFlow
Go

create schema Facility;
GO

create schema Patient_Care;
Go

create table Facility.Ward(
	ward_id int identity(1,1) primary key,
	ward_no int not null,
	ward_name varchar(50) not null,
	ward_floor int not null
);
GO



create table Facility.Bed(
	bed_id int identity(1,1) primary key,
	bed_no varchar(50) not null,
	bed_status varchar(10) not null default 'Free',
	ward_id int not null,
	foreign key (ward_id) references Facility.Ward(ward_id)
);
Go



create table Patient_Care.Patient(
	patient_id int identity(1,1) primary key,
	patient_name varchar(100) not null,
	patient_age int not null,
	patient_gender varchar(20) not null,
	patient_diagnosis varchar(100) not null
);
Go

create table Patient_Care.Admission(
	admission_id int identity(1,1) primary key,
	patient_id int not null,
	bed_id int not null,
	admit_date date not null,
	discharge_date date null
	foreign key (patient_id) references Patient_Care.Patient(patient_id),
	foreign key (bed_id) references Facility.Bed(bed_id)
);
GO


select table_schema, table_name from INFORMATION_SCHEMA.tables;

insert into Facility.Ward(ward_no,ward_name,ward_floor) values 
(1,'ICU',1),
(2,'General',2),
(3,'Pediatrics',3);
GO

select * from Facility.Ward;
GO

insert into Facility.Bed(bed_no,bed_status,ward_id) values
('19-ICU','Occupied', 1),
('20-ICU','Occupied',1),
('11-GEN','Free',2),
('12-PED','Occupied',3),
('12-GEN','Free',2),
('13-PED','Free',3)
Go

select * from Facility.Bed;

insert into Patient_Care.Patient(patient_name,patient_age,patient_gender,patient_diagnosis) values
('Dhinesh',22, 'Male','Chest Pain'),
('Samantha',21, 'Female','Knee Pain'),
('Pooja',20, 'Female','Heart Attck'),
('Anjali',23, 'Female','Diabetes'),
('Arjun',21, 'Male','Low Pressure'),
('Veeresh',24, 'Male','Thyphoid'),
('Ragavi',25, 'Female','Dengu'),
('Rahul',22, 'Male','Asthma')
Go

select * from Patient_Care.Patient;

insert into Patient_Care.Admission(patient_id, bed_id, admit_date,discharge_date) values
(1,2,'2026-11-28','2026-12-20'),
(3,4,'2026-09-21','2026-10-19'),
(1,2,'2026-08-22',NULL),
(1,2,'2026-11-28',NULL),
(1,2,'2026-11-28',NULL),
(1,2,'2026-11-28',NULL),
(1,2,'2026-11-28',NULL),
(1,2,'2026-11-28',NULL)
GO

select * from Patient_Care.Admission;
Go


select patient_name, patient_age, patient_gender from Patient_Care.Patient
where patient_id in (select patient_id from Patient_Care.Admission);
Go

Select p.patient_name, p.patient_age, a.admit_date, a.discharge_date 
from Patient_Care.Patient p join Patient_Care.Admission a 
on p.patient_id = a.patient_id;

--Window Function 

select bed_id, bed_no,
	row_number() over (order by bed_status DESC) as RnkNo
from Facility.Bed;

--View

create view Facility.vw_BedStatus 
as

select bed_id,bed_no from Facility.Bed where bed_status = 'Free'

Go
select * from Facility.vw_BedStatus;

--Storage Procedure

create Procedure Facility.sp_BedFlow
as
Begin
	select bed_id, bed_no from Facility.Bed where bed_status = 'Free'
End
Go

Execute Facility.sp_BedFlow;

--CTE
with BedFree
as
(select bed_id,bed_no from Facility.Bed where bed_status = 'Free'
)

select * from BedFree
Go


--

select avg(datediff(DAY,admit_date, discharge_date))
as avg_icu_days
from Patient_Care.Admission 
where discharge_date is not null and 
bed_id in 
	(select bed_id 
	from Facility.Bed 
	where ward_id = 1);
