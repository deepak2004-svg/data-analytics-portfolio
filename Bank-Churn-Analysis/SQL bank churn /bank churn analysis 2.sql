use bankchurn ;
select * from `bank_churn_cleaned.csv2`;

#9.Find the total balance of all customers in the dataset.
select sum(Balance) as total_balance from `bank_churn_cleaned.csv2`;

#10.Find the average CreditScore for each Geography
select round(avg(CreditScore),2) as avg_credit_score,Geography from `bank_churn_cleaned.csv2` group by  Geography;

#11.Find the minimum and maximum age of customers in each geography.
select min(Age) as min_age,max(Age) as max_age,Geography from `bank_churn_cleaned.csv2` group by Geography;

#12.Count the number of customers in each geography and display the geographies in descending order of customer count.
select  Geography , Count(*) as Total_customers from `bank_churn_cleaned.csv2` group by Geography order by Total_customers desc;

#13.Calculate the total balance of customers in each geography. Display only geographies where the total balance is greater than 100,000,000.
select sum(Balance) as total_balance ,Geography from `bank_churn_cleaned.csv2`
group by Geography having total_balance > 100000000;