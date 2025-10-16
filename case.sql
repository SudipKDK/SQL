#---case statements

select * 
from employee_demographics;


select first_name,last_name,age,
CASE 
	when age < 30 then 'Young'
    when age between 31 and 60 then 'old'
    when age > 60 then 'on deaths door'
end as age_bracket
from employee_demographics;

#Pay increase bonus
#<50000 ==  5%  raise
#>50000 == 7% raise
#finance == 10% bonus 	

select first_name,last_name,salary,
case
	when salary < 50000 then salary * 1.05
    when salary > 50000 then salary * 1.07
    when dept_id = 6 then salary * 1.1
end as new_salary
 from 
employee_salary;