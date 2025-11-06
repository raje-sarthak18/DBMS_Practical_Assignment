use BankDB;

delimiter $$
drop trigger if exists check_account_no_positive $$
create trigger check_account_no_positive
before insert on Account for each row

begin

if NEW.acc_no<0 then 
signal sqlstate '45000' set message_text = 'Account number cannot be negative.';
end if;

end $$


drop trigger if exists check_account_no_positive_on_update $$
create trigger check_account_no_positive_on_update
before update on Account for each row

begin

if NEW.acc_no<0 then
signal sqlstate '45000' set message_text = 'Account number cannot be negative.';
end if;

end $$

Delimiter ;

/*
insert into Account(acc_no,acc_type,acc_balance,cno,bid) values(-99,'Savings',100000,101,10);
*/

update Account set acc_no = -303 where acc_no = 303;
