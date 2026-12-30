#96.Display each customer's CustomerId, Geography, Balance, and the previous customer's Balance within the same Geography using LAG(),
# PARTITION BY, and ORDER BY Balance DESC.
select CustomerId,Geography,Balance,
lag(Balance) over(partition by Geography order by Balance desc) as previous_customer_balance from `bank_churn_cleaned.csv2`;

#97.Rewrite a correlated subquery that finds customers whose Balance is
# greater than their Geography's average Balance using a JOIN with a grouped subquery.
select c1.CustomerId,c1.Geography,c1.Balance,avg_bal from `bank_churn_cleaned.csv2` c1
join (
      select Geography,round(avg(Balance),2) as avg_bal from `bank_churn_cleaned.csv2` group by Geography ) c2
on c1.Geography = c2.Geography
where c1.Balance > c2.avg_bal;

#98.Create a VIEW named high_balance_customers that displays customers whose Balance is greater than 100,000,
# including CustomerId, Geography, and Balance.
create view high_balance_customer as 
select CustomerId,Geography,Balance from `bank_churn_cleaned.csv2` where Balance > 100000;
select * from high_balance_customer;

#99.Update the existing high_balance_customer VIEW 
#so that it displays only customers whose Balance is greater than 200,000, using CREATE OR REPLACE VIEW.
create or replace view high_balance_customer as 
select CustomerId,Geography,Balance from `bank_churn_cleaned.csv2` 
where Balance > 200000;
select * from high_balance_customer;

#100.Delete the existing high_balance_customer VIEW using the appropriate SQL command.
drop view high_balance_customer; 

