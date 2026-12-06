#106.Display each customer's CustomerId and the absolute difference between their CreditScore and 700 using ABS().
select CustomerId,CreditScore,abs(CreditScore - 700) as absolute_difference from `bank_churn_cleaned.csv2`;

#107.Display each customer's CustomerId and Balance rounded to the nearest integer using ROUND().
select CustomerID,Balance,round(balance) as balance_rounded from `bank_churn_cleaned.csv2` order by Balance desc;

#108.Display each customer's CustomerId and Balance rounded up to the next integer using CEIL().
select CustomerId,Balance,ceil(Balance) as bal_c from `bank_churn_cleaned.csv2` order by Balance desc;

#109.Display each customer's CustomerId and Balance rounded down to the nearest integer using FLOOR().
select CustomerId,Balance,Floor(Balance) as down_int from `bank_churn_cleaned.csv2` order by Balance desc;

#110.Display each customer's CustomerId and the remainder when their CustomerId is divided by 10 using MOD().
select CustomerId , mod(CustomerId,10) as mod_cus from `bank_churn_cleaned.csv2`;






