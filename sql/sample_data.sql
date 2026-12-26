USE bus_ticket;
SET FOREIGN_KEY_CHECKS=0;

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

/*!40000 ALTER TABLE `route` DISABLE KEYS */;
INSERT INTO `route` (`route_id`, `start_location`, `end_location`, `distance`) VALUES (1,'Sylhet','Dhaka',300.00),(2,'Dhaka','Rangpur',250.00),(3,'Gaibandha','Dhaka',200.00),(4,'Dhaka','Rajshahi',130.00);
/*!40000 ALTER TABLE `route` ENABLE KEYS */;

/*!40000 ALTER TABLE `bus` DISABLE KEYS */;
INSERT INTO `bus` (`bus_id`, `bus_number`, `capacity`, `model`, `status`) VALUES (1,'BUS-001',40,'Volvo','Active'),(2,'BUS-002',35,'Mercedes','Active'),(3,'BUS-003',50,'Scania','Inactive');
/*!40000 ALTER TABLE `bus` ENABLE KEYS */;

/*!40000 ALTER TABLE `schedule` DISABLE KEYS */;
INSERT INTO `schedule` (`schedule_id`, `route_id`, `bus_id`, `driver_id`, `departure_time`, `arrival_time`, `status`) VALUES (1,1,1,1,'2024-12-10 08:00:00','2024-12-10 12:00:00','On-Time'),(2,2,2,2,'2024-12-10 14:00:00','2024-12-10 18:00:00','Delayed'),(3,3,3,3,'2024-12-11 08:00:00','2024-12-11 16:00:00','Cancelled');
/*!40000 ALTER TABLE `schedule` ENABLE KEYS */;

/*!40000 ALTER TABLE `seat` DISABLE KEYS */;
INSERT INTO `seat` (`seat_id`, `bus_id`, `seat_number`, `is_available`) VALUES (1,1,'1A',1),(2,1,'1B',1),(3,1,'1C',1),(4,1,'1D',1),(5,1,'2A',1),(6,1,'2B',1),(7,1,'2C',1),(8,1,'2D',1),(9,1,'3A',1),(10,1,'3B',1),(11,1,'3C',1),(12,1,'3D',1),(13,1,'4A',1),(14,1,'4B',1),(15,1,'4C',1),(16,1,'4D',1),(17,1,'5A',1),(18,1,'5B',1),(19,1,'5C',1),(20,1,'5D',1),(21,1,'6A',1),(22,1,'6B',1),(23,1,'6C',1),(24,1,'6D',1),(25,1,'7A',1),(26,1,'7B',1),(27,1,'7C',1),(28,1,'7D',1),(29,1,'8A',1),(30,1,'8B',1),(31,1,'8C',1),(32,1,'8D',1),(33,1,'9A',1),(34,1,'9B',1),(35,2,'1A',1),(36,2,'1B',1),(37,2,'1C',1),(38,2,'1D',1),(39,2,'2A',1),(40,2,'2B',1),(41,2,'2C',1),(42,2,'2D',1),(43,2,'3A',1),(44,2,'3B',1),(45,2,'3C',1),(46,2,'3D',1),(47,2,'4A',1),(48,2,'4B',1),(49,2,'4C',1),(50,2,'4D',1),(51,2,'5A',1),(52,2,'5B',1),(53,2,'5C',1),(54,2,'5D',1),(55,2,'6A',1),(56,2,'6B',1),(57,2,'6C',1),(58,2,'6D',1),(59,2,'7A',1),(60,2,'7B',1),(61,2,'7C',1),(62,2,'7D',1),(63,2,'8A',1),(64,2,'8B',1),(65,2,'8C',1),(66,2,'8D',1),(67,2,'9A',1),(68,2,'9B',1),(69,3,'1A',1),(70,3,'1B',1),(71,3,'1C',1),(72,3,'1D',1),(73,3,'2A',1),(74,3,'2B',1),(75,3,'2C',1),(76,3,'2D',1),(77,3,'3A',1),(78,3,'3B',1),(79,3,'3C',1),(80,3,'3D',1),(81,3,'4A',1),(82,3,'4B',1),(83,3,'4C',1),(84,3,'4D',1),(85,3,'5A',1),(86,3,'5B',1),(87,3,'5C',1),(88,3,'5D',1),(89,3,'6A',1),(90,3,'6B',1),(91,3,'6C',1),(92,3,'6D',1),(93,3,'7A',1),(94,3,'7B',1),(95,3,'7C',1),(96,3,'7D',1),(97,3,'8A',1),(98,3,'8B',1),(99,3,'8C',1),(100,3,'8D',1),(101,3,'9A',1),(102,3,'9B',1);
/*!40000 ALTER TABLE `seat` ENABLE KEYS */;

/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` (`service_id`, `bus_id`, `service_type`, `service_date`, `description`, `cost`) VALUES (1,1,'Oil Change','2024-12-01','Regular maintenance',1000.00),(2,2,'Tire Change','2024-12-05','Replaced front tires',20000.00),(3,3,'Engine Check','2024-12-03','Engine inspection and cleaning',1500.00);
/*!40000 ALTER TABLE `service` ENABLE KEYS */;

/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` (`booking_id`, `schedule_id`, `booking_date`, `status`) VALUES (1,1,'2024-12-01','Confirmed'),(2,2,'2024-12-02','Pending'),(3,3,'2024-12-03','Cancelled');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;

/*!40000 ALTER TABLE `ticket` DISABLE KEYS */;
INSERT INTO `ticket` (`ticket_id`, `booking_id`, `seat_id`, `price`, `issued_date`) VALUES (1,1,1,50.00,'2024-12-01'),(2,2,2,75.50,'2024-12-02'),(3,3,3,100.00,'2024-12-03');
/*!40000 ALTER TABLE `ticket` ENABLE KEYS */;

/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` (`payment_id`, `booking_id`, `amount`, `payment_date`, `payment_method`, `status`) VALUES (1,1,50.00,'2024-12-01','Online','Paid'),(2,2,75.50,'2024-12-02','Cash','Pending'),(3,3,100.00,'2024-12-03','Card','Failed');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;

/*!40000 ALTER TABLE `user_booking` DISABLE KEYS */;
INSERT INTO `user_booking` (`user_id`, `booking_id`) VALUES (1,1),(2,2),(3,3);
/*!40000 ALTER TABLE `user_booking` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


-- People below are made-up demo records, not real users.
INSERT INTO `user` (`user_id`,`name`,`email`,`phone`,`user_type`,`created_at`,`enable`) VALUES
(1,'Demo Customer One','customer1@example.com','00000000001','Customer','2024-12-01 10:00:00',1),
(2,'Demo Customer Two','customer2@example.com','00000000002','Customer','2024-12-01 10:05:00',1),
(3,'Demo Customer Three','customer3@example.com','00000000003','Customer','2024-12-01 10:10:00',1);
INSERT INTO `driver` (`driver_id`,`name`,`license_number`,`phone`,`address`) VALUES
(1,'Demo Driver One','DEMO-LIC-001','00000000011','Dhaka'),
(2,'Demo Driver Two','DEMO-LIC-002','00000000012','Sylhet'),
(3,'Demo Driver Three','DEMO-LIC-003','00000000013','Rangpur');
INSERT INTO `staff` (`staff_id`,`bus_id`,`name`,`role`,`phone`,`shift`) VALUES
(1,1,'Demo Staff One','Conductor','00000000021','Morning'),
(2,2,'Demo Staff Two','Conductor','00000000022','Evening'),
(3,3,'Demo Staff Three','Helper','00000000023','Morning');
INSERT INTO `feedback` (`feedback_id`,`user_id`,`route_id`,`rating`,`comments`,`feedback_date`) VALUES
(1,1,1,5,'Comfortable trip','2024-12-11'),
(2,2,2,3,'Bus was late','2024-12-11'),
(3,3,3,4,'Good service','2024-12-12');
SET FOREIGN_KEY_CHECKS=1;