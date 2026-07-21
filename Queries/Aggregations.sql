select * from salaries;

select salary,emp_id from salaries where effective_to is null;

select salary from salaries where effective_to is not null;

select emp_id,count(effective_from) from salaries group by emp_id having count(effective_from)>1; 

select salary,salary-lag(salary) over(partition by emp_id order by effective_from) hike_salaries from salaries; 

select salary,effective_from,effective_to from salaries where effective_to is null and salary>80000;

select * from salaries where emp_id=5;

select emp_id,max(effective_from) from salaries group by emp_id;

select * from (
    select salary,salary-lag(salary) over (partition by emp_id order by effective_from)as hike from salaries
) where hike>5000;


select emp_id,salary,effective_from from salaries s where effective_from=(
    select min(effective_from) from salaries where emp_id=s.emp_id
);


select avg(salary) from employees;

select * from employees where salary>(
    select avg(salary) from employees
);

select emp_name,max(salary) from employees group by emp_name;

select * from employees where salary=(
    select max(salary) from employees
);

select max(salary) from employees;

select max(salary) from employees where salary<(
    select max(salary) from employees
);

select * from employees where salary=(
    select max(salary) from employees where salary<(
    select max(salary) from employees
)
);

select * from employees where salary<(
    select avg(salary) from employees
);

select department_id,emp_name,max(salary) from employees group by department_id,emp_name;

select department_id,emp_name,avg(salary)as average_salary from employees group by department_id,emp_name order by average_salary desc fetch first 1 row only;

select * from departments;

select * from employees where department_id in(
    select dept_id from departments where location='Chennai'
);

select e.emp_name,e.department_id,d.location from employees e inner join departments d on e.department_id=d.dept_id where d.location='Chennai';

select * from employees where salary =(
    select max(salary) from employees
);

select * from employees where emp_id not in(
    select emp_id from departments
);

select * from employees where hire_date=(
    select min(hire_date) from employees where department_id=(
        select dept_id from departments where dept_name='IT'
    )
);

select dept_id from departments where dept_name='IT';

select emp_name from employees where salary=(
    select max(salary) from employees where job_title='Manager'
);

select department_id,avg(salary) from employees group by department_id;

select * from employees where department_id=(
    select department_id from employees group by department_id having avg(salary)=(
        select max(average_salary) from (
            select avg(salary)as average_salary from employees group by department_id
        )
    )
);

select * from employees where department_id=(
    select department_id from employees group by department_id having avg(salary)=(
        select avg(salary) as average_salary from employees group by department_id order by average_salary desc fetch first 1 row only
    )
)

select * from employees e where salary >(
    select salary from employees where emp_id=e.manager_id
)