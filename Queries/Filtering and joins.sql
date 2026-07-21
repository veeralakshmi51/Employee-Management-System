select * from employees;

select * from departments;

select * from salaries;

select emp_name,email from employees;

select emp_name,salary from employees where salary >75000;

select emp_name ,salary from employees where salary between 70000 and 90000;

select emp_name from employees where gender='Female';

select emp_name from employees where hire_date>'01-01-2022'; ---date format: 'mon-dd-year'

select emp_name from employees where hire_date>to_date('01-jan-2022','dd-mon-yyyy');

select * from employees where emp_name like 'A%';

select * from employees where emp_name like '%a';

select * from employees where emp_name like '%ra%';

select * from employees where department_id=1;

select * from employees where job_title ='SQL Developer';

select * from employees order by salary asc;

select * from employees order by salary desc;

select * from employees order by salary desc fetch first 5 rows only;

select distinct job_title from employees;

-----Aggregate functions----

select count(emp_id) from employees;

select count(*) from employees;

select sum(salary) from employees;

select max(salary) from employees;

select min(salary) from employees;

select avg(salary) from employees;

select count(emp_id) from employees where gender='Male';

select count(emp_id) from employees where gender='Female';

select department_id,count(emp_id) from employees group by department_id;

select department_id,max(salary) from employees group by department_id;

select department_id,avg(salary) from employees group by department_id;

--group by having----

select department_id,count(emp_id) from employees group by department_id having count(emp_id)>2;

select department_id,avg(salary) from employees group by department_id having avg(salary)>75000;

select job_title,count(emp_id) from employees group by job_title having count(emp_id)>3;

select job_title,max(salary) from employees group by job_title;

----joins----

select e.emp_name,d.dept_name from employees e inner join departments d on e.department_id=d.dept_id;

select e.emp_name,d.dept_name,d.location,e.department_id,d.dept_id from employees e inner join departments d on e.department_id=d.dept_id;

select e.emp_name,d.dept_name from employees e inner join departments d on e.department_id=d.dept_id where d.dept_name='IT';

select e.emp_name,d.dept_name,d.location,e.department_id,d.dept_id from employees e inner join departments d on e.department_id=d.dept_id where d.location='Chennai';

select d.dept_name,count(e.emp_id) from departments d join employees e on d.dept_id=e.department_id group by d.dept_name;

select d.dept_name,avg(e.salary) from departments d join employees e on d.dept_id=e.department_id group by d.dept_name;

select d.dept_name,e.emp_name from departments d join employees e on d.dept_id=e.department_id where d.dept_name='Marketing';

select d.dept_name,e.emp_name from departments d join employees e on d.dept_id=e.department_id where d.dept_name='Finance';

select e.emp_name,e.manager_id,d.dept_id,e.department_id from employees e join departments d on e.department_id=d.dept_id;

select e.emp_name,d.location from employees e join departments d on e.department_id=d.dept_id;

select * from employees where manager_id is null;

select e.emp_name,m.emp_name from employees e join employees m on e.manager_id=m.emp_id;

select * from employees where manager_id is null;

select e.emp_name,m.emp_name from employees e left join employees m on e.manager_id=m.emp_id;

select manager_id,count(emp_id) from employees where manager_id is not null group by manager_id;

select manager_id,count(emp_id) from employees group by manager_id order by count(emp_id) desc fetch first 1 row only;

select * from employees where emp_id=2;