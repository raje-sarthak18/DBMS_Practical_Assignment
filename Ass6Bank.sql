use BankDB;
drop view if exists Customer_Account_Details;
create view Customer_Account_Details as select 

c.cno as customer_number,
c.cname as customer_name,
c.caddr as customer_address,
c.city as customer_city,
b.brname as branch_name,
a.acc_no as account_number,
a.acc_type as account_type,
a.acc_balance

from Customer c join Account a on c.cno = a.cno join Branch b on c.bid = b.bid;


select * from Customer_Account_Details;
    
 
