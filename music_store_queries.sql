--1.Top 5 customers by total spend
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    ROUND(SUM(i.total), 2) AS total_spent
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 5;
--2.Highest-revenue cities
SELECT 
    billing_city,
    ROUND(SUM(total), 2) AS city_revenue
FROM invoice
GROUP BY billing_city
ORDER BY city_revenue DESC
LIMIT 10;
--3.Most popular music genre (by tracks sold)
SELECT 
    g.name AS genre_name,
    COUNT(il.invoice_line_id) AS tracks_sold
FROM invoice_line il
JOIN track t ON il.track_id = t.track_id
JOIN genre g ON t.genre_id = g.genre_id
GROUP BY g.name
ORDER BY tracks_sold DESC;
--4.Top 5 artists by tracks sold
SELECT 
    ar.name AS artist_name,
    COUNT(il.invoice_line_id) AS tracks_sold
FROM invoice_line il
JOIN track t ON il.track_id = t.track_id
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id
GROUP BY ar.artist_id, ar.name
ORDER BY tracks_sold DESC
LIMIT 5;
--5.Monthly revenue trend
SELECT 
    STRFTIME('%Y-%m', invoice_date) AS sales_month,
    ROUND(SUM(total), 2) AS monthly_revenue
FROM invoice
GROUP BY sales_month
ORDER BY sales_month;
--6.Subquery — Invoices above the average invoice amount
SELECT 
    invoice_id,
    customer_id,
    total
FROM invoice
WHERE total > (SELECT AVG(total) FROM invoice)
ORDER BY total DESC;