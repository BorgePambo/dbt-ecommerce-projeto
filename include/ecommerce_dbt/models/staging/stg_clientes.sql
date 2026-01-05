with source as (

    select
        id,
        nome,
        email,
        telefone,
        data_registro
    from {{ source('raw_source', 'clientes') }}

),
cleaned as (

    select
        cast(id as integer)       as cliente_id,
        cast(nome as string)      as nome_cliente,
        cast(email as string)     as email,
        cast(telefone as string)  as telefone,
        cast(data_registro as date)  as data_registro
    from source

)
select *
from cleaned
