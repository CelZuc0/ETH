{{ config(group='fraud_risk' )}}

select * from {{ ref ('stg_fraud')}}