SELECT 
    a.assignment_name,
    a.region,
    ROUND(SUM(d.amount),2) AS rounded_total_donation_amount,
    dr.donor_type
FROM assignments a
JOIN donations d 
    ON a.assignment_id = d.assignment_id
JOIN donors dr 
    ON d.donor_id = dr.donor_id
GROUP BY 
    a.assignment_name,
    a.region,
    dr.donor_type
ORDER BY rounded_total_donation_amount DESC
LIMIT 5;

-- 2. Highest impact assignment per region
SELECT DISTINCT ON (a.region)
    a.assignment_name,
    a.region,
    a.impact_score,
    COUNT(d.donation_id) AS num_total_donations
FROM assignments a
JOIN donations d
    ON a.assignment_id = d.assignment_id
GROUP BY 
    a.assignment_id,
    a.assignment_name,
    a.region,
    a.impact_score
ORDER BY 
    a.region,
    a.impact_score DESC;