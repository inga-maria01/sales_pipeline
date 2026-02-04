### sales pipeline data model

This dbt project takes sales pipeline data from csv files and loads the data into tables,
it also includes aggregated tables for funnel data per customer and contact attempts per customers and then finally a denormalized customer table ready for pivot table analysis. 

Each sql file includes comments on the logic behind the definitions and the assumptions made.

I used duckdb as a database to be able to run the tables and analyse the data, because of this choice some specific duckdb functions are used in the sql queries; namely *strptime* to convert the date column to date format.

The model includes 8 tables, they are divided into staging and marts folders.

The staging tables all mainly extract the data from the csv files, and perform minor transformations such as changing datatypes and renaming to fit convention. All columns are kept and no filters are applied.

Summary of each staging table:

#### stg_contact_attempts:
    - Columns: contact_id, customer_id, contact_method, timestamp
    - Timestamp is cast to datetime format
    - Relationships/keys: 
        - customer_id: used to join with customers table
    - Fact or dim: This is a fact table, with one row per contact attempt

#### stg_funnel_events:
    - Columns: customer_id, status_id, created_at
    - created_at is cast to date format
    - Relationships/keys: 
        - customer_id: used to join with customers table
        - status_id: used to join with funnel statuses table
    - Fact or dim: This is a fact table, with one row per funnel event

#### stg_funnel_statuses:
    - Columns: status_id, status_name, status_description
    - Relationships/keys: 
        - status_id: used to join with funnel events table
    - Fact or dim: This is a dimension table, containing data about funnel statuses

#### stg_salesppl:
    - Columns: salesperson_id, salesperson_name, salesperson_team
    - Relationships/keys: 
        - salesperson_id: used to join with customers table
    - Fact or dim: This is a dimension table, containing data about salespeople

#### stg_customers:
    - Columns: customer_id, name, expect_year_rev_eur, salesperson_id
    - Relationships/keys: 
        - customer_id: used to join with funnel events and contact events tables
        - salesperson_id: used to join with salesperson table
    - Fact or dim: This is a dimension table, containing data about customers

The tables in the marts folder are:

#### contact_summary:
    - This table aggregates the contact attempt data so that we have one line per customer and are ready to join with the customers data for the final denormalized table.
    - This table includes the columns: 
        - customer_id (key to join with customer table)
        - total_contacts (total number of contact attempts made, could be useful for analysis) 
        - method_count (total number of contact methods used, could be useful for analysis) 
        - latest_contact_method (the latest contact method used)
        - first_contact (date of the first contact attempt)
        - last_contact (date of the last contact attempt)

#### funnel_summary:
    - Same as the contact summary, prepares the funnel event data for using in a denormalized customer table.
    - This table includes the columns:
        - customer_id (key to join with customer table)
        - latest_status_name (latest status in the funnel the customer is at) 
        - latest_status_description (description of the latest status) 
        - latest_event (date of the latest event)    

#### customer_denormalized
    - This is the denormalized customer table ready for pivot table analysis, it includes one row per customer. It joins together the *stg_customers* table, the *stg_salesppl* table, the *funnel_summary* table and the *contact_summary* table, keeping all the relevant information from each. 

Lineage graph showing the model:
![alt text](image.png)