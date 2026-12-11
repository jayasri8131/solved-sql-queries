show databases;
create database employees_DET;
use employees_DET;

create table employee_in (
EMPLOYEE_ID INT PRIMARY KEY,
FIRST_NAME VARCHAR(25),
LAST_NAME VARCHAR(15),
SALARY INT,
JOINING_DATE DATE,
DEPARTMENT VARCHAR(30));
describe employee_in;
insert into employee_in values
(1,'Venkatesh','S',100000,'2015-08-28','BANKING'),
 (2,'Ragavi','P',75000,'2015-08-28','BUSINESS'),
 (3,'Gopinath','C',50000,'2016-03-02','PHARMA'),
 (4,'Dinesh','G',50000,'2016-03-02','INSURANCE'),
 (5,'Saibabu','E',40000,'2017-07-08','SOFTWARE'), 
 (6,'Hasan','S',29000,'2017-07-08','MANUFACTURING'),
 (7,'Divya','P',33000,'2017-07-08','HEALTHCARE'),
 (8,'Aravindan','R',40000,'2017-07-08','HEALTHCARE'),
 (9,'Sathish','MD',45000,'2016-03-02','AUTOMOBILE'),
 (10,'Prasanth','PKP',34000,'2016-03-02','INSURANCE'),
 (11,'Vijay','R',25684,'2016-03-02','BUSINESS'),
 (12,'Sivakumar','K',54789,'2016-03-02','SOFTWARE');
 select*from employee_in;
 

create table Incentive(
EMPLOYEE_REF_ID int,
EMPLOYEE_DATE date,
INCENTIVE_AMOUNT int);
insert into Incentive(EMPLOYEE_REF_ID,EMPLOYEE_DATE,INCENTIVE_AMOUNT) values
(1,'2016-02-01',5000),
(2,'2016-02-01',3000),
(3,'2017-02-01',4000),
(1,'2017-01-01',4500),
(2,'2017-01-01',3500);
select*from Incentive;

-- 1. Get all employee details from the employee table--
select*from table_name;

-- 2. Get First_Name,Last_Name from employee table--
select FIRST_NAME,LAST_NAME from table_name;

-- 3. Get First_Name from employee table using alias name “Employee Name”--
select FIRST_NAME as "Employee Name" from employee_in;

-- 4. Get First_Name from employee table in upper case--
select UPPER(FIRST_NAME) as "Employee Name" from employee_in;

-- 5. Get First_Name from employee table in lower case--
select LOWER(FIRST_NAME) as "Employee Name" from employee_in;

-- 6. Get unique DEPARTMENT from employee table--
select DISTINCT DEPARTMENT from employee_in;

-- 7. Select first 3 characters of FIRST_NAME from EMPLOYEE--
select SUBSTRING(FIRST_NAME,1,3) as "Employee Name" from employee_in;

-- 8. Get position of 'a' in name 'ragavi' from employee table--
select instr('ragavi','a')as position_of_a;

-- 9. Get FIRST_NAME from employee table after removing white spaces from right side--
select rtrim(FIRST_NAME)as "Employee Name" from employee_in;

-- 10. Get FIRST_NAME from employee table after removing white spaces from left side--
select ltrim(FIRST_NAME)as "Employee Name" from employee_in;

-- 11. Get length of FIRST_NAME from employee table--
select char_length(FIRST_NAME)as "Employee Name" from employee_in;

-- 12. Get First_Name from employee table after replacing 'a' with '$'
select replace(FIRST_NAME,'a','$')as "Employee Name" from employee_in;

-- 13. Get First_Name and Last_Name as single column from employee table separated by a '_'
select concat(FIRST_NAME,'_',LAST_NAME)as "Employee Name" from employee_in;

-- 14. Get FIRST_NAME ,Joining year,Joining Month and Joining Date from employee table
select FIRST_NAME,year(JOINING_DATE)as JOINING_Year,month(JOINING_DATE) as Joining_Month,day(JOINING_DATE) as Joining_Date from employee_in;


/*Database SQL Queries Interview Questions and answers on "SQL Order By"*/

-- 15. Get all employee details from the employee table order by First_Name Ascending
select*from employee_in order by FIRST_NAME asc;

-- 16. Get all employee details from the employee table order by First_Name descending
select*from employee_in order by FIRST_NAME desc;

-- 17. Get all employee details from the employee table order by First_Name Ascending and Salary descending
select*from employee_in order by FIRST_NAME asc,salary desc;


/*SQL Queries Interview Questions and Answers on "SQL Where Condition" - Examples*/

-- 18. Get employee details from employee table whose employee name is “Dinesh”
select*from employee_in where FIRST_NAME='Dinesh' order by FIRST_NAME;

-- 19. Get employee details from employee table whose employee name are “Dinesh” and “Roy”--
select*from employee_in where FIRST_NAME in('Dinesh','Roy');

-- 20. Get employee details from employee table whose employee name are not “Dinesh” and “Roy”--
select*from employee_in where FIRST_NAME not in('Dinesh','Roy');

/* SQL Queries Interview Questions and Answers on "SQL Wild Card Search" - Examples*/

-- 21. Get employee details from employee table whose first name starts with 's'
select*from employee_in where FIRST_NAME like 's%';

-- 22. Get employee details from employee table whose first name contains 'v'
select*from employee_in where FIRST_NAME like '%v%';

-- 23. Get employee details from employee table whose first name ends with 'n'
select*from employee_in where FIRST_NAME like '%n';


/*SQL Queries Interview Questions and Answers on "SQL Pattern Matching" - Examples*/

-- 24. Get employee details from employee table whose first name ends with 'n' and name contains 4 letters
select*from employee_in where FIRST_NAME like '___n';

-- 25. Get employee details from employee table whose first name starts with 'J' and name contains 4 letters
select*from employee_in where FIRST_NAME like 'j___';

-- 26. Get employee details from employee table who’s Salary greater than 60000
select*from employee_in where SALARY>60000;

-- 27. Get employee details from employee table who’s Salary less than 80000
select*from employee_in where SALARY<80000;

-- 28. Get employee details from employee table who’s Salary between 50000 and 80000
select*from employee_in where SALARY between 50000 and 80000;

-- 29. Get employee details from employee table whose name is venkatesh and ragavi
select*from employee_in where FIRST_NAME in('venkatesh','ragavi');



/*SQL Queries Interview Questions and Answers on "SQL DATE Functions" - Examples*/

-- 30. Get employee details from employee table whose joining year is “2015”
select*from employee_in where year(JOINING_DATE)=2015;

-- 31. Get employee details from employee table whose joining month is “January”
select*from employee_in where month(JOINING_DATE)='January';

-- 32. Get employee details from employee table who joined before January 1st 2017
select*from employee_in where JOINING_DATE<'2017-01-01';

-- 33. Get employee details from employee table who joined after January 31st 2016
select*from employee_in where JOINING_DATE>'2016-01-31';

-- 35. Get Joining Date and Time from employee table
select JOINING_DATE  from employee_in;

-- 36. Get Joining Date,Time including milliseconds from employee table
select CAST(JOINING_DATE as Datetime(3)) as JOINING_DATE_TIME from employee_in;

-- 37. Get difference between JOINING_DATE and INCENTIVE_DATE from employee and incentives table
select datediff(B.EMPLOYEE_DATE,A.JOINING_DATE)as different_days from employee_in A join Incentive B on A.EMPLOYEE_ID=B.EMPLOYEE_REF_ID;

-- 38. Get database date
select curdate();

/*SQL Queries Interview Questions and Answers on "SQL Escape Characters" - Examples*/

-- 39. Get names of employees from employee table who has '%' in Last_Name. Tip : Escape character for special characters in a query.
select  LAST_NAME from Employee_in where LAST_NAME like '%[%]%';

-- 40. Get Last Name from employee table after replacing special character with white space
select replace(LAST_NAME, 'special_char', ' ') as modified_LAST_NAME from employee_in;




/*SQL Queries Interview Questions and Answers on "SQL Group By Functions" - Examples*/
-- 41. Get department,total salary with respect to a department from employee table.
select DEPARTMENT,sum(SALARY) as TOTAL_SALARY from Employee_in group by DEPARTMENT;

-- 42. Get department,total salary with respect to a department from employee table order by total salary descending
select DEPARTMENT,sum(SALARY) as TOTAL_SALARY from employee_in group by DEPARTMENT order by TOTAL_SALARY desc;



/*SQL Queries Interview Questions and Answers on "SQL Mathematical Operations using Group By" - Examples*/

-- 43. Get department,no of employees in a department,total salary with respect to a department from employee table order by total salary descending
select DEPARTMENT,count(*) as Employee_num ,sum(SALARY) as TOTAL_SALARY from employee_in group by DEPARTMENT order by TOTAL_SALARY desc;

-- 44. Get department wise average salary from employee table order by salary ascending
select DEPARTMENT,avg(SALARY) as AVERAGE_SALARY from employee_in group by DEPARTMENT order by AVERAGE_SALARY asc;

-- 45. Get department wise maximum salary from employee table order by salary ascending
select max(SALARY),max(SALARY) as MAXIMUM_SALARY from employee_in group by DEPARTMENT order by MAXIMUM_SALARY asc;

-- 46. Get department wise minimum salary from employee table order by salary ascending
select min(SALARY),min(SALARY) as MINIMUM_SALARY from employee_in group by DEPARTMENT order by MINIMUM_SALARY asc;

-- 47. Select no of employees joined with respect to year and month from employee table
select extract(year from JOINING_DATE) as year, extract(month from JOINING_DATE) as month,count(*) as Employee_num from employee_in group by extract(year from JOINING_DATE),extract(month from JOINING_DATE)order by year, month;

-- 48. Select department,total salary with respect to a department from employee table where total salary greater than 800000 order by Total_Salary descending
select DEPARTMENT,sum(SALARY) as TOT_SALARY from employee_in group by DEPARTMENT having sum(SALARY)>800000 order by TOT_SALARY desc;



/*SQL Queries Interview Questions and Answers on "SQL Joins" - Examples*/

-- 49. Select first_name, incentive amount from employee and incentives table for those employees who have incentives
select FIRST_NAME,INCENTIVE_AMOUNT from employee_in A inner join Incentive B on A.EMPLOYEE_ID=B.EMPLOYEE_REF_ID;

-- 50. Select first_name, incentive amount from employee and incentives table for those employees who have incentives and incentive amount greater than 3000
select FIRST_NAME,INCENTIVE_AMOUNT from employee_in A inner join Incentive B on A.EMPLOYEE_ID=B.EMPLOYEE_REF_ID and INCENTIVE_AMOUNT>3000;

-- 51. Select first_name, incentive amount from employee and incentives table for all employes even if they didn't get incentives
select FIRST_NAME,INCENTIVE_AMOUNT from employee_in A left join Incentive B on A.EMPLOYEE_ID=B.EMPLOYEE_REF_ID;

-- 52. Select first_name, incentive amount from employee and incentives table for all employees even if they didn't get incentives and set incentive amount as 0 for those employees who didn't get incentives.
select FIRST_NAME,ifnull(INCENTIVE_AMOUNT,0)from employee_in A left join Incentive B on A.EMPLOYEE_ID=B.EMPLOYEE_REF_ID;

-- 53. Select first_name, incentive amount from employee and incentives table for all employees who got incentives using left join
select FIRST_NAME,ifnull(INCENTIVE_AMOUNT,0)from employee_in A right join Incentive B on A.EMPLOYEE_ID=B.EMPLOYEE_REF_ID;

-- 54. Select max incentive with respect to employee from employee and incentives table using sub query
select DEPARTMENT,(select ifnull(max(INCENTIVE_AMOUNT),0) from Incentive where EMPLOYEE_REF_ID=EMPLOYEE_ID) max_Incentive from employee_in;



/*Advanced SQL Queries Interview Questions and Answers on "Top N Salary" - Examples*/

-- 55. Select TOP 2 salary from employee table
select * from employee_in order by SALARY desc limit 2;

-- 56. Select TOP N salary from employee table
select * from employee_in order by SALARY desc limit 5;

-- 57. Select 2nd Highest salary from employee table
select max(SALARY) from employee_in where SALARY<(select max(SALARY)from employee_in);

-- 58. Select Nth Highest salary from employee table
select distinct SALARY from employee_in order by SALARY desc limit 1 offset 2;



/*SQL Queries Interview Questions and Answers on "SQL Union" - Examples*/

-- 59. Select First_Name,LAST_NAME from employee table as separate rows
select FIRST_NAME as "Employee Name" from employee_in union select LAST_NAME as "last name" from employee_in;

-- 60. What is the difference between UNION and UNION ALL ?-
-- union removes duplicates, and sorts the output. union all keeps duplicates, and does not sort the output;

/*"Advanced SQL Queries Interview Questions and Answers"*/

-- 61. Select employee details from employee table if data exists in incentive table ?
select*from employee_in where exists(select*from Incentive);

-- 62. How to fetch data that are common in two query results ?
select EMPLOYEE_ID from employee_in where EMPLOYEE_ID in(select EMPLOYEE_REF_ID from Incentive);

-- 63. Get Employee ID's of those employees who didn't receive incentives without using sub query ?
select A.EMPLOYEE_ID from employee_in A left join Incentive B on A.EMPLOYEE_ID=B.EMPLOYEE_REF_ID where B.EMPLOYEE_REF_ID is null;

-- 64. Select 20 % of salary from venkat , 10% of Salary for gopi and for other 15 % of salary from employee table
select FIRST_NAME,case FIRST_NAME when 'Venket' then SALARY *.2 when 'Gopi' then SALARY *.10 else SALARY*.15 end 'NEW AMOUNT' from employee_in;

-- 65. Select Banking as 'Bank Dept', Insurance as 'Insurance Dept' and Services as 'Pharma Dept' from employee table
select case DEPARTMENT when 'BANKING' then 'BANK DEPT' when 'INSURANCE' then 'INSURANCE DEPT' when 'SERVICES' then 'PHARMA DEPT' end as DEPARTMENT from employee_in;

-- 66. Delete employee data from employee table who got incentives in incentive table
delete from employee_in where EMPLOYEE_ID in (select EMPLOYEE_REF_ID from Incentive );

-- 67. Insert into employee table Last Name with " ' " (Single Quote - Special Character)
insert into employee_in (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT)VALUES (13, 'Madhu', 'S''kalai', 50700, '2018-02-01', 'BANKING');

-- 68. Select Last Name from employee table which contain only numbers
select LAST_NAME from employee_in where LAST_NAME regexp '^[0-9]+$';

-- 69. Write a query to rank employees based on their incentives for a month
select EMPLOYEE_REF_ID,rank() over (order by INCENTIVE_AMOUNT desc) as Rank_No from Incentive;

-- 70. Update incentive table where employee name is 'Dinesh' 
set SQL_SAFE_UPDATES=0;
update Incentive set INCENTIVE_AMOUNT=5000 where EMPLOYEE_REF_ID=(select EMPLOYEE_ID from employee_in where FIRST_NAME='Dinesh');



