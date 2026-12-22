
-- Pricing trends across different neighborhoods

-- Avg price for each Neighbourhood group
select neighbourhood_group, round(avg(price)) as avg_price
 from airbnb_data
where neighbourhood_group <> ''
group by neighbourhood_group
order by avg_price desc
-- Queens has the highest avg price and Manhattan has the lowest

-- Avg price for each Neighbourhood group and Neighbourhood

select neighbourhood_group, neighbourhood,
 round(avg(price)) as avg_price
 from airbnb_data
where neighbourhood_group <> ''
group by neighbourhood_group, neighbourhood
order by avg_price desc

-- New Dorp, Chelsea and Fort Wadsworth are the top 3 neighborhoods
-- Breezy Point, Rossville and Lighthouse hill  are budget friendly areas
-- Business Action: Creating pricing strategies 
-- based on competitor's pricing

-- Popular room types

select room_type,
count(listing_id) as no_listings,
count(listing_id)*100.0/(select count(listing_id) from airbnb_data) as percentage_listings
from airbnb_data
group by room_type
order by no_listings desc

-- Entire homes and Private rooms are the two most popular room types
-- covering roughly 98% of the listings
-- Business Action: Focus on more popular and profitable room types

-- listing Performance 

select room_type,
round(avg(review_rating),1) as ratings
from airbnb_data
group by room_type
order by ratings desc

-- Our Popular room types are facing a bad rating issue
-- we are running 18% less than the market standard
-- Business Action: Work on improving the quality of the listings 
-- by identifying the main issues of bad ratings 


-- Host behavior

-- Top 10 hosts by number of listings 

select host_id, host_name,
count(listing_id) as no_listings
from airbnb_data
where host_name <> ''
group by host_id, host_name
order by no_listings desc
limit 10

-- Business Action: Make them superhosts because they probably are
-- experienced hosts


-- Booking patterns

select instant_bookable,
count(listing_id) as no_listings
from airbnb_data
group by instant_bookable

-- Half of them are instantly bookable 

select cancellation_policy,
count(listing_id) as no_listings
from airbnb_data
group by cancellation_policy


-- Availability 

select 
Availability_category,
count(listing_id) as cnt_listings
from 
(select listing_id, 
yearly_available_days,
case 
when yearly_available_days < 50 then 'Very Low Availability'
when yearly_available_days between 50 and 100 then 'Low Availability'
when yearly_available_days between 101 and 150 then 'Mid Availability'
when yearly_available_days between 151 and 200 then 'Good Availability'
when yearly_available_days between 201 and 250 then 'Very Good Availability'
when yearly_available_days between 251 and 300 then 'Great Availability'
when yearly_available_days > 300 then 'Amazing Availability'
end as Availability_category
from airbnb_data) as a
group by Availability_category
order by cnt_listings desc

-- 38 % of our listings are available for less than 50 days in a year
-- Business Action : Asking these hosts to increase the availability of their listings












