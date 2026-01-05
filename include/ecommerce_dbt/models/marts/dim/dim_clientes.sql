{{ config(materialized='table') }}

with clientes_snapshot as (
    select *
    from {{ ref('customers_snapshot') }}
),

current_clientes as (
    select *
    from clientes_snapshot
    where dbt_valid_to is null
)

select
    cliente_id,
    nome_cliente,
    email,
    telefone,
    data_registro,
    dbt_valid_from as data_inicio,
    current_date() as data_fim
from current_clientes
