create database if not exists college_db;
use college_db;

-- Create a table student where roll_no is a PRIMARY KEY.
-- Create a table where name cannot be NULL.
-- Create a table where age must be greater than or equal to 18 using CHECK constraint.
-- Create a table course.
-- Create a table where city default value should be 'Mumbai'.
-- Create a table where email must be UNIQUE.
-- Create a table date with date datatype

create table student(
 roll_no int primary key,
 name varchar(20) not null,
 age tinyint check(age>=18),
 course varchar(10),
 city varchar(20) default "mumbai",
 email varchar(30) unique,
 date date
 );
 
 desc student;


insert into student_info values
(1,'Amit',20,'BCA','Mumbai','amit@gmail.com','2022-01-01'),
(2,'Riya',19,'BBA','Pune','riya@gmail.com','2022-02-11'),
(3,'Sanjay',21,'BCA','Delhi','sanjay@gmail.com','2022-03-10'),
(4,'Neha',22,'BA','Chennai','neha@gmail.com','2022-04-18'),
(5,'Vikas',23,'BSc','Mumbai','vikas@gmail.com','2022-05-25'),
(6,'Karan',24,'BCA','Pune','karan@gmail.com','2022-06-21'),
(7,'Rohan',25,'BCom','Delhi','rohan@gmail.com','2022-07-15'),
(8,'Tara',20,'BBA','Mumbai','tara@gmail.com','2022-08-19'),
(9,'Kabir',22,'BSc','Delhi','kabir@gmail.com','2022-09-12'),
(10,'Simran',19,'BA','Chennai','simran@gmail.com','2022-10-05'),
(11,'Meena',20,'BCA','Pune','meena@gmail.com','2022-11-02'),
(12,'Aditya',21,'BBA','Mumbai','aditya@gmail.com','2022-12-01'),
(13,'Priya',23,'BSc','Delhi','priya@gmail.com','2023-01-11'),
(14,'Sneha',24,'BCom','Pune','sneha@gmail.com','2023-02-28'),
(15,'Rahul',22,'BCA','Mumbai','rahul@gmail.com','2023-03-19'),
(16,'Manoj',25,'BBA','Delhi','manoj@gmail.com','2023-04-22'),
(17,'Anita',21,'BA','Chennai','anita@gmail.com','2023-05-14'),
(18,'Arjun',23,'BCom','Mumbai','arjun@gmail.com','2023-06-17'),
(19,'Dev',20,'BCA','Pune','dev@gmail.com','2023-07-20'),
(20,'Isha',22,'BBA','Delhi','isha@gmail.com','2023-08-29'),
(21,'Pooja',23,'BSc','Mumbai','pooja@gmail.com','2023-09-12'),
(22,'Krish',19,'BA','Pune','krish@gmail.com','2023-10-05'),
(23,'Mahesh',24,'BCA','Chennai','mahesh@gmail.com','2023-11-14'),
(24,'Nikita',20,'BBA','Delhi','nikita@gmail.com','2023-12-26'),
(25,'Harsh',22,'BSc','Pune','harsh@gmail.com','2024-01-09'),
(26,'Ravi',23,'BCom','Mumbai','ravi@gmail.com','2024-02-18'),
(27,'Geeta',21,'BA','Delhi','geeta@gmail.com','2024-03-21'),
(28,'Suresh',24,'BCA','Pune','suresh@gmail.com','2024-04-30'),
(29,'Nisha',20,'BBA','Mumbai','nisha@gmail.com','2024-05-20'),
(30,'Tania',23,'BCom','Chennai','tania@gmail.com','2024-06-25');

-- Questions on Aggregate Functions
-- Count total number of students.
select count(*) from students;
-- Count number of students from Mumbai.
select count(*) from student where city = "mumbai";
-- Count number of students in each course.
select course,count(*) from syudent group by course;
-- Calculate total age of all students.
select sum(age) from student;
-- Calculate average / mean age of students.
select avg(age) from students;
-- Calculate average age for each course.
select course,avg(age)from student group by course;
-- Find student with maximum age
select max(age) from student;
-- Find student with minimum age.
select min(age) from student;
-- Combined Queries
-- Find maximum age in each course.

-- Find minimum age in each course.

-- Display courses with average age greater than 21.
select course,avg(age) as avg_age from student group by course having avg_age > 21;
-- Display total age for each city.

-- Count number of students in each city.
