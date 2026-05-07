SELECT 
    SUM(vip_students.total_spent) AS total_vip_revenue
FROM (
    SELECT 
        user_id,
        SUM(total_price) AS total_spent
    FROM enrollments
    GROUP BY user_id
    HAVING SUM(total_price) > 10000000
) AS vip_students;