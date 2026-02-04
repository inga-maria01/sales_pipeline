-- staging view for funnel statuses data:

select status_id,
status_name,
status_description
from {{ ref( 'funnel_statuses' )}}