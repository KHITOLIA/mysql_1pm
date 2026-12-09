USE tb;

# UPDATE : in existing table you want to do some change the value on the basis of some criteria

SELECT * FROM smartphones
WHERE processor_brand = 'dimensity';

SELECT DISTINCT(processor_brand) FROM smartphones;

UPDATE smartphones
SET processor_brand = 'S'
WHERE processor_brand = 'snapdragon';



UPDATE customers
SET email = 'tushar26@gmail.com'
WHERE email = 'tushar@trainingbasket.co';



DELETE FROM customers
WHERE c_id > 4;



-- Types of functions 


-- BUILTIN
 -- scalar - round, sqrt, abs, lower, upper
 -- aggregate - avg(), sum(), min, max
 
 
# find the max and min price of smartphone
SELECT  MAX(price) AS 'max_price', MIN(price) AS 'min_price' FROM smartphones;


# find the price of costliest samsung phone
SELECT MAX(price) FROM smartphones
WHERE brand_name = 'samsung';

SELECT * FROM smartphones
WHERE price = 110999 AND brand_name = 'samsung';

# find the average rating of all apple mobiles
SELECT ROUND(AVG(rating))/10 AS 'avg_rating_apple' FROM smartphones
WHERE brand_name = 'apple';


# find the total sum of phone
SELECT SUM(price) FROM smartphones;

# find the total number of apple phones
SELECT COUNT(*) FROM smartphones
WHERE brand_name IN ('apple');


# find the total number of brands
SELECT COUNT(DISTINCT(brand_name)) FROM smartphones;

# find the variance in price
SELECT ROUND(VARIANCE(price)) FROM smartphones;


# CEIL(), FLOOR()
SELECT CEIL(ROUND(AVG(rating)/10,4)) FROM smartphones;
-- 7.8 - > 8
-- 7.1 - > 8

SELECT FLOOR(ROUND(AVG(rating)/10,4)) FROM smartphones;
-- 7.1 - > 7
-- 7.8 - > 7

SELECT SUBSTRING("Shashank", 1, 4) ;


# find the top 5 samsung phones with biggest screen size
# sort all the phones in ascending order of total number of cameras
# sort all the mobile in the descreasing order of ppi
# find the phone with 2nd largest battery capacity
# find the name and rating of the worst rated apple phone













