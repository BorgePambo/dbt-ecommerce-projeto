{{ 
    config(
        materialized='table',
        tags = ['vendas']
    )
}}

with carrinho as (
    select *
    from {{ ref('int_carrinho') }}
)
select * from carrinho