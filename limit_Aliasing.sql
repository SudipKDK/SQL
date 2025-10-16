#  Limit
Select * from employee_demographics
order by age desc
limit 4;
Select * from employee_demographics
order by age desc
limit 2,2;

#Aliasing
SELECT gender,avg(age) as avg_age
 from employee_demographics
 group by gender
 having avg_age >40;



