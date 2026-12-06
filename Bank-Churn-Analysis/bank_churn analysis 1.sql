use bank_churn;
select * from `bank_churn_cleaned.csv2`;

#1. Find the total number of customers in the dataset.
SELECT COUNT(*) AS Total_customer FROM `bank_churn_cleaned.csv2`;

#2. Display all distinct geographical locations without duplicates.
SELECT DISTINCT Geography FROM `bank_churn_cleaned.csv2`;

#3. Display all columns for customers whose Geography is France.
SELECT *FROM `bank_churn_cleaned.csv2` WHERE Geography = "France";

#4. Display CustomerId, Geography, and CreditScore for customers whose CreditScore is greater than 700.
SELECT CustomerId, Geography, CreditScore FROM `bank_churn_cleaned.csv2` WHERE CreditScore > 700;

#5.Display CustomerId, Age, and Geography for customers aged between 30 and 40, inclusive.
SELECT CustomerId, Age, Geography FROM `bank_churn_cleaned.csv2` WHERE Age BETWEEN 30 AND 40;

#6. Display CustomerId, Geography, and CreditScore for customers whose Geography is France or Germany.
SELECT CustomerId, Geography, CreditScore FROM `bank_churn_cleaned.csv2` WHERE Geography IN ("France", "Germany");

#7. Find customers whose Balance is greater than 100,000 and CreditScore is greater than 650.
SELECT CustomerId, Balance, CreditScore FROM `bank_churn_cleaned.csv2` WHERE Balance > 100000
AND CreditScore > 650;

#8.Sort customers by CreditScore from highest to lowest and display only the top 10 customers.
SELECT CustomerId, Geography, CreditScore FROM `bank_churn_cleaned.csv2` ORDER BY CreditScore DESC
LIMIT 10;

