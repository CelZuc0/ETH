{{ config(materialized ='table', tags = ['daily'])}}

select 
DATE, 
TRANSACTION_CATEGORY,
count(*) as TX_COUNT,
{{ conversion('value','18')}} as SUM_ETH_VALUE
from {{ ref ('stg_transactions_enriched')}}
group by
date,
TRANSACTION_CATEGORY


