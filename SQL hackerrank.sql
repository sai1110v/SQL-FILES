create database hackerrank

use hackerrank
 
 create table student_information
(
rollno int , name varchar(20), advisor int)

create table faculty_information
(
empid int  , gender varchar(10), salary bigint) 

insert into student_information (rollno, name, advisor) values
(1, 'robert', 2),
(2, 'claire', 1),
(3, 'kimay', 2)

insert into faculty_information values ( 1 , 'm' , 21000) , (2 , 'f' , 18000)



select s.rollno , s.name from  faculty_information f ,  student_information s  where s.advisor = f.empid and  ((f.gender = 'm' and f.salary >15000) or (f.gender = 'f' and f.salary > 20000))
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

create table emp_table (empid int, name varchar(20), divisor varchar(10))

create table last_quarter_bonus( empid int, bonus bigint)

insert into emp_table values(1, 'julia', 'HR'),
(2, 'samantha', 'Tech'),
(3, 'richard', 'HR')

insert into last_quarter_bonus values(1, 2000),
                                     (2, 5500),
                                     (3, 6240)



SELECT e.empid, e.name FROM emp_table e JOIN last_quarter_bonus b ON e.empid = b.empid WHERE e.divisor = 'HR' AND b.bonus >= 5000
-------------------------------------------------------------------------------------------------------------------------------------------------
create table price_today (stock_code varchar(20), price int)

create table price_tomorrow(stock_code varchar(20), price int)

insert into price_today values ('TITAN', 560),
                               ('MRF', 950),
                               ('GOOGL', 200)
                               


insert into price_tomorrow values ('TITAN', 750),
                               ('MRF', 800),
                               ('GOOGL', 210)
                               

select distinct ptd.stock_code from price_today ptd, price_tomorrow pto where ptd.price < pto.price order by ptd.stock_code asc

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
create table student_table(rollno int, name varchar(20))

create table exam_marks(rollno int, sub1 int, sub2 int, sub3 int)



insert into student_table values(1, 'shiela'),
                                (2, 'rachel'), 
                                (3, 'christoper')



insert into exam_marks values(1, 32, 48,64)
insert into exam_marks values(2, 24, 21, 25)
insert into exam_marks values(3, 55, 12, 10)


select s.rollno , s.name from student_table s , exam_marks m where s.rollno = m.rollno and  (m.sub1+m.sub2+m.sub3) < 100
------------------------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE CUSTOMERS(CUSTOMER_ID INT, NAME VARCHAR(20), PHONE_NUMBER INT, COUNTRY VARCHAR(20))

INSERT INTO CUSTOMERS VALUES(1, 'RAGHAV', 95134134, 'INDIA')
INSERT INTO CUSTOMERS VALUES(2, 'JAKE', 52341351, 'USA')
INSERT INTO CUSTOMERS VALUES(3, 'ALICE', 61341351, 'INDIA')

CREATE TABLE COUNTRY_CODES(COUNTRY VARCHAR(20), COUNTRY_CODE INT)

INSERT INTO COUNTRY_CODES VALUES('USA', 1)
INSERT INTO COUNTRY_CODES VALUES('INDIA', 91)

SELECT * FROM CUSTOMERS
SELECT * FROM COUNTRY_CODES

select customer_id,name ,concat(cc.country_code,c.phone_number) [PHONE NUMBERS] FROM CUSTOMERS c INNER JOIN COUNTRY_CODES cc ON c.country=cc.country ORDER BY customer_id ASC













































































