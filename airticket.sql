-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	8.0.18


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema test
--

DROP DATABASE IF EXISTS airticket;
CREATE DATABASE airticket CHARSET utf8;
USE airticket;

--
-- Definition of table `client`
--

DROP TABLE IF EXISTS `client`;
CREATE TABLE `client` (
  `id` varchar(12) NOT NULL,
  `password` varchar(20) DEFAULT NULL,
  `name` varchar(12) DEFAULT NULL,
  `iden` varchar(12) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `client`
--

/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` (`id`,`password`,`name`,`iden`) VALUES 
 ('a','abc','abc321','visitor'),
 ('ab','ab','abc1234','manager'),
 ('b','abc','bac321','manager'),
 ('c','123','null2','visitor');
/*!40000 ALTER TABLE `client` ENABLE KEYS */;


--
-- Definition of table `flight`
--

DROP TABLE IF EXISTS `flight`;
CREATE TABLE `flight` (
  `flight_no` varchar(12) NOT NULL,
  `date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `start` varchar(12) DEFAULT NULL,
  `end` varchar(12) DEFAULT NULL,
  `price` int(10) DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  PRIMARY KEY (`flight_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `flight`
--

/*!40000 ALTER TABLE `flight` DISABLE KEYS */;
INSERT INTO `flight` (`flight_no`,`date`,`end_date`,`start_time`,`start`,`end`,`price`,`end_time`) VALUES
 ('df-02','2024-08-02','2024-08-03','08:30:00','广州','北京',160,'10:30:00'),
 ('df-04','2024-08-02','2024-08-03','09:00:00','广州','北京',110,'10:30:00'),
 ('df-05','2024-08-11','2024-08-12','11:30:00','北京','广州',120,'12:30:00'),
 ('df-06','2024-08-11','2024-08-12','12:00:00','北京','广州',120,'13:30:00'),
 ('df-12','2024-08-12','2024-08-14','10:30:00','北京','广州',120,'11:30:00'),
 ('df-14','2024-08-12','2024-08-14','14:00:00','北京','广州',120,'15:30:00');
/*!40000 ALTER TABLE `flight` ENABLE KEYS */;


--
-- Definition of table `seat`
--

DROP TABLE IF EXISTS `seat`;
CREATE TABLE `seat` (
  `flight_no` varchar(12) DEFAULT NULL,
  `seat_no` varchar(12) DEFAULT NULL,
  `seat` varchar(12) DEFAULT NULL,
  `status` varchar(12) DEFAULT NULL,
  `ticket_no` varchar(12) NOT NULL,
  PRIMARY KEY (`ticket_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `seat`
--

/*!40000 ALTER TABLE `seat` DISABLE KEYS */;
INSERT INTO `seat` (`flight_no`,`seat`,`status`,`ticket_no`,`seat_no`) VALUES
 ('df-02','1排A座','0','df-02-011','1a1'),
 ('df-02','1排B座','0','df-02-012','1b1'),
 ('df-02','1排C座','0','df-02-013','1c1'),
 ('df-02','1排D座','0','df-02-014','1d1'),
 ('df-02','1排E座','0','df-02-015','1e1'),
 ('df-02','2排A座','0','df-02-021','2a1'),
 ('df-02','2排B座','0','df-02-022','2b1'),
 ('df-02','2排C座','0','df-02-023','2c1'),
 ('df-02','2排D座','0','df-02-024','2d1'),
 ('df-02','2排E座','0','df-02-025','2e1'),
 ('df-02','3排A座','0','df-02-031','3a1'),
 ('df-02','3排B座','0','df-02-032','3b1'),
 ('df-02','3排C座','0','df-02-033','3c1'),
 ('df-02','3排D座','0','df-02-034','3d1'),
 ('df-02','3排E座','0','df-02-035','3e1'),
 ('df-04','1排A座','0','df-04-011','1a2'),
 ('df-04','1排B座','0','df-04-012','1b2'),
 ('df-04','1排C座','0','df-04-013','1c2'),
 ('df-04','1排D座','0','df-04-014','1d2'),
 ('df-04','1排E座','0','df-04-015','1e2'),
 ('df-04','2排A座','0','df-04-021','2a2'),
 ('df-04','2排B座','0','df-04-022','2b2'),
 ('df-04','2排C座','0','df-04-023','2c2'),
 ('df-04','2排D座','1','df-04-024','2d2'),
 ('df-04','2排E座','1','df-04-025','2e2'),
 ('df-04','3排A座','0','df-04-031','3a2'),
 ('df-04','3排B座','0','df-04-032','3b2'),
 ('df-04','3排C座','0','df-04-033','3c2'),
 ('df-04','3排D座','0','df-04-034','3d2'),
 ('df-04','3排E座','0','df-04-035','3e2'),
 ('df-05','1排A座','0','df-05-011','1a3'),
 ('df-05','1排B座','1','df-05-012','1b3'),
 ('df-05','1排C座','0','df-05-013','1c3'),
 ('df-05','1排D座','0','df-05-014','1d3'),
 ('df-05','1排E座','0','df-05-015','1e3'),
 ('df-05','2排A座','0','df-05-021','2a3'),
 ('df-05','2排B座','0','df-05-022','2b3'),
 ('df-05','2排C座','0','df-05-023','2c3'),
 ('df-05','2排D座','0','df-05-024','2d3'),
 ('df-05','2排E座','1','df-05-025','2e3'),
 ('df-05','3排A座','0','df-05-031','3a3'),
 ('df-05','3排B座','1','df-05-032','3b3'),
 ('df-05','3排C座','0','df-05-033','3c3'),
 ('df-05','3排D座','0','df-05-034','3d3'),
 ('df-05','3排E座','0','df-05-035','3e3'),
 ('df-06','1排A座','0','df-06-011','1a4'),
 ('df-06','1排B座','0','df-06-012','1b4'),
 ('df-06','1排C座','0','df-06-013','1c4'),
 ('df-06','1排D座','0','df-06-014','1d4'),
 ('df-06','1排E座','0','df-06-015','1e4'),
 ('df-06','2排A座','0','df-06-021','2a4'),
 ('df-06','2排B座','0','df-06-022','2b4'),
 ('df-06','2排C座','0','df-06-023','2c4'),
 ('df-06','2排D座','0','df-06-024','2d4'),
 ('df-06','2排E座','0','df-06-025','2e4'),
 ('df-06','3排A座','0','df-06-031','3a4'),
 ('df-06','3排B座','0','df-06-032','3b4'),
 ('df-06','3排C座','0','df-06-033','3c4'),
 ('df-06','3排D座','0','df-06-034','3d4'),
 ('df-06','3排E座','0','df-06-035','3e4'),
 ('df-12','1排A座','0','df-12-011','1a5'),
 ('df-12','1排B座','0','df-12-012','1b5'),
 ('df-12','1排C座','0','df-12-013','1c5'),
 ('df-12','1排D座','0','df-12-014','1d5'),
 ('df-12','1排E座','0','df-12-015','1e5'),
 ('df-12','2排A座','0','df-12-021','2a5'),
 ('df-12','2排B座','0','df-12-022','2b5'),
 ('df-12','2排C座','0','df-12-023','2c5'),
 ('df-12','2排D座','0','df-12-024','2d5'),
 ('df-12','2排E座','0','df-12-025','2e5'),
 ('df-12','3排A座','0','df-12-031','3a5'),
 ('df-12','3排B座','0','df-12-032','3b5'),
 ('df-12','3排C座','0','df-12-033','3c5'),
 ('df-12','3排D座','0','df-12-034','3d5'),
 ('df-12','3排E座','0','df-12-035','3e5'),
 ('df-14','1排A座','0','df-14-011','1a6'),
 ('df-14','1排B座','0','df-14-012','1b6'),
 ('df-14','1排C座','0','df-14-013','1c6'),
 ('df-14','1排D座','0','df-14-014','1d6'),
 ('df-14','1排E座','0','df-14-015','1e6'),
 ('df-14','2排A座','0','df-14-021','2a6'),
 ('df-14','2排B座','0','df-14-022','2b6'),
 ('df-14','2排C座','0','df-14-023','2c6'),
 ('df-14','2排D座','0','df-14-024','2d6'),
 ('df-14','2排E座','0','df-14-025','2e6'),
 ('df-14','3排A座','0','df-14-031','3a6'),
 ('df-14','3排B座','0','df-14-032','3b6'),
 ('df-14','3排C座','0','df-14-033','3c6'),
 ('df-14','3排D座','0','df-14-034','3d6'),
 ('df-14','3排E座','0','df-14-035','3e6');
/*!40000 ALTER TABLE `seat` ENABLE KEYS */;


--
-- Definition of table `ticket_manage`
--

DROP TABLE IF EXISTS `ticket_manage`;
CREATE TABLE `ticket_manage` (
  `ticket_no` varchar(12) NOT NULL,
  `name` varchar(12) DEFAULT NULL,
  `flight_no` varchar(12) DEFAULT NULL,
  `seat` varchar(12) DEFAULT NULL,
  `price` int(10) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `start` varchar(20) DEFAULT NULL,
  `end` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ticket_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `ticket_manage`
--

/*!40000 ALTER TABLE `ticket_manage` DISABLE KEYS */;
INSERT INTO `ticket_manage` (`ticket_no`,`name`,`flight_no`,`seat`,`price`,`date`,`start_time`,`end_time`,`start`,`end`) VALUES 
 ('df-05-023','a','df-05','2排C座',120,'2020-06-11','11:30:00','12:30:00','北京','广州'),
 ('df-05-025','c','df-05','2排E座',120,'2020-06-11','11:30:00','12:30:00','北京','广州'),
 ('df-05-032','a','df-05','3排B座',120,'2020-06-11','11:30:00','12:30:00','北京','广州');
/*!40000 ALTER TABLE `ticket_manage` ENABLE KEYS */;




/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
