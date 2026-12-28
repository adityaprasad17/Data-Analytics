select * from airbnb_data
order by listing_id desc limit 1

DESCRIBE airbnb.airbnb_data;

-- Pricing trends across different neighborhoods

   -- Analyze average pricing by neighborhood

select neighbourhood_group , round(avg(price)) as avg_price
from airbnb_data
where neighbourhood_group <> ''
group by neighbourhood_group
order by avg_price desc

-- Avg price of Bronx is highest and lowest is manhattan and satten island

select neighbourhood_group , neighbourhood , round(avg(price)) as avg_price
from airbnb_data
where neighbourhood_group <> ''
group by neighbourhood_group , neighbourhood
order by avg_price desc

		  -- top 3 neighbourhood New Dorp , Chelsea Staten Island , Fort Wadsworth
          -- and Breezy Point , Rossville , Lighthouse Hill the are bu7dget friendly
          -- business action - 


-- Popular room types

select room_type , count(*) as no_listing,
round(count(*)*100.0/(select count(*) from airbnb_data),2) as per_count
from airbnb_data 
group by room_type
order by no_listing desc

         -- Entire home apt , Private room are holding roughly 98% of the listing
          -- business action - room type must be Entire home apt ,Private room they will give the profit to host 

-- listing performance

select room_type , round(avg(review_rating),1) as avg_rating
from airbnb_data 
group by room_type
order by avg_rating desc

        -- popular room type are facing bad review rating iussue
		-- running 17.5% less then market standerd
        -- business action - imporving the qulity of bad rating 

-- Host behavior and guest activity 

select host_id , host_name ,Construction_year, count(listing_id) as listing_id
from airbnb_data
where host_name <>''
group by host_name , host_id,Construction_year
order by listing_id desc 

      -- business actoon- make them superhost / bighost because they are experienced host

-- Booking patterns 

select cancellation_policy ,count(listing_id)
from airbnb_data 
group by cancellation_policy
order by count(listing_id) desc

      -- EVERYONR are almost same no uqniue pattern

-- availability 

select neighbourhood ,neighbourhood_group , room_type , yearly_availabe_days 
from airbnb_data 
where  yearly_availabe_days  >=365
group by neighbourhood , neighbourhood_group ,room_type ,yearly_availabe_days 
order by neighbourhood desc limit 10

select availability_category, count(listing_id) as count_listing
from
	(SELECT 
    listing_ID,
    yearly_availabe_days,
    CASE
        WHEN yearly_availabe_days BETWEEN 0 AND 50 THEN 'very Low availability '
        WHEN yearly_availabe_days > 50 AND yearly_availabe_days <= 100 THEN 'low availability '
        WHEN yearly_availabe_days > 100 AND yearly_availabe_days <= 150 THEN 'mediam availability '
         WHEN yearly_availabe_days > 150 AND yearly_availabe_days <= 200 THEN 'good availability '
         WHEN yearly_availabe_days > 200 AND yearly_availabe_days <= 250 THEN 'very good availability '
         WHEN yearly_availabe_days > 250 AND yearly_availabe_days <= 300 THEN 'great availability '
        WHEN yearly_availabe_days > 300 THEN 'amazing availability'
        ELSE 'Unknown'
    END AS availability_category
FROM airbnb_data) as a
group by availability_category
order by count_listing desc

-- max are in very low availability around 38 %
-- business action- asking these host to increase their availability 