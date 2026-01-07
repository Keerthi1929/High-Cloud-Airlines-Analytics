use sql_project2;

select * from maindata limit 5;

# Creating Date
alter table maindata add Date date;
UPDATE maindata
SET Date = STR_TO_DATE(CONCAT(Year, '-', `Month (#)`, '-', Day), '%Y-%m-%d');

# Creating month,MonthName,Weekno,weekday,Quater,Financial Quater,Financial Month

SELECT 
	DATE,
    year(date) as year,
    MONTH(Date) AS monthno,
    MONTHNAME(Date) AS monthname,
    WEEKOFYEAR(Date) AS weekno,
    WEEKDAY(Date) AS weekday,
    concat('Q',floor(month(date)/3)) AS quarter,
    CONCAT('FQ', FLOOR((MONTH(Date)-4)/3) + 1) AS financial_quarter,
    concat('FM',
    CASE
        WHEN MONTH(Date) >= 4 THEN MONTH(Date) - 3
        ELSE MONTH(Date) + 9
    END) AS financial_month
FROM maindata;

### LOAD FACTOR %
-- Add column
ALTER TABLE MAINDATA ADD `LOADFACTOR%` DECIMAL(5,2);

-- Update values
UPDATE MAINDATA
SET `LOADFACTOR%` = case when `# available seats` = 0 then 0 else (`# Transported Passengers` / `# Available Seats`)*100 end;







