create database Swiggy_final_project;
use Swiggy_final_project;

CREATE TABLE Restaurants (
    restaurant_id int not null  auto_increment,
    restaurant_name VARCHAR(100),
    cuisine VARCHAR(100),
    rating varchar(20),
    number_of_ratings VARCHAR(50),
    average_price varchar(50),
    number_of_offers int,
    offer_name VARCHAR(500),
    area varchar(100),
    pure_veg VARCHAR(55),
    location VARCHAR(50),
    primary key(restaurant_id)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/swiggy_file.csv'
INTO TABLE restaurants
character set latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
ignore 1 rows
(restaurant_name,cuisine,rating,number_of_ratings,average_price,number_of_offers,offer_name,area,pure_veg,location);

select*from restaurants;

alter table restaurants
add rating_count int;

update restaurants
set rating_count=regexp_substr(number_of_ratings,'[0-9]+');

alter table restaurants
add avg_price int;

update restaurants
set avg_price=regexp_substr(average_price,'[0-9]+');

alter table restaurants
add offer_type varchar(20),
add offer_value int;

update restaurants
set offer_type='FLAT',
OFFER_VALUE=regexp_substr(OFFER_NAME,'[0-9]+')
WHERE OFFER_NAME LIKE'%FLAT%';

update restaurants
set offer_type='PERCENT',
OFFER_VALUE=regexp_substr(OFFER_NAME,'[0-9]+')
WHERE OFFER_NAME LIKE'%\%%';

update restaurants
set offer_type='NONE',
OFFER_VALUE=0
WHERE OFFER_NAME IS NULL OR OFFER_NAME="";

update restaurants
set offer_NAME=
CASE
WHEN OFFER_TYPE='FLAT'THEN
CONCAT('FLAT',OFFER_VALUE,'OFF')
WHEN OFFER_TYPE='PERCENT' THEN
CONCAT(OFFER_VALUE,'%OFF')
ELSE 'NO OFFER'
END;

SELECT*FROM RESTAURANTS;


/*QUESTIONS*/

/*1.FIND THE  NUMBER OF PURE VEG RESTAURANTS*/

SELECT COUNT(*)AS PURE_VEG_COUNT
FROM RESTAURANTS
WHERE PURE_VEG='YES';

/*2.FIND THE CHEAPEST RESTAURANTS WHOSE AVERAGE PRICE IS BELOW 200*/

SELECT RESTAURANT_NAME,AVG_PRICE
FROM RESTAURANTS
WHERE AVG_PRICE<200;

/*3.FIND THE TOP 5 HIGHEST RATED RESTAURANTS*/
 
 SELECT RESTAURANT_NAME,RATING FROM restaurants
 WHERE RATING>0
 ORDER BY RATING DESC 
 LIMIT 5;
 
/*4.FIND THE AREA WITH MOST RESTAURANTS*/

SELECT Area,
COUNT(*)AS TOTAL
FROM RESTAURANTS
GROUP BY area
ORDER BY TOTAL DESC
LIMIT 1;

/*5.CATEGORIZE RESTAURANTS BY PRICE*/

SELECT RESTAURANT_NAME,AVG_PRICE,CASE
WHEN AVG_PRICE<200 THEN 'BUDGET'
WHEN AVG_PRICE BETWEEN 200 AND 400 THEN 'MID-RANGE'
ELSE 'PREMIUM'
END AS PRICE_CATEGORY
FROM RESTAURANTS;

/*6.FIND THE RESTAURANTS COSTING MORE THAN AVERAGE PRICE*/

SELECT RESTAURANT_NAME,AVG_PRICE FROM RESTAURANTS
WHERE AVG_PRICE>(SELECT AVG(AVG_PRICE)FROM RESTAURANTS);

/*7.Determine average rating as per location*/

Select location,avg(rating)as avg_rating from restaurants
group by location;

/*8.FIND THE MOST POPULAR CUISINE FROM RESTURANTS*/

select cuisine,count(*)as total from restaurants
group by cuisine
order by total desc
limit 1;

/*9.RANK THE RESTAURANTS AS PER RATING*/

SELECT RESTAURANT_NAME,RATING,RANK()OVER(ORDER BY RATING DESC)AS RANK_NO
FROM RESTAURANTS;

/*10. FIND THE SECOND HIGHEST RATED RESTAURANT.*/

SELECT MAX(RATING)AS SECOND_HIGHEST FROM RESTAURANTS
WHERE RATING<(SELECT MAX(RATING)FROM RESTAURANTS);

/*11.RESTAURANTS WITH MAXIMUM PRICE*/

SELECT*FROM RESTAURANTS 
WHERE AVERAGE_PRICE=(SELECT MAX(AVERAGE_PRICE)FROM RESTAURANTS);

/*12.HIGHEST PRICED RESTAURANT IN EACH AREA*/

SELECT AREA,MAX(AVerage_PRICE)AS MAX_PRICE
FROM RESTaurants
group by area;

/*13.TOTAL RESTAURANTS IN EACH AREA*/

SELECT AREA,COUNT(*)AS TOTAL_RESTAURANTS
FROM RESTAURANTS
GROUP BY AREA;