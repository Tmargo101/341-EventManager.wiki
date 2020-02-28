-- Adminer 4.7.6 MySQL dump

SET NAMES utf8;
SET time_zone = '+00:00';
SET foreign_key_checks = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

DROP TABLE IF EXISTS `attendee`;
CREATE TABLE `attendee` (
  `idattendee` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `role` int(11) DEFAULT NULL,
  PRIMARY KEY (`idattendee`),
  KEY `role_idx` (`role`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

INSERT INTO `attendee` (`idattendee`, `name`, `password`, `role`) VALUES
(27,	'brickhack',	'$2y$10$j5zvMAruwAPYNIecybYF6.Lsu6eZwXRdZadnmMJcwZFEt6X.2nxoC',	2),
(4,	'french',	'$2y$10$3GsaPXu3fz8DIqCx3T4X9OQk/Nku/e5S.k4JyPOexdlM3mAQZOZSe',	1),
(5,	'tom',	'$2y$10$EQG.mnFN0/KCg1oy07rqLeqP361yaDRdTzNiaLDWUhQ8o6MzAK7W.',	3),
(26,	'nsic',	'$2y$10$99roWgagtu9EEB7N951do.7gj7s4KeCs8YLd56.Bj4mSK2.bUiaCq',	2),
(8,	'josh',	'$2y$10$2d8lfsCmqQfUA8BiYwPzbO8/gUkx9p0fKSv5/BZsw1.gz3T9dX9Lu',	2),
(22,	'justein',	'$2y$10$jCBR0oD2V5NR.dhk7ylYHezntlgZYKj0T4DNHHBMsMC4gfb86S9r6',	3),
(23,	'mitchell',	'$2y$10$IPxggjiYFD/Z3g9JW0CUHOmPsRwujrGQGT7lz6wQ9SvJKuDHdyF5a',	3),
(28,	'eve',	'$2y$10$EaQO6KrSfgDfkwzFVwpeDO0h.wtk3AsWwS90rfYsNEYNmw5gvcUsa',	3),
(29,	'admin',	'$2y$10$Rrv4xsLebGkoADB.DKk5oOYsmBWadqqsoJ0q0Ct/1.p0GuMZLzqBy',	1),
(30,	'ari',	'$2y$10$ifwbMsNZ.KxUxz.PK/dGTeLQyNadguWqGl0ZL1yzsJZs8pf9LzfIC',	3),
(31,	'julia',	'$2y$10$QL09gqRPbR3boWhoQg0gge5TtdCYxgl4ukF9EGUJHQBLCF91bFcAS',	3);

DROP TABLE IF EXISTS `attendee_event`;
CREATE TABLE `attendee_event` (
  `event` int(11) NOT NULL,
  `attendee` int(11) NOT NULL,
  `paid` tinyint(4) NOT NULL DEFAULT '0',
  PRIMARY KEY (`event`,`attendee`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;


DROP TABLE IF EXISTS `attendee_session`;
CREATE TABLE `attendee_session` (
  `session` int(11) NOT NULL,
  `attendee` int(11) NOT NULL,
  PRIMARY KEY (`session`,`attendee`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;


DROP TABLE IF EXISTS `event`;
CREATE TABLE `event` (
  `idevent` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `datestart` datetime NOT NULL,
  `dateend` datetime NOT NULL,
  `numberallowed` int(11) NOT NULL,
  `venue` int(11) NOT NULL,
  PRIMARY KEY (`idevent`),
  UNIQUE KEY `name_UNIQUE` (`name`),
  KEY `venue_fk_idx` (`venue`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

INSERT INTO `event` (`idevent`, `name`, `datestart`, `dateend`, `numberallowed`, `venue`) VALUES
(2,	'BrickHack 6',	'2020-02-08 00:00:00',	'2020-02-09 00:00:00',	500,	2),
(3,	'NSIC 2020',	'2020-04-04 00:00:00',	'2020-04-05 00:00:00',	100,	1);

DROP TABLE IF EXISTS `manager_event`;
CREATE TABLE `manager_event` (
  `event` int(11) NOT NULL,
  `manager` int(11) NOT NULL,
  PRIMARY KEY (`event`,`manager`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;


DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `idrole` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`idrole`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

INSERT INTO `role` (`idrole`, `name`) VALUES
(1,	'admin'),
(2,	'event manager'),
(3,	'attendee');

DROP TABLE IF EXISTS `session`;
CREATE TABLE `session` (
  `idsession` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `numberallowed` int(11) NOT NULL,
  `event` int(11) NOT NULL,
  `startdate` datetime NOT NULL,
  `enddate` datetime NOT NULL,
  PRIMARY KEY (`idsession`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

INSERT INTO `session` (`idsession`, `name`, `numberallowed`, `event`, `startdate`, `enddate`) VALUES
(1,	'Competition Day 1',	100,	3,	'2020-04-04 00:00:00',	'2020-04-04 00:00:00'),
(2,	'Competition Day 2',	100,	3,	'2020-04-05 00:00:00',	'2020-04-05 00:00:00'),
(3,	'Build Time',	500,	2,	'2020-02-08 00:00:00',	'2020-02-09 00:00:00'),
(4,	'Judging',	500,	2,	'2020-02-09 00:00:00',	'2020-02-09 00:00:00'),
(5,	'Judging',	500,	2,	'2020-02-09 00:00:00',	'2020-02-09 00:00:00');

DROP TABLE IF EXISTS `venue`;
CREATE TABLE `venue` (
  `idvenue` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `capacity` int(11) DEFAULT NULL,
  PRIMARY KEY (`idvenue`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

INSERT INTO `venue` (`idvenue`, `name`, `capacity`) VALUES
(1,	'RIT Fishbowl',	100),
(2,	'RIT Field House',	1000);

-- 2020-02-28 15:30:48
