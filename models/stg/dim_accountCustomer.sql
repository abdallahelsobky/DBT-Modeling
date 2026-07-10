select
    c.Customer_ID,
    c.[First Name],
    c.[Last Name],
    c.Email,
    c.State,
    c.Age,
    c.Gender,
    c.BD,

    a.[Account Number],
    a.[Account Type],
    a.Balance,
    a.Status,

    cd.CardNumber,
    cd.Card_Type,
    cd.Card_Status,
    cd.Expiry_Date

from {{ source('union_bank', 'Customer') }} as c

join {{ source('union_bank', 'Account') }} as a
    on c.Customer_ID = a.[Customer ID]

left join {{ source('union_bank', 'Card') }} as cd
    on a.[Account Number] = cd.Account_Number