use bankchurn ;
select * from  `bank_churn_cleaned.csv2`;

#19.Find the total number of customers who have left the bank and the total number of customers who have stayed.
select  Exited,count(*) as total_customers from `bank_churn_cleaned.csv2` group by Exited;

#20.Calculate the churn rate for each Geography as a percentage.
select Geography,round(sum(Exited) * 100.0 / count(*),2)  as churn_rate_percentage from  `bank_churn_cleaned.csv2`
group by geography;

#21.Calculate the churn rate percentage for each age group in the table.
select 
case
    when Age < 30 then "Under 30"
    when Age between 30 and 40 then "30-40"
    when Age between 41 and 50 then "41-50"
    else "Above 50"
end as Age_group ,round(avg(Exited) * 100.0,2) as churn_rate_age_percentage from `bank_churn_cleaned.csv2`
group by Age_group;

#22.Calculate the churn rate percentage separately for active and inactive customers.
select IsactiveMember,round(avg(Exited) * 100.0,2) as Churn_rate_percentage from `bank_churn_cleaned.csv2`
group by IsActiveMember;

#23.Divide customers into credit score groups,Calculate the churn rate percentage for each group.
select 
case
    when CreditScore < 600 then "below 600"
    when CreditScore between 600 and 699 then "600-699"
    when CreditScore >= 700 then "700 and above"
end as Credit_scoreGroup ,round(avg(Exited) *100.0,2) as churn_rate_percentage from `bank_churn_cleaned.csv2`
group by Credit_scoreGroup;



   
