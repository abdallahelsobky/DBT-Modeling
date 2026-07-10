{{ config(
    materialized='incremental',
    unique_key='TransactionId'
) }}

select

    t.TransactionId,

    dac.Customer_ID,

    dt.Transaction_Type_Id,

    dd.DateSK,

    t.Amount,

    t.[ATM ID]

from {{ source('union_bank', 'transactions_ATM_Account') }} t

join {{ ref('dim_accountCustomer') }} dac
    on t.[Account Number] = dac.[Account Number]

join {{ ref('dim_transaction') }} dt
    on t.TransactionTypeId = dt.Transaction_Type_Id

join {{ ref('dimDate') }} dd
    on t.TransactionDate = dd.Date


    {% if is_incremental() %}

where t.TransactionId >
(
    select isnull(max(TransactionId),0)
    from {{ this }}
)

{% endif %}