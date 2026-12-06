#43.Find customers whose Balance is greater than the overall average Balance. Display CustomerId, Geography, and Balance. 
#Sort by Balance from highest to lowest.
select CustomerId,Geography,Balance from `bank_churn_cleaned.csv2` 
where Balance > (select round(avg(Balance),2) from `bank_churn_cleaned.csv2`)
order by Balance desc;

#44.Find customers whose CreditScore is greater than the average CreditScore of their own Geography.
#Display CustomerId, Geography, and CreditScore. Sort by Geography ascending, then CreditScore descending.
select c.CustomerId,c.Geography,c.CreditScore from `bank_churn_cleaned.csv2` as c
join(
     select Geography,Avg(CreditScore) as Avg_creditScore from `bank_churn_cleaned.csv2` group by Geography) as g
      on c.Geography = g.Geography 
where c.CreditScore > g.Avg_creditScore
order by c.Geography asc,c.CreditScore desc;

#Using CTE
#45.Using a CTE, calculate the average Balance for each Geography. Display only geographies whose average balance is greater than 100000.
with Geography_balance as 
(select Geography,Avg(Balance) as avg_balance from `bank_churn_cleaned.csv2`
group by Geography )
select Geography, round(avg_balance,2) as Avg_balance 
from Geography_balance where Avg_balance > 100000;



