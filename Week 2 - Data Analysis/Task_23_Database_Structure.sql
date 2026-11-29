USE retail_sales;

-- CUSTOMERS TABLE
CREATE TABLE `customers` (
   `customer_id` int NOT NULL AUTO_INCREMENT,
   `customer_name` varchar(100) NOT NULL,
   `email` varchar(100) DEFAULT NULL,
   `city` varchar(50) DEFAULT NULL,
   `phone` varchar(20) DEFAULT NULL,
   PRIMARY KEY (`customer_id`)
);

-- PRODUCTS TABLE
CREATE TABLE `products` (
   `product_id` int NOT NULL AUTO_INCREMENT,
   `product_name` varchar(100) NOT NULL,
   `category` varchar(50) DEFAULT NULL,
   `price` decimal(10,2) DEFAULT NULL,
   `stock` int DEFAULT NULL,
   PRIMARY KEY (`product_id`)
);

-- ORDERS TABLE
CREATE TABLE `orders` (
   `order_id` int NOT NULL AUTO_INCREMENT,
   `customer_id` int DEFAULT NULL,
   `product_id` int DEFAULT NULL,
   `order_date` date DEFAULT NULL,
   `quantity` int DEFAULT NULL,
   `total_amount` decimal(10,2) DEFAULT NULL,
   PRIMARY KEY (`order_id`),
   KEY `customer_id` (`customer_id`),
   KEY `product_id` (`product_id`),
   CONSTRAINT `orders_ibfk_1`
      FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
   CONSTRAINT `orders_ibfk_2`
      FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
);