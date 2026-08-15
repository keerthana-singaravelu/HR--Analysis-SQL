---------------------------------------------------------------------------------------------------------------------
                                                        ASSIGNMENT 02
---------------------------------------------------------------------------------------------------------------------

-- Distinct value
select  distinct salary from employees;

-- select employee table
select * from employees;

-- select departments
select * from departments;


-- select coloumns with alias
select age as Employee_age, salary as Employee_salary from employees;

-- clauses and operators
select * from employees where salary > 50000 and hire_date < "2016-01-01";

-- order by
select * from employees order by department_id asc,salary desc;

-- limit
select * from employees where year (hire_date) = "2018" limit 5;

-- aggregate function
select sum(e.salary), dn.department_name from employees as e 
inner join departments as dn
on e.department_id = dn.department_id where department_name = "Finance";
select min(age)  as MIN_age from employees;

-- group by
select max(e.salary) , l.location_name from  employees as e
inner join location as l on
e.location_id = l.location_id
group by location_name;

select avg(salary), designation from employees 
where designation like "%analyst%"
group by designation;

-- Having
select department_id,count(*) from employees
group by department_id
having count(*) < 3;

select location_id,  avg(age) from employees
where gender = "f"
group by location_id
having avg(age) < 30;

-- inner join
select e.employee_name,  e.designation , d.department_name from employees as e
inner join departments as d
on e.department_id = d.department_id;

-- left join
select d.department_id,d.department_name, count(e.employee_id)
from employees as e
left join departments as d
on e.department_id = d.department_id
group by d.department_id,d.department_name;

-- right join
select l.location_name, e.employee_name from employees as e
right join location as l
on e.location_id = l.location_id;