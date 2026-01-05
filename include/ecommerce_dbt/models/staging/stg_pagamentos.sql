with source as (
    select
        id,
        pedido_id,
        valor,
        metodo,
        status,
        data_pagamento
    from {{ source('raw_source', 'pagamentos') }}
),
cleaned as (
    select
        cast(id as integer)            as pagamento_id,
        cast(pedido_id as integer)     as pedido_id,
        {{ round_number('valor', 2) }} as valor,
        cast(metodo as string)         as metodo_pagamento,
        cast(status as string)         as status,
        cast(data_pagamento as date)   as data_pagamento
    from source
)
select *
from cleaned
