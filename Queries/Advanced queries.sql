select * from salaries;

select salary,count(*) from salaries group by salary having count(*)>1;

select emp_id,count(*) from salaries group by emp_id having count(*)=1;

select emp_id,count(*) from salaries group by emp_id having count(*)=2;

select department_id,salary,emp_name from employees group by department_id,salary,emp_name having min(salary)>70000;

select department_id,salary,emp_id from employees group by department_id,salary,emp_id having max(salary)>100000;

select * from(
    select emp_name,salary,dense_rank() over (order by salary desc) as rnk from employees
)top where rnk<=3;

select * from(
    select emp_name,department_id,salary,rank() over(partition by department_id order by salary asc) as rn from employees
)top where rn=1;

select extract(year from hire_date) as hire_date,count(*) from employees group by extract(year from hire_date) having count(*)>1;

select * from employees where extract(year from hire_date) IN(
    select extract(year from hire_date) from employees group by extract(year from hire_date) having count(*)>1
);

select emp_id,salary,lag(salary) over(partition by emp_id order by salary) from salaries;

select emp_id,salary,lag(salary) over(partition by emp_id order by salary),round(
    (
        salary-lag(salary) over(partition by emp_id order by salary))/
    lag(salary) over(partition  by emp_id order by salary)*100,2
    
) as growth_percentage from salaries;

select * from(
    select emp_id,salary,lag(salary) over(partition by emp_id order by salary) as prev_salary from salaries
) where((salary-prev_salary)/prev_salary)*100>10;

select * from employees where hire_date=(
    select min(hire_date) from employees
);

select * from employees where hire_date in(
    select hire_date from employees group by hire_date having count(*)>1
)

select emp_id,effective_from from salaries order by emp_id,effective_from;

select * from (
    select department_id,sum(salary) as total,rank() over(order by sum(salary) desc)as rn from employees group by department_id
)top where rn=1;

select department_id,sum(salary) from employees group by department_id order by department_id;

select department_id,avg(salary) from employees group by department_id order by department_id;

select * from (
    select department_id,avg(salary),rank() over(order by avg(salary) desc) as avg_salary from employees group by department_id
)top where avg_salary=1;

select * from employees where date_of_birth =(
    select max(date_of_birth) from employees
);

select * from employees where date_of_birth=(
    select min(date_of_birth) from employees
);

select e.emp_name,d.dept_name,m.emp_name as manager_name,e.hire_date,s.salary as current_salary,e.job_title from employees e 
left join departments d on e.department_id=d.dept_id 
 left join employees m on e.manager_id=m.emp_id
  left join salaries s on e.emp_id=s.emp_id where s.effective_to is null;