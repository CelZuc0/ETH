select 
t.DATE,
t.TOKEN_ADDRESS,
s.type,
s.symbol,
{{conversion ('t.value','s.decimals')}} as TOTAL_USD_VALUE


FROM {{ ref('stg_token_transfers') }} t

left join {{ ref('stablecoins2')}} s
on t.TOKEN_ADDRESS = s.contract_addresses
-- WHERe lower(TOKEN_ADDRESS) in ('0x06450dee7fd2fb8e39061434babcfc05599a6fb8','0x3e76dd57e649a263a532cc9bcc58b32a065fb2a4')
where s.contract_addresses is not null

group by 
t.DATE,
t.TOKEN_ADDRESS,
s.type,
s.symbol