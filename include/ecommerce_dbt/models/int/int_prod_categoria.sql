{{ config(materialized='ephemeral') }}

with produtos as (
    select
        produto_id,
        nome as nome_produto,
        marca,
        preco,
        estoque,
        categoria_id
    from {{ ref('stg_produtos') }}
),

categorias as (
    select
        categoria_id,
        nome as nome_categoria
    from {{ ref('stg_categorias') }}
)

select
    p.produto_id,
    p.nome_produto,
    p.preco,
    p.marca,
    p.estoque,
    c.categoria_id,
    c.nome_categoria
from produtos p
left join categorias c
    on p.categoria_id = c.categoria_id
