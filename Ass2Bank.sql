use BankDB;
/*
insert into Branch(bid,brname,brcity) values(10,'Main Branch', 'Mumbai'),(20,'WestEnd','Delhi'),(30,'South Block','Chennai');
select * from Branch;

insert into Customer(cno,cname,caddr,city,bid) values(101,'Alice Smith','45 Park Ave','Mumbai',10),(102,'Bob Johnson','12 Lake rd','Mumbai',10),(103,'Charlie Brown','99 Hill St','Delhi',20),(104,'Diana Prince','10 Wonder Way','Chennai',30);
select * from Customer;

insert into Loan_Application(lno,lamtrequired,lamtapproved,l_date,cno,bid) values(5001,10000,10000,'2025-05-01',101,10),(5002,25000,20000,'2025-05-05',102,10),(5003,5000,5000,'2025-05-10',101,10),(5004,50000,45000,'2025-06-01',103,20);
select *from Loan_Application;
*/



/*Find out customer name having loan amt >10000*/
select cname from Customer where cno in (select cno from Loan_Application where lamtapproved > 10000 );

/* List the names of the customers who have loan at ________branch. */
select cname from Customer where cno in (select cno from Loan_Application where bid=10);

/*Find out the total loan amount sanctioned by ―Houston ―branch.*/
select sum(lamtapproved) from Loan_Application where bid in (select bid from Branch where brname = 'Main Branch'); 
  
