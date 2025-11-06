use RailwayDB;

delimiter $$

drop trigger if exists validate_train_times $$

create trigger validate_train_times before insert on Train for each row

begin 

if NEW.depart_time <= NEW.arrival_time then
signal sqlstate '45000' set message_text = 'Train arrival time cannot be greater than train depature time';
end if ;

end $$

delimiter ;

insert into Train(train_no,train_name,depart_time,arrival_time,source_stn,dest_stn,no_of_res_bogies,bogie_capacity) values(99999,'XYZ Express','10:00:00','14:00:00','A','B',1,10);
