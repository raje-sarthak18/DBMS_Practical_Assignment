use BankDB;

/*1. Write a function that returns the total loan amount of a particular branch.*/
drop function if exists get_total_branch_loan ;
delimiter $$

create function get_total_branch_loan(branch_name varchar(50))
returns decimal(10,2)

reads sql data

begin

declare total_loan decimal(10,2);
declare branch_id int;

select bid into branch_id  from Branch where brname = branch_name;

select sum(lamtapproved) into total_loan from Loan_Application where bid=branch_id;

return total_loan;

end $$

delimiter ;


select get_total_branch_loan('Main Branch');








/*2. Write a function to count the no. of customers of a particular branch. */
drop function if exists get_customers_count;

delimiter $$

create function get_customers_count(branch_name varchar(50))
returns int

reads sql data

begin

declare branch_id int;
declare customer_count int;

select bid into branch_id from Branch where brname = branch_name;

select count(cno) into customer_count from Customer where bid = branch_id;

return customer_count;

end $$
delimiter ;
select get_customers_count('Main Branch');



