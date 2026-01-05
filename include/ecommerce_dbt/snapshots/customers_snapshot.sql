{% snapshot customers_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='cliente_id',
        strategy='timestamp',
        updated_at='data_registro' 
    ) 
}}

select *
from {{ ref('stg_clientes') }}

{% endsnapshot %}
