#48.Rank customers within each Geography by Balance from highest to lowest using DENSE_RANK();
#display CustomerId, Geography, Balance, and Balance_Rank.
select CustomerId,Geography,Balance,
dense_rank() over(partition by Geography order by Balance desc) as balance_rank from `bank_churn_cleaned.csv2`;
