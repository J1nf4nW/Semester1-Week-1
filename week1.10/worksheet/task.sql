-- W1

--//1.  Trips by membership type
--For each membership type, show:
--1. the membership type
--2. the number of trips taken
--3. the total cost of those trips, rounded to 2 decimal places
--Show the membership type with **the most trips first**.
select members.membership, count(trips.trip_id) as total_trips, round(coalesce(sum(trips.cost),0),2) as total_cost
from members
left join trips on members.member_id = trips.member_id
group by members.membership
order by total_trips desc;

-- W2

--2. Frequent riders
--For every member who has taken more than 10 trips, show:
--1. their first name
--2. their last name
--3. their number of trips
--Show the member with **the most trips first**. If two members have the same number of trips, sort them by **last name, A to Z**.

select members.first_name, members.last_name, count(trips.trip_id) as total_trips
from members 
join trips on members.member_id = trips.member_id
group by members.member_id
having count(trips.trip_id) > 10
order by total_trips desc, members.last_name asc;

-- W3
--3. The longest trips
--For every trip longer than 60 minutes, show:
--1. the trip ID
--2. the last name of the member who took it
--3. the name of the station it **started** from
--4. its duration in minutes

select trips.trip_id, members.last_name, stations.name as station_name, trips.duration_mins
from trips 
join members on trips.member_id = members.member_id
join stations on trips.start_station = stations.station_id
where trips.duration_mins > 60
order by trips.duration_mins desc;

-- W4
--4. Busy stations in November
--For every station where more than 5 trips started in November 2026, show:
--1. the station's name
--2. the number of trips that started there in November 2026
--Show the busiest station first. If two stations have the same number of trips, sort them by **station name, A to Z.

select stations.name, count(trips.trip_id) as total_trips
from stations
join trips on stations.station_id = trips.start_station
where trips.start_time >= '2026-11-01' and trips.start_time < '2026-12-01'
group by stations.station_id
having count(trips.trip_id) > 5
order by total_trips desc, stations.name asc;

-- W5
--5. Electric Bike - Biggest Spenders.
--For every member who has spent more than £50 in total on trips using electric bikes, show:
--1. their last name
--2. that total, rounded to 2 decimal places
--Show **the biggest spender first**.

select members.last_name, round(coalesce(sum(trips.cost),0),2) as total_cost
from members
join trips on members.member_id = trips.member_id
join bikes on trips.bike_id = bikes.bike_id
where bikes.bike_type = 'electric'
group by members.member_id
having sum(trips.cost) > 50
order by total_cost desc;
