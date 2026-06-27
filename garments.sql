-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 22, 2026 at 01:24 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `garments`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_login`
--

CREATE TABLE `admin_login` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_login`
--

INSERT INTO `admin_login` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin123'),
(2, 'admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `bulk_orders`
--

CREATE TABLE `bulk_orders` (
  `id` int(11) NOT NULL,
  `wholesaler_username` varchar(50) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `total_amount` double DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `order_status` varchar(50) DEFAULT 'Pending',
  `order_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bulk_orders`
--

INSERT INTO `bulk_orders` (`id`, `wholesaler_username`, `product_name`, `quantity`, `total_amount`, `address`, `payment_method`, `order_status`, `order_date`) VALUES
(1, 'rajtextiles', 'Casual Shirt', 20, 15980, 'salem', 'Cash on Delivery', 'Shipped', '2026-06-12 10:37:59'),
(2, 'a2z@gmail.com', 't-shirt', 10, 4990, 'No.20, Anna Road, Salem, Tamil Nadu - 636001', 'Cash on Delivery', 'Pending', '2026-06-18 15:37:26'),
(3, 'a2z@gmail.com', 't-shirt', 30, 14970, 'No.20, Anna Road, Salem, Tamil Nadu - 636001', 'Cash on Delivery', 'Pending', '2026-06-19 08:01:04'),
(4, 'a2z@gmail.com', 't-shirt', 30, 14970, 'No.20, Anna Road, Salem, Tamil Nadu - 636001', 'Cash on Delivery', 'Pending', '2026-06-19 08:03:27'),
(5, 'a2z@gmail.com', 't-shirt', 90, 44910, 'No.20, Anna Road, Salem, Tamil Nadu - 636001', 'Cash on Delivery', 'Pending', '2026-06-22 09:44:26');

-- --------------------------------------------------------

--
-- Table structure for table `bulk_products`
--

CREATE TABLE `bulk_products` (
  `id` int(11) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `min_quantity` int(11) DEFAULT 10,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bulk_products`
--

INSERT INTO `bulk_products` (`id`, `product_name`, `category`, `description`, `image`, `price`, `stock`, `min_quantity`, `created_at`) VALUES
(1, 't-shirt', 'Kids', 'pure cotton', 'img/kids-tshirt.jpg', 599, 50, 30, '2026-06-19 07:09:14'),
(2, 'formal shirt', 'Men', 'upland cotton shirt', 'img/mens.shirt.jpg', 499, 60, 40, '2026-06-19 16:38:38');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `total` double DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `username`, `product_name`, `price`, `quantity`, `total`, `image`) VALUES
(28, 'varatharajpradeep00@gmail.com', 'Cotton kurthi', 750, 1, 750, 'img/1781340171594_women.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category_name`) VALUES
(1, 'mens'),
(2, 'womens'),
(3, 'kids');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `city` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `password` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `full_name`, `email`, `phone`, `city`, `address`, `password`, `created_at`) VALUES
(1, 'pradeep v', 'varatharajpradeep00@gmail.com', '9344825565', 'salem', '1/44 palaniyandaver kovil, keeripatty, salem, tamilnadu-636107', '01234', '2026-06-10 17:24:25'),
(3, 'Harish', 'varatharajpradeep341@gmail.com', '9344825565', 'trichy', 'harish bakery kannanur', '2468', '2026-06-15 10:43:54');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` int(11) NOT NULL,
  `offer_title` varchar(100) DEFAULT NULL,
  `discount` varchar(50) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `valid_till` date DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `offers`
--

INSERT INTO `offers` (`id`, `offer_title`, `discount`, `category`, `valid_till`, `description`) VALUES
(1, 'Summer Sale', '50% OFF', 'Men', '2026-06-14', 'Get 50% discount on all Men\'s Wear products.'),
(2, 'Festival Special', '30% OFF', 'Women', '2026-06-16', 'Special festival 30% offer on Women\'s collection.'),
(4, 'Monthly Special', '20% OFF', 'All Categories', '2026-12-07', 'Monthly Special 30% offer on All Categories.');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` varchar(100) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `total_amount` double DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `order_status` varchar(50) DEFAULT 'Pending',
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `product_name` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `full_name`, `phone`, `address`, `total_amount`, `payment_method`, `order_status`, `order_date`, `product_name`, `quantity`) VALUES
(1, 'varatharajpradeep00@gmail.com', 'pradeep v', '9344825565', '1/44 palaniyandaver kovil, keeripatty, salem, tamilnadu-636107, salem - 637018', 799, 'COD', 'Pending', '2026-06-18 14:05:14', NULL, NULL),
(2, 'varatharajpradeep00@gmail.com', 'pradeep v', '9344825565', '1/44 palaniyandaver kovil, keeripatty, salem, tamilnadu-636107, salem - 637018', 499, 'COD', 'Pending', '2026-06-18 14:11:03', 't-shirt', 1),
(3, 'varatharajpradeep00@gmail.com', 'pradeep v', '9344825565', '1/44 palaniyandaver kovil, keeripatty, salem, tamilnadu-636107, salem - 637018', 799, 'UPI', 'Pending', '2026-06-22 09:03:26', 'Casual Shirt', 1),
(4, 'varatharajpradeep00@gmail.com', 'pradeep v', '9344825565', '1/44 palaniyandaver kovil, keeripatty, salem, tamilnadu-636107, salem - null', 750, 'COD', 'Pending', '2026-06-22 09:27:54', 'Cotton kurthi', 1);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_name`, `category`, `price`, `stock`, `image`, `description`) VALUES
(2, 'Casual Shirt', 'Men', 799, 35, 'img/mens.shirt.jpg', 'Casual Cotton Shirt'),
(3, 'Casual Shirt', 'Men', 799, 20, 'img/mens.tshirt.jpg', 'Cotton shirt'),
(4, 't-shirt', 'Kids', 499, 30, 'img/kids-tshirt.jpg', 'Cotton jercy'),
(5, 'Cotton kurthi', 'Men', 750, 20, 'img/1781340171594_women.jpg', 'pure cotton kurthi');

-- --------------------------------------------------------

--
-- Table structure for table `wholesaler_cart`
--

CREATE TABLE `wholesaler_cart` (
  `id` int(11) NOT NULL,
  `wholesaler_email` varchar(100) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `total` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wholesaler_cart`
--

INSERT INTO `wholesaler_cart` (`id`, `wholesaler_email`, `product_name`, `price`, `image`, `quantity`, `total`) VALUES
(3, 'a2z@gmail.com', 't-shirt', 599, 'img/kids-tshirt.jpg', 90, 53910),
(4, 'a2z@gmail.com', 'formal shirt', 499, 'img/mens.shirt.jpg', 40, 19960);

-- --------------------------------------------------------

--
-- Table structure for table `wholesaler_register`
--

CREATE TABLE `wholesaler_register` (
  `id` int(11) NOT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `owner_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `gst_number` varchar(50) DEFAULT NULL,
  `business_type` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `proof_file` varchar(255) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wholesaler_register`
--

INSERT INTO `wholesaler_register` (`id`, `company_name`, `owner_name`, `email`, `phone`, `gst_number`, `business_type`, `address`, `proof_file`, `password`, `status`) VALUES
(2, 'A2Z Textiles', 'Kumar', 'a2z@gmail.com', '9344825665', '33ABCDE1234G1Z6', 'Textile Distributor', 'No.20, Anna Road, Salem, Tamil Nadu - 636001', 'admin-bg.jpg', '12345', 'Approved');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_login`
--
ALTER TABLE `admin_login`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bulk_orders`
--
ALTER TABLE `bulk_orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bulk_products`
--
ALTER TABLE `bulk_products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wholesaler_cart`
--
ALTER TABLE `wholesaler_cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wholesaler_register`
--
ALTER TABLE `wholesaler_register`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_login`
--
ALTER TABLE `admin_login`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `bulk_orders`
--
ALTER TABLE `bulk_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bulk_products`
--
ALTER TABLE `bulk_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `wholesaler_cart`
--
ALTER TABLE `wholesaler_cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wholesaler_register`
--
ALTER TABLE `wholesaler_register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
