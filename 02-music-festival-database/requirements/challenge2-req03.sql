#Requeriment 3.1
delimiter //
create trigger assign_bar 
	before insert 
	on bartender for each row
	begin
		declare assigned_bar_id int;
		
		if new.id_bar is null then
		select b.id_bar into assigned_bar_id
		from bar b
		left join bartender bt on b.id_bar = bt.id_bar
		group by b.id_bar
		order by count(bt.id_bartender) asc
		limit 1;
		
		set new.id_bar = assigned_bar_id;
		
		end if;
	end //
delimiter ;


#Requeriment 3.2
drop trigger if exists security_insert;
delimiter //

create  trigger security_insert
	before insert
	on `security` for each row
	begin
    	declare assigned_stage_id int;

    if new.id_stage is null 
       and new.festival_name is not null 
       and new.festival_edition is not null then
        
        select s.id_stage into assigned_stage_id
        from stage s
        left join `security` sy on s.id_stage = sy.id_stage and s.festival_name = sy.festival_name and s.festival_edition = sy.festival_edition
        where s.festival_name = new.festival_name and s.festival_edition = new.festival_edition
        group by s.id_stage
        order by count(sy.id_security) asc
        limit 1;

        set new.id_stage = assigned_stage_id;
        
    end if;
end //

delimiter ;


		
		
