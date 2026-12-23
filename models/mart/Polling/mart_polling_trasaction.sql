with
    transactions as (select * from {{ ref('int_polling_add_line_items_to_transaction') }}),
organized as (
    select
    order_number,
    date_created,
    date_modified,
    status,
    currency,
    customer_id,
    shipping_first_name as first_name,
    purchase_location,
    shipping_country as purchased_country,
    payment_method,
    created_via,
    cpos_source,
    cpos_payment_status,
    gender,
    age,
    nationality,
    reference,
    purchase_reason,
    extracted_exchange_rate as exchange_rate,
    thb_discount_total,
    thb_total,
    total_refund,
    thb_final_amount,
    line_sku,
    line_product_name,
    line_quantity,
    line_price,
    line_subtotal,
    line_total,
    from transactions)

select *
from organized
order by date_created desc