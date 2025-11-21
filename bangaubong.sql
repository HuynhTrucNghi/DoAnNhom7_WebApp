-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 19, 2025 at 03:22 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bangaubong`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL COMMENT 'Mã danh mục',
  `name` varchar(255) NOT NULL COMMENT 'Tên danh mục'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Gấu Bông Nhân Vật'),
(2, 'Gấu Bông Động Vật'),
(3, 'Gấu Bông Hoạt Hình');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL COMMENT 'Mã đơn hàng',
  `user_id` int(11) DEFAULT NULL COMMENT 'Mã người dùng (tham chiếu đến users.id)',
  `customer_name` varchar(255) NOT NULL COMMENT 'Tên người nhận',
  `phone` varchar(20) NOT NULL COMMENT 'Số điện thoại',
  `address` varchar(500) NOT NULL COMMENT 'Địa chỉ chi tiết',
  `payment_method` varchar(50) NOT NULL DEFAULT 'COD',
  `total_price` decimal(10,2) NOT NULL COMMENT 'Tổng tiền đơn hàng',
  `order_date` datetime NOT NULL COMMENT 'Ngày đặt hàng',
  `status` varchar(50) NOT NULL DEFAULT 'Pending' COMMENT 'Trạng thái đơn hàng'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `customer_name`, `phone`, `address`, `payment_method`, `total_price`, `order_date`, `status`) VALUES
(1, NULL, 'Huỳnh Nghi', '0933447972', '10/34, Khu Phố 5', 'COD', 690000.00, '2025-11-19 15:35:03', 'Pending'),
(2, NULL, 'Huỳnh Nghi', '0933447972', '10/34, Khu Phố 5', 'COD', 230000.00, '2025-11-19 15:39:08', 'Pending'),
(3, NULL, 'Huỳnh Nghi', '0933447972', '10/34, Khu Phố 5', 'COD', 230000.00, '2025-11-19 15:42:55', 'Pending'),
(4, NULL, 'Huỳnh Nghi', '0933447972', '10/34, Khu Phố 5', 'COD', 230000.00, '2025-11-19 15:50:35', 'Pending'),
(5, NULL, 'Huỳnh Nghi', '0933447972', '10/34, Khu Phố 5', 'COD', 230000.00, '2025-11-19 15:50:47', 'Shipping'),
(6, 8, 'Lê Phạm Kim Ngân', '0955773256', '10/34, Khu Phố 5', 'COD', 230000.00, '2025-11-19 20:33:43', 'Pending'),
(7, 8, 'Lê Phạm Kim Ngân', '0955773256', '10/34, Khu Phố 5', 'COD', 610000.00, '2025-11-19 20:37:10', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL COMMENT 'Mã chi tiết mục hàng',
  `order_id` int(11) NOT NULL COMMENT 'Mã đơn hàng (tham chiếu đến orders.id)',
  `product_id` int(11) NOT NULL COMMENT 'Mã sản phẩm (tham chiếu đến products.id)',
  `quantity` int(11) NOT NULL COMMENT 'Số lượng',
  `price` decimal(10,2) NOT NULL COMMENT 'Giá sản phẩm tại thời điểm mua'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 6, 3, 230000.00),
(2, 2, 6, 1, 230000.00),
(3, 3, 6, 1, 230000.00),
(4, 4, 6, 1, 230000.00),
(5, 5, 6, 1, 230000.00),
(6, 6, 6, 1, 230000.00),
(7, 7, 6, 2, 230000.00),
(8, 7, 3, 1, 150000.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL COMMENT 'Mã sản phẩm',
  `category_id` int(11) NOT NULL COMMENT 'Danh mục sản phẩm',
  `name` varchar(255) NOT NULL COMMENT 'Tên sản phẩm',
  `description` text DEFAULT NULL COMMENT 'Mô tả chi tiết',
  `price` decimal(10,2) NOT NULL COMMENT 'Giá sản phẩm',
  `stock` int(11) NOT NULL DEFAULT 0 COMMENT 'Số lượng tồn kho',
  `image` varchar(255) DEFAULT NULL COMMENT 'Tên file ảnh (1.jpg, 2.jpg, ...)',
  `size` varchar(50) DEFAULT NULL COMMENT 'Kích thước'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `size`) VALUES
(1, 1, 'Gấu bông Lotso đeo hoa', 'Gấu dâu tây thơm phức, siêu đáng yêu', 425000.00, 50, '1.jpg', '45 cm'),
(2, 1, 'Stitch xanh đáng yêu', 'Nhân vật hoạt hình nổi tiếng, rất mềm mại', 320000.00, 35, '2.jpg', '30 cm'),
(3, 2, 'Gấu bông hải ly Loopy', 'Hải ly Loopy mặt dễ thương', 150000.00, 80, '3.jpg', '25 cm'),
(4, 2, 'Khủng long bông xanh', 'Khủng long thân thiện, kích thước lớn', 200000.00, 45, '4.jpg', '45 cm'),
(5, 2, 'Mèo hoàng thượng mặt quạo', 'Mèo béo ú mặt lạnh lùng', 390000.00, 60, '5.jpg', '35 cm'),
(6, 2, 'Chó pug', 'Chú chó mặt xệ buồn cười', 230000.00, 70, '6.jpg', '30 cm'),
(7, 2, 'Gấu Bông Capybara', 'Gấu Bông Capybara Chuột Lang Nước Rút Mũi', 600000.00, 5, '7.jpg', '45 cm');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL COMMENT 'Mã người dùng',
  `full_name` varchar(255) DEFAULT NULL,
  `username` varchar(255) NOT NULL COMMENT 'Tên đăng nhập/Họ tên',
  `password` varchar(255) NOT NULL COMMENT 'Mật khẩu (KHÔNG MÃ HÓA)',
  `email` varchar(255) DEFAULT NULL COMMENT 'Email',
  `phone_number` varchar(20) DEFAULT NULL,
  `birthday` date DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1: Admin, 0: Khách hàng'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `username`, `password`, `email`, `phone_number`, `birthday`, `is_admin`) VALUES
(2, NULL, 'Minh Thy', '123', 'admin2@example.com', NULL, NULL, 1),
(3, NULL, 'Kim Ngân', '123', 'admin3@example.com', NULL, NULL, 1),
(4, NULL, 'Trúc Nghi', '123', 'admin4@example.com', NULL, NULL, 1),
(5, NULL, 'Khách Hàng A', '456', 'khach@example.com', NULL, NULL, 0),
(6, NULL, 'Hải Lam', '123', 'admin@example.com', NULL, NULL, 1),
(8, 'Lê Phạm Kim Ngân', 'Ngân Lê', '$2y$10$tv25XBypAhRCrhrqdB4W6OfpvVaAU89SqGiKJfgLHgFKsVp2uIVG6', 'khachhang1@example.com', '0955773256', '2015-02-03', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_orders_user` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_item_order` (`order_id`),
  ADD KEY `fk_item_product` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_product_category` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username_unique` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Mã danh mục', AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Mã đơn hàng', AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Mã chi tiết mục hàng', AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Mã sản phẩm', AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Mã người dùng', AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_item_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
