--Creating table
create table zepto_1 (
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,	
quantity INTEGER
);

--Count of rows in table
SELECT count(*) FROM zepto_1;

--Inspect the Data
SELECT * FROM zepto_1
LIMIT 10;

--Check Null Values
SELECT *
FROM zepto_1
WHERE
    Category IS NULL
    OR name IS NULL
    OR mrp IS NULL
    OR discountPercent IS NULL
    OR availableQuantity IS NULL
    OR discountedSellingPrice IS NULL
    OR weightInGms IS NULL
    OR outOfStock IS NULL
    OR quantity IS NULL;

--Check the categories
SELECT DISTINCT category
FROM zepto_1
ORDER BY category;

--Identify inactive Products
SELECT COUNT(*) AS inactive_products
FROM zepto_1
WHERE is_active = FALSE;

--Products in stock vs out of stock
SELECT outOfStock, COUNT(sku_id)
FROM zepto_1
GROUP BY outOfStock;


SELECT name, COUNT(sku_id) AS "Number of SKUs"
FROM zepto_1
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY count(sku_id) DESC;

--Data Cleaning
--products with price is 0
SELECT * FROM zepto_1
WHERE mrp = 0 OR discountedSellingPrice = 0;

--Delecting products with mrp is 0
DELETE FROM zepto_1
WHERE mrp = 0;

--convert paise to rupees
UPDATE zepto_1
SET mrp = mrp / 100.0,
discountedSellingPrice = discountedSellingPrice / 100.0;

SELECT mrp, discountedSellingPrice FROM zepto_1;

--Business Insights

--1)Which products are frequently out of stock?

SELECT
    category,
    COUNT(*) AS out_of_stock_products
FROM zepto_1
WHERE outofstock = TRUE
GROUP BY category
ORDER BY out_of_stock_products DESC;


--2)Which categories have the highest average(5 highest-priced categories) selling price?
SELECT
    category,
    ROUND(AVG(discountedsellingprice), 2) AS avg_selling_price
FROM zepto_1
GROUP BY category
ORDER BY avg_selling_price DESC
LIMIT 5;

--3)Which categories have the most number of products?
SELECT
    category,
    COUNT(*) AS total_products
FROM zepto_1
GROUP BY category
ORDER BY total_products DESC;


--4)Calculate Estimated Revenue for each category
SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto_1
GROUP BY category
ORDER BY total_revenue;


--5)Which Categories Need Pricing Correction?
SELECT
    category,
    ROUND(AVG(discountpercent), 2) AS avg_discount_percent
FROM zepto_1
GROUP BY category
ORDER BY avg_discount_percent DESC;

--6)Which categories should be prioritized for inventory expansion?

SELECT
    category,
    COUNT(*) AS total_products,
    SUM(CASE WHEN outofstock = TRUE THEN 1 ELSE 0 END) AS out_of_stock_products,
    ROUND(
        SUM(CASE WHEN outofstock = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS out_of_stock_percentage,
    ROUND(AVG(discountedsellingprice), 2) AS avg_selling_price
FROM zepto_1
GROUP BY category
HAVING COUNT(*) > 10
ORDER BY out_of_stock_percentage DESC, avg_selling_price DESC;

--7)Where Is Zepto Losing Revenue Due to Mispricing?
SELECT
    category,
    name AS product_name,
    mrp,
    discountedsellingprice,
    discountpercent
FROM zepto_1
WHERE discountpercent > 30
  AND outofstock = TRUE
ORDER BY discountpercent DESC;
