-- aggregate funnel data to one line per customer level 

-- the cte gets the latest status and the latest date for each customer, 
-- Assumption: (made by observing the csv) The status IDs are ordered sequentially, with lower values occurring earlier and higher values indicating later statuses
--      i.e. taking the maximum id for each customer returns the most recent status
with most_recent_funnel_events as (
    select customer_id,
    max(status_id) as latest_status_id, 
    max(created_at) as latest_event
    from {{ ref( 'stg_funnel_events' )}}
    group by customer_id
)

-- join with the dim funnel status table to get the names and descriptions of the statuses instead of the IDs
select customer_id, 
    status_name as latest_status_name, 
    status_description as latest_status_description, 
    latest_event
from most_recent_funnel_events fe 
join {{ ref( 'stg_funnel_statuses' )}} fs on fe.latest_status_id = fs.status_id
