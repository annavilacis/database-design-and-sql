#Requeriment 5
drop function if exists req05_round_number;

delimiter //
create function req05_round_number(num float)
returns decimal(10,2)
deterministic

	begin
		return round(num,2);
	end //
	
delimiter ;
	
#select req05_round_number(3552.01031);
	