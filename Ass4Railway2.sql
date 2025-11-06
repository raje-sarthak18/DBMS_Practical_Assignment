USE RailwayDB;

DROP PROCEDURE IF EXISTS TotalBerthsReserved;

DELIMITER $$

CREATE PROCEDURE TotalBerthsReserved(in train_date DATE)
BEGIN
    DECLARE finished INT DEFAULT 0;
    DECLARE v_train_no INT;
    DECLARE v_total_berths INT;

    -- Cursor for all trains
    DECLARE train_cursor CURSOR FOR
        SELECT train_no FROM Train;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;

    -- Temporary table to store results
    DROP TEMPORARY TABLE IF EXISTS TrainBerths;
    CREATE TEMPORARY TABLE TrainBerths(
        TrainName VARCHAR(50),
        TotalBerthsReserved INT
    );

    OPEN train_cursor;
                                                                                       --make changes
    berths_loop: LOOP
        FETCH train_cursor INTO v_train_no;

        IF finished = 1 THEN
            LEAVE berths_loop;
        END IF;

        SELECT SUM(no_of_berths) INTO v_total_berths 
        FROM Ticket 
        WHERE train_no = v_train_no AND Train_Date = train_date;

        INSERT INTO TrainBerths(TrainName, TotalBerthsReserved)
        SELECT train_name, IFNULL(v_total_berths,0) 
        FROM Train 
        WHERE train_no = v_train_no;
    END LOOP berths_loop;

    CLOSE train_cursor;

    -- Show results
    SELECT * FROM TrainBerths;
END $$
DELIMITER ;

-- Example call for 2018-05-18
CALL TotalBerthsReserved('2018-05-18');

