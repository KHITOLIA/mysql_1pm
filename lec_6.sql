use tb;

SELECT * FROM smartphones;

# find all oneplus, samsung, apple phones
SELECT * FROM smartphones
WHERE brand_name = 'oneplus' or brand_name = 'samsung' or brand_name = 'apple';

#
SELECT * FROM smartphones
WHERE brand_name  IN ('samsung', 'oneplus', 'apple');


# LIMIT 
SELECT * FROM smartphones
LIMIT 10;

# OFFSET
SELECT * FROM smartphones
LIMIT 5 OFFSET 5;


SELECT * FROM smartphones
LIMIT 5, 5;


# ORDER BY
SELECT * FROM smartphones
ORDER BY price DESC;

# Find the top 10 most expensive mobile phones
SELECT model FROM smartphones
ORDER BY price DESC LIMIT 10;


SELECT * FROM smartphones
ORDER BY brand_name ASC, price DESC;


# find all top 10 mobile brands providing bionic , exynos processor having price greater than 50000
SELECT DISTINCT(brand_name) FROM smartphones
WHERE price > 50000 AND processor_brand IN ('bionic', 'exynos');


# find top 3 smartphones having exynos processor and more than 6gb of ram
SELECT * FROM smartphones
WHERE processor_brand = 'bionic' AND ram_capacity < 12
ORDER BY price DESC LIMIT 3;








