#91.Find the number of active and inactive customers in each Geography.
select Geography,Count(*) as total_customers,
sum(
     case when IsactiveMember = 1 then 1
     when IsActiveMember = 0 then 0 
end ) as Active_members from `bank_churn_cleaned.csv2` group by Geography;

#92.Calculate the churn rate percentage for each Geography.
select Geography,
round(avg(Exited) * 100,2) as churn_rate_percentage from `bank_churn_cleaned.csv2`group by Geography;

#93.Display CustomerId, Geography and each customer's rank based on Balance within their Geography using RANK() and PARTITION BY.
Select CustomerId,Geography,
rank() over(partition by Geography order by Balance desc) as Customer_rank from `bank_churn_cleaned.csv2`;
        
#94.Find the top 3 customers based on CreditScore within each Geography.
select CustomerId,Geography,CreditScore,Customer_rank from (
select CustomerId,Geography,CreditScore,dense_rank() over(partition by Geography order by CreditScore desc) 
as Customer_rank from `bank_churn_cleaned.csv2`) as rn 
where Customer_rank <= 3;

#95.Calculate the running total of Balance for each Geography.
select CustomerId,Geography,Balance,
sum(Balance) over(partition by Geography order by Balance desc) as Total_balance from `bank_churn_cleaned.csv2`;