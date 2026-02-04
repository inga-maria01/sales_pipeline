-- staging view for contact events data:

SELECT contactid as contact_id, -- keep snake case convention everywhere for clarity
customerid as customer_id,
contact_method,
STRPTIME(timestamp, '%y-%m-%d-%H-%M') AS timestamp -- convert the timestamp column to datetime (strptime function for duckdb)
FROM {{ ref( 'contact_attempts' )}}
