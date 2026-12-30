#111.Write a SQL command to grant SELECT permission on the bank_churn_cleaned table to a user named analyst_user at localhost.
GRANT SELECT
ON bankchurn.`bank_churn_cleaned.csv2`
TO 'analyst'@'localhost';

##112.Write a SQL command to grant all available privileges on the bankchurn database to analyst at localhost.
grant all  on bankchurn.`bank_churn_cleaned.csv2`
to  'analyst'@'localhost';

#113.Write a SQL command to revoke SELECT permission on the bank_churn_cleaned.csv2 table from analyst at localhost.
revoke select on bankchurn.`bank_churn_cleaned.csv2`
from  'analyst'@'localhost';

#114.Write a SQL command to revoke all privileges on the bankchurn database from analyst at localhost.
revoke all privileges on bankchurn.* from 'analyst'@'localhost';
