create database saidb
use saidb
create table department
(
deptno int,
dname varchar(20),
loc varchar(20)
)
create table salgrade
(
grade int,
lowsal int,
hisal int)
create table employee
(
empno bigint,
ename varchar(15),
job varchar(20),
mgr bigint,
hiredate date,
sal bigint,
comm bigint,
deptno int)
sp_help department
sp_help employee
alter table department add mobile int
alter table department alter column mobile bigint
alter table department add hiredate date
alter table department alter column hiredate varchar
alter table department drop column mobile
alter table department drop column hiredate
select * from department
insert into department values (10, 'accounting', 'new york')
insert into department values (20, 'research', 'dallas')
insert into department values (30, 'sales', 'chicago')
insert into department values (40, 'operations', 'boston')




select * from salgrade

insert into salgrade (grade, lowsal, hisal) values
(1, 700, 1200),
(2, 1201, 1400),
(3, 1401, 2000),
(4, 2001, 3000),
(5, 3001, 9999)

insert into department (deptno, dname) values (53, 'supervisor')

delete from department where deptno=53

update department set loc= 'rjy' where dname= 'supervisor'

select * from employee

insert into employee values(1234, ' ', ' ', null, ' ', 5000, null,10)

create table sampletable
(
idno int,
sname varchar(20),
marks int
)

insert into sampletable (idno, sname, marks) values
(1, 'shraavan', 99),
(2, 'vamsi', 78),
(3, 'sai', 100)

insert into sampletable values(4,'nagu', 46)

update sampletable set idno = 2 where idno = 4

select * from sampletable

                                                 /*  constraints  */
create table student1
(
sno int unique,
idno varchar(20) unique,
htno int unique,
sname varchar(20),
marks int)

sp_help student1

insert into student1 (sno, idno, htno,sname, marks) values
 (1, '236m1a4246', 11111, 'rama', 100),
 (2, '236m1a4241', 22222, 'shannu', 98),
 (null, '236m1a4245', 33333, 'deepu', 86)

 insert into student1 values(null, '236m1a4244', 66666, 'teja', 75)

 insert into student1 values(4, null, 44444, 'uday', 94)

 insert into student1 values(5, null, 55555, 'sairam', 98)

 insert into student1 values(6, '236m1a4242', null, 'anil', 76)

 insert into student1 values(null, null, null,'sam', 83)

 select * from student1

 -- remove unique constraint from sno column

 alter table student1 drop constraint UQ__student1__DDDF6447E564583F

 alter table student1 drop constraint UQ__student1__9DB7454CA28B48DE


 alter table student1 drop constraint UQ__student1__407E6C1E3B347EB8



 --- create a constraint with own name

 create table student2
 (
 idno int constraint student2_idno_unique unique,
 htno int constraint student2_htno_unique unique,
 sname varchar(20),
 marks int
 )



 sp_help student2

 create table student3
 (
 idno int,
 sname varchar(20),
 marks int)

  sp_help student3


  alter table student3 add constraint student_idno_unique unique(idno)

  alter table student3 drop constraint student_idno_unique

  insert into student3 values(1, 'vinay', 65)
  insert into student3 values(1, 'shravan', 53)
  insert into student3 values(null, 'usha', 60)

  select * from student3

  delete from student3 where idno is null


  ---not null---


  create table table4(
  idno int,
  sname varchar(20) constraint table4_sname_notnull not null ,
  marks int)

  sp_help table4

  insert into table4 values(1,'ram', 100)

  insert into 
  table4 values(2,'ram', 100)

  insert into table4 values(1,'null', 100)

  insert into table4 values(5,null, 100)--error

  ---to remove not null constraint

  alter table table4 alter column sname varchar(20)

select * from table4

create table table5
(
idno int,
sname varchar(20),
marks int)

sp_help table5

alter table table5 alter column sname varchar(20) not null

insert into table5 values (1,'gani', -50)

---check constraint
create table table5
(idno int,
sname varchar(20),
marks int constraint table5_mark_chech check (marks >=0 and marks <=100))

sp_help table5

insert into table5 values(1,'shravan', 0)
insert into table5 values(2,'sai', 100)
insert into table5 values(3, 'vamsi', 1000)--error
insert into table5 values(4, 'anil', -42)--error

--removing check contraint

alter table table5 drop constraint table5_mark_chech

--to add after creation of table(same as unique)

create table student4(
idno int,
sname varchar(20),
city varchar(20) constraint student4_city_check check (city='rjy' or city='kkd'))

insert into student4 values(1,'shravan','rjy')
insert into student4 values(1,'vinay', 'kkd')

insert into student4 values(2,'sai','hyd')
insert into student4 values(3, 'anil', null)

--adding multiple constraints to a single column

create table student5(
idno int,
sname varchar(20),
city varchar(20))

alter table student5 add constraint student5_idno_check check(city='rjy' or city='kkd') 

alter table student5 alter column city varchar(20) not null


sp_help student5

----default constraint

create table student6(
idno int,
sname varchar(20),
marks int constraint student6_marks_default default 0 )

insert into student6 (idno,sname,marks) values
(1, 'shravan', 99),
(2, 'vamsi', null)

insert into student6 (idno,sname) values
(3,'sanjay'),
(4,'surya')

select * from student6

--primarkey
--doesn't allow duplicates and null values
--used to build relation between two tables

create table student_primary(
sno int constraint student_primary_sno_pk primary key,
sname varchar(20),
marks int)

sp_help student_primary

insert into student_primary values(1,'teja', 55)
insert into student_primary values(2,'deepu', 45)
insert into student_primary values(4,'siva', 65)
insert into student_primary values(5,'subbu', 35)
insert into student_primary values(3,'shanu', 95)

insert into student_primary values(1,'teja', 55)--error

insert into student_primary values(null,'teja', 55)--error



select * from student_primary  

create table tablename


---foreign key

create table library_table (
 bookname varchar(20),
 bookcost int,
 dateofissue date,
 serialno int constraint library_library_sno_fk references student_primary(sno))

 sp_help library_table


  insert into library_table values('b', 100, '2025-01-01', 1)
   insert into library_table values('c', 125, '2025-01-02', 2)
    insert into library_table values('d', 160, '2025-01-03', 3)
     insert into library_table values('e', 200, '2025-01-04', 4)

  

  select * from library_table


 create table studentpk(
sno int,
sname varchar(20),
marks int)
 

 alter table studentpk add constraint studentpk_sno_pk primary key(sno)-- error for allowing null values

 select * from studentpk
 sp_help studentpk

 





 ---identity

 create table auto_numbers
 (
 sno int identity(1,1),

sname varchar(20),
marks int)

sp_help auto_numbers

insert into auto_numbers values('sai',25)
insert into auto_numbers values('shanu',55)
insert into auto_numbers values('sri',75)
insert into auto_numbers values('uday', 33)

delete from auto_numbers where marks=55

select * from auto_numbers

alter table auto_numbers drop column sno

----- DRL\DQL -----

select * from employee

select * from department

select * from salgrade

select empno, ename, job, deptno from employee

select deptno, ename, job, empno from employee

select hisal from salgrade

select dname, loc from department


select deptno from employee

-- to print duplicates only once or no repeated values --- 

select  distinct deptno from employee

select empno from employee

select distinct empno from employee

select job from employee

select distinct job from employee

select job, deptno from employee


select distinct job, deptno from employee

-------------------------------------------------sum--------------------------------------------

select empno ,sal, comm, sal+comm from employee

select empno ,sal, comm, sal+isnull(comm, 0) from employee

--- value+null results null that throws an error on employee tablr while adding sal and comm
--- so replace null with 0 in select command

select empno ,sal, comm, sal+isnull(comm, 1000)  from employee 

select empno ,sal, comm, sal+isnull(comm, 1000) as totalsal  from employee 

--or select empno ,sal, comm, sal+isnull(comm, 1000)  [total sal]  from employee 

---------------------------------WHERE-------------------------------------

select * from employee where deptno = 10

select * from employee where job = 'manager'

select * from employee where sal > 2000

select ename from employee where deptno <> 10

select ename from employee where deptno != 10

-----------------------------------------logical operators----------------------------------------

select * from employee where deptno = 10 and job  = 'manager'

select * from employee where job = 'manager' or job = 'salesman'

select * from employee where sal > 2000 and sal <4000

select * from employee where sal <2000 or sal>4000

------------------------------------------ special operators ---------------------------------------

select ename from employee where comm is null

select ename from employee where comm is NOT null

select * from employee where empno in (7839, 7788, 7499, 7844)  --- we can use OR operator also between every comparison---

select * from employee where job in ('analyst', 'salesman', 'manager')

select * from employee where sal >= 2000 and sal <= 4000

select * from employee where sal between 2000 and 4000

select * from employee where sal between 4000 and 2000 --error start from small value to big value

select * from employee where hiredate between '1987-01-01' and '1987-12-31'

select * from employee where hiredate >='1987-01-01' and hiredate <='1987-12-31'

select * from employee where ename like 's%' -- name start with s

select * from employee where ename like 'a%'

select ename from employee where ename like '____'

select * from employee where ename like '%s'-- name end with s

select * from employee where ename like '_a%' --- second letter in name

insert into employee values(1001, 's%i', 'manager', 7782, '1982-01-10', 3500, null, 50)


select * from employee

select * from employee where ename like '_[%]_'-- prints  my name

select * from employee where ename like 's%t' --- prints with starting and ending letter

select * from

/* functions: set of sql statements which takes input and gives output
 types of functions
     pre defined functions or built in functions
     user defined functions

     pre defined functions are already included in the software 

     Types of predefined functions

     scalar valued functions

    aggregate funtions or group functions
    these fnctions return one result for one group

    ex: 1) sum()
        2) avg()
        3) max()
        4) min()
        5) count() */

select sum(sal) from employee

select sum(sal)/15 as [average sal] from employee

select avg(sal)  [average sal] from employee

select max(sal) [highest sal] from employee

select max(ename) [maximum sal] from employee --- because of w is the max char

select max(hiredate) [date] from employee

select max(job) [maximum job] from employee

select min(sal) [highest sal] from employee

select min(ename) [maximum sal] from employee --- because of a is the min char

select min(hiredate) [date] from employee

select min(job) [maximum job] from employee


select count(ename) [no. of emp] from employee

select count(comm) [no.of emp] from employee

select count(mgr) [no. of emp] from employee

select max(sal) [max], min(sal) [min] from employee

select sum(sal) [sum], avg(sal) [average salary],max(sal) [max], min(sal) [min], count(ename) [no. of emp] from employee

select count(*) [no.of employees] from employee where deptno = 10

select count(*) [no.of employees] from employee where deptno = 20

select count(*) [no.of employees] from employee where deptno = 30

select count(*) [no.of employees] from employee where deptno = 50

select count(*) [no.of employees] from employee where deptno in (10, 20, 30) group by deptno

select max(sal)  [highest salary] from employee where deptno = 10

select * from employee where ename like '%[%]%'

select deptno, max(sal) from employee group by deptno

select deptno, count(sal) from employee group by deptno

select job  from employee  group by job

select job  from employee where deptno = ( 30)  group by job

select job , deptno, count(job) from employee where deptno in (10, 20, 30) group by job, deptno

----where clause cannot have aggregate or group function it will give aggregate error----

select deptno, max(sal) from employee group by deptno having max(sal) >=3000

select deptno, sum(sal) from employee group by deptno having max(sal) >=3000  --not recommended

select deptno, sum(sal) from employee group by deptno

select deptno, sum(sal) [total sal]  from employee group by deptno having sum(sal)>=9000

select deptno, count(*)   from employee group by deptno having count(*)>= 5

select * from employee order by sal desc

select * from employee order by sal asc

select ename from employee order by ename desc

select job from employee order by job desc

select top 5 ename from employee order by sal desc

select abs(-100) from department

select sqrt(sal) from employee

select sqrt (4)

select power(5,3)

select ceiling(35.53)

select ceiling(789.111)

select floor(35.53)

select floor(789.135)

select round(354.53357879493 ,3)

select round(789.345799, -4)

------------------------------------------STRING fUNCTIONS---------------------------------------

SELECT ascii('sai')

select ename, ascii(ename)from employee

select char(65)

select len('sai')

select len('sai raj')

select ename, len(ename)from employee

select ename, len(ename) from employee where len(ename)=5

select left('rama rao', 4) 

select right('rama rao',5)

select substring ('satyanarayana', 1,6)

select substring ('satyanarayana', 6,12)

select lower ('SAI')

select upper('sai')

coalesce()

replace()


----------------------------------------date functions--------------------------------------------
/*  getdate()-- returns the current system date and time
    sysdatetime()-- returns the current system date and time
    datepart()-- returns the specified part of a date
    datename()-- returns the specified part of a date
    year()-- returns the year number from a given date
    month()-- returns the month number from a given date
    day()-- returns the date number from a given date
    datediff()-- returns the differewnce between two dates        */


select getdate()

select sysdatetime()

select GETUTCDATE()

select datepart(year, '2000-01-01')

select datepart(year, getdate())

select datepart(month, getdate())

select datepart(day, getdate())

select datepart(hour, getdate())

select datepart(minute, getdate())

select datename(dayofyear, getdate())

select year(getdate())


select datename(weekday, getdate())

select * from employee where year(hiredate)= 1981

select * from employee where year(hiredate)= 1981 and month(hiredate) =12


select * from employee where hiredate between'1981-12-01' and'1981-12-31'


select * from employee where hiredate not between '1981-12-01'and '1981-12-31'

select * from employee where hiredate >= '1981-12-01' and hiredate<='1981-12-31'


select * from employee where hiredate <'1981-12-01'or hiredate>'1981-12-31'

select datediff(year, '2000-01-01', '2002-01-01')

select datediff(month, '2005-07-10', '2006-01-11')

select datediff(day, '2000-01-01', '2001-01-01')

select datediff(year, '2000-12-31', '2001-01-01') -- wrong


select datediff(month,  '2000-12-31', '2001-01-01')

select datediff(day,  '2000-12-31', '2001-01-01')


select * from employee where day(hiredate) = 15 --- error


select datediff (year, hiredate, getdate()) from employee

select datediff(year, hiredate, getdate()) from employee where datediff (year, hiredate, getdate()) < 40

select * from employee where datediff(year, hiredate, getdate()) <40

--------------------------------------------set operators----------------------------------------------

/* these operators work on complete rows of the queries, so the results of the queries must have the same column name, same column order and the types of columns

must be compatible. there are the folloing 4 set operators in sql server

UNION   UNIONALL   INTERSECT   EXCEPT   */


SELECT job from employee where deptno = 10
union
SELECT job from employee where deptno = 20



SELECT job from employee where deptno = 10
union all
SELECT job from employee where deptno = 20


SELECT job from employee where deptno = 10
intersect
SELECT job from employee where deptno = 20


SELECT job from employee where deptno = 10
except
SELECT job from employee where deptno = 20

------------------------------------------------sub queries------------------------------------------------------

/*  in sql a subquery can be simply defined as a query within another query. in other words we can say that
   
   a subquery is a query that is embedded in where clause of another sql query. the outer query is called as

   main query and inner query is called as sub query.  */


                --------RULES------------

/*  SUB QUERY MUST BE ENCLOSED IN PARENTHESES.
    SUBQUERIES ARE ON THE RIGHT SIDE OF THE COMPARISON OPERATOR
    ORDER BY COMMAND CANNOT BE USED IN A SUB QUERY
    GROUP BY COMMAND CAN BE USED INSIDE SUB QUERY
    YOU CAN PLACE THE SUB QUERY IN A NO. OF SQL
    CLAUSES: WHERE , HAVING, FROM CLAUSES. 
    SUB QUERIES CAN BE USED WITH SELECT, UPDATE, INSERT, DELETE STATEMENTS ALONG WITH EXPRESSION OPERATOR
     
     types:

     three broad division of sub query

     singl-row sub queries

     multiple row sub queries

     correlate sub queries

     syntax of sub query:

     select column name from table name where column name 

     expression operator
     (select column name from table name where...);

     print the details of employee who is getting the highest salary
    
     print the second highest salary

     print the third highest salary
    
     print the details of the employ who is getting second highest salary
     */

    
    select * from employee where sal = (select max (sal) from employee)

select * from employee where sal = max(sal)---------error


select max (sal) from employee where sal < 5000----- wrong

select max (sal) from employee where sal <  (select max (sal) from employee)


select max (sal) from employee where sal <  (select max (sal) from employee where sal< (select max(sal) from employee ))


select* from employee where sal = (select max (sal) from employee where sal <  (select max (sal) from employee))


select * from employee where sal = (select max (sal) from employee where sal <  (select max (sal) from employee where sal< (select max(sal) from employee )))


select * from employee

---print the department details of employee whose mgr code is 7698

 select * from department where deptno = (select distinct deptno from employee where mgr = 7698)

 select distinct deptno from employee where mgr = 7698

 select * from department where deptno in  (select distinct deptno from employee where mgr = 7698)

 --print the details of the employee who is getting lowest sal of each dept

 select  min(sal) [no. of employees] from employee where deptno in (10, 20, 30) group by deptno

 select deptno, min(sal) from employee group by deptno

 select * from employee where sal in ( select min(sal) [no. of employees] from employee where deptno in (10, 20, 30) group by deptno)

  select * from employee where sal in ( select max(sal) [no. of employees] from employee where deptno in (10, 20, 30,50) group by deptno)

----- print the details of employees who are getting salary more than the min sal of dept10

select * from employee where sal> (select min(sal) from employee where deptno = 10)

select * from employee where sal> (select min(sal) from employee where deptno in (10))

select * from employee where sal> any (select sal from employee where deptno = 10)

---  >any is greater than minimum of the column value

(select max(sal) from employee where deptno = 30)

---- print the details of the employees who are getting salary more than the max sal of dept 30

select *from employee where sal > (select max (sal) from employee where deptno = 30)

select *from employee where sal >all (select sal from employee where deptno = 30)

-----------------------------------------JOINS--------------------------------------------

--- composite primary key



/*  the join clause allows us to retrieve data from two or more related tables into a meaningful result set. we can 

join the table using a select statement and a join condition. it  indicates how sql server can use data from one 

to select rows from another table.in general, tables sre related to each other using foreign key constraints.

in  join query , a condition indicates how two tables are related:

choose columns from each table that should be used in the join. a join condition indicates a foreign key from one

table and its corresponding key in the other table.

specify the logical operator to compare values from the columns like =, <, or >. */

/*  types of joins
   
   sql joins--- 1)inner join
                2) self join
                3)outer join-----left outer join
                                right outer join
                                full outer join
                4)cross join                             */

---------------------------------------------- cartesian/cross join -------------------------------------------

select * from employee , department

select empno, ename, dname, loc from employee, department

select empno, ename, dname, loc, department.deptno from employee, department

select * from employee, department where employee.deptno = department.deptno


select * from employee inner join department on employee.deptno = department.deptno


select * from employee left join department on employee.deptno = department.deptno

select * from employee right join department on employee.deptno = department.deptno

select * from employee full join department on employee.deptno = department.deptno

--- print the department deatils where employee are not present

     

--- print the details where they do not belong to any department


----------------------------------------self join --------------------------------------------

/* a table is joined to itself using the self join. it means that each table row is combined with itself and with 

every other table row. the self join can be thought of as a join of two copies of the same tables. we can do this with

the help of table name aliases enable us to use the table's temporary name that we are going to use in the query.

it's a useful  way to extract hierarchical data an comparing rows inside a singlr table. */

select  employee.ename, manager.ename [manager name]  from employee, employee [manager]  where employee.mgr = manager.empno

-----------------------------------------------------------------------------------------------------------

use saidb
 
 create table student (
 idno int,
 name varchar(20),
 marks int)

 insert into student values (1, 'rama', 100)
 insert into student values (2, 'siva', 100)
 insert into student values (3, 'sai', 100)

 select * from student
 delete from student where idno= 2

 rollback

 begin transaction deleterecord
 delete from student where idno=2
  
rollback tran deleterecord
 
 select * from student

 begin tran deleteall
delete from student

rollback tran deleteall

begin tran modifications
     save tran one
         insert into student values (4, 'usha', 100)
     save tran two
         update student set marks= 90 where idno= 1
     save tran three
         delete from student where idno= 3

         rollback tran three
         rollback tran two
         rollback tran one



 begin tran undo
      save tran aas
         insert into student values (4, 'usha', 100)
     save tran doos
         update student set marks= 90 where idno= 1
     save tran tros
         delete from student where idno= 3

 rollback tran undo

         select * from student




























































































































































































