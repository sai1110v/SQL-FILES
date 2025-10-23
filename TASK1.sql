create database SMS
use SMS

create table student(idno varchar(20), sname int, dateofbirth int, email float)

select * from student

sp_help student

/* changing datatypes */

alter table student alter column idno int

alter table student alter column sname varchar(25)

alter table student alter column  dateofbirth char

alter table student alter column  dateofbirth date

alter table student alter column email varchar(35)

insert into student (idno, sname, dateofbirth, email) values
(1, 'rama', '2000-01-01', 'rama@gamil.com'),
(2, 'siva', '1990-01-15', 'siva@gmail.com'),
(3, 'sita', '2005-01-01', 'sita@gamil.com'),
(4, 'kumar', null, 'kumar@gmail.com'),
(5, 'raja', null, null),
(6, 'radha', '2020-01-01', null)
select * from student

truncate table student

update student  set dateofbirth= '2000-01-01' where sname= 'kumar'

update student set email= 'radha@gmail.com' where sname= 'radha'

update student set dateofbirth= '1995-02-20' , email= 'raja@yahoo.com' where sname= 'raja'

insert into student (idno) values (7)

insert into student (email) values ('sankar@sankar.com')

insert into student (idno, sname) values (9, 'ranga')


insert into student (idno, dateofbirth) values (10, '2010-02-20')

update student set sname='lakshmi', dateofbirth='1990-01-01', email='lakshmi@gmail.com' where idno= 7

update student set idno=8 where email='sankar@sankar.com'

 update student set dateofbirth='2000-05-05' where dateofbirth is null

 update student set sname='praveen' where sname is null

 select * from student

 alter table student add mobile int

 
 alter table student add city varchar(8)

 alter table student alter column mobile bigint

  alter table student alter column city varchar(30)

  update student set mobile= 1111111111 where idno in (1,6)

  
  update student set mobile= 2222222222 where idno in (2,7)

  
  update student set mobile= 3333333333 where idno in (3,8)

    
  update student set mobile= 4444444444 where idno=4

  update student set mobile=5555555555 where idno=10


  update student set city= 'rajahmundry' where idno in (1,2)

  
  update student set city= 'kakinada' where idno in (3,5,10)

      
  update student set city= 'hyderabad' where idno in (4,6,8)

  update student set city= 'vizag' where idno in (7,9)

  delete from student where mobile is null

  select * from student

  update student set city ='amalapuram' where dateofbirth='2000-01-01'

  delete from student where email='abc@abc.com'

  delete from student where city='rajahmundry'

  alter table student drop column city

  delete from student where dateofbirth='2000-05-05'

  alter table student alter column dateofbirth char

  
  alter table student alter column dateofbirth int

  
  alter table student alter column idno varchar(5)

  
  alter table student alter column mobile varchar(10)

  alter table student drop column mobile

  select * from student

  truncate table student

  drop table student




