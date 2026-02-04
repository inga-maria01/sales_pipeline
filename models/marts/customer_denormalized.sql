-- final denormalized table ready for pivot-table analysis:
-- here we join all the tables into one denormalized table with one row per customer
-- use the aggregated contact_summary and funnel_summary tables,
-- and then the salesppl dim table to add information about the salesperson and team

select 
    cus.customer_id,
    cus.name as customer_name,
    cus.expect_year_rev_eur,
    sppl.salesperson_id, -- id could be relevant for internal reporting if its a universal company id?
    sppl.salesperson_name,
    sppl.salesperson_team,
    cont.total_contacts,
    cont.method_count as contact_method_count,
    cont.latest_contact_method,
    cont.first_contact as first_contact_date,
    cont.last_contact as last_contact_date,
    fun.latest_status_name,
    fun.latest_status_description,
    fun.latest_event as latest_event_date
from {{ ref('stg_customers')}} cus 
    join {{ ref('stg_salesppl')}} sppl on cus.salesperson_id = sppl.salesperson_id
    join {{ ref('contact_summary')}} cont on cus.customer_id = cont.customer_id
    join {{ ref('funnel_summary')}} fun on cus.customer_id = fun.customer_id