use BankDB;

drop view if exists Main_Branch_Loans;

create view Main_Branch_Loans as select

l.lno as loan_number,
l.lamtrequired as required_amount,
l.lamtapproved as approved_amount,
l.l_date as loan_date,
c.cname as customer_name,
b.brname as branch_name

from Loan_Application l join Branch b on l.bid = b.bid join Customer c on l.cno = c.cno where b.brname = 'Main Branch';

select * from Main_Branch_Loans;
