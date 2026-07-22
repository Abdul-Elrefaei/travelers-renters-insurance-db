-- Travelers Classroom Challenge: Retention Analysis
-- Queries reconstructed from the final presentation and preserved CSV outputs.

USE travelers_retention;

-- 1. Policy status overview
-- Compares portfolio size, customer reach, premium, age, and coverage by status.
SELECT
    p.CustomerStatus,
    COUNT(p.PolicyID) AS TotalPolicies,
    COUNT(DISTINCT p.CustomerID) AS TotalCustomers,
    AVG(p.PremiumAmount) AS AvgPremium,
    AVG(c.Age) AS AvgCustomerAge,
    AVG(p.CoverageAmount) AS AvgCoverageAmount
FROM POLICY AS p
INNER JOIN CUSTOMER AS c
    ON p.CustomerID = c.CustomerID
GROUP BY p.CustomerStatus
ORDER BY TotalPolicies DESC;

-- 2. Claims activity by customer
-- Identifies customers with the greatest aggregate claim exposure.
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Age,
    c.IncomeLevel,
    COUNT(cl.ClaimID) AS TotalClaims,
    SUM(cl.ClaimAmount) AS TotalClaimCost,
    AVG(cl.ClaimAmount) AS AvgClaimAmount
FROM CUSTOMER AS c
INNER JOIN POLICY AS p
    ON c.CustomerID = p.CustomerID
INNER JOIN CLAIM AS cl
    ON p.PolicyID = cl.PolicyID
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Age,
    c.IncomeLevel
ORDER BY TotalClaimCost DESC;

-- 3. High-value claims and policy outcomes
-- Connects the ten largest claims with customer and policy outcomes.
SELECT
    cl.ClaimID,
    cl.ClaimAmount,
    cl.ClaimStatus,
    p.CustomerStatus,
    p.PolicyStartDate,
    p.PolicyEndDate,
    DATEDIFF(p.PolicyEndDate, p.PolicyStartDate) AS PolicyDurationDays,
    c.FirstName,
    c.LastName,
    c.Age
FROM CLAIM AS cl
INNER JOIN POLICY AS p
    ON cl.PolicyID = p.PolicyID
INNER JOIN CUSTOMER AS c
    ON p.CustomerID = c.CustomerID
ORDER BY cl.ClaimAmount DESC
LIMIT 10;

-- 4. Cancellation reasons and customer context
-- Uses a derived-table subquery to avoid multiplying policy rows when claims are joined.
SELECT
    p.CancellationReason,
    COUNT(p.PolicyID) AS TotalCancellations,
    AVG(p.PremiumAmount) AS AvgPremium,
    AVG(c.Age) AS AvgCustomerAge,
    AVG(COALESCE(cc.ClaimsBeforeCancellation, 0)) AS AvgClaimsBeforeCancellation
FROM POLICY AS p
INNER JOIN CUSTOMER AS c
    ON p.CustomerID = c.CustomerID
LEFT JOIN (
    SELECT
        PolicyID,
        COUNT(ClaimID) AS ClaimsBeforeCancellation
    FROM CLAIM
    GROUP BY PolicyID
) AS cc
    ON p.PolicyID = cc.PolicyID
GROUP BY p.CancellationReason
ORDER BY TotalCancellations DESC, p.CancellationReason;
