#Requirement 1
drop procedure if exists req01_years_experience;
delimiter //
create procedure if not exists req01_years_experience()
begin

update staff
set years_experience = year(current_date()) - year(hire_date)
where years_experience is null or years_experience <> year(current_date()) - year(hire_date);

end//
delimiter ;

#call req01_years_experience();

show procedure status like 'req01_years_experience';
select * from staff;