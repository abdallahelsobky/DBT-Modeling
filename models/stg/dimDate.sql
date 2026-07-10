select distinct

    cast(format(TransactionDate,'yyyyMMdd') as int) as DateSK,

    cast(TransactionDate as date) as Date,

    day(TransactionDate) as Day,

    month(TransactionDate) as Month,

    year(TransactionDate) as Year,

    datepart(quarter,TransactionDate) as Quarter

from {{ source('union_bank','transactions_ATM_Account') }}