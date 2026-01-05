{{ config(materialized='ephemeral') }}

with carrinho as (
    select
        cliente_id,
        produto_id,
        quantidade,
        data_adicionado
    from {{ ref('stg_carrinho') }}
),

clientes as (
    select
        cliente_id,
        nome_cliente
    from {{ ref('stg_clientes') }}
),

produtos as (
    select
        produto_id,
        nome as nome_produto
    from {{ ref('stg_produtos') }}
)

select
    c.cliente_id,
    c.nome_cliente,
    p.produto_id,
    p.nome_produto,
    s.quantidade,
    s.data_adicionado
from carrinho s
left join clientes c
    on s.cliente_id = c.cliente_id
left join produtos p
    on s.produto_id = p.produto_id
