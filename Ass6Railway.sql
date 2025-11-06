use RailwayDB;

drop view if exists Duronto_20251120_Passengers;

create view Duronto_20251120_Passengers as select

P.passenger_id,
P.passenger_name,
P.address,
P.age,
P.gender,
T.train_name,
Tk.Train_Date

from Passenger P join Ticket Tk on P.passenger_id = Tk.passenger_id join Train T on Tk.train_no = T.train_no where T.train_name = 'Duronto Express' and Tk.Train_Date = '2025-11-20';


select * from Duronto_20251120_Passengers;
