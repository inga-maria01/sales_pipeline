-- staging view for salesppl table: (gets data from csv files)

select salesperson_id, 
name as salesperson_name, -- add detail for clarity
team as salesperson_team -- --||--
from {{ref( 'salesppl' )}} -- gets data from csv file in seeds folder
