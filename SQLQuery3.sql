USE BankingAnalytics;
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

select 'customers' as tablename , 
count (*) as TotalRows from dbo.customers
union all
select 'accounts',
count (*)  from dbo.accounts
union all 
select 'transactions', 
count (*) from  dbo.transactions;

select top 10 * 
from dbo.customers;

select top 10 *
from dbo.accounts;

select top 10 * 
from dbo.transactions;

select count(*) as TotalAgeGroup,
count(age_group) as CustomerWithAge,
count(*)-count(age_group) as MissingAge
From dbo.customers;

Select count(*) as TotalSegment,
count(segment) as CustomerWithSegment,
count(*)-count(segment) as MissingSegment
from dbo.customers;

select count(*) as TotalAquisition,
count(acquisition_channel)as CustomerWithChannel,
count(*)-count(acquisition_channel) as MissingChannel
from dbo.customers;

select count(*) as TotalCustomer,
count(join_date) as CustomerWithJoinDate,
count(*)-count(join_date) as MissingDate
from dbo.customers;

select MIN(join_date) as EarliestJoining,
MAX(join_date) as LatestJoining
from dbo.customers;

select count(*) as FutureDates
from dbo.customers
where join_date>cast(getdate()as date);
select * from dbo.customers

select CustomerID,count(*) as IDCount
from dbo.customers
group by CustomerID
having count(*) > 1;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'customers';

select * from dbo.customers;

use  BankingAnalytics;
Go

select CustomerName, count(*) as NameCount
from dbo.customers
group by CustomerName
having count(*)>1;

select CustomerID,CustomerName
from dbo.customers
where CustomerName IN (select 
CustomerName 
from dbo.customers
group by CustomerName
having count(*)>1)
Order BY CustomerName;

select count(*) as IdCount,
count(AccountID) as CustomreID,
count(*)-count(AccountId) as missingID
from dbo.accounts;

select count(*) as IDCount,
count(CustomerID) as CustomerWithID,
Count(*)-count(CustomerID)as CustomerwithoutID
from dbo.accounts;

Select Count(*) as Typecount,
count(AccountType) as CustomreWIthAccType,
Count(*)-count(AccountType) as CustWIthoutAccType
from dbo.accounts;

select * from dbo.accounts;
select count(*) as BalanceCount,
count(Balance) as customerwithBalance,
count(Balance)-count(*) as CustomerWithoutBalance
from dbo.accounts;

select Min(OpenDate) as EarlierOpenDate,
Max(OpenDate) as LatestOpenDate
from dbo.accounts;

select * from dbo.accounts
where OpenDate> CAST(GETDATE() AS DATE);

select count(*) as totalAccounts
from dbo.accounts;

SELECT DB_NAME() AS CurrentDatabase;

select count(*) as TotalAccounts
from dbo.accounts;

select * from dbo.accounts;

select account_id,count(*) as IDCount
from dbo.accounts
group by account_id
having count(*)>1;

select customer_id, count(*) as idCount
from dbo.accounts
group by customer_id
having count(*)>1;

select open_date,count(*) as datecount
from dbo.accounts
group by open_date
having count(*) >1;

select customer_id,
count(*) as accountCount
from dbo.accounts
group by customer_id
having count(*) > 1;

select status, count(*) as statusCount
from dbo.accounts
group by status ;

select account_type,count(*) as accCount
from dbo.accounts
group by account_type;

select a.account_id,a.customer_id
from dbo.accounts as a
left join dbo.customers as c
on a.customer_id=c.customer_id
where c.customer_id is NULL;


select * from dbo.customers;
select * from dbo.accounts;
select * from dbo.transactions;

select count(*) as idcount,
count(txn_id) as custwithtrn,
count(txn_id)-count(*) as custwithouttnx
from dbo.transactions;

select count(*) as idcount,
count(account_id) as custwithacc,
count(account_id)-count(*) as custwithoutacc
from dbo.transactions;

select count(*) as idcount,
count(txn_id) as custwithtrn
count(txn_id)-count(*) as custwithouttnx
from dbo.transactions;

select channel,count(*) as channelcount
from dbo.transactions
group by channel; 
select * from dbo.transactions;

select txn_type,count(*) as tnxcount
from dbo.transactions
group by txn_type; 

select merchant_category,count(*) as categorycount
from dbo.transactions
group by merchant_category; 

select min(txn_datetime) as earliestdate,
max(txn_datetime) as latestdate
from dbo.transactions;

select * from dbo.transactions
where txn_datetime>
cast(getdate() as date);

select count(*) as totalcount,
count(app_version) as tranwithapp,
count(app_version)-count(*) as  missingapp
from dbo.transactions;

select count(*) as resoncount,
count(failure_reason) as custwithreason,
count(failure_reason)-count(*)  as custwithoutreason
from dbo.transactions;

select count(*) as amountcount,
count(amount) as custwithamount,
count(amount)-count(*) as cuswithoutcount
from dbo.transactions;

 select account_id , count(*) as accountcount
 from dbo.transactions
 group by account_id
 having count(*)> 1;

select * from dbo.transactions
select status, count(*) as statuscount
from dbo.transactions
group by status;

select failure_reason,
count(*) as failurecount
from dbo.transactions
where status='Failed'
group by failure_reason
order by failurecount DESC;

select count(*) as missingfaliurereasons
from dbo.transactions
where status = 'Failed'
and failure_reason IS Null

SELECT
    failure_reason,
    COUNT(*) AS FailureCount
FROM dbo.transactions
WHERE status = 'Failed'
GROUP BY failure_reason
ORDER BY FailureCount DESC;

select * from dbo.transactions

select channel,
count(*) as channelcount
from dbo.transactions
where status='Failed'
group by channel
order by channelcount DESC;

use BankingAnalytics;
go
select channel,count(*) as totaltransaction
from dbo.transactions
group by channel
order by totaltransaction desc;

select channel,
count(*) as totaltransactions,
sum(case when status='Failed' then 1 
else 0
end)as transactionFailed,
cast(100.0 *sum
(case when status='Failed' then 1
else 0 
end)/count(*) as decimal(5,2)
)as failurepercentage
from dbo.transactions
group by channel
order by failurepercentage desc;

select channel,failure_reason,
count(*) as failurecount
from dbo.transactions
where status='Failed'
group by channel,failure_reason
order by channel,failurecount desc;

select app_version,
count(*) as failedtransaction
from dbo.transactions
where status='Failed'
group by app_version
order by failedtransaction desc;



















