-- temp table
create temporary table temp_table
(first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
);



insert into temp_table
values ('sudip','khadka','forest grump'),
('subodh','thapa','vikings')
;
select * 
from temp_table;

create temporary table salary_over_50K
select * from employee_salary
where salary >= 50000
;

select * from salary_over_50K;

















