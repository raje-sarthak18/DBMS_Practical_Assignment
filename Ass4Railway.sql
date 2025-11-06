use RailwayDB;

drop procedure if exists NotConfirmedBookings;

delimiter $$

create procedure NotConfirmedBookings()

begin

declare finished int default 0;
declare v_train_no int;
declare v_passenger_id int;
declare v_ticket_no int;
declare v_train_name varchar(50);
declare v_status char(1);

declare ticket_cursor cursor for
select t.train_no , t.passenger_id, t.ticket_no, t.status from Ticket t where t.status = 'W' and t.Train_Date = '2025-11-20';

declare continue handler for not found set finished = 1;

drop temporary table if exists PendingTickets;
create temporary table PendingTickets(TrainName varchar(50), PassengerId int, TicketNo int, Status char(1));

open ticket_cursor;
ticket_loop: loop
fetch ticket_cursor into v_train_no, v_passenger_id, v_ticket_no, v_status;

if finished = 1 then
leave ticket_loop;
end if;

select train_name into v_train_name from Train where train_no = v_train_no;

insert into PendingTickets(TrainName, PassengerID,TicketNo, Status) values(v_train_name, v_passenger_id, v_ticket_no, v_status);
end loop ticket_loop;

close ticket_cursor;

select * from PendingTickets;
end $$

delimiter ;

call NotConfirmedBookings();


