drop database if exists appointmentDb;

create database appointmentDb;

use appointmentDb;

create table patient_tbl(
	id int primary key,
	fName varchar(45) not null, 
	lName varchar(45) not null, 
	address varchar(45), 
	contact varchar(20)
);

create table doctor_tbl(
	id int primary key, 
	fName varchar(45) not null,
	lName varchar(45) not null, 
	avail varchar(45)
);

create table appointment_tbl(
    appointment_id int AUTO_INCREMENT PRIMARY KEY, 
    date date not null, 
    time time not null, 
    patient_id int, 
    doctor_id int,
    foreign key (patient_id) references patient_tbl(id),
    foreign key (doctor_id) references doctor_tbl(id)
);

create table availability_tbl(
    avail int, 
    date date not null, 
    time time not null,
    appointment_id int,
    primary key (avail, appointment_id),
    foreign key (appointment_id) references appointment_tbl(appointment_id)
);


