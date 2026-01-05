with source as (

    select 
        cliente_id,
        produto_id,
        nota,
        comentario,
        data_avaliacao
    from {{ source('raw_source', 'avaliacoes') }}

),
cleaned as (

    select
        cast(cliente_id as integer) as cliente_id,
        cast(produto_id as integer) as produto_id,
        cast(nota as integer) as nota,
        cast(comentario as string) as comentario,
        cast(data_avaliacao as date) as data_avaliacao
    from source
)
select *
from cleaned
