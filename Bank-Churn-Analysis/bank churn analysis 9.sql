#68.Calculate the percentage of customers with at least 2 products in each Geography using SUM(), CASE, and window functions. 
#Display CustomerId, Geography, NumOfProducts, and MultiProduct_Percentage.
select CustomerId,Geography,NumOfProducts,
round(
      sum(case
              when NumOfProducts >= 2 then 1
              else 0
		  end) over(partition by Geography)
	  * 100.0 
      / count(*) over(partition by Geography),2) as MultiProduct_Percentage from `bank_churn_cleaned.csv2`;
      
#69.Calculate the percentage of customers aged 40 or above in each Geography using SUM(), CASE, and window functions.
# Display CustomerId, Geography, Age, and Age_40_Plus_Percentage.
select CustomerId,Geography,Age,
round(
      sum(case
               when age >= 40 then 1
               else 0
		  end ) over(partition by Geography)
	  * 100.0
	  / count(*) over(partition by Geography),2)as Age_40_Plus_Percentage from `bank_churn_cleaned.csv2`;
      
#70.Calculate the percentage of customers with a CreditScore of 700 or above in each Geography using SUM(), CASE, and window functions.
#Display CustomerId, Geography, CreditScore, and High_CreditScore_Percentage.
select CustomerId,Geography,CreditScore,
round(
      sum(case 
              when CreditScore >= 700 then 1
              else 0
		   end) over(partition by Geography)
	  * 100.0
      /count(*) over(partition by Geography),2) as High_CreditScore_Percentage from `bank_churn_cleaned.csv2`;
	
               