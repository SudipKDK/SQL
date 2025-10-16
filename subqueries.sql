# subqueries
 select * from employee_demographics;
 select * from employee_salary;
 
 select * 
 from employee_demographics
 WHERE  employee_id in 
		(select employee_id 	
        from employee_salary
        where dept_id = 1)
;

select first_name,last_name,salary,
	(select avg(salary)
    from employee_salary)
from employee_salary;


select gender,avg(age),max(age),min(age),count(age)	
from employee_demographics
group by gender;

select avg(max_age),avg(avg_age),avg( min_age)
from 
(select gender,avg(age) as avg_age,max(age) as max_age , min(age) as min_age ,count(age)	
from employee_demographics
group by gender) as agg_table

;