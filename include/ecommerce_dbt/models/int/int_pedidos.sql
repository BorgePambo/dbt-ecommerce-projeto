{{
    config(
        materialized='ephemeral',
        tags=['int']
    )
}}

with itens as (
    select *
    from {{ ref('stg_itens_pedidos') }}
),

pedidos as (
    select *
    from {{ ref('stg_pedidos') }}
),

pagamentos as (
    select *
    from {{ ref('stg_pagamentos') }}
),

produtos as (
    select *
    from {{ ref('stg_produtos') }}
),  

joined as (
    select
        p.pedido_id,
        p.cliente_id,
        p.data_pedido,
        p.status as status_pedido,
        i.produto_id,
        i.quantidade,
        i.preco_unitario,
        i.subtotal,
        pay.metodo_pagamento,
        pay.status as status_pagamento,
        pay.data_pagamento,
        pay.valor as valor_pagamento
    from pedidos p
    left join itens i
        on p.pedido_id = i.pedido_id
    left join pagamentos pay
        on p.pedido_id = pay.pedido_id
)

select *
from joined
