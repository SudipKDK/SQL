SELECT * FROM employee_demographics;

SELECT gender FROM employee_demographics
GROUP BY gender;

select gender,avg(age),Max(age) ,Min(age),count(age) from employee_demographics
group by gender;

select * from employee_salary;

select occupation,salary from employee_salary 
group by occupation,salary;

select occupation,avg(salary) from employee_salary
group by occupation;

#--order by--
select * from employee_demographics
order by first_name;

select * from employee_demographics
order by gender,age DESC;# order of column is importent

select * from employee_demographics
order by 5,4;# not best practic but can be done 5th col and 4th col