CREATE DATABASE EXAM_PRACTICE;
USE EXAM_PRACTICE;

create table student (
	student_id int primary key auto_increment,
    full_name varchar(20) not null,
    email varchar(50) not null unique,
    phone char(11) not null unique
);
create table course (
	course_id int primary key auto_increment,
    course_name varchar(20) not null,
	credit int not null check(credit > 0)
);
create table enrollment (
	student_id int,
    course_id int,
    grade decimal(4,2) check (grade between 0 and 10),
    constraint pk_enrollment primary key(student_id,course_id),
    constraint fk_enroll_student 
        foreign key (student_id) references student(student_id),
    constraint fk_enroll_course 
        foreign key (course_id) references course(course_id)
);
insert into student(full_name,email,phone)
values ('Dinh Quang Huy','quanghuy432006@gmail.com','0984046231'),
('Nguyen Duc Anh','ducanh432006@gmail.com','0984046232'),
('Nguyen Dinh Son','dinhson432006@gmail.com','0984046233'),
('Nguyen Viet Trung','viettrung432006@gmail.com','0984046234'),
('Phan Thuan Thanh','thuanthanh432006@gmail.com','0984046235');

insert into Course (course_name, credit) values
('Cơ sở dữ liệu',1),
('Lập trình Java',2),
('Cấu trúc dữ liệu',3),
('Mạng máy tính',4),
('Trí tuệ nhân tạo',5);
insert into enrollment(student_id, course_id, grade) values
(1, 1, 9.0),
(1, 2, 8.5),
(2, 3, 7.0),
(3, 3, 9.0),
(4, 5, 8.0);

select*from student;
update enrollment 
set grade = 9.0
where student_id = 2 and course_id = 3;
select grade from enrollment
where student_id = 2 and course_id = 3;
select full_name'Họ tên',email'email',phone'Số điện thoại' from student;