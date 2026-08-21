--

--1. List each order with the customer's name 
--2. List each order_item with product name and category name 
--3. Find customers who have never placed an order 
--4. Total revenue per category
--5. Number of orders per customer
--6. Customers who placed more than 1 order 
--7. Categories with average product price above $50 
--8. Customers whose total spend is above the average customer's total spend
--9. Products that have never been ordered 
--10. The single most expensive product per category 

--CTEs
--11. Build a customer_orders CTE , then filter for top spenders from it
--12. Multi-step: a CTE for monthly revenue, then a second CTE that calculates month-over-month change

--Window Functions
--13. Rank products by revenue within each category 
--14. Running total of revenue by order date
--15. Each customer's most recent order vs. their previous order

--Views
--16. Create a view customer_lifetime_value wrapping scenario #8's logic
--17. Create a view product_performance wrapping scenario #13

--Business Questions (combine everything)
--18. "Which 3 products generate the most profit (price - cost) × quantity sold?"
--19. "What's our month-over-month revenue growth?"
--20. "Which customers are at risk of churn (no order in the last 60 days but ordered before)?"