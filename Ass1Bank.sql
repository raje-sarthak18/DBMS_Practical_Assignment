create database BankDB;
use BankDB;


create table Branch(bid int primary key,brname varchar(30),brcity varchar(10));
desc Branch;

create table Customer(cno int primary key, cname varchar(30), caddr varchar(35), city varchar(20),bid int, foreign key (bid) references Branch (bid));
desc Customer;

create table Loan_Application(lno int primary key, lamtrequired double,lamtapproved double, l_date date,cno int,bid int, foreign key (cno) references Customer (cno), foreign key (bid) references Branch (bid));
desc Loan_Application;

create table Account(acc_no int primary key, acc_type varchar(10),acc_balance float(8,2),cno int,bid int, foreign key (cno) references Customer(cno), foreign key (bid) references Branch (bid));
desc Account;use BankDB;
