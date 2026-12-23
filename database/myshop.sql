-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 07:49 AM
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
-- Database: `myshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Apple', 'apple', 'Thương hiệu công nghệ hàng đầu từ Mỹ với các dòng iPhone, MacBook, iPad.', 'brands/apple.png', 1, '2026-12-23 13:41:28', '2026-12-23 13:41:28'),
(2, 'Samsung', 'samsung', 'Tập đoàn điện tử đa quốc gia đến từ Hàn Quốc.', 'brands/samsung.png', 1, '2026-12-23 13:41:28', '2026-12-23 13:41:28'),
(3, 'Sony', 'sony', 'Thương hiệu điện tử, âm thanh và thiết bị giải trí nổi tiếng của Nhật Bản.', 'brands/sony.png', 1, '2026-12-23 13:41:28', '2026-12-23 13:41:28'),
(4, 'Dell', 'dell', 'Hãng sản xuất máy tính xách tay và thiết bị văn phòng bền bỉ.', 'brands/dell.png', 1, '2026-12-23 13:41:28', '2026-12-23 13:41:28'),
(5, 'Logitech', 'logitech', 'Thương hiệu phụ kiện máy tính, chuột, bàn phím và thiết bị ngoại vi.', 'brands/logitech.png', 1, '2026-12-23 13:41:28', '2026-12-23 13:41:28');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Điện thoại', 'dien-thoai', 'Các dòng điện thoại thông minh chính hãng mới nhất.', 'categories/dien-thoai.jpg', 1, '2026-12-23 13:42:01', '2026-12-23 13:42:01'),
(2, 'Laptop', 'laptop', 'Máy tính xách tay văn phòng, đồ họa và gaming.', 'categories/laptop.jpg', 1, '2026-12-23 13:42:01', '2026-12-23 13:42:01'),
(3, 'Máy tính bảng', 'may-tinh-bang', 'Tablet phục vụ học tập, làm việc và giải trí.', 'categories/may-tinh-bang.jpg', 1, '2026-12-23 13:42:01', '2026-12-23 13:42:01'),
(4, 'Âm thanh', 'am-thanh', 'Tai nghe không dây, loa Bluetooth và thiết bị âm thanh.', 'categories/am-thanh.jpg', 1, '2026-12-23 13:42:01', '2026-12-23 13:42:01'),
(5, 'Phụ kiện', 'phu-kien', 'Chuột, bàn phím, sạc dự phòng và phụ kiện công nghệ.', 'categories/phu-kien.jpg', 1, '2026-12-23 13:42:01', '2026-12-23 13:42:01');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_featured` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `sku`, `name`, `slug`, `price`, `sale_price`, `quantity`, `image`, `description`, `is_featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'IP16PM-256', 'iPhone 16 Pro Max 256GB', 'iphone-16-pro-max-256gb', 34990000.00, 32990000.00, 50, 'products/ip16pm.jpg', 'Điện thoại flagship mới nhất của Apple với chip A18 Pro và khung viền Titan.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(2, 1, 1, 'IP15-128', 'iPhone 15 128GB', 'iphone-15-128gb', 22990000.00, 19990000.00, 40, 'products/ip15.jpg', 'Thiết kế Dynamic Island hiện đại, camera chính 48MP sắc nét.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(3, 1, 2, 'SS-S24U', 'Samsung Galaxy S24 Ultra 256GB', 'samsung-galaxy-s24-ultra-256gb', 33990000.00, 29990000.00, 35, 'products/s24u.jpg', 'Tích hợp Galaxy AI quyền năng, bút S-Pen và camera zoom quang học 5x.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(4, 1, 2, 'SS-A55', 'Samsung Galaxy A55 5G 128GB', 'samsung-galaxy-a55-5g-128gb', 9990000.00, NULL, 60, 'products/a55.jpg', 'Smartphone tầm trung khung kim loại sang trọng, màn hình Super AMOLED 120Hz.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(5, 1, 3, 'SN-XP1V', 'Sony Xperia 1 V 256GB', 'sony-xperia-1-v-256gb', 29990000.00, 27500000.00, 15, 'products/xperia1v.jpg', 'Cảm biến camera Exmor T thế hệ mới dành cho người đam mê nhiếp ảnh.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(6, 2, 1, 'MB-AIRM3', 'MacBook Air M3 13 inch 8GB/256GB', 'macbook-air-m3-13-inch', 27990000.00, 26490000.00, 30, 'products/mba-m3.jpg', 'Mỏng nhẹ vượt trội, hiệu năng mạnh mẽ với chip Apple M3, pin lên đến 18 giờ.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(7, 2, 1, 'MB-PROM3', 'MacBook Pro 14 inch M3 Pro 18GB/512GB', 'macbook-pro-14-m3-pro', 49990000.00, NULL, 20, 'products/mbp-m3.jpg', 'Màn hình Liquid Retina XDR siêu sáng, chuyên trị tác vụ đồ họa và lập trình.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(8, 2, 4, 'DL-XPS13', 'Dell XPS 13 9340 Core Ultra 7', 'dell-xps-13-9340', 42990000.00, 39990000.00, 18, 'products/dell-xps13.jpg', 'Ultrabook doanh nhân cao cấp với viền màn hình InfinityEdge siêu mỏng.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(9, 2, 4, 'DL-INS15', 'Dell Inspiron 15 3530 Core i5', 'dell-inspiron-15-3530', 16490000.00, 15290000.00, 45, 'products/dell-ins15.jpg', 'Laptop học tập và văn phòng ổn định, màn hình lớn 15.6 inch Full HD.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(10, 2, 2, 'SS-GB4P', 'Samsung Galaxy Book4 Pro 14', 'samsung-galaxy-book4-pro-14', 35990000.00, NULL, 12, 'products/gb4-pro.jpg', 'Màn hình cảm ứng Dynamic AMOLED 2X chống chói, kết nối mượt mà hệ sinh thái Galaxy.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(11, 3, 1, 'IPAD-PRO11', 'iPad Pro M4 11 inch WiFi 256GB', 'ipad-pro-m4-11-inch', 28990000.00, 27490000.00, 25, 'products/ipad-pro-m4.jpg', 'Màn hình Tandem OLED hai lớp siêu mỏng, hiệu năng chip M4 dẫn đầu.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(12, 3, 1, 'IPAD-GEN10', 'iPad Gen 10 10.9 inch WiFi 64GB', 'ipad-gen-10-64gb', 9990000.00, 9290000.00, 55, 'products/ipad-gen10.jpg', 'Lựa chọn tối ưu cho học sinh, sinh viên với thiết kế trẻ trung nhiều màu sắc.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(13, 3, 2, 'SS-TABS9', 'Samsung Galaxy Tab S9 WiFi 128GB', 'samsung-galaxy-tab-s9', 19990000.00, 16990000.00, 22, 'products/tab-s9.jpg', 'Máy tính bảng kháng nước chuẩn IP68 đầu tiên, kèm sẵn bút S-Pen trong hộp.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(14, 4, 3, 'SN-XM5', 'Tai nghe chống ồn Sony WH-1000XM5', 'tai-nghe-sony-wh-1000xm5', 7990000.00, 6490000.00, 40, 'products/sony-xm5.jpg', 'Chống ồn chủ động hàng đầu thị trường với 8 micro và 2 bộ xử lý âm thanh.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(15, 4, 1, 'AP-PRO2', 'Apple AirPods Pro 2 USB-C', 'apple-airpods-pro-2-usb-c', 6190000.00, 5490000.00, 70, 'products/airpods-pro2.jpg', 'Chip H2 nâng cấp khả năng khử tiếng ồn gấp 2 lần, hộp sạc chuẩn USB-C.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(16, 4, 3, 'SN-SRSXB100', 'Loa Bluetooth Sony SRS-XB100', 'loa-bluetooth-sony-srs-xb100', 1290000.00, NULL, 80, 'products/sony-xb100.jpg', 'Loa di động nhỏ gọn, âm bass mạnh mẽ, chống nước bụi IP67.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(17, 5, 5, 'LG-MX3S', 'Chuột không dây Logitech MX Master 3S', 'chuot-logitech-mx-master-3s', 2490000.00, 2190000.00, 45, 'products/mx-master-3s.jpg', 'Chuột công thái học cao cấp, cảm biến 8000 DPI hoạt động trên cả mặt kính.', 1, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(18, 5, 5, 'LG-MXKEYS', 'Bàn phím cơ Logitech MX Mechanical Mini', 'ban-phim-logitech-mx-mechanical-mini', 3290000.00, NULL, 30, 'products/mx-mech-mini.jpg', 'Bàn phím cơ không dây kích thước gọn nhẹ, đèn nền thông minh tự điều chỉnh.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(19, 5, 5, 'LG-GPROX', 'Chuột Gaming Logitech G Pro X Superlight 2', 'chuot-logitech-g-pro-x-superlight-2', 3590000.00, 3190000.00, 28, 'products/gprox-2.jpg', 'Trọng lượng siêu nhẹ chỉ 60g, switch quang học Lightforce dành cho game thủ.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16'),
(20, 5, 1, 'AP-PENCILP', 'Bút cảm ứng Apple Pencil Pro', 'apple-pencil-pro', 3490000.00, NULL, 35, 'products/apple-pencil-pro.jpg', 'Hỗ trợ cử chỉ bóp, xoay thân bút và phản hồi xúc giác cho iPad Pro M4.', 0, 1, '2026-12-23 13:42:16', '2026-12-23 13:42:16');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password_hash`, `phone`, `address`, `avatar`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Nguyễn Quản Trị', 'admin', 'admin@techstore.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0901234567', '123 Nguyễn Huệ, Quận 1, TP. Hồ Chí Minh', ' ', 'admin', 1, '2026-12-23 13:44:37', '2026-12-23 13:44:37'),
(2, 'Trần Nhân Viên', 'staff', 'staff@techstore.vn', '$2y$10$TKh8H1.PfQx37YgCzwiKb.KjNyWgaHb9cbcoQgdIVFlYg7B77UdFm', '0912345678', '456 Lê Lợi, Quận 1, TP. Hồ Chí Minh', ' ', 'staff', 1, '2026-12-23 13:44:37', '2026-12-23 13:44:37'),
(3, 'Lê Khách Hàng', 'customer', 'customer@gmail.com', '$2y$10$e0MYzXyjpJS7Pd0RVvHwHeF4x1k1J5yQ9G8Z7X6C5V4B3N2M1L0K9', '0987654321', '789 Võ Văn Ngân, TP. Thủ Đức, TP. Hồ Chí Minh', ' ', 'customer', 1, '2026-12-23 13:44:37', '2026-12-23 13:44:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
