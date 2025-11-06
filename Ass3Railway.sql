use RailwayDB;

/*1. Write a function which accepts train name and date as a input parameter and calculate total ticket 
amount for that train on the given date.*/

drop function if exists total_ticket_revenue;

delimiter $$


create function total_ticket_revenue(trainName varchar(50),train_date date)
returns decimal(10,2)
reads sql data

begin

declare train_id int;
declare train_revenue decimal(10,2);

select train_no into train_id from Train where train_name = trainName;

select sum(ticket_amt) into train_revenue from Ticket where train_no = train_id and Train_date = train_date;

return train_revenue;

end $$
delimiter ;

select total_ticket_revenue('Duronto Express','2025-11-20');



/*2. Write a function to calculate total no of berths reserved for the train ‗Jammutavi Express‗ on 
2018-01-10. */

drop function if exists count_no_of_berths;

delimiter $$

create function count_no_of_berths(trainName varchar(50),train_date date)
returns int

reads sql data

begin

declare train_id int;
declare berths_count int;

select train_no into train_id from Train where train_name = trainName;
select sum(no_of_berths) into berths_count from Ticket where train_no = train_id and Train_date = train_date;

return berths_count;

end $$
delimiter ;

select count_no_of_berths('Duronto Express','2025-11-20');

