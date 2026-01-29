create database database2;
use database2;
create table stock(
	serial_num int primary key,
	name char(20),
    price int ,
    dat date
);
insert into stock values (01,"Square",202);
insert into stock values (02,"Gp phone",280);
select *from stock;
insert into stock values (03,"walton",187);
drop  database if exists database1 ;