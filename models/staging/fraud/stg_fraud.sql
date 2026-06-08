{{ config(group='fraud_risk', access ='private' )}}

select
t.FROM_ADDRESS,
c.BYTECODE,
count(c.BYTECODE) bytecode_count

from {{ref('stg_transactions_enriched')}} t
left join {{ref('stg_contracts')}} c
on t.RECEIPT_CONTRACT_ADDRESS = c.address

where t.TRANSACTION_CATEGORY ='contract_creation'
and c.BYTECODE is not null

group by 1,2