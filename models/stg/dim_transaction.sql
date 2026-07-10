select
    Transaction_Type_Id,
    TransactionType
from {{ source('union_bank', 'Transcations') }}