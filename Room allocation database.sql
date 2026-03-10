create database university;
use university;
create table user( 
user_id int primary key,
username varchar(30),
usertype varchar(25),
email varchar(25)
);

create table room( 
room_id int primary key,
roomname varchar(30),
roomtype varchar(25),
capacity int
);

create table booking( 
booking_id int primary key,
user_id int REFERENCES user(user_id),
room_id int REFERENCES room(room_id),
booking_date date,
start_time time,
end_time time);


create table teacher( 
tutor_id int primary key,
tutor_name varchar(30) not null,
AddressLine varchar(30),
City varchar(25),
Postcode varchar(25),
module varchar(50) references module(module_code)
);

create table module( 
module_code varchar(25) primary key,
module_name varchar(50) not null
);

create table student(
stdid varchar(10) primary key,
stdname varchar(50) not null,
email varchar(25) unique,
phone varchar(15),
academic_year year not null);

insert into student values('22463526','Giriraj Paudel', 'giriraj24@gmail.com','07772323432',2025);
insert into student values('22463527','Dilip sah', 'dilipsah@gmail.com','07772323452',2025);
insert into student values('22463528','Ramana Singh', 'singhramana2@gmail.com','07772323865',2025);
insert into student values('22463529','Susma Panjiyar', 'susma213@gmail.com','07772323754',2025);


insert into teacher values (101,'Harry Brook','20 High Street', 'Feltham', 'TW14 4YB','BD201');
insert into teacher values (102,'Matthew Potts','86 High Street','Hounslow', 'TW3 0BR','CS220');
insert into teacher values (103,'Josh Tongue','56 Hounslow Road','Feltham', 'TW13 0WA','CS220');
insert into teacher values (104,'Emma Lamb','186 Staines Road','Feltham','TW4 1AC','BD201');

insert into booking values(111, 10, 303, '2026-03-10', '10:00', '10:30');
insert into booking values(112, 11, 304, '2026-03-10', '14:00', '15:00');
insert into booking values(113, 10, 303, '2026-03-11', '11:00', '11:30');
insert into booking values(114, 10, 305, '2026-03-11', '17:00', '18:00');
insert into booking values(115, 11, 307, '2026-03-12', '11:30', '12:00');

insert into room values('301','IT Room', 'Computer Lab', 20);
insert into room values('302','IT Room', 'Gaming Lab', 26);
insert into room values('303','Study Room','Study Room', 4);
insert into room values('304','Lecture Hall', 'Class Room', 50);
insert into room values('305','IT Room', 'Computer Lab', 36);
insert into room values('306','Study Room', 'Study Room', 1);
insert into room values('307','IT Room', 'Gaming Lab', 30);
insert into room values('308','IT Room', 'Computer Lab', 26);
insert into room values('309','IT Room', 'Computer Lab', 18);


insert into user values(10, 'Giriraj', 'Student', 'paudel1@gmail.com'); 
insert into user values(11, 'Dilip', 'Student', 'dilip12@gmail.com');

select room_id, roomname from room where capacity >30


