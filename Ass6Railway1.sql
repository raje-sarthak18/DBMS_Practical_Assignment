use RailwayDB;

drop view if exists Duronto_Waiting_Passengers;

create view Duronto_Waiting_Passengers as select

P.passenger_name,
Tk.status,
T.train_name,
Tk.Train_Date

from Passenger P join Ticket Tk on P.passenger_id = Tk.passenger_id join T on Tk.train_no = T.train_no where T.train_name = 'Duronto Express' and Tk.status = 'W';

select * from Duronto_Waiting_Passengers;
