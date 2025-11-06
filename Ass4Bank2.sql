use BankDB;

select lno, lamtapproved from Loan_Application where lamtapproved > 7000;

drop procedure if exists ApplyLoanInterestAdjustment;

delimiter $$

create procedure ApplyLoanInterestAdjustment()
reads sql data
begin

declare finished int default 0;
declare v_lno int;
declare v_lamtapproved decimal(10,2);

declare loan_cursor cursor for
select lno, lamtapproved from Loan_Application where lamtapproved>7000;

declare continue handler for not found set finished=1;

open loan_cursor;
loan_loop: loop

fetch loan_cursor into v_lno, v_lamtapproved;

if finished=1 then
leave loan_loop;

end if;

update Loan_Application set lamtapproved = lamtapproved *1.04 where lno = v_lno;

end loop loan_loop;
close loan_cursor;

end $$

delimiter ;

call ApplyLoanInterestAdjustment();
select lno, lamtapproved from Loan_Application where lamtapproved>7000;









/*    -- Loop through the result set
    loan_loop: LOOP
        -- Fetch the next row into variables
        FETCH loan_cursor INTO v_lno, v_lamtapproved;

        -- Exit loop if no more rows are found
        IF finished = 1 THEN
            LEAVE loan_loop;
        END IF;

        -- Update the loan amount by adding 4% interest
        UPDATE loan_application
        SET lamtapproved = lamtapproved * 1.04
        WHERE lno = v_lno;

    END LOOP loan_loop;

    -- Close the cursor
    CLOSE loan_cursor;

END$$

-- Reset delimiter
DELIMITER ;

-- Execute the procedure
CALL ApplyLoanInterestAdjustment();

-- 2. Display loans after adjustment
SELECT '--- LOAN AMOUNTS AFTER ADJUSTMENT (Increased by 4%) ---' AS Status;
SELECT lno, lamtapproved FROM loan_application WHERE lamtapproved > 7000;
*/

