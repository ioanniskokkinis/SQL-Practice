SELECT 
    p.plan_name, 
    COUNT(u.user_id) AS total_subscribers,
    SUM(p.monthly_cost) AS total_revenue
FROM plans p
LEFT JOIN users u ON p.plan_id = u.plan_id
GROUP BY p.plan_name;
