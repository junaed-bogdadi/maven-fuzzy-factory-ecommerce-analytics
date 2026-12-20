
-- Preview tables
SELECT * FROM public.order_item_refunds LIMIT 10;
SELECT * FROM public.order_items LIMIT 10;
SELECT * FROM public.orders LIMIT 10;
SELECT * FROM public.products LIMIT 10;


-- 1. What are the month-wise total orders, total revenue, COGS, and profit?
SELECT
    DATE_TRUNC('month', created_at::timestamp)::date AS month_start,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(price_usd)::numeric, 2) AS total_revenue,
    ROUND(SUM(cogs_usd)::numeric, 2) AS total_cogs,
    ROUND((SUM(price_usd) - SUM(cogs_usd))::numeric, 2) AS profit
FROM public.orders
GROUP BY DATE_TRUNC('month', created_at::timestamp)
ORDER BY month_start ASC;

-- 2. Which month generated the highest revenue and highest profit?
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', created_at::timestamp)::date AS month_start,
        SUM(price_usd) AS total_revenue,
        SUM(price_usd) - SUM(cogs_usd) AS profit
    FROM public.orders
    GROUP BY DATE_TRUNC('month', created_at::timestamp)
),
ranked_months AS (
    SELECT
        month_start,
        ROUND(total_revenue::numeric, 2) AS total_revenue,
        ROUND(profit::numeric, 2) AS profit,
        RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
        RANK() OVER (ORDER BY profit DESC) AS profit_rank
    FROM monthly_sales
)
SELECT
    month_start,
    total_revenue,
    profit
FROM ranked_months
WHERE revenue_rank = 1
   OR profit_rank = 1
ORDER BY total_revenue DESC;


-- 3. Compare year-wise orders, revenue, profit, and growth rate.

WITH yearly_sales AS (
    SELECT
        EXTRACT(YEAR FROM created_at::timestamp)::INT AS year_number,
        COUNT(order_id) AS total_orders,
        SUM(price_usd) AS total_revenue,
        SUM(price_usd) - SUM(cogs_usd) AS profit
    FROM public.orders
    GROUP BY EXTRACT(YEAR FROM created_at::timestamp)
),

yearly_growth AS (
    SELECT
        year_number,
        total_orders,
        total_revenue,
        profit,
        LAG(total_revenue) OVER (ORDER BY year_number) AS previous_year_revenue
    FROM yearly_sales
)

SELECT
    year_number,
    total_orders,
    ROUND(total_revenue::NUMERIC, 2) AS total_revenue,
    ROUND(profit::NUMERIC, 2) AS profit,
    ROUND(
        (
            (
                (total_revenue - previous_year_revenue)
                / NULLIF(previous_year_revenue, 0)
            ) * 100
        )::NUMERIC,
        2
    ) AS revenue_growth_rate_pct
FROM yearly_growth
ORDER BY year_number;


-- 4. New users vs Repeat users: which group generated higher revenue and average order value?
WITH order_sequence AS (
    SELECT
        order_id,
        user_id,
        price_usd,
        created_at,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY created_at, order_id
        ) AS order_number
    FROM public.orders
),
user_segmentation AS (
    SELECT
        order_id,
        price_usd,
        CASE
            WHEN order_number = 1 THEN 'New User'
            ELSE 'Repeat User'
        END AS user_type
    FROM order_sequence
)
SELECT
    user_type,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(price_usd)::numeric, 2) AS total_revenue,
    ROUND(AVG(price_usd)::numeric, 2) AS average_order_value
FROM user_segmentation
GROUP BY user_type
ORDER BY total_revenue DESC;


-- 5. Compare product-wise total quantity sold, revenue, COGS, and gross profit.
SELECT
    p.product_name,
    COUNT(oi.order_item_id) AS total_quantity_sold,
    ROUND(SUM(oi.price_usd)::numeric, 2) AS total_revenue,
    ROUND(SUM(oi.cogs_usd)::numeric, 2) AS total_cogs,
    ROUND((SUM(oi.price_usd) - SUM(oi.cogs_usd))::numeric, 2) AS gross_profit
FROM public.order_items AS oi
LEFT JOIN public.products AS p
    ON oi.product_id = p.product_id
GROUP BY
    oi.product_id,
    p.product_name
ORDER BY gross_profit DESC;

-- 6. Which product sold the most, and which product generated the highest profit?
WITH product_performance AS (
    SELECT
        p.product_name,
        COUNT(oi.order_item_id) AS total_quantity_sold,
        SUM(oi.price_usd) - SUM(oi.cogs_usd) AS gross_profit
    FROM public.order_items AS oi
    LEFT JOIN public.products AS p
        ON oi.product_id = p.product_id
    GROUP BY
        p.product_name
),
ranked_products AS (
    SELECT
        product_name,
        total_quantity_sold,
        gross_profit,
        RANK() OVER (ORDER BY total_quantity_sold DESC) AS quantity_rank,
        RANK() OVER (ORDER BY gross_profit DESC) AS profit_rank
    FROM product_performance
)
SELECT
    product_name,
    total_quantity_sold,
    ROUND(gross_profit::numeric, 2) AS gross_profit
FROM ranked_products
WHERE quantity_rank = 1
   OR profit_rank = 1
ORDER BY total_quantity_sold DESC;

-- 7. Compare order count and average order value by primary product.
WITH order_totals AS (
    SELECT
        order_id,
        SUM(price_usd) AS total_order_value
    FROM public.order_items
    GROUP BY order_id
),
primary_products AS (
    SELECT
        oi.order_id,
        p.product_name
    FROM public.order_items AS oi
    LEFT JOIN public.products AS p
        ON oi.product_id = p.product_id
    WHERE oi.is_primary_item = 1
)
SELECT
    pp.product_name AS primary_product_name,
    COUNT(DISTINCT pp.order_id) AS total_orders,
    ROUND(AVG(ot.total_order_value)::numeric, 2) AS average_order_value
FROM primary_products AS pp
LEFT JOIN order_totals AS ot
    ON pp.order_id = ot.order_id
GROUP BY
    pp.product_name
ORDER BY total_orders DESC;

-- 8. Compare product-wise refund rate. Which product has the highest refund rate?
WITH refunded_items AS (
    SELECT
        order_item_id
    FROM public.order_item_refunds
    GROUP BY order_item_id
)
SELECT
    p.product_name,
    ROUND(
        (
            COUNT(ri.order_item_id)::numeric
            / NULLIF(COUNT(oi.order_item_id), 0)
        ) * 100,
        2
    ) AS refund_rate_pct
FROM public.order_items AS oi
LEFT JOIN refunded_items AS ri
    ON oi.order_item_id = ri.order_item_id
LEFT JOIN public.products AS p
        ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY refund_rate_pct DESC;

-- 9. After excluding refund amount, what are the net revenue and net profit?
WITH refund_summary AS (
    SELECT
        order_item_id,
        SUM(refund_amount_usd) AS refund_amount_usd
    FROM public.order_item_refunds
    GROUP BY order_item_id
)
SELECT
    ROUND(
        (SUM(oi.price_usd) - COALESCE(SUM(rs.refund_amount_usd), 0))::numeric,
        2
    ) AS net_revenue,
    ROUND(
        (SUM(oi.price_usd) - SUM(oi.cogs_usd) - COALESCE(SUM(rs.refund_amount_usd), 0))::numeric,
        2
    ) AS net_profit
FROM public.order_items AS oi
LEFT JOIN refund_summary AS rs
    ON oi.order_item_id = rs.order_item_id; 