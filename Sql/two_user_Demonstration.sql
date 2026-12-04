USE cmsc225_etsy_demo;

-- Two-User Demonstration (2nd person)
-- 1. User attempts to purchase same time as another person (last stock)
SET SESSION innodb_lock_wait_timeout = 5;

START TRANSACTION;

UPDATE LISTING_VARIANT
SET STOCK_QUANTITY = STOCK_QUANTITY - 1
WHERE LISTING_VARIANT_ID = 401
AND STOCK_QUANTITY > 0;

ROLLBACK;

-- 2. User tries to purchase product while seller updates price at the same time
SET SESSION innodb_lock_wait_timeout = 5;

START TRANSACTION;

SELECT LISTING_VARIANT_ID, PRICE
FROM LISTING_VARIANT
WHERE LISTING_VARIANT_ID = 402
FOR UPDATE;

ROLLBACK;