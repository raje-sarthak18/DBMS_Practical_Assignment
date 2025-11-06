use RailwayDB;

Delimiter $$

drop trigger if exists prevent_status_reversal $$

create trigger prevent_status_reversal before update on Ticket for each row

begin

if NEW.status != OLD.status then
if OLD.status = 'C' then
signal sqlstate '45000' set message_text = 'Confirmed ticket status cannot be changed';
end if;
end if;

end$$

delimiter ;


update Ticket set status = 'W' where train_no = 12263 and passenger_id = 1002 and ticket_no = 1;
