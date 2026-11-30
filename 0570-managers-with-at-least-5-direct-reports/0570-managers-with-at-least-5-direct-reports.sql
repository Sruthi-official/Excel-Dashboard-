/*SELECT M.name 
FROM Employee E JOIN Employee M
ON E.managerId=M.id 
GROUP BY M.name HAVING COUNT(E.managerId)>=5;*/
SELECT E1.name
FROM Employee E1
JOIN (
    SELECT managerId, COUNT(*) AS directReports
    FROM Employee
    GROUP BY managerId
    HAVING COUNT(*) >= 5
) E2 ON E1.id = E2.managerId;