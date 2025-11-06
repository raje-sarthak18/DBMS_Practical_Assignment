use BankDB;

drop procedure if exists DisplayHighLoanCustomers;

delimiter $$

create procedure DisplayHighLoanCustomers(in branch_name_in varchar(50))

reads sql data

begin

declare finished int default 0;
declare v_cname varchar(50);
declare v_lamtapproved decimal(10,2);

declare loan_customers_cursor cursor for 
select T1.cname, T2.lamtapproved from Customer T1 inner join Loan_Application T2 on T1.cno = T2.cno inner join Branch T3 on T1.bid = T3.bid where T3.brname = branch_name_in and T2.lamtapproved between 45000 and 60000;

declare continue handler for not found set finished = 1;

open loan_customers_cursor;

drop temporary table if exists CustomerLoanReport;

create temporary table CustomerLoanReport(CustomerName varchar(50),ApprovedLoanAmount decimal(10,2));

get_customer_names : loop

fetch loan_customers_cursor into v_cname, v_lamtapproved;

if finished = 1 then leave get_customer_names;

end if;

insert into CustomerLoanReport(CustomerName, ApprovedLoanAmount) values(v_cname, v_lamtapproved);
end loop get_customer_names;
      
close loan_customers_cursor;

select * from CustomerLoanReport;

end $$

delimiter ;

call DisplayHighLoanCustomers('WestEnd');


