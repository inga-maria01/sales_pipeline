-- aggregate contact data to one line per customer:

-- want to get the latest contact method for each customer, since we dont have an id for the methods we have to 
-- partition and use the latest date for each customer
-- start by ranking the contact attempts in descending order, i.e. the latest attempt per customer gets rn = 1

with ranked_contacts as (
    select *,
    row_number() over (partition by customer_id order by timestamp desc) as rn
    from {{ ref( 'stg_contact_attempts' ) }}
),
-- now get the latest contact method per customer: 
last_contacts as (
    select
        customer_id,
        contact_method as latest_contact_method
    from ranked_contacts
    where rn = 1
),
-- get the other information per customer, such as date of the first and last contact attempts, and the number of attempts:
contacts as (
    select
        customer_id,
        count(*) as total_contacts,
        count(distinct contact_method) as method_count,
        min(timestamp) as first_contact,
        max(timestamp) as last_contact
    from {{ ref('stg_contact_attempts') }}
    group by customer_id
)
select c.customer_id, 
    total_contacts, 
    method_count,
    latest_contact_method,
    first_contact,
    last_contact
from contacts c 
join last_contacts ls on c.customer_id = ls.customer_id 