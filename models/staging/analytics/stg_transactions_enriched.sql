{{ config(materialized = 'incremental', incremental_strategy='append', on_schema_change='sync_all_columns')}}

with token_transfer_aggs as (
select 
    transaction_hash,
    count(*) as token_transfert_count 
    from {{ ref('stg_token_transfers') }} 
    group by transaction_hash
),

transactions_enriched as (
SELECT 
t.HASH, 
t.BLOCK_NUMBER, 
t.DATE, 
t.FROM_ADDRESS, 
t.TO_ADDRESS, 
t.VALUE, 
t.RECEIPT_CONTRACT_ADDRESS, 
t.INPUT ,
tt.TOKEN_TRANSFERT_COUNT,
1 as new_field,
case 
    when t.RECEIPT_CONTRACT_ADDRESS !='' then 'contract_creation'
    when tt.transaction_hash is not null then 'token_transfer'
    when t.INPUT ='0x' and t.VALUE >0 then 'plain_eth_transfer'

end as TRANSACTION_CATEGORY
from {{ ref('stg_transactions') }} t
left join token_transfer_aggs tt
    on t.hash = tt.transaction_hash


{% if is_incremental() %}
where date >= (select max(date) from {{ this }})
{% endif%}
)

select * from transactions_enriched