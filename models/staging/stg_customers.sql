{{ config(materialized='table') }}

SELECT customer_id, 
    naame as name, --assuming the 2 a-s are a typo so fixing 
    expect_year_rev_eur, 
    salespersonid as salesperson_id -- keep snakecase naming convention for clarity
FROM {{ ref( 'customers' ) }}
