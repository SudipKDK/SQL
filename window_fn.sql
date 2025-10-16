##Window Function##
-- join
select gender,avg(salary) as avg_sal
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
	group by gender 
;

-- window fn
 select dem.first_name, dem.last_name, gender,avg(salary) over(partition by gender ) 
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
;
 select dem.employee_id,dem.first_name, dem.last_name, gender,sum(salary) over(partition by gender order by dem.employee_id) as rolling_total 
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
;

select dem.employee_id,dem.first_name,dem.last_name,salary,
row_number() over(partition by gender order by salary desc) as salary_order,
RANK() over(partition by gender order by salary desc) as salary_rank,
dense_rank() over(partition by gender order by salary desc) as salary_dese_rank
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id=sal.employee_id
    ;