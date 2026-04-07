USE BUDT703_Project_0507_12;

-- What 5 states have the highest levels of ridership for the most recent year?
SELECT s.stateName AS 'State Name',
r.ridershipFiscalYear AS 'Fiscal Year',
i.[Highest Ridership] AS 'Ridership'
FROM Ridership_T r, State_T s, (
SELECT d.stateID, d.[Highest Ridership], RANK() OVER (ORDER BY d.[Highest
Ridership] DESC) AS RANK
FROM
(SELECT r.stateID, MAX(r.ridershipAmount) AS 'Highest Ridership'
FROM Ridership_T r
GROUP BY r.stateID) d
) i
WHERE s.stateID = r.stateID AND s.stateID = i.stateID AND r.ridershipFiscalYear = 2023 AND RANK <= 5
ORDER BY RANK;

-- What are the states with agr values less than the average in 2023 and what are
the station locations (city, state) within them?
SELECT s.stateID AS 'State ID',
a.agrAmount AS 'Average Guest Rewards',
s.stationCode AS 'Station Code',
CONCAT(s.stationCity, ', ', s.stateID) AS 'Station Location'
FROM Station_T s
JOIN AverageGuestRewards_T a ON s.stateID = a.stateID
WHERE a.agrAmount < (
SELECT AVG(v.agrAmount)
FROM AverageGuestRewards_T v)
AND a.agrFiscalYear = 2023
ORDER BY s.stateID;

-- What are the values for all the combinations of states, routes, route types,
fiscal years, and average OTP?
SELECT COALESCE(t.stateID, 'All states') AS 'State ID',
COALESCE(r.routeName, 'All Routes') as 'Route Name',
COALESCE(r.routeType, 'All Route Types') as 'Route Type',
COALESCE(r.routeFiscalYear, 'All Years') as 'Fiscal Year',
ROUND(AVG(r.routeOTP), 2) as 'Average OTP'
FROM Route_T r
INNER JOIN Travel_T t ON r.routeID = t.routeID
GROUP BY CUBE(t.stateID, r.routeName, r.routeType, r.routeFiscalYear)
ORDER BY [State ID];

-- What state had the highest costs relative to employment amount for each year and
what are the values?
WITH RankedStates AS (
SELECT e.employmentFiscalYear, e.stateID, s.stateName, e.employmentCost,
e.employmentAmount,
CONVERT(DECIMAL(8,2), (e.employmentCost / e.employmentAmount) ) AS
costRatio,
ROW_NUMBER() OVER (PARTITION BY e.employmentFiscalYear ORDER BY
e.employmentCost / e.employmentAmount DESC) AS RANK
FROM Employment_T e
JOIN State_T s ON e.stateID = s.stateID
WHERE e.employmentAmount > 0
)
SELECT employmentFiscalYear AS 'Fiscal Year',

stateID AS 'State ID',
stateName AS 'State Name',
costRatio AS 'Cost Ratio',
CONCAT('$', employmentCost) AS 'Employment Cost',
employmentAmount AS 'Employment Amount'
FROM RankedStates
WHERE RANK = 1
ORDER BY employmentFiscalYear;
