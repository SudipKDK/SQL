#joins
select * from employee_demographics;
select * from employee_salary;

select *from employee_demographics
inner join employee_salary
	on employee_demographics.employee_id=employee_salary.employee_id;
    
select dem.employee_id,age,salary 
from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id;


#---outer join

#right and left
select * 
from employee_demographics as dem
right join employee_salary as sal
on dem.employee_id = sal.employee_id;

#self join
select emp1.employee_id as emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,	
emp2.employee_id as emp,
emp2.first_name AS first_name,
emp2.last_name AS last_name
FROM employee_salary emp1
JOIN employee_salary emp2
	on emp1.employee_id+1=emp2.employee_id
;
#joining multiple table
select * 
from employee_demographics as dem
inner join employee_salary as sal
	on dem.employee_id=sal.employee_id
    inner join parks_departments as dep
    on sal.dept_id=dep.department_id;