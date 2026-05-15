-- drop database medical_examination;
create database medical_examination;
use medical_examination;

create table PATIENTS(
    patient_id varchar(10) primary key,
    full_name varchar(100) not null,
    phone_number varchar(10) not null unique,
    gender varchar(20) not null,
    date_of_birth date
);

create table DOCTORS(
    doctor_id varchar(10) primary key,
    full_namedoctor varchar(100) not null,
    specialty varchar(50) not null,
    phone_numberdoctor varchar(10) not null unique,
    rating decimal(2,1) not null
);

create table APPOINTMENTS(
    appointment_id varchar(10) primary key,
    patient_id varchar(10) not null,
    doctor_id varchar(10) not null,
    appointment_time datetime not null,
    fee decimal(10,2) not null,
    status enum('Booked','Completed','Cancelled'),

    foreign key(patient_id) references PATIENTS(patient_id),
    foreign key(doctor_id) references DOCTORS(doctor_id)
);

create table MEDICAL_RECORDS(
    record_id varchar(10) primary key,
    appointment_id varchar(10) not null,
    symptoms varchar(100) not null,
    diagnosis varchar(100) not null,
    prescription varchar(100) not null,
    record_date datetime not null,

    foreign key(appointment_id) references APPOINTMENTS(appointment_id)
);

create table VISIT_LOG(
    log_id varchar(10) primary key,
    record_id varchar(10) not null,
    doctor_id varchar(10) not null,
    log_time datetime not null,
    note varchar(100) not null,

    foreign key(record_id) references MEDICAL_RECORDS(record_id),
    foreign key(doctor_id) references DOCTORS(doctor_id)
);

-- INSERT DATA

insert into PATIENTS(patient_id,full_name,phone_number,gender,date_of_birth)
values
('1','Nguyen Thi Lan','0901234567','Female','1999-03-12'),
('2','Tran Van Minh','0902345678','Male','1996-11-25'),
('3','Le Hoai Phuong','0913456789','Female','2001-07-08'),
('4','Pham Duc Anh','0984567890','Male','1998-01-19'),
('5','Hoang Ngoc Mai','0975678901','Female','2000-09-30');

insert into DOCTORS
(doctor_id,full_namedoctor,specialty,phone_numberdoctor,rating)
values
('1','BS. Nguyen Van Hai','Noi','0931112223',4.8),
('2','BS. Tran Thu Ha','Nhi','0932223334',5.0),
('3','BS. Le Quoc Tuan','Ngoai','0933334445',4.6),
('4','BS. Pham Minh Chau','Da lieu','0934445556',4.9),
('5','BS. Hoang Gia Bao','Tim mach','0935556667',4.7);

insert into APPOINTMENTS
(appointment_id,patient_id,doctor_id,appointment_time,fee,status)
values
('7001','1','1','2024-05-20 08:00:00',200000,'Booked'),
('7002','2','2','2024-05-20 09:30:00',250000,'Completed'),
('7003','3','3','2024-05-20 10:15:00',300000,'Booked'),
('7004','4','5','2024-05-21 07:00:00',350000,'Completed'),
('7005','5','4','2024-05-21 08:45:00',220000,'Cancelled');

insert into MEDICAL_RECORDS
(record_id,appointment_id,symptoms,diagnosis,prescription,record_date)
values
('8001','7002','Sot cao, ho','Viem hong','Paracetamol + siro ho','2024-05-20 10:00:00'),
('8002','7004','Dau nguc nhe','Theo doi tim mach','Vitamin + tai kham','2024-05-21 08:00:00'),
('8003','7001','Dau bung','Roi loan tieu hoa','Men tieu hoa','2024-05-20 09:00:00'),
('8004','7003','Dau vai gay','Cang co','Giam dau + nghi ngoi','2024-05-20 11:00:00'),
('8005','7005','Ngua da','Di ung','Thuoc boi ngoai da','2024-05-21 09:00:00');

insert into VISIT_LOG
(log_id,record_id,doctor_id,log_time,note)
values
('1','8003','1','2024-05-20 09:05:00','Da kham lan dau'),
('2','8001','2','2024-05-20 10:05:00','Hoan tat kham'),
('3','8004','3','2024-05-20 11:10:00','Tu van vat ly tri lieu'),
('4','8002','5','2024-05-21 08:10:00','Huong dan tai kham'),
('5','8005','4','2024-05-21 09:05:00','Benh nhan huy hen');

-- SELECT

select * from PATIENTS;
select * from DOCTORS;
select * from APPOINTMENTS;
select * from MEDICAL_RECORDS;
select * from VISIT_LOG;

-- Tăng 10% phí khám:
-- status = Completed
-- bệnh nhân sinh trước năm 2000


update APPOINTMENTS A
join PATIENTS P
on A.patient_id = P.patient_id
set A.fee = A.fee * 1.10
where A.status = 'Completed'
and year(P.date_of_birth) < 2000;


-- Xóa visit_log trước ngày 20/05/2024

delete from VISIT_LOG
where log_time < '2024-05-20';


--  Liệt kê các thông tin bác sĩ gồm full_name, specialty và rating của những bác sĩ có rating lớn hơn 4.7 hoặc thuộc chuyên khoa “Nhi”.

select full_namedoctor, specialty, rating
from DOCTORS
where rating > 4.7
or specialty = 'Nhi';

-- Liệt kê các thông tin bệnh nhân gồm full_name và phone_number của những bệnh nhân có ngày sinh trong khoảng từ 1998-01-01 đến 2001-12-31 và số điện thoại bắt đầu bằng “090”.


select full_name, phone_number
from PATIENTS
where date_of_birth between '1998-01-01' and '2001-12-31'
and phone_number like '090%';

--  Liệt kê các phiếu hẹn gồm appointment_id, appointment_time và fee, trong đó danh sách được sắp xếp theo fee giảm dần và chỉ hiển thị 2 phiếu ở trang thứ hai.

select appointment_id, appointment_time, fee
from APPOINTMENTS
order by fee desc
limit 2 offset 2;