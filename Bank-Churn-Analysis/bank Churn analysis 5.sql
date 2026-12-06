#38.Display each Geography and the total number of churned customers (Exited = 1) in that geography.
# Show only geographies where the churned customer count is greater than 500.
select Geography,Count(*) as customer_count from `bank_churn_cleaned.csv2`
where Exited = 1 group by Geography having customer_count > 500;

#39.Display each Geography and its churn rate percentage, 
#but show only geographies where the churn rate is greater than 20%, rounded to 2 decimal places.
select Geography,round(avg(Exited) * 100,2) as churn_percentage from `bank_churn_cleaned.csv2`
group by Geography having Churn_percentage > 20;

#40.Display Geography, IsActiveMember, and the total number of customers in each group. Show only groups with more than 500
select Geography,IsActiveMember,count(*) as customer_count from `bank_churn_cleaned.csv2`
group by Geography,IsActiveMember having customer_count > 500;

#41.Find the top 5 customers with the highest Balance. Display CustomerId, Geography, and Balance in descending order of Balance.
select CustomerId,Geography,Balance from `bank_churn_cleaned.csv2` order by Balance desc limit 5;

#42.Find the average Balance of churned and retained customers separately. 
#Display Exited and the average balance rounded to 2 decimal places.
select Exited,round(avg(Balance),2) as avg_balance,
case
    when Exited = 1 then "Churned"
    else "Retained"
end as Churn_Status from `bank_churn_cleaned.csv2` group by Exited;