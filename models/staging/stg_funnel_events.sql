-- staging view for funnel events data:

SELECT customer_id,
status_id,
strptime(created_at, '%m/%d/%Y') as created_at -- converting the created at column to a date format (use specific duckdb function to do it)
FROM {{ ref( 'funnel_events' )}}
