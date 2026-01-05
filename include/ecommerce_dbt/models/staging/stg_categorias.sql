
with source as (

    select 
        id,
        nome
    from {{ source('raw_source', 'categorias') }}

),
cleaned as (

    select
        cast(id as integer) as categoria_id,
        cast(nome as string) as nome
    from source
)
select *
from cleaned