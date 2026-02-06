create database company_db;
use company_db;
create table department( department_id int primary key ,department_name varchar(30));
insert into department values( 1,"hr");
insert into department values(2,"Finance"),(3,"Engineering"),(4,"Sales"),(5,"marketing"),(6,"IT");
Select* from department;
create table employee(emp_id int primary key ,First_name varchar(20),Last_Name varchar(30),DOB varchar(20),Gender varchar(20),depatment int);
insert into employee values(1,"John","Williams",'1980-05-15',"Male",3);
insert into employee values(2,"Sarah","Johnson",'1990-07-20',"Female",2);
insert into employee values(3,"Michael","Smith",'1985-02-10',"Male",3);
insert into employee values(4,"Emily","Brown",'1992-11-30',"Female",4);
 insert into employee values(5,"David","Jones",'1988-09-05',"Male",5);
insert into employee values(6,"olivia","davis",'1995-04-12',"Female",1);
insert into employee values(7,"James","Wilson",'1983-03-25',"Male",6);
insert into employee values(8,"Sophia","Anderson",'1991-08-17',"Female",4);
insert into employee values(9,"Liam","Miller",'1979-12-01',"Male",1);
insert into employee values(10,"Emma","Taylor",'1993-06-28',"Female",5);

create table payment(payment_id int primary key,emp_id int,amount float  ,payment_time varchar(40));
insert into payment values(1, 2, 65784.00 ,'2025-01-01 13:44:12.824'),
(2 ,4, 62736.00 ,'2025-01-06 18:36:37.892'),
(3 ,1 ,69437.00, '2025-01-01 10:19:21.563'),
(4, 3, 67183.00 ,'2025-01-02 17:21:57.341'),
(5 ,2, 66273.00, '2025-02-01 11:49:15.764'),
(6, 5, 71475.00, '2025-01-01 07:24:14.453'),
(7, 1, 70837.00, '2025-02-03 19:11:31.553'),
(8, 6, 69628.00, '2025-01-02 10:41:15.113'),
(9 ,4 ,71876.00 ,'2025-02-01 12:16:47.807'),
(10 ,3, 70098.00, '2025-02-03 10:11:17.341'),
(11, 6 ,67827.00 ,'2025-02-02 19:21:27.753'),
(12 ,5, 69871.00 ,'2025-02-05 17:54:17.453'),
(13, 2 ,72984.00, '2025-03-05 09:37:35.974'),
(14, 1, 67982.00 ,'2025-03-01 06:09:51.983'),
(15, 6, 70198.00, '2025-03-02 10:34:35.753'),
(16, 4, 74998.00 ,'2025-03-02 09:27:26.162');

WITH high_salary_emp AS (
    SELECT DISTINCT
        e.emp_id,
        e.first_name,
        e.last_name,
        e.dob,
        e.department
    FROM employee e
    JOIN payments p ON e.emp_id = p.emp_id
    WHERE p.amount > 70000
),
ranked_names AS (
    SELECT
        h.*,
        ROW_NUMBER() OVER (PARTITION BY department ORDER BY first_name, last_name) AS rn
    FROM high_salary_emp h
)
SELECT
    d.department_name,
    ROUND(AVG(TIMESTAMPDIFF(YEAR, r.dob, CURDATE())),2) AS average_age,
    GROUP_CONCAT(CONCAT(r.first_name,' ',r.last_name)
        ORDER BY r.first_name SEPARATOR ', ') AS employee_list
FROM ranked_names r
JOIN department d ON r.department = d.department_id
WHERE r.rn <= 10
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id DESC;
