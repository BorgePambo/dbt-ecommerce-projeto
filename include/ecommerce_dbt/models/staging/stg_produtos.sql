with source as (
    select
        id,
        nome,
        descricao,
        categoria_id,
        marca,
        preco,
        estoque,
        data_cadastro
    from {{ source('raw_source', 'produtos') }}
),
cleaned as (
    select
        cast(id as integer)            as produto_id,
        cast(nome as varchar)           as nome,
        cast(descricao as varchar)      as descricao,
        cast(categoria_id as integer)  as categoria_id,
        cast(marca as varchar)          as marca,
        {{ round_number('preco', 2) }}  as preco,
        cast(estoque as integer)       as estoque,
        cast(data_cadastro as date)    as data_cadastro
    from source
)
select *
from cleaned
