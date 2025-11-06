use RailwayDB;

/*
insert into Train(train_no,train_name,depart_time,arrival_time,source_stn,dest_stn,no_of_res_bogies,bogie_capacity) values(12123,'Deccan Express','7:00','11:00','Mumbai','Pune',10,72),(12263,'Duronto Express','11:00','08:00','Pune','Delhi',15,60),(12164,'Chennai Mail','18:30','21:00','Chennai','Mumbai',8,80),(22105,'Indrayani Express','05:50','09:50','Mumbai','Pune',9,68);
select * from Train;

insert into Passenger(passenger_id,passenger_name,address,age,gender,train_no) values(1001,'Anjali Mehta','Pune',35,'Female',12123),(1002,'Bimal Singh','Delhi',45,'Male',12263),(1003,'Chetan Patil','Pune',28,'Male',12263),(1004,'Deepti Rai','Mumbai',22,'Female',12263),(1005,'Karan Sharma','Mumbai',50,'Male',12123);
select * from Passenger;


insert into Ticket(train_no,passenger_id,ticket_no,bogie_no,no_of_berths,Train_Date,ticket_amt,status) values(12263,1002,1,5,1,'2025-11-20',1800.00,'C'),(12263,1003,2,5,1,'2025-11-20',1800.00,'C'),(12263,1004,3,6,2,'2025-11-20',3600.00,'W'),(12263,1004,4,6,1,'2025-11-21',1800.00,'C'),(12123,1001,5,1,1,'2025-11-20',450.50,'C'),(12123,1005,6,2,3,'2025-11-20',1351.50,'C');
select * from Ticket;
*/


/* List the information about the availability of trains between ―Mumbai― and ―Pune―.*/
select train_name from Train where source_stn in ('Mumbai','Pune') and dest_stn in ('Mumbai','Pune');

/*Give the names of all the trains which start from ‘Pune‘.*/
select train_name  from Train where source_stn = 'Pune';

/*. Count no. of passengers for ’Duronto Express‘  */
select sum(no_of_berths) from Ticket where train_no in (select train_no from Train where train_name = 'Duronto Express');
