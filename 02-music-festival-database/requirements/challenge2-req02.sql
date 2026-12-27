#Requeriment 2
drop event if exists req02_experience_check;
create event req02_experience_check
	on schedule every 1 month 
	starts '2025-12-01 08:00:00'
	do call req01_years_experience();

show events;



