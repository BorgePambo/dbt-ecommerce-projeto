{{
    config(
        materialized='incremental',
        unique_key='pedido_id'
    )
}}

with source as (
    select
        id,
        cliente_id,
        endereco_id,
        data_pedido,
        status
    from {{ source('raw_source', 'pedidos') }}

    {% if is_incremental() %}
        where data_pedido >= (select max(data_pedido) from {{ this }})
    {% endif %}
),
cleaned as (
    select
        cast(id as integer)          as pedido_id,
        cast(cliente_id as integer)  as cliente_id,
        cast(endereco_id as string)  as endereco_id,
        cast(data_pedido as date)    as data_pedido,
        cast(status as string)       as status
    from source

)
select *
from cleaned
