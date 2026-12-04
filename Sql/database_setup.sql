-- CMSC 225 / Etsy-like Marketplace Demo
-- 100% fictional data. Aligned to the submitted ERD and data dictionary.
-- Created for MySQL 8.0. This is NOT an export of Etsy data.
-- ORDER is quoted because ORDER is a reserved SQL keyword.
-- The demo uses an isolated database: cmsc225_etsy_demo.
-- RERUN WARNING: setup drops and rebuilds only the 11 named tables in that demo database.


CREATE DATABASE IF NOT EXISTS `cmsc225_etsy_demo` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `cmsc225_etsy_demo`;


-- Build cleanly for repeated classroom demos.

DROP TABLE IF EXISTS `REVIEW`;
DROP TABLE IF EXISTS `ORDER_ITEM`;
DROP TABLE IF EXISTS `ORDER`;
DROP TABLE IF EXISTS `SHIPMENT`;
DROP TABLE IF EXISTS `LISTING_VARIANT`;
DROP TABLE IF EXISTS `LISTING`;
DROP TABLE IF EXISTS `SHOP`;
DROP TABLE IF EXISTS `CARRIER`;
DROP TABLE IF EXISTS `CUSTOMER`;
DROP TABLE IF EXISTS `CATEGORY`;
DROP TABLE IF EXISTS `SELLER`;

-- Table definitions

CREATE TABLE `SELLER` (
  `SELLER_ID` INT NOT NULL,
  `FIRST_NAME` VARCHAR(25) NOT NULL,
  `LAST_NAME` VARCHAR(50) NOT NULL,
  `EMAIL` VARCHAR(250) NOT NULL,
  PRIMARY KEY (`SELLER_ID`),
  UNIQUE (`EMAIL`)
) ENGINE=InnoDB;

CREATE TABLE `CATEGORY` (
  `CATEGORY_ID` INT NOT NULL,
  `CATEGORY_NAME` VARCHAR(100) NOT NULL,
  `CATEGORY_DESCRIPTION` VARCHAR(500) NULL,
  PRIMARY KEY (`CATEGORY_ID`),
  UNIQUE (`CATEGORY_NAME`)
) ENGINE=InnoDB;

CREATE TABLE `CUSTOMER` (
  `CUSTOMER_ID` INT NOT NULL,
  `FIRST_NAME` VARCHAR(50) NOT NULL,
  `LAST_NAME` VARCHAR(50) NOT NULL,
  `EMAIL` VARCHAR(250) NOT NULL,
  PRIMARY KEY (`CUSTOMER_ID`),
  UNIQUE (`EMAIL`)
) ENGINE=InnoDB;

CREATE TABLE `CARRIER` (
  `CARRIER_ID` INT NOT NULL,
  `CARRIER_NAME` VARCHAR(100) NOT NULL,
  `CONTACT_PHONE` VARCHAR(20) NOT NULL,
  `WEBSITE_URL` VARCHAR(250) NULL,
  PRIMARY KEY (`CARRIER_ID`)
) ENGINE=InnoDB;

CREATE TABLE `SHOP` (
  `SHOP_ID` INT NOT NULL,
  `SELLER_ID` INT NOT NULL,
  `SHOP_NAME` VARCHAR(100) NOT NULL,
  `SHOP_DESCRIPTION` VARCHAR(500) NULL,
  `REGISTRATION_DATE` DATE NOT NULL,
  PRIMARY KEY (`SHOP_ID`),
  UNIQUE (`SELLER_ID`),
  FOREIGN KEY (`SELLER_ID`) REFERENCES `SELLER` (`SELLER_ID`)
) ENGINE=InnoDB;

CREATE TABLE `LISTING` (
  `LISTING_ID` INT NOT NULL,
  `SHOP_ID` INT NOT NULL,
  `CATEGORY_ID` INT NOT NULL,
  `LISTING_TITLE` VARCHAR(150) NOT NULL,
  `LISTING_DESCRIPTION` VARCHAR(1000) NULL,
  `IS_AVAILABLE` BOOLEAN NOT NULL,
  PRIMARY KEY (`LISTING_ID`),
  FOREIGN KEY (`SHOP_ID`) REFERENCES `SHOP` (`SHOP_ID`),
  FOREIGN KEY (`CATEGORY_ID`) REFERENCES `CATEGORY` (`CATEGORY_ID`),
  CHECK (IS_AVAILABLE IN (0,1))
) ENGINE=InnoDB;

CREATE TABLE `LISTING_VARIANT` (
  `LISTING_VARIANT_ID` INT NOT NULL,
  `LISTING_ID` INT NOT NULL,
  `VARIANT_NAME` VARCHAR(100) NOT NULL,
  `PRICE` DECIMAL(10,2) NOT NULL,
  `STOCK_QUANTITY` INT NOT NULL,
  `IS_AVAILABLE` BOOLEAN NOT NULL,
  PRIMARY KEY (`LISTING_VARIANT_ID`),
  FOREIGN KEY (`LISTING_ID`) REFERENCES `LISTING` (`LISTING_ID`),
  CHECK (PRICE >= 0),
  CHECK (STOCK_QUANTITY >= 0),
  CHECK (IS_AVAILABLE IN (0,1))
) ENGINE=InnoDB;

CREATE TABLE `SHIPMENT` (
  `SHIPMENT_ID` INT NOT NULL,
  `CARRIER_ID` INT NOT NULL,
  `TRACKING_NUM` VARCHAR(100) NOT NULL,
  `SHIPPED_DATE` DATE NOT NULL,
  `EST_DELIV_DATE` DATE NOT NULL,
  `ACT_DELIV_DATE` DATE NULL,
  PRIMARY KEY (`SHIPMENT_ID`),
  FOREIGN KEY (`CARRIER_ID`) REFERENCES `CARRIER` (`CARRIER_ID`),
  CHECK (ACT_DELIV_DATE IS NULL OR ACT_DELIV_DATE >= SHIPPED_DATE)
) ENGINE=InnoDB;

CREATE TABLE `ORDER` (
  `ORDER_ID` INT NOT NULL,
  `CUSTOMER_ID` INT NOT NULL,
  `ORDER_DATE` DATETIME NOT NULL,
  `SHIP_RECIPIENT_NAME` VARCHAR(100) NOT NULL,
  `SHIP_ADDRESS` VARCHAR(250) NOT NULL,
  `SHIP_CITY` VARCHAR(100) NOT NULL,
  `SHIP_STATE` VARCHAR(100) NOT NULL,
  `SHIP_ZIP` VARCHAR(20) NOT NULL,
  `SHIP_COUNTRY` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`ORDER_ID`),
  FOREIGN KEY (`CUSTOMER_ID`) REFERENCES `CUSTOMER` (`CUSTOMER_ID`)
) ENGINE=InnoDB;

CREATE TABLE `ORDER_ITEM` (
  `ORDER_ITEM_ID` INT NOT NULL,
  `ORDER_ID` INT NOT NULL,
  `LISTING_VARIANT_ID` INT NOT NULL,
  `SHIPMENT_ID` INT NULL,
  `QUANTITY` INT NOT NULL,
  `PURCHASE_PRICE` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`ORDER_ITEM_ID`),
  FOREIGN KEY (`ORDER_ID`) REFERENCES `ORDER` (`ORDER_ID`),
  FOREIGN KEY (`LISTING_VARIANT_ID`) REFERENCES `LISTING_VARIANT` (`LISTING_VARIANT_ID`),
  FOREIGN KEY (`SHIPMENT_ID`) REFERENCES `SHIPMENT` (`SHIPMENT_ID`),
  CHECK (QUANTITY >= 1),
  CHECK (PURCHASE_PRICE >= 0)
) ENGINE=InnoDB;

CREATE TABLE `REVIEW` (
  `REVIEW_ID` INT NOT NULL,
  `ORDER_ITEM_ID` INT NOT NULL,
  `STAR_RATING` INT NOT NULL,
  `REVIEW_COMMENT` VARCHAR(500) NOT NULL,
  `DATE_TIME_SUBMITTED` DATETIME NOT NULL,
  PRIMARY KEY (`REVIEW_ID`),
  UNIQUE (`ORDER_ITEM_ID`),
  FOREIGN KEY (`ORDER_ITEM_ID`) REFERENCES `ORDER_ITEM` (`ORDER_ITEM_ID`),
  CHECK (STAR_RATING BETWEEN 1 AND 5)
) ENGINE=InnoDB;


-- Seed data: parents before children to respect foreign keys.

-- SELLER: 6 rows
INSERT INTO `SELLER` (`SELLER_ID`, `FIRST_NAME`, `LAST_NAME`, `EMAIL`) VALUES
  (1, 'Maya', 'Chen', 'maya.chen@example.com'),
  (2, 'Jordan', 'Rivera', 'jordan.rivera@example.com'),
  (3, 'Avery', 'Patel', 'avery.patel@example.com'),
  (4, 'Nina', 'Brooks', 'nina.brooks@example.com'),
  (5, 'Leo', 'Santos', 'leo.santos@example.com'),
  (6, 'Elena', 'Wilson', 'elena.wilson@example.com');

-- CATEGORY: 6 rows
INSERT INTO `CATEGORY` (`CATEGORY_ID`, `CATEGORY_NAME`, `CATEGORY_DESCRIPTION`) VALUES
  (1, 'Pottery', 'Handcrafted ceramic items'),
  (2, 'Jewelry', 'Handmade earrings, rings and necklaces'),
  (3, 'Clothing', 'Handmade apparel and accessories'),
  (4, 'Home Decor', 'Decorative home furnishings'),
  (5, 'Art Prints', 'Original and reproduced artwork'),
  (6, 'Vintage', 'Curated pre-owned collectibles');

-- CUSTOMER: 12 rows
INSERT INTO `CUSTOMER` (`CUSTOMER_ID`, `FIRST_NAME`, `LAST_NAME`, `EMAIL`) VALUES
  (1, 'Sam', 'Taylor', 'sam.taylor@example.com'),
  (2, 'Riley', 'Morgan', 'riley.morgan@example.com'),
  (3, 'Morgan', 'Lee', 'morgan.lee@example.com'),
  (4, 'Taylor', 'Reed', 'taylor.reed@example.com'),
  (5, 'Casey', 'Diaz', 'casey.diaz@example.com'),
  (6, 'Alex', 'Kim', 'alex.kim@example.com'),
  (7, 'Drew', 'Evans', 'drew.evans@example.com'),
  (8, 'Jamie', 'Clark', 'jamie.clark@example.com'),
  (9, 'Robin', 'Flores', 'robin.flores@example.com'),
  (10, 'Bailey', 'Price', 'bailey.price@example.com'),
  (11, 'Parker', 'James', 'parker.james@example.com'),
  (12, 'Quinn', 'Lopez', 'quinn.lopez@example.com');

-- CARRIER: 4 rows
INSERT INTO `CARRIER` (`CARRIER_ID`, `CARRIER_NAME`, `CONTACT_PHONE`, `WEBSITE_URL`) VALUES
  (1, 'USPS', '800-275-8777', 'https://www.usps.com'),
  (2, 'UPS', '800-742-5877', 'https://www.ups.com'),
  (3, 'FedEx', '800-463-3339', 'https://www.fedex.com'),
  (4, 'DHL', '800-225-5345', 'https://www.dhl.com');

-- SHOP: 6 rows
INSERT INTO `SHOP` (`SHOP_ID`, `SELLER_ID`, `SHOP_NAME`, `SHOP_DESCRIPTION`, `REGISTRATION_DATE`) VALUES
  (101, 1, 'Clay & Co', 'Small-batch handmade pottery', '2025-02-15'),
  (102, 2, 'Golden Thread', 'Handmade jewelry for everyday wear', '2025-03-11'),
  (103, 3, 'Stitch Studio', 'Sewn shirts, tote bags and scarves', '2025-04-20'),
  (104, 4, 'Hearth & Home', 'Decorative handmade home goods', '2025-05-01'),
  (105, 5, 'Paper Lantern Prints', 'Nature-inspired prints and postcards', '2025-06-19'),
  (106, 6, 'Second Story Finds', 'Carefully selected vintage objects', '2025-07-07');

-- LISTING: 18 rows
INSERT INTO `LISTING` (`LISTING_ID`, `SHOP_ID`, `CATEGORY_ID`, `LISTING_TITLE`, `LISTING_DESCRIPTION`, `IS_AVAILABLE`) VALUES
  (201, 101, 1, 'Hand-thrown Ceramic Mug', 'Fictional demo item: hand-thrown ceramic mug.', 1),
  (202, 101, 1, 'Speckled Serving Bowl', 'Fictional demo item: speckled serving bowl.', 1),
  (203, 101, 1, 'Mini Ceramic Planter', 'Fictional demo item: mini ceramic planter.', 1),
  (204, 102, 2, 'Silver Star Earrings', 'Fictional demo item: silver star earrings.', 1),
  (205, 102, 2, 'Beaded Moon Necklace', 'Fictional demo item: beaded moon necklace.', 1),
  (206, 102, 2, 'Adjustable Pearl Ring', 'Fictional demo item: adjustable pearl ring.', 1),
  (207, 103, 3, 'Linen Tote Bag', 'Fictional demo item: linen tote bag.', 1),
  (208, 103, 3, 'Hand-stitched Scarf', 'Fictional demo item: hand-stitched scarf.', 1),
  (209, 103, 3, 'Embroidered T-Shirt', 'Fictional demo item: embroidered t-shirt.', 1),
  (210, 104, 4, 'Soy Candle', 'Fictional demo item: soy candle.', 1),
  (211, 104, 4, 'Woven Wall Hanging', 'Fictional demo item: woven wall hanging.', 1),
  (212, 104, 4, 'Wooden Trinket Tray', 'Fictional demo item: wooden trinket tray.', 1),
  (213, 105, 5, 'Forest Landscape Print', 'Fictional demo item: forest landscape print.', 1),
  (214, 105, 5, 'City Skyline Print', 'Fictional demo item: city skyline print.', 1),
  (215, 105, 5, 'Botanical Postcard Set', 'Fictional demo item: botanical postcard set.', 1),
  (216, 106, 6, 'Vintage Brass Clock', 'Fictional demo item: vintage brass clock.', 1),
  (217, 106, 6, 'Vintage Teacup Pair', 'Fictional demo item: vintage teacup pair.', 1),
  (218, 106, 6, 'Vintage Desk Lamp', 'Fictional demo item: vintage desk lamp.', 0);

-- LISTING_VARIANT: 36 rows
INSERT INTO `LISTING_VARIANT` (`LISTING_VARIANT_ID`, `LISTING_ID`, `VARIANT_NAME`, `PRICE`, `STOCK_QUANTITY`, `IS_AVAILABLE`) VALUES
  (401, 201, 'Ocean Blue', 26.0, 1, 1),
  (402, 201, 'Forest Green', 31.0, 30, 1),
  (403, 202, 'Small', 38.0, 37, 1),
  (404, 202, 'Large', 43.0, 44, 1),
  (405, 203, 'Cream', 22.0, 10, 1),
  (406, 203, 'Terracotta', 27.0, 17, 1),
  (407, 204, 'Silver', 18.0, 24, 1),
  (408, 204, 'Gold Tone', 23.0, 31, 1),
  (409, 205, 'Blue Beads', 32.0, 38, 1),
  (410, 205, 'Amber Beads', 37.0, 4, 1),
  (411, 206, 'White Pearl', 24.0, 11, 1),
  (412, 206, 'Pink Pearl', 29.0, 18, 1),
  (413, 207, 'Natural', 21.0, 25, 1),
  (414, 207, 'Black', 26.0, 32, 1),
  (415, 208, 'Sage', 27.0, 39, 1),
  (416, 208, 'Rust', 32.0, 5, 1),
  (417, 209, 'Small', 29.0, 12, 1),
  (418, 209, 'Medium', 34.0, 19, 1),
  (419, 210, 'Lavender', 17.0, 26, 1),
  (420, 210, 'Cedarwood', 22.0, 33, 1),
  (421, 211, 'Small', 45.0, 40, 1),
  (422, 211, 'Large', 50.0, 6, 1),
  (423, 212, 'Oak', 19.0, 13, 1),
  (424, 212, 'Walnut', 24.0, 20, 1),
  (425, 213, '8x10', 28.0, 27, 1),
  (426, 213, '11x14', 33.0, 34, 1),
  (427, 214, '8x10', 30.0, 41, 1),
  (428, 214, '11x14', 35.0, 7, 1),
  (429, 215, 'Set of 6', 14.0, 14, 1),
  (430, 215, 'Set of 12', 19.0, 21, 1),
  (431, 216, 'Brushed', 64.0, 28, 1),
  (432, 216, 'Patina', 69.0, 35, 1),
  (433, 217, 'Floral', 35.0, 42, 1),
  (434, 217, 'Blue Rim', 40.0, 8, 1),
  (435, 218, 'Classic', 79.0, 15, 0),
  (436, 218, 'Restored', 84.0, 0, 0);

-- SHIPMENT: 46 rows
INSERT INTO `SHIPMENT` (`SHIPMENT_ID`, `CARRIER_ID`, `TRACKING_NUM`, `SHIPPED_DATE`, `EST_DELIV_DATE`, `ACT_DELIV_DATE`) VALUES
  (2001, 3, 'DEMO-TRK-2001', '2026-09-06', '2026-09-09', '2026-09-10'),
  (2002, 3, 'DEMO-TRK-2002', '2026-09-06', '2026-09-09', '2026-09-09'),
  (2003, 4, 'DEMO-TRK-2003', '2026-09-11', '2026-09-15', '2026-09-18'),
  (2004, 3, 'DEMO-TRK-2004', '2026-09-13', '2026-09-18', '2026-09-18'),
  (2005, 1, 'DEMO-TRK-2005', '2026-09-18', '2026-09-21', '2026-09-26'),
  (2006, 4, 'DEMO-TRK-2006', '2026-09-18', '2026-09-21', '2026-09-22'),
  (2007, 2, 'DEMO-TRK-2007', '2026-09-20', '2026-09-24', '2026-09-29'),
  (2008, 3, 'DEMO-TRK-2008', '2026-09-25', '2026-09-30', '2026-09-29'),
  (2009, 4, 'DEMO-TRK-2009', '2026-09-25', '2026-09-30', '2026-09-30'),
  (2010, 1, 'DEMO-TRK-2010', '2026-09-27', '2026-09-30', '2026-10-03'),
  (2011, 2, 'DEMO-TRK-2011', '2026-09-27', '2026-09-30', '2026-10-05'),
  (2012, 2, 'DEMO-TRK-2012', '2026-10-01', '2026-10-05', '2026-10-08'),
  (2013, 1, 'DEMO-TRK-2013', '2026-10-03', '2026-10-08', '2026-10-09'),
  (2014, 4, 'DEMO-TRK-2014', '2026-10-07', '2026-10-10', '2026-10-10'),
  (2015, 2, 'DEMO-TRK-2015', '2026-10-07', '2026-10-10', '2026-10-13'),
  (2016, 4, 'DEMO-TRK-2016', '2026-10-09', '2026-10-13', '2026-10-13'),
  (2017, 4, 'DEMO-TRK-2017', '2026-10-09', '2026-10-13', '2026-10-12'),
  (2018, 2, 'DEMO-TRK-2018', '2026-10-13', '2026-10-18', '2026-10-21'),
  (2019, 1, 'DEMO-TRK-2019', '2026-10-15', '2026-10-18', '2026-10-18'),
  (2020, 2, 'DEMO-TRK-2020', '2026-10-19', '2026-10-23', '2026-10-24'),
  (2021, 4, 'DEMO-TRK-2021', '2026-10-21', '2026-10-26', '2026-10-25'),
  (2022, 1, 'DEMO-TRK-2022', '2026-10-24', '2026-10-27', '2026-10-27'),
  (2023, 2, 'DEMO-TRK-2023', '2026-10-24', '2026-10-27', '2026-10-28'),
  (2024, 2, 'DEMO-TRK-2024', '2026-10-24', '2026-10-27', '2026-10-27'),
  (2025, 3, 'DEMO-TRK-2025', '2026-10-25', '2026-10-29', '2026-11-01'),
  (2026, 1, 'DEMO-TRK-2026', '2026-10-28', '2026-11-02', '2026-11-01'),
  (2027, 4, 'DEMO-TRK-2027', '2026-10-29', '2026-11-01', '2026-11-06'),
  (2028, 4, 'DEMO-TRK-2028', '2026-10-29', '2026-11-01', '2026-11-04'),
  (2029, 1, 'DEMO-TRK-2029', '2026-11-01', '2026-11-05', '2026-11-04'),
  (2030, 2, 'DEMO-TRK-2030', '2026-11-02', '2026-11-07', '2026-11-07'),
  (2031, 1, 'DEMO-TRK-2031', '2026-11-02', '2026-11-07', '2026-11-12'),
  (2032, 4, 'DEMO-TRK-2032', '2026-11-05', '2026-11-08', '2026-11-11'),
  (2033, 4, 'DEMO-TRK-2033', '2026-11-05', '2026-11-08', '2026-11-09'),
  (2034, 3, 'DEMO-TRK-2034', '2026-11-06', '2026-11-10', '2026-11-10'),
  (2035, 1, 'DEMO-TRK-2035', '2026-11-09', '2026-11-14', '2026-11-19'),
  (2036, 2, 'DEMO-TRK-2036', '2026-11-10', '2026-11-13', '2026-11-12'),
  (2037, 3, 'DEMO-TRK-2037', '2026-11-10', '2026-11-13', '2026-11-13'),
  (2038, 3, 'DEMO-TRK-2038', '2026-11-13', '2026-11-17', '2026-11-16'),
  (2039, 2, 'DEMO-TRK-2039', '2026-11-14', '2026-11-19', NULL),
  (2040, 4, 'DEMO-TRK-2040', '2026-11-16', '2026-11-19', '2026-11-19'),
  (2041, 1, 'DEMO-TRK-2041', '2026-11-16', '2026-11-19', '2026-11-20'),
  (2042, 3, 'DEMO-TRK-2042', '2026-11-16', '2026-11-20', NULL),
  (2043, 3, 'DEMO-TRK-2043', '2026-11-18', '2026-11-23', NULL),
  (2044, 4, 'DEMO-TRK-2044', '2026-11-18', '2026-11-21', NULL),
  (2045, 1, 'DEMO-TRK-2045', '2026-11-18', '2026-11-21', NULL),
  (2046, 1, 'DEMO-TRK-2046', '2026-11-18', '2026-11-21', NULL);

-- ORDER: 32 rows
INSERT INTO `ORDER` (`ORDER_ID`, `CUSTOMER_ID`, `ORDER_DATE`, `SHIP_RECIPIENT_NAME`, `SHIP_ADDRESS`, `SHIP_CITY`, `SHIP_STATE`, `SHIP_ZIP`, `SHIP_COUNTRY`) VALUES
  (1001, 1, '2026-09-05 09:15:00', 'Sam Taylor', '100 Sample Street', 'Appleton', 'WI', '54911', 'USA'),
  (1002, 2, '2026-09-09 12:15:00', 'Riley Morgan', '117 Sample Street', 'Milwaukee', 'WI', '53202', 'USA'),
  (1003, 3, '2026-09-12 15:15:00', 'Morgan Lee', '134 Sample Street', 'Chicago', 'IL', '60601', 'USA'),
  (1004, 4, '2026-09-16 18:15:00', 'Taylor Reed', '151 Sample Street', 'Madison', 'WI', '53703', 'USA'),
  (1005, 5, '2026-09-19 10:15:00', 'Casey Diaz', '168 Sample Street', 'Green Bay', 'WI', '54301', 'USA'),
  (1006, 6, '2026-09-23 13:15:00', 'Alex Kim', '185 Sample Street', 'Minneapolis', 'MN', '55401', 'USA'),
  (1007, 7, '2026-09-26 16:15:00', 'Drew Evans', '202 Sample Street', 'Des Moines', 'IA', '50309', 'USA'),
  (1008, 8, '2026-09-29 19:15:00', 'Jamie Clark', '219 Sample Street', 'Oshkosh', 'WI', '54901', 'USA'),
  (1009, 9, '2026-10-02 11:15:00', 'Robin Flores', '236 Sample Street', 'Appleton', 'WI', '54911', 'USA'),
  (1010, 10, '2026-10-05 14:15:00', 'Bailey Price', '253 Sample Street', 'Milwaukee', 'WI', '53202', 'USA'),
  (1011, 11, '2026-10-08 17:15:00', 'Parker James', '270 Sample Street', 'Chicago', 'IL', '60601', 'USA'),
  (1012, 12, '2026-10-11 09:15:00', 'Quinn Lopez', '287 Sample Street', 'Madison', 'WI', '53703', 'USA'),
  (1013, 1, '2026-10-14 12:15:00', 'Sam Taylor', '304 Sample Street', 'Green Bay', 'WI', '54301', 'USA'),
  (1014, 2, '2026-10-17 15:15:00', 'Riley Morgan', '321 Sample Street', 'Minneapolis', 'MN', '55401', 'USA'),
  (1015, 3, '2026-10-20 18:15:00', 'Morgan Lee', '338 Sample Street', 'Des Moines', 'IA', '50309', 'USA'),
  (1016, 4, '2026-10-22 10:15:00', 'Taylor Reed', '355 Sample Street', 'Oshkosh', 'WI', '54901', 'USA'),
  (1017, 5, '2026-10-24 13:15:00', 'Casey Diaz', '372 Sample Street', 'Appleton', 'WI', '54911', 'USA'),
  (1018, 6, '2026-10-26 16:15:00', 'Alex Kim', '389 Sample Street', 'Milwaukee', 'WI', '53202', 'USA'),
  (1019, 7, '2026-10-28 19:15:00', 'Drew Evans', '406 Sample Street', 'Chicago', 'IL', '60601', 'USA'),
  (1020, 8, '2026-10-30 11:15:00', 'Jamie Clark', '423 Sample Street', 'Madison', 'WI', '53703', 'USA'),
  (1021, 9, '2026-11-01 14:15:00', 'Robin Flores', '440 Sample Street', 'Green Bay', 'WI', '54301', 'USA'),
  (1022, 10, '2026-11-03 17:15:00', 'Bailey Price', '457 Sample Street', 'Minneapolis', 'MN', '55401', 'USA'),
  (1023, 11, '2026-11-05 09:15:00', 'Parker James', '474 Sample Street', 'Des Moines', 'IA', '50309', 'USA'),
  (1024, 12, '2026-11-07 12:15:00', 'Quinn Lopez', '491 Sample Street', 'Oshkosh', 'WI', '54901', 'USA'),
  (1025, 1, '2026-11-09 15:15:00', 'Sam Taylor', '508 Sample Street', 'Appleton', 'WI', '54911', 'USA'),
  (1026, 2, '2026-11-11 18:15:00', 'Riley Morgan', '525 Sample Street', 'Milwaukee', 'WI', '53202', 'USA'),
  (1027, 3, '2026-11-13 10:15:00', 'Morgan Lee', '542 Sample Street', 'Chicago', 'IL', '60601', 'USA'),
  (1028, 4, '2026-11-14 13:15:00', 'Taylor Reed', '559 Sample Street', 'Madison', 'WI', '53703', 'USA'),
  (1029, 5, '2026-11-15 16:15:00', 'Casey Diaz', '576 Sample Street', 'Green Bay', 'WI', '54301', 'USA'),
  (1030, 6, '2026-11-16 19:15:00', 'Alex Kim', '593 Sample Street', 'Minneapolis', 'MN', '55401', 'USA'),
  (1031, 7, '2026-11-17 11:15:00', 'Drew Evans', '610 Sample Street', 'Des Moines', 'IA', '50309', 'USA'),
  (1032, 8, '2026-11-18 14:15:00', 'Jamie Clark', '627 Sample Street', 'Oshkosh', 'WI', '54901', 'USA');

-- ORDER_ITEM: 50 rows
INSERT INTO `ORDER_ITEM` (`ORDER_ITEM_ID`, `ORDER_ID`, `LISTING_VARIANT_ID`, `SHIPMENT_ID`, `QUANTITY`, `PURCHASE_PRICE`) VALUES
  (3001, 1001, 409, 2001, 2, 30.0),
  (3002, 1001, 433, 2002, 2, 33.0),
  (3003, 1001, 407, 2001, 1, 16.0),
  (3004, 1002, 409, 2003, 1, 30.0),
  (3005, 1003, 419, 2004, 1, 15.0),
  (3006, 1004, 403, 2005, 1, 36.0),
  (3007, 1004, 419, 2006, 1, 15.0),
  (3008, 1005, 427, 2007, 1, 28.0),
  (3009, 1006, 433, 2009, 1, 33.0),
  (3010, 1006, 425, 2008, 2, 26.0),
  (3011, 1007, 407, 2010, 3, 16.0),
  (3012, 1007, 415, 2011, 1, 25.0),
  (3013, 1008, 433, 2012, 3, 33.0),
  (3014, 1009, 424, 2013, 1, 22.0),
  (3015, 1010, 409, 2014, 2, 30.0),
  (3016, 1010, 421, 2015, 3, 43.0),
  (3017, 1011, 427, 2017, 2, 28.0),
  (3018, 1011, 402, 2016, 1, 29.0),
  (3019, 1012, 407, 2018, 2, 16.0),
  (3020, 1013, 421, 2019, 1, 43.0),
  (3021, 1013, 419, 2019, 2, 15.0),
  (3022, 1014, 421, 2020, 3, 43.0),
  (3023, 1015, 403, 2021, 1, 36.0),
  (3024, 1016, 403, 2022, 1, 36.0),
  (3025, 1016, 409, 2023, 1, 30.0),
  (3026, 1016, 433, 2024, 2, 33.0),
  (3027, 1017, 407, 2025, 1, 18.0),
  (3028, 1018, 413, 2026, 1, 21.0),
  (3029, 1019, 403, 2027, 1, 38.0),
  (3030, 1019, 428, 2028, 1, 35.0),
  (3031, 1020, 403, 2029, 1, 38.0),
  (3032, 1021, 403, 2030, 1, 38.0),
  (3033, 1021, 421, 2031, 1, 45.0),
  (3034, 1022, 409, 2032, 1, 32.0),
  (3035, 1022, 431, 2033, 1, 64.0),
  (3036, 1023, 419, 2034, 2, 17.0),
  (3037, 1024, 403, 2035, 1, 38.0),
  (3038, 1025, 407, 2037, 1, 18.0),
  (3039, 1025, 403, 2036, 2, 38.0),
  (3040, 1026, 427, 2038, 1, 30.0),
  (3041, 1026, 425, 2038, 1, 28.0),
  (3042, 1027, 415, 2039, 3, 27.0),
  (3043, 1028, 427, 2041, 1, 30.0),
  (3044, 1028, 421, 2040, 2, 45.0),
  (3045, 1029, 433, 2042, 1, 35.0),
  (3046, 1030, 403, 2043, 1, 38.0),
  (3047, 1031, 403, 2044, 2, 38.0),
  (3048, 1031, 409, 2045, 1, 32.0),
  (3049, 1031, 431, 2046, 3, 64.0),
  (3050, 1032, 403, NULL, 1, 38.0);

-- REVIEW: 31 rows
INSERT INTO `REVIEW` (`REVIEW_ID`, `ORDER_ITEM_ID`, `STAR_RATING`, `REVIEW_COMMENT`, `DATE_TIME_SUBMITTED`) VALUES
  (5001, 3001, 3, 'Product was nice, but delivery was later than expected.', '2026-09-11 12:30:00'),
  (5002, 3002, 5, 'Arrived as expected. Happy with this purchase.', '2026-09-10 12:30:00'),
  (5003, 3003, 2, 'Product was nice, but delivery was later than expected.', '2026-09-11 12:30:00'),
  (5004, 3005, 4, 'Arrived as expected. Happy with this purchase.', '2026-09-19 12:30:00'),
  (5005, 3006, 2, 'Product was nice, but delivery was later than expected.', '2026-09-27 12:30:00'),
  (5006, 3007, 3, 'Product was nice, but delivery was later than expected.', '2026-09-23 12:30:00'),
  (5007, 3009, 5, 'Arrived as expected. Happy with this purchase.', '2026-10-01 12:30:00'),
  (5008, 3010, 5, 'Arrived early and matched the listing description.', '2026-09-30 12:30:00'),
  (5009, 3011, 3, 'Product was nice, but delivery was later than expected.', '2026-10-04 12:30:00'),
  (5010, 3013, 3, 'Product was nice, but delivery was later than expected.', '2026-10-09 12:30:00'),
  (5011, 3014, 3, 'Product was nice, but delivery was later than expected.', '2026-10-10 12:30:00'),
  (5012, 3015, 4, 'Arrived as expected. Happy with this purchase.', '2026-10-11 12:30:00'),
  (5013, 3017, 5, 'Arrived early and matched the listing description.', '2026-10-13 12:30:00'),
  (5014, 3018, 5, 'Arrived as expected. Happy with this purchase.', '2026-10-14 12:30:00'),
  (5015, 3019, 3, 'Product was nice, but delivery was later than expected.', '2026-10-22 12:30:00'),
  (5016, 3021, 5, 'Arrived as expected. Happy with this purchase.', '2026-10-19 12:30:00'),
  (5017, 3022, 3, 'Product was nice, but delivery was later than expected.', '2026-10-25 12:30:00'),
  (5018, 3023, 5, 'Arrived early and matched the listing description.', '2026-10-26 12:30:00'),
  (5019, 3025, 3, 'Product was nice, but delivery was later than expected.', '2026-10-29 12:30:00'),
  (5020, 3026, 5, 'Arrived as expected. Happy with this purchase.', '2026-10-28 12:30:00'),
  (5021, 3027, 2, 'Product was nice, but delivery was later than expected.', '2026-11-02 12:30:00'),
  (5022, 3029, 3, 'Product was nice, but delivery was later than expected.', '2026-11-07 12:30:00'),
  (5023, 3030, 2, 'Product was nice, but delivery was later than expected.', '2026-11-05 12:30:00'),
  (5024, 3031, 5, 'Arrived early and matched the listing description.', '2026-11-05 12:30:00'),
  (5025, 3033, 2, 'Product was nice, but delivery was later than expected.', '2026-11-13 12:30:00'),
  (5026, 3034, 3, 'Product was nice, but delivery was later than expected.', '2026-11-12 12:30:00'),
  (5027, 3035, 3, 'Product was nice, but delivery was later than expected.', '2026-11-10 12:30:00'),
  (5028, 3037, 3, 'Product was nice, but delivery was later than expected.', '2026-11-20 12:30:00'),
  (5029, 3038, 5, 'Arrived as expected. Happy with this purchase.', '2026-11-14 12:30:00'),
  (5030, 3039, 5, 'Arrived early and matched the listing description.', '2026-11-13 12:30:00'),
  (5031, 3041, 5, 'Arrived early and matched the listing description.', '2026-11-17 12:30:00');


-- Check record counts (after import):
SELECT 'SELLER' AS TABLE_NAME, COUNT(*) AS ROWS_COUNT FROM SELLER
UNION ALL SELECT 'SHOP', COUNT(*) FROM SHOP
UNION ALL SELECT 'LISTING', COUNT(*) FROM LISTING
UNION ALL SELECT 'LISTING_VARIANT', COUNT(*) FROM LISTING_VARIANT
UNION ALL SELECT 'CATEGORY', COUNT(*) FROM CATEGORY
UNION ALL SELECT 'CUSTOMER', COUNT(*) FROM CUSTOMER
UNION ALL SELECT 'ORDER', COUNT(*) FROM `ORDER`
UNION ALL SELECT 'ORDER_ITEM', COUNT(*) FROM ORDER_ITEM
UNION ALL SELECT 'SHIPMENT', COUNT(*) FROM SHIPMENT
UNION ALL SELECT 'CARRIER', COUNT(*) FROM CARRIER
UNION ALL SELECT 'REVIEW', COUNT(*) FROM REVIEW;
