select avg(salary) from employees;

select department_id,avg(salary) from employees group by department_id;

select emp_name,department_id from employees;

select avg(salary) from employees where department_id=7;

select * from employees e where salary>(
    select avg(salary) from employees where department_id=e.department_id
); ----correlated subquery


select e.* from employees e join(
    select department_id,avg(salary) as avg_salary from employees group by department_id
)d on e.department_id=d.department_id where e.salary>d.avg_salary;

select * from employees e where salary=(
    select max(salary) from employees where department_id=e.department_id
);

select department_id,max(salary) from employees group by department_id;

select department_id,min(salary) from employees group by department_id;

select * from employees e where salary=(
    select min(salary) from employees where department_id=e.department_id
);
select max(salary) from employees where department_id=4;
select min(salary) from employees where department_id=4;

select count(emp_id) from employees where department_id=4;

select * from employees where department_id=4;

update employees set salary=80000 where emp_id=5;

select * from employees where salary>(
    select avg(salary) from employees
);

select department_id,avg(salary) from employees group by department_id having avg(salary) >(
    select avg(salary) from employees
);


select e.*,rank() over(order by salary desc) as rnk from employees e;

select e.*,dense_rank() over(order by salary desc) as dense_rnk from employees e;

select e.*,row_number() over(order by hire_date asc) as row_rank from employees e;

select e.*,rank()
 over(partition by department_id order by salary desc)as rnk from employees e;


select * from (
    select emp_id,emp_name,salary,row_number() over(partition by department_id order by salary desc)as rnk from employees 
) top where rnk=1;



select * from (
    select emp_id,emp_name,salary,dense_rank() over(partition by department_id order by salary desc)as rnk from employees 
) top where rnk=2;

select emp_id,emp_name,salary,lag(salary) over(order by salary desc) as previous_salary from employees;

select emp_id,emp_name,salary,lead(salary) over (order by hire_date) as next_salary from employees;

select emp_name,salary,salary-lag(salary) over(order by salary) as salary_diff from employees;

select emp_name,sum(salary) over(order by salary) as cumulative_salary from employees;