                    -- Project Queries --

-- Check all table and each of their columns to see how the data is laid out
Select *
From bike_share_yr_0; -- Data from 2021

Select *
From bike_share_yr_1; -- Data from 2022

Select *
From cost_table;

-- Stack both years using union
Select *
From bike_share_yr_0
Union -- this union removes duplicates, union all includes duplicates
Select *
From bike_share_yr_1;


-- With both years connected. Add cost table to it as extra columns. 
-- The cost table has two seperate costs for year 2021 and 2022. Denoted in yr column 0 for 2021 and 1 for 2022
-- the bikeshare tables has yr column also which matches cost table. A join is possible via yr column

-- Using a CTE we can create union table and join the cost table
-- cogs - is cost of goods

-- With this query the goal is establish data that can be explored and put into reports using BI
With bike_share AS (
Select *
From bike_share_yr_0
Union -- this union removes duplicates, union all inlcudes duplicates
Select *
From bike_share_yr_1)

Select dteday, season , bs.yr, weekday ,hr, rider_type , riders , price, cogs,
riders * price as Revenue,  -- add some business calcualtions
riders * price - cogs as Profit -- the correct calculation is riders * price - cogs * riders 
-- This mistake will be kept so it can be edited via BI
From bike_share as bs
Left Join cost_table as ct -- So only rows from the left and matching rows are returned
on bs.yr = ct.yr; 


-- This query is now ready to use in BI. 