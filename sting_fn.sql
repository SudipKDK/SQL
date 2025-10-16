	#String Fn
select *
from employee_demographics;
select Upper(first_name),length(first_name)
from employee_demographics
order by 2 
;

#trin ---left trim ---right trim
select trim('       sky        ');
select ltrim('       sky        ');
select rtrim('       sky        ');

#sub-string
select first_name, left(first_name,3),right(first_name,3)
from employee_demographics;

#substring(col,position,no_of char)
select first_name,substring(first_name,3,2)
from employee_demographics;

#use
select first_name,substring(birth_date,6,2) as birth_month
from employee_demographics;

#replace
select first_name,replace(first_name,'a','r') 
from employee_demographics;

select locate('u','Sudip');
select first_name,locate('an',first_name) 
from employee_demographics;

select first_name,last_name,
concat(first_name,' ',last_name) as full_name
from employee_demographics; 