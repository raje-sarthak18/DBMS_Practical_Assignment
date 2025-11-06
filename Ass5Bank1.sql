use BankDB;

Delimiter $$

drop trigger if exists validate_loan_approved_amount $$

create trigger validate_loan_approved_amount before insert on Loan_Application for each row

begin

if new.lamtapproved > new.lamtrequired then
signal sqlstate '45000' set message_text = 'Loan approved amount cannot be greater than loan required amount.';
end if;

end $$

delimiter ;

insert into Loan_Application (lno,lamtrequired, lamtapproved, l_date,cno,bid) values(5005,10000,100000,'2025-10-27',104,30);
