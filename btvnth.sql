create database btth;
use btth;

create table Patients (
Patient_ID varchar(5) primary key,
Full_Name varchar(100) not null,
Admission_Time datetime default current_timestamp
);

create table Vitals_Logs (
Log_ID int primary key auto_increment,
Patient_ID varchar(5),
Heart_Rate int CHECK(Heart_Rate > 0),
Blood_Pressure varchar(100),
Record_Time datetime default current_timestamp,
foreign key (Patient_ID) references Patients(Patient_ID)
);

INSERT INTO Patients (Patient_ID, Full_Name, Admission_Time) VALUES
('P001', 'Nguyen Van A', '2026-05-01 08:30:00'),
('P002', 'Tran Thi B', '2026-05-02 09:15:00'),
('P003', 'Le Van C', '2026-05-03 10:00:00'),
('P004', 'Pham Thi D', '2026-05-04 11:45:00'),
('P005', 'Hoang Van E', '2026-05-05 13:20:00');

INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time) VALUES
('P001', 72, '120/80', '2026-05-01 09:00:00'),
('P001', 75, '118/79', '2026-05-01 12:00:00'),
('P002', 80, '130/85', '2026-05-02 10:00:00'),
('P002', 78, '128/84', '2026-05-02 14:00:00'),
('P003', 65, '110/70', '2026-05-03 11:00:00'),
('P004', 90, '140/90', '2026-05-04 12:30:00');

INSERT INTO Vitals_Logs (Patient_ID, Blood_Pressure, Record_Time) VALUES
('P001','120/80', '2026-05-01 09:00:00');
create index idx_Patient_Record on Vitals_Logs(Patient_ID,Record_Time desc);
show index from Vitals_Logs;

create view ER_Dashboard_View as 
select p.Full_Name, v.Heart_Rate, v.Blood_Pressure, COALESCE (CAST(Heart_Rate AS CHAR),'Pending'),
case when v.Heart_Rate > 120 or v.Heart_Rate < 50 then 'CRITICAL'
when v.Heart_Rate is null then 'PENDING' else 'STABLE'
end as Urgency_Level
from Vitals_Logs v
left join Patients p on p.Patient_ID = v.Patient_ID;

select * from ER_Dashboard_View;

update ER_Dashboard_View 
set Heart_Rate = 99
where Patient_ID = 'P001';
-- Không update được vì view này có nối bảng
