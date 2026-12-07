--Displaying all tables 

--Schema Facility
select * from Facility.Ward;
select * from Facility.Bed;

--Schema Patient_Care
select * from Patient_Care.Patient;
select * from Patient_Care.Admission;


--Patient is curretlt admitted, not yet discharged

select patient_name, patient_age, patient_gender from Patient_Care.Patient
where patient_id in (select patient_id from Patient_Care.Admission where discharge_date IS NULL);
Go

--Used join for showing the detail from admit_date to discharge_date everything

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

