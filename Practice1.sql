CREATE DATABASE database1;
use database1; 
show databases;
CREATE TABLE if not exists student(
	ID int,
	name VARCHAR(70),
    age int check( age>10),
    city varchar(20) default("annoymous"),
    grade char(1) default('C'),
    primary key(ID,city),
    constraint na check (age>0 and id !=null)
);select * from student;
drop table if exists student1,student;
insert into student(ID,name,age) values
(12309034,"Nayeem", 23),
(12309033,"jahid",25),
(12309032,"Mimi",22),
(12309036,"Asif",24),(12309003,"Emon",22),
(12309005,"hasan",23),
(12309006,"himel",24),
(12309038,"Tahasin",23),
(12309039,"Robi Talukdar",23),
(12309040,"Sajjad",23);


select *from student;
drop table student;
drop database if exists data1;
show databases;
show tables;




create table if not exists racer(
	Id int ,
    name varchar(20)	 default ("anoymous"),
    age int				 check (age>=18)	default(17)  ,
    grade varchar(1),
    city varchar(20)	 default ("Dhaka"),
    constraint cons_name check (Id<20 and age >=18) ,
    primary key (Id,name)
);
insert into racer(Id,name,age) values(10,"Tahmid",30);
insert into racer(Id,name,age,city)  values (01,"Tahsibul",19,"Rajshahi"),(02,"Rafiq",20,"Dhaka"),(03,"RObi",19,"Dhaka");
INSERT INTO racer (Id, name, age, grade, city)VALUES
 (1, 'Rahim', 22, 'A', 'Dhaka'),
 (2, 'Karim', 25, 'B', 'Chattogram'),
 (3, 'Sadia', 19, 'C', 'Sylhet'),
 (4,"rahaul", 20, 'B', 'Rajshahi'),
 (5, "Jakir",30,'A', 'Khulna');
select *from racer;
drop table racer;

select *
from racer
where age<20
 limit 3;
# where city	not in("dhaka","khulna","Comilla")
select distinct city from racer where age  not between 20 and 29 and grade in ('a','b','c') limit 1;

select * 
from racer
where age>=18
order by name asc
limit 10;

select name ,age  from racer where age not between 20 and 30 order by  age asc limit 10;
select min(age) from racer where city in("dhaka");
select count(name) from racer;
select max(grade),name  from racer where grade not in ('A');
# SYNTEX OF GROUP BY : select GRP_NAEM    from table_name    group by GRP_NAME;
select city,count(name) from racer group by city;
select city,count(name) from racer group by city;
select age,count(age) from racer group by age;
select city ,max(age) from racer group by city;
select age,max(grade) from racer group by age order by age asc;
select 	age,grade,count(grade) from racer group by age,grade order by age asc;
select city,avg(age) from racer group by city order by avg(age) asc;			# import 

create database shop;
use shop;
create table if not exists purchase(
	customer_id int not null primary key,
    customer varchar(100),
    mode varchar (100),#mode means payment mathod like Netbanking creaditcard,dabitcard;
    city varchar (20)# different famous city of bd;
);
INSERT INTO purchase (customer_id, customer, mode, city) VALUES
(1, 'Rahim Uddin', 'Netbanking', 'Dhaka'),
(2, 'Karim Ahmed', 'Credit Card', 'Chattogram'),
(3, 'Shamima Akter', 'Debit Card', 'Sylhet'),
(4, 'Hasan Mahmud', 'Netbanking', 'Rajshahi'),
(5, 'Nusrat Jahan', 'Credit Card', 'Khulna'),
(6, 'Tanvir Hossain', 'Debit Card', 'Barisal'),
(7, 'Farzana Rahman', 'Netbanking', 'Rangpur'),
(8, 'Mehedi Hasan', 'Credit Card', 'Mymensingh'),
(9, 'Sadia Islam', 'Debit Card', 'Dhaka'),
(10, 'Abdul Kader', 'Netbanking', 'Chattogram');
select mode ,count(customer) from purchase group by mode order by count(customer);
select * from shop.purchase;
CREATE TABLE student (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT,
    grade CHAR(1),
    city VARCHAR(50)
);
truncate table student;
INSERT INTO student (rollno, name, marks, grade, city)
VALUES
(101, 'anil', 78, 'C', 'Pune'),
(102, 'bhumika', 93, 'A', 'Mumbai'),
(103, 'chetan', 85, 'B', 'Mumbai'),
(104, 'dhruv', 96, 'A', 'Delhi'),
(105, 'emanuel', 12, 'F', 'Delhi'),
(106, 'farah', 82, 'B', 'Delhi');select *from student;
select city,count(name) from shop.student group by city having max(marks)>90;
delete from student where marks<80;
alter table student
drop column grade;
alter table student add column grade varchar(2);


#2:25:00    Join
#inner join
create table student1(
	student_id int primary key,
    name varchar(30)
);
INSERT INTO student1 (student_id, name)
VALUES
(1, 'Anil'),
(2, 'Bhumika'),
(3, 'Chetan'),
(4, 'Dhruv'),
(5, 'Farah');

create table course(
	student_id int primary key,
    course varchar(50)
);
INSERT INTO course (student_id, course)
VALUES
(1, 'Computer Science'),
(2, 'Electrical Engineering'),
(3, 'Mechanical Engineering'),
(4, 'Civil Engineering'),
(5, 'Information Technology');
select * from student1;
select *from course;
#for inner join



