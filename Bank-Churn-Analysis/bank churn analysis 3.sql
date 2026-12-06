use bankchurn ;

select * from `bank_churn_cleaned.csv2`;

#14.Find the average balance for each geography, but display only geographies where the average balance is greater than 100,000.
select round(avg(Balance),2) as avg_balance,Geography from `bank_churn_cleaned.csv2` group by Geography having avg_balance > 100000;

#15.Count the active customers in each geography. Display only geographies with more than 1,000 active customers.
select Geography,count(*) as ActiveMembers_count  from `bank_churn_cleaned.csv2` 
where IsActiveMember = 1 
group by Geography having count(*) > 1000;

#16.Find the average CreditScore separately for active and inactive customers.
select IsActiveMember,round(avg(CreditScore),2) as avg_creditScore from `bank_churn_cleaned.csv2` group by IsActiveMember;

#17.Count the number of active and inactive customers separately.
select IsActiveMember ,count(*) as Total_customers from `bank_churn_cleaned.csv2` group by IsActiveMember;

#18.Find the average age of customers in each geography. Display only geographies where the average age is greater than 20.
select Geography,round(avg(Age),1) as avg_age from `bank_churn_cleaned.csv2`
group by Geography having avg_age > 20;

