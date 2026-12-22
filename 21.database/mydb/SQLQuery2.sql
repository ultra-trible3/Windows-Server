/*
use SD;
select * from employee;
insert into Employee (SSN,FirstN,LastN) values (1,'ahmed','mohamed');
*/

-- DLL  
create table emp 
(
	eid int Primary Key,
	ename varchar(20) not null,
	eage int,
	eadd varchar(20) default 'cairo',
	hiredate date default getdate(),
	Dnum int
)

alter table emp add sal int;
select * from emp;
alter table emp alter column sal bigint;
alter table emp drop column sal;

drop table emp;

-- DML 
-- insert , update , delete 
insert into emp 
values (1,'mohamed',NULL,'alex','1/1/2017',NULL);


insert into emp(ename,eid) 
values ('mahmoud',12);

-- insert constructor 
insert into emp(ename,eid) 
values ('ahmed',16),('ahmed',18);


-- update emp set ename='omar';
update emp set ename='omar' where eid=25;

update emp set eage+=14;


-- delete from emp;
delete from emp where eid=1;

-- create data on table with null 
update emp set ename=NULL;


-- DQL
select * from emp;
 
select eid,ename from emp
where eid=25;

select * from emp order by eage;

select * from Employee;

select FirstN + ' ' + LastN from Employee;

select FirstN + ' ' + LastN as Full_Name from Employee;

select Full_Name from Employee;

select * from emp;

select * from emp where ename is not Null;

select distinct ename from emp;

select * from emp where ename='ahmed' and eadd='cairo';

select * from emp where ename in('ali','omar');

select * from emp;

select * from Employee;

select * from Employee where FirstN='ahmed' and age<=25;

select * from Employee where age>=22 and age<=55;

select * from Employee where age between 22 and 55;

select * from Project Where Pnum=10 or Pnum=20;

select * from Work;


CREATE TABLE Department 
(
    Dname INT PRIMARY KEY,
    Dnum VARCHAR(20) NOT NULL,
    MGRSSN INT,
    MGRSTART VARCHAR(20) DEFAULT 'cairo',
    Date date DEFAULT GETDATE()
)

-- JOIN 
select * from Departments;

select * from Employee;

select Fname,Dname from Employee,Departments;

select Fname,Dname from Employee cross join Departments;

select Fname,Dname from Employee,Departments
where Employee.SSN=Departments.MGRSSN;

SELECT Fname,Dname from Employee E,Departments D 
where E.SSN=D.MGRSSN;

SELECT Fname,Dname from Employee E inner join Departments D 
on E.SSN=D.MGRSSN;

SELECT Fname,Dname from Employee E left outer join Departments D 
on E.SSN=D.MGRSSN;



SELECT Fname, Dname
FROM Employee E
RIGHT OUTER JOIN Departments D
    ON E.SSN = D.MGRSSN;

SELECT Fname, Dname
FROM Employee E
FULL OUTER JOIN Departments D
    ON E.SSN = D.MGRSSN; 

SELECT X.Fname as EmpName , Y.Fname as SuperName
From Employee X , Employee Y 
WHERE Y.SSN=X.Superssn;



------------------------------------------------------------------
select st_fname,dept_name,d.dept_id
from Student S , Department D 
where D.Dept_Id=S.Dept_Id


select st_fname,D.*
from Student S , Department D 
where D.Dept_Id=S.Dept_Id

-- join with multible tables 
--- join with MDL 

select * from Employee;
select isnull(LastN,'ahmed') as Newname from Employee;+
select isnull(LastN,'') from Employee;

select 'myname' +FirstN+ 'lastname' + LastN + convert(varchar(2),age) 
from Employee; +


select FirstN,'',LastN from Employee;
select concat(FirstN,' ',LastN) from Employee;

select FirstN from Employee where FirstN like '%med';

select FirstN from Employee where FirstN like '%n';


select FirstN,LastN from Employee 
order by SSN asc;