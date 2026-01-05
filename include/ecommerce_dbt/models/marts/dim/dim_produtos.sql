{{ config(materialized='table') }}


with produtos as (
    select
        produto_id,
        nome_produto,
        preco,
        marca,
        estoque,
        categoria_id,
        nome_categoria
    from {{ ref('int_prod_categoria') }}
)
select * from produtos