create database cart_abandonment;
use cart_abandonment;
select count(*) from customer_sessions;
select count(*) from checkout_events;



-- Q1: Calculate the total number of customer sessions.
select count(*) as total_sessions from  customer_sessions;

-- Q2: Compare the number of completed purchases and abandoned carts.
select  purchase_status,COUNT(*) as total_sessions from  customer_sessions
group by purchase_status;

-- Q3: Calculate the overall cart abandonment rate.
select COUNT(*) AS total_sessions,
    SUM(CASE 
        WHEN purchase_status = 'Abandoned' THEN 1
        ELSE 0
    END) AS abandoned_sessions,
    ROUND(
        SUM(CASE 
            WHEN purchase_status = 'Abandoned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate
FROM  customer_sessions;


-- Q4: Calculate the total potential revenue lost due to cart abandonment.
SELECT
    ROUND(SUM(potential_revenue_loss), 2) AS total_revenue_at_risk
FROM customer_sessions;

-- Q5: Count the unique sessions that reached each checkout step.
SELECT
    checkout_step,
    COUNT(DISTINCT session_id) AS total_sessions
FROM checkout_events
GROUP BY checkout_step
ORDER BY
    CASE checkout_step
        WHEN 'Product View' THEN 1
        WHEN 'Add to Cart' THEN 2
        WHEN 'Checkout Started' THEN 3
        WHEN 'Shipping Details' THEN 4
        WHEN 'Payment' THEN 5
        WHEN 'Purchase' THEN 6
    END;
    
-- Q6: Identify the checkout step with the highest customer drop-off.
WITH funnel AS (
    SELECT
        checkout_step,
        COUNT(DISTINCT session_id) AS sessions_reached
    FROM checkout_events
    GROUP BY checkout_step
),
ordered_funnel AS (
    SELECT
        checkout_step,
        sessions_reached,
        LAG(sessions_reached) OVER (
            ORDER BY CASE checkout_step
                WHEN 'Product View' THEN 1
                WHEN 'Add to Cart' THEN 2
                WHEN 'Checkout Started' THEN 3
                WHEN 'Shipping Details' THEN 4
                WHEN 'Payment' THEN 5
                WHEN 'Purchase' THEN 6
            END
        ) AS previous_step_sessions
    FROM funnel
)
SELECT
    checkout_step,
    previous_step_sessions,
    sessions_reached,
    previous_step_sessions - sessions_reached AS dropped_sessions
FROM ordered_funnel
WHERE previous_step_sessions IS NOT NULL
ORDER BY dropped_sessions DESC;
    
-- Q7: Find the checkout step with the highest abandonment count.
SELECT
    abandonment_step,
    COUNT(*) AS abandoned_sessions
FROM  customer_sessions
WHERE purchase_status = 'Abandoned'
GROUP BY abandonment_step
ORDER BY abandoned_sessions DESC;

-- Q8: Identify the most common reasons for cart abandonment.

SELECT
    abandonment_reason,
    COUNT(*) AS total_sessions
FROM  customer_sessions
WHERE purchase_status = 'Abandoned'
GROUP BY abandonment_reason
ORDER BY total_sessions DESC;

-- Q9: Identify which device type has the highest abandonment rate.
SELECT
    device_type,
    COUNT(*) AS total_sessions,
    SUM(CASE
        WHEN purchase_status = 'Abandoned' THEN 1
        ELSE 0
    END) AS abandoned_sessions,
    ROUND(
        SUM(CASE
            WHEN purchase_status = 'Abandoned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate
FROM  customer_sessions
GROUP BY device_type
ORDER BY abandonment_rate DESC;

-- Q10: Identify which customer type has the highest abandonment rate.
SELECT
    customer_type,
    COUNT(*) AS total_sessions,
    SUM(CASE
        WHEN purchase_status = 'Abandoned' THEN 1
        ELSE 0
    END) AS abandoned_sessions,
    ROUND(
        SUM(CASE
            WHEN purchase_status = 'Abandoned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate
FROM  customer_sessions
GROUP BY customer_type
ORDER BY abandonment_rate DESC;

-- Q11: Identify which product category has the highest abandonment rate.
SELECT
    product_category,
    COUNT(*) AS total_sessions,
    SUM(CASE
        WHEN purchase_status = 'Abandoned' THEN 1
        ELSE 0
    END) AS abandoned_sessions,
    ROUND(
        SUM(CASE
            WHEN purchase_status = 'Abandoned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate
FROM  customer_sessions
GROUP BY product_category
ORDER BY abandonment_rate DESC;

-- Q12: Identify which time of day has the highest cart abandonment rate.

SELECT
    time_of_day,
    COUNT(*) AS total_sessions,

    SUM(
        CASE
            WHEN purchase_status = 'Abandoned' THEN 1
            ELSE 0
        END
    ) AS abandoned_sessions,

    ROUND(
        SUM(
            CASE
                WHEN purchase_status = 'Abandoned' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate

FROM customer
GROUP BY time_of_day
ORDER BY abandonment_rate DESC;

-- Q13: Analyze how shipping cost affects cart abandonment.
SELECT
    shipping_cost,
    COUNT(*) AS total_sessions,

    SUM(CASE
        WHEN purchase_status = 'Abandoned' THEN 1
        ELSE 0
    END) AS abandoned_sessions,

    ROUND(
        SUM(CASE
            WHEN purchase_status = 'Abandoned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate

FROM customer_sessions
GROUP BY shipping_cost
ORDER BY shipping_cost;

-- Q14: Analyze whether coupon usage or coupon failure is associated with higher abandonment.
SELECT
    coupon_status,
    COUNT(*) AS total_sessions,

    SUM(CASE
        WHEN purchase_status = 'Abandoned' THEN 1
        ELSE 0
    END) AS abandoned_sessions,

    ROUND(
        SUM(CASE
            WHEN purchase_status = 'Abandoned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate

FROM  customer_sessions
GROUP BY coupon_status
ORDER BY abandonment_rate DESC;

-- Q15: Identify payment methods with the highest payment failure rate.
SELECT
    cs.payment_method,
    COUNT(*) AS total_payment_events,

    SUM(
        CASE
            WHEN ce.step_status = 'failed' THEN 1
            ELSE 0
        END
    ) AS failed_payment_events,

    ROUND(
        SUM(
            CASE
                WHEN ce.step_status = 'failed' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS payment_failure_rate

FROM checkout_events ce
JOIN customer_sessions cs
    ON ce.session_id = cs.session_id

WHERE ce.checkout_step = 'Payment'

GROUP BY cs.payment_method
ORDER BY payment_failure_rate DESC;