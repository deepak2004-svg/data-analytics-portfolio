#101.Display each customer's CustomerId and combine their Surname and 
#Geography into a single column named Customer_Details using CONCAT().
select CustomerId,concat(Surname," ",Geography) as Customer_details from `bank_churn_cleaned.csv2`;

#102.Display each customer's CustomerId and the number of characters in their Surname using LENGTH().
select CustomerId,length(Surname) from `bank_churn_cleaned.csv2`;

#103.Display each customer's CustomerId and the first three characters of their Surname using LEFT().
select CustomerId,left(Surname,3) as first_three from `bank_churn_cleaned.csv2`;

#104.Display each customer's CustomerId and the last three characters of their Surname using RIGHT().
select CustomerId,right(Surname,3) as last_three from `bank_churn_cleaned.csv2`;

#105.Find the position of the letter 'a' in each customer's Surname using INSTR(), displaying CustomerId, Surname, and the position.
select CustomerId,Surname,instr(Surname,"a") from `bank_churn_cleaned.csv2`;

