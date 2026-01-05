with source as (
    select 
        pedido_id,
        produto_id,
        quantidade,
        preco_unitario,
        subtotal
    from {{ source('raw_source', 'itens_pedidos') }}
),
cleaned as (
    select
        cast(pedido_id as integer) as pedido_id,
        cast(produto_id as integer) as produto_id,
        cast(quantidade as integer) as quantidade,
        {{ round_number('preco_unitario', 2) }} as preco_unitario,
        {{ round_number('subtotal', 2) }} as subtotal
    from source
)
select *
from cleaned
