{{ config(materialized='table') }}

with categorias as (
    select
        categoria_id,
        nome as nome_categoria
    from {{ ref('stg_categorias') }}
)
SELECT * FROM categorias