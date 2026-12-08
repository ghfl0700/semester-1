-- W1

SELECT members.membership, COUNT(*),
ROUND(SUM(trips.cost), 2)
FROM trips
JOIN members ON trips.member_id = members.member_id
GROUP BY members.membership
ORDER BY COUNT(*) DESC;

-- W2

SELECT members.first_name, members.last_name, count(*)
FROM trips
JOIN members ON trips.member_id = members.member_id
GROUP BY trips.member_id
HAVING COUNT(*) > 10
ORDER BY COUNT(*) DESC, members.last_name ASC;


-- W3

SELECT trips.trip_id, members.last_name, stations.name, trips.duration_mins, 
FROM trips
JOIN members ON trips.member_id = members.member_id
JOIN stations ON trips.start_station = stations.station_id
WHERE trips.duration_mins > 60 
ORDER BY trips.duration_mins DESC;

-- W4

SELECT stations.name, count(*)
FROM trips
JOIN stations ON trips.start_station = stations.station_id
WHERE trips.start_time LIKE '2026-11%'
GROUP BY stations.station_id, stations.name
HAVING COUNT(*) > 5
ORDER BY COUNT(*) DESC, stations.name ASC;


-- W5

SELECT members.last_name,
ROUND(SUM(trips.cost), 2)
FROM trips
JOIN members ON trips.member_id = members.member_id
JOIN bikes ON trips.bike_id = bikes.bike_id
WHERE bikes.bike_type = 'electric'
GROUP BY members.member_id, members.last_name
HAVING SUM(trips.cost) > 50
ORDER BY SUM(trips.cost) DESC;

