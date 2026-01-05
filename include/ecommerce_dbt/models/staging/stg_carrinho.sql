
with source as (

    select 
        cliente_id,
        produto_id,
        quantidade,
        data_adicionado
    from {{ source('raw_source', 'carrinho') }}

),
cleaned as (

    select
        cast(cliente_id as integer) as cliente_id,
        cast(produto_id as integer) as produto_id,
        cast(quantidade as integer) as quantidade,
        cast(data_adicionado as date) as data_adicionado
    from source
)
select *
from cleaned