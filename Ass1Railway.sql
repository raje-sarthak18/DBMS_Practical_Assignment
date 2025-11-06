drop database RailwayDB;
create database RailwayDB;

use RailwayDB;

create table Train(train_no int Primary key, train_name varchar(20), depart_time time, arrival_time time, source_stn varchar(20), dest_stn varchar(20), no_of_res_bogies int, bogie_capacity int);
desc Train;

create table Passenger(passenger_id int primary key, passenger_name varchar(20), address varchar(30), age int, gender varchar(10), train_no int, foreign key (train_no) references Train (train_no));
desc Passenger;

create table Ticket(train_no int, passenger_id int, ticket_no int, bogie_no int, no_of_berths int, Train_Date  date, ticket_amt decimal(7,2), status char(10) check(status in ('W','C')), foreign key (train_no) references Train(train_no),foreign key (passenger_id) references Passenger(passenger_id),primary key(train_no,passenger_id,ticket_no));
desc Ticket;


