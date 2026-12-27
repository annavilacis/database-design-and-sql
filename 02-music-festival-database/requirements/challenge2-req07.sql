#Requirement 7
drop procedure if exists req07_currency_convert;

delimiter //

create procedure req07_currency_convert(
    in  p_currency_origin varchar(3),
    in  p_currency_destination varchar(3),
    in  p_conversion_date date,
    inout p_amount decimal(20, 2),
    out p_error_message varchar(255)
)
		begin
    		declare v_rate_origin decimal(20, 6);
    		declare v_rate_destination decimal(20, 6);
   	 		declare v_eur_amount decimal(20, 6);
    		declare v_converted_amount decimal(20, 6);
    
   		main_procedure: begin	#LEAVE
        
        	# conversion to uppercase
        	set p_currency_origin = upper(p_currency_origin);
        	set p_currency_destination = upper(p_currency_destination);
        
        	# quant. grater than 0
        	if p_amount is null or p_amount <= 0.00 then
            	set p_error_message = 'ERROR: only positive values.';
            	set p_amount = null;
            	leave main_procedure;
        	end if;

        	# no future dates
        	IF p_conversion_date > curdate() then
            	set p_error_message = 'ERROR: It can not be a future date.';
            	set p_amount = null;
            	leave main_procedure;
        	end if;

        	# not to and from the same currency
        	if p_currency_origin = p_currency_destination then
            	set p_error_message = 'ERROR: The currencies must be different.';
            	set p_amount = null;
            	leave main_procedure;
        	end if;

       
        	# origin currency
        	if p_currency_origin = 'EUR' then
            	SET v_rate_origin = 1.0;
        	else 
            	select rate into v_rate_origin
            	from ExchangeRate
            	where date = p_conversion_date and currency_code = p_currency_origin;
            
            	# existing currencies
            	if v_rate_origin is null or v_rate_origin = 0 then
                 	set p_error_message = concat('ERROR: Origin currency invalid or not found for the date');
                 	set p_amount = null;
                 	leave main_procedure;
            	end if;
        	end if;


        	# destination currency
        	if p_currency_destination = 'EUR' then
            	set v_rate_destination = 1.0;
        	else 
            	select rate into v_rate_destination
            	from ExchangeRate
            	where date = p_conversion_date and currency_code = p_currency_destination;

            	# valid destination currenccy
            	if v_rate_destination is null or v_rate_destination = 0 then
                 	set p_error_message = concat('ERROR: destination urrency or not valid for the date');
                 	set p_amount = null;
                 	leave main_procedure;
            	end if;
        	end if;

        
            #CONVERSION
        	if p_currency_origin = 'EUR' then
            	set v_eur_amount = p_amount;
        	else 
            	set v_eur_amount = p_amount / v_rate_origin;
        	end if;
        	if p_currency_destination = 'EUR' then
            	set v_converted_amount = v_eur_amount;
        	else 
            	set v_converted_amount = v_eur_amount * v_rate_destination;
        	end if;

    		#call of req05_round_number() because its a function
        	set p_amount = req05_round_number(v_converted_amount); 
        	set p_error_message = null;

    	end main_procedure;
	end //
delimiter ;


#set @amount = 0.0;
#set @error = null;
#set @conversion_date = '2024-01-02';


#SUCESS CURRENCY --> EUR --> CURRENCY
#set @amount = 1000.00;
#call req07_currency_convert('USD', 'JPY', @conversion_date, @amount, @error);
#select '1. USD -> JPY (Success)' as Test, @amount as Converted_Amount, @error as Error_Message;


#SUCESS EUR --> CURRENCY
#set @amount = 500.00;
#call req07_currency_convert('EUR', 'GBP', @conversion_date, @amount, @error);
#select '2. EUR -> GBP (Success)' as Test, @amount as Converted_Amount, @error as Error_Message;


#CONSIDERATION 7
#set @amount = -10.00;
#call req07_currency_convert('USD', 'EUR', @conversion_date, @amount, @error);
#select '3. ERROR: negative amount' as Test, @amount as Converted_Amount, @error as Error_Message;


#CONSIDERATION 11
#set @amount = 100.00;
#call req07_currency_convert('USD', 'USD', @conversion_date, @amount, @error);
#select '4. ERROR: Same currency' as Test, @amount as Converted_Amount, @error as Error_Message;


#CONSIDERATION 9 and 10
#set @amount = 100.00;
#call req07_currency_convert('ZZZ', 'USD', @conversion_date, @amount, @error);
#select '5. ERROR: invalid origin currency' as Test, @amount as Converted_Amount, @error as Error_Message;