--Query1: Find the busiest airports based on the number of flights that take off
SELECT a.name as Airport_Name, COUNT(*) AS Number_of_Flights
FROM Airports a
JOIN Flights f ON a.airportID = f.Origin
GROUP BY a.name
ORDER BY number_of_Flights DESC;

--query 2 -- Total number of ticket sold per airline
SELECT a.name AS Airline, COUNT(*) AS total_ticket_sold_per_airline
FROM tickets t
JOIN flights f ON t.flightid = f.flightid
JOIN airlines a ON f.airlineid = a.airlineid
GROUP BY a.name
ORDER BY total_ticket_sold_per_airline DESC;


--Query 3 -- List all flights operated by 'IndiGo' with airport names (origin and destination)

SELECT f.flightid,
        f.origin,
        f.destination,
        ap.name AS Origin_airport,
        ap2.name AS destination_airport
FROM flights f 
JOIN airlines al ON f.airlineid = al.airlineid
JOIN airports ap ON f.origin = ap.airportid
JOIN airports ap2 ON f.destination = ap2.airportid
WHERE al.name = 'IndiGo';

--Query 4 -- From each airport, show the top airline by number of flights departing from there
WITH CTE_flightRank AS (
SELECT *,
        RANK() OVER (PARTITION BY Origin ORDER BY FlightCount DESC) AS rn
FROM (
        SELECT f.origin,f.airlineid, COUNT(*) AS FlightCount
        FROM Flights f 
        GROUP BY f.Origin,f.airlineid
) t
)
SELECT a.name AS Airport_Name, al.name AS AirlineName, r.FlightCount
FROM CTE_flightRank r
JOIN airports a ON r.Origin = a.airportid
JOIN airlines al ON r.airlineid = al.airlineid
WHERE rn = 1;

-- Query 5 -- Show each passenger's first and last flight dates and number of flights
WITH CTE_flight AS (
SELECT passengerid,
        MIN(f.departuretime) AS FirstFlight,
        MAX(f.ArrivalTime) AS lastFlight,
        COUNT(*) AS number_of_flights
FROM tickets t 
JOIN flights f ON t.flightid = f.flightid
GROUP BY passengerid
)

SELECT p.name,
        cte.FirstFlight,
        cte.lastFlight,
        cte.number_of_Flights
FROM CTE_flight cte
JOIN passengers p ON cte.passengerid = p.passengerid

--Query 6 --