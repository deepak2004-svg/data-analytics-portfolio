#53.Calculate the difference between each customer's Balance and the next customer's Balance within the same Geography using LEAD(); 
#display CustomerId, Geography, Balance, and Balance_Difference.
select CustomerId,Geography,Balance,
lead(balance) over(partition by Geography order by Balance desc) as next_customers_balance,
Balance - lead(Balance) over(partition by Geography order by Balance desc) as balance_difference from `bank_churn_cleaned.csv2`; 

#54.Find the cumulative Balance for each Geography, ordered by Balance from highest to lowest, using SUM() as a window function.
#Display CustomerId, Geography, Balance, and Cumulative_Balance.
select CustomerId,Geography,Balance,
sum(balance) over(partition by Geography order by Balance desc) as Cumulative_Balance from `bank_churn_cleaned.csv2`;

#55.Calculate the percentage contribution of each customer's Balance to their Geography's total Balance using a window function;
#display CustomerId, Geography, Balance, and Balance_Percentage.
select CustomerId,Geography,Balance,
round(Balance * 100 / sum(Balance) over(Partition by Geography order by Balance desc),4) as Balance_percentage from `bank_churn_cleaned.csv2`;

#56.Calculate each customer's percentage contribution to the overall total Balance using a window function; 
#display CustomerId, Geography, Balance, and Overall_Balance_Percentage.
select CustomerId,Geography,Balance,
round(Balance * 100 / sum(Balance) over() ,4)  as overall_percentage from `bank_churn_cleaned.csv2` order by Balance desc;

#57.Find the second-highest Balance customer in each Geography using DENSE_RANK(); display CustomerId, Geography, and Balance.
select CustomerId,Geography,Balance from (
select CustomerId,Geography,Balance,
dense_rank() over(partition by Geography order by Balance desc) as rnk from `bank_churn_cleaned.csv2`) as t where rnk = 2;

#58.Divide customers within each Geography into 4 equal groups based on Balance in descending order using the NTILE() window function.
select CustomerId,Geography,Balance,
ntile(4) over(partition by Geography order by Balance desc) as balance_groups from `bank_churn_cleaned.csv2`;




