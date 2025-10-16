# stored Procedures
select  * 
from employee_salary
where salary >=50000;
 
create procedure large_salaries()
select  *  
from employee_salary
where salary >=50000;

call large_salaries();

DELIMITER $$
create procedure salaries_2()
begin
	select *
	from employee_salary
	where salary>=50000;
	select *
    from employee_salary
    where salary >=10000;
end $$
DELIMITER ;
call salaries_2


delimiter $$
create procedure large_salaries4(employee_id_pram int)
begin
    select salary
	from employee_salary
	where employee_id= employee_id_pram
	;
end $$
delimiter ;

call large_salaries4(1);


