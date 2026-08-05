-- =====================================================================
-- Atlantic Star Medical — Installer
-- =====================================================================
-- Creates the `medical` database, all tables, and seed data
-- (doctors, responsible parties, services, payment methods,
--  review-of-systems picklists, countries, and default logins).
--
-- USAGE
--   Command line:
--     mysql -uroot -p < installer.sql
--   Or phpMyAdmin: Import this file (no need to pre-create the DB).
--
-- DEFAULT LOGINS (change after first login)
--   admin  / admin123    (Administrator)
--   doctor / doctor123   (Doctor)
--
-- App DB config lives in conn.php (host/localhost, user/root, db/medical).
-- =====================================================================

CREATE DATABASE IF NOT EXISTS `medical` DEFAULT CHARACTER SET utf8mb4;
USE `medical`;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";
SET NAMES utf8mb4;

-- ---------------------------------------------------------------------
-- buckets: generic entity table
-- btype: 1=Doctor/Provider 2=Responsible Party 3=Service 4=Payment Method
--        5=Patient 7=Expense/Cheque
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `buckets`;
CREATE TABLE `buckets` (
  `did` int(11) NOT NULL AUTO_INCREMENT,
  `bunq` varchar(50) NOT NULL DEFAULT '',
  `dname` varchar(200) NOT NULL DEFAULT '',
  `dob` varchar(20) NOT NULL DEFAULT '',
  `btype` int(11) NOT NULL DEFAULT 0,
  `directincome` int(11) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  `refundable` int(11) NOT NULL DEFAULT 0,
  `email` varchar(200) NOT NULL DEFAULT '',
  `sex` varchar(20) NOT NULL DEFAULT '',
  `policyno` varchar(100) NOT NULL DEFAULT '',
  `serviceprice` decimal(10,2) NOT NULL DEFAULT 0.00,
  `percent` decimal(10,2) NOT NULL DEFAULT 0.00,
  `patient_phone` varchar(50) NOT NULL DEFAULT '',
  `workspace` int(11) NOT NULL DEFAULT 0,
  `txtnotes` text NULL,
  `servicetype` int(11) NOT NULL DEFAULT 0,
  `pnumber` varchar(50) NOT NULL DEFAULT '',
  `expmonth` varchar(20) NOT NULL DEFAULT '',
  `checkno` varchar(50) NOT NULL DEFAULT '',
  `chechamt` decimal(10,2) NOT NULL DEFAULT 0.00,
  `allsplit` int(11) NOT NULL DEFAULT 0,
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `timestamp_to` int(11) NOT NULL DEFAULT 0,
  `themonthyear` varchar(20) NOT NULL DEFAULT '',
  `address` varchar(255) NOT NULL DEFAULT '',
  `nationality` varchar(100) NOT NULL DEFAULT '',
  `nextkin` varchar(200) NOT NULL DEFAULT '',
  `relationship` varchar(100) NOT NULL DEFAULT '',
  `kinnumber` varchar(50) NOT NULL DEFAULT '',
  `allergy` text NULL,
  `active` int(11) NOT NULL DEFAULT 0,
  `sortthis` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`did`),
  KEY `bunq` (`bunq`),
  KEY `btype` (`btype`,`deleted`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- Seed: doctors, parties, services, payment methods (from the old dump)
INSERT INTO `buckets` (`bunq`,`dname`,`dob`,`btype`,`directincome`,`deleted`,`refundable`,`serviceprice`,`percent`,`servicetype`,`active`,`workspace`) VALUES
('5ec5ccb2bf40e41f25305a16c991542e','F Hughes','',1,0,0,0,0,0,0,0,1),
('0c723426cbacd3be68ee8693e3010395','I Tulevski','',1,0,0,0,0,0,0,0,1),
('154708ed5e369a1f76156cf00f76bace','J Gumbs','',1,0,0,0,0,0,0,0,2),
('ca83cd8877689296c689184e053bbce1','K Matthews','',1,0,0,0,0,0,0,0,1),
('9d3fdf6a20a7741d1bfb74c100e25a1d','L Hughes','',1,0,0,0,0,0,0,0,1),
('8c17669d51b80f300586a501de005603','READS','',1,0,0,0,0,0,0,0,2),
('9967cb93b803803c4c9f622952fd9431','R Hodge','',1,0,0,0,0,0,0,0,1),
('70ca45ebe8fb2980019dea0b49c78fc7','S Daniel','',1,0,0,0,0,0,0,0,2),
('ef07efa455cde687ba68a424e6013a3d','S Hughes','',1,0,0,0,0,0,0,0,1),
('050ed06738cc35c4e5b10b5b40116146','A Mialkovska','',1,0,0,0,0,0,0,0,1),
('20ecc0309ff8f1a5f94826c0315470c5','B Bacot','',1,0,0,0,0,0,0,0,2),
('7bff209f4428b4b95829f259dfd65a38','K Citak','',1,0,0,0,0,0,0,0,1),
('eb789e1f7d2b4e7305ccf0796be618d3','ALLIANCE','',2,0,0,0,0,0,0,0,0),
('32440ceb0cca59463ab4a377cfb9a72a','NAGICO','',2,0,0,0,0,0,0,0,0),
('284e1aaed3c127d730836c0e29d1f335','NAGICO LIFE','',2,0,0,0,0,0,0,0,0),
('7df084baf74241009fd6acac2c3fa8ec','NCI','',2,0,0,0,0,0,0,0,0),
('7af8636f17fd1921b1b3a30148cf1574','REDBRIDGE','',2,0,0,0,0,0,0,0,0),
('02153df5b5d00601c15a7aa5f5eb94cc','SELF','',2,0,0,0,0,0,0,0,0),
('282c68575e0509ba33c20fe5c44ac335','HAA','',2,0,0,0,0,0,0,0,0),
('3e189811b35e024e4a45ecaf90f2244b','DSD','',2,0,0,0,0,0,0,0,0),
('2e2cdfe5b9979c98a5f530449415022c','Zemi','',2,0,0,0,0,0,0,0,0),
('a887cd29a440fc7b07aa0efdbe74695d','Aurora','',2,0,0,0,0,0,0,0,0),
('278ae372eef5a5779132e3efb1f9f79e','Four Seasons','',2,0,0,0,0,0,0,0,0),
('f4da1ea71d3634531c0603ac735a3269','Anguilla Cancer Society','',2,0,0,0,0,0,0,0,0),
('e874f68b6d70e2f244e965bfdb195a3c','ACAN','',2,0,0,0,0,0,0,0,0),
('0a48aea7170a7bdab9da4fb5ee7aac2b','Beach House Villas','',2,0,0,0,0,0,0,0,0),
('307fc0411244bc7b96b09146e22aa729','Anemos','',2,0,0,0,0,0,0,0,0),
('f4b4b6daac334967a44efc85b0f96dd6','Carimar','',2,0,0,0,0,0,0,0,0),
('0b3f79394360a593826a9354ba67d254','Consultation','',3,0,0,0,75.00,70.00,1,0,0),
('8564016db1bec6efa39511661087ce23','Lab','',3,0,0,0,50.00,70.00,1,0,0),
('3b95fb93176c9e94648b11c9806f1f89','Surgery','',3,0,0,0,0.00,70.00,1,0,0),
('4254cd50bce2ffb40bd726542a39e26e','Mammo','',3,0,0,0,100.00,70.00,2,0,0),
('e76ee819fd825d0fbfebd51eaa7cea9b','Ultrasound','',3,0,0,0,100.00,70.00,2,0,0),
('ff5a1fcc8429fe024ce8cc69b7a7ddb1','CT Scan','',3,0,0,0,250.00,70.00,2,0,0),
('13490473c5e8fb053e341664df34d734','X-Ray','',3,0,0,0,80.00,70.00,2,0,0),
('97de21c1f4b33718aee23b38a4d5bd29','Aesthetic','',3,0,0,0,0.00,70.00,1,0,0),
('b2b896b4a6b438dc4115fe15d3e0a91c','US Cash','',4,1,0,1,0,0,0,0,0),
('9856caccb85d79fc80c75ff4775f5e32','US Check','',4,1,0,1,0,0,0,0,0),
('12a1f02ae06c34b95b2037ab1a31d542','Card Payment','',4,1,0,1,0,0,0,0,0),
('9b1ddb927fe052194cb42c22317df3a8','EC Cash','',4,1,0,1,0,0,0,0,0),
('755cee6132b228a7a159de872bc43e2b','EC Check','',4,1,0,1,0,0,0,0,0),
('6ae5bcfc8b46bd2688ab99dcc70a8143','Direct Bank Transfer','',4,0,0,0,0,0,0,0,0),
('9f66bab005c1d1c2d5f9a06979e93c1d','No Charge','',4,0,0,0,0,0,0,0,0),
('dc924e30012b4232123f6a6d5970c5cb','Prepaid','',4,0,0,0,0,0,0,0,0),
('bdf90ebc9103421765de1bb91f8959e7','Down payment','',4,0,0,0,0,0,0,0,0),
('72e45bb1c367ed63480f08cda18428a2','Post-op','',4,0,0,0,0,0,0,0,0),
('ddd0eaa5c9d042f1d8bde2bc00b39512','Pre-op','',4,0,0,0,0,0,0,0,0),
('f6ce27009b670fa8e6d3b2e2b903b5d6','Pro bono','',4,0,0,0,0,0,0,0,0);

UPDATE `buckets` SET sortthis = did WHERE btype = 4;

-- ---------------------------------------------------------------------
-- hmcusers: login accounts (level: 1=Admin 2=Manager 3=Basic 4=Doctor)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `hmcusers`;
CREATE TABLE `hmcusers` (
  `hid` int(11) NOT NULL AUTO_INCREMENT,
  `hunq` varchar(50) NOT NULL DEFAULT '',
  `person` varchar(100) NOT NULL DEFAULT '',
  `fname` varchar(100) NOT NULL DEFAULT '',
  `lname` varchar(100) NOT NULL DEFAULT '',
  `userl` varchar(50) NOT NULL DEFAULT '',
  `passl` varchar(100) NOT NULL DEFAULT '',
  `level` int(11) NOT NULL DEFAULT 0,
  `isplace` int(11) NOT NULL DEFAULT 0,
  `local_float` decimal(10,2) NOT NULL DEFAULT 0.00,
  `isopen` int(11) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`hid`),
  KEY `userl` (`userl`,`deleted`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- Seed logins:  admin / admin123   and   doctor / doctor123
INSERT INTO `hmcusers` (`hunq`,`person`,`fname`,`lname`,`userl`,`passl`,`level`,`isplace`) VALUES
(MD5(CONCAT(RAND(),NOW())),'Administrator','Admin','User','admin','$2y$10$xBy.OLGO8GdppBVspHE32uvgyfdH3ObeXrfgHx.JM1EHlVBl2c1zS',1,0),
(MD5(CONCAT(RAND(),NOW(),'x')),'Dr. Demo','Demo','Doctor','doctor','$2y$10$nd8QGQU4X6wkIVIgZTkJHuGsmJyx7X8JczhqRQh2UteBMGPOFk1RW',4,0);

-- ---------------------------------------------------------------------
-- usertypes: account role definitions shown on the Users screen
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `usertypes`;
CREATE TABLE `usertypes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userkey` varchar(10) NOT NULL DEFAULT '',
  `usertype` varchar(100) NOT NULL DEFAULT '',
  `userdesc` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `userkey` (`userkey`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

INSERT INTO `usertypes` (`userkey`,`usertype`,`userdesc`) VALUES
('1','Administrator','Full access: users, doctors, payments, finance, audits and reports'),
('2','Manager','Day-to-day operations, petty cash and reports'),
('3','Basic','Cash entries and patient services'),
('4','Doctor','Appointments and patient medical records only');

-- ---------------------------------------------------------------------
-- appointments
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `appointments`;
CREATE TABLE `appointments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `appuniq` varchar(50) NOT NULL DEFAULT '',
  `apptime` int(11) NOT NULL DEFAULT 0,
  `docid` varchar(50) NOT NULL DEFAULT '',
  `client` varchar(200) NOT NULL DEFAULT '',
  `clientid` varchar(50) NOT NULL DEFAULT '',
  `clientnumber` varchar(50) NOT NULL DEFAULT '',
  `txtnotes` text NULL,
  `whoaction` varchar(50) NOT NULL DEFAULT '',
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `appuniq` (`appuniq`),
  KEY `docid` (`docid`,`apptime`,`deleted`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- request: "doctor requests patient" live queue
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `request`;
CREATE TABLE `request` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `apptid` varchar(50) NOT NULL DEFAULT '',
  `pid` varchar(50) NOT NULL DEFAULT '',
  `docid` varchar(50) NOT NULL DEFAULT '',
  `live` int(11) NOT NULL DEFAULT 0,
  `timestamp` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `live` (`live`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- setdate: reporting month selector (single row, setid = 1)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `setdate`;
CREATE TABLE `setdate` (
  `setid` int(11) NOT NULL,
  `dedate` varchar(50) NOT NULL DEFAULT '',
  `setful` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`setid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

INSERT INTO `setdate` (`setid`,`dedate`,`setful`) VALUES (1, DATE_FORMAT(NOW(),'%m-%Y'), DATE_FORMAT(NOW(),'%d-%m-%Y'));

-- ---------------------------------------------------------------------
-- trackaction: audit trail of cash entries
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `trackaction`;
CREATE TABLE `trackaction` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `entrylog` varchar(50) NOT NULL DEFAULT '',
  `logtype` varchar(50) NOT NULL DEFAULT '',
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `whoaction` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `timestamp` (`timestamp`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- cash_log: main billing/visit log
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `cash_log`;
CREATE TABLE `cash_log` (
  `logid` int(11) NOT NULL AUTO_INCREMENT,
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `dedate` varchar(15) NOT NULL DEFAULT '',
  `logunq` varchar(150) NOT NULL DEFAULT '',
  `patient_name` varchar(200) NOT NULL DEFAULT '',
  `patient_id` varchar(150) NOT NULL DEFAULT '',
  `doc_name` varchar(200) NOT NULL DEFAULT '',
  `paymentmenthod` varchar(150) NOT NULL DEFAULT '',
  `rsparty` varchar(200) NOT NULL DEFAULT '',
  `doctorfee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `lab` decimal(10,2) NOT NULL DEFAULT 0.00,
  `labreads` decimal(10,2) NOT NULL DEFAULT 0.00,
  `fac` decimal(10,2) NOT NULL DEFAULT 0.00,
  `machines` decimal(10,2) NOT NULL DEFAULT 0.00,
  `other` decimal(10,2) NOT NULL DEFAULT 0.00,
  `othernote` text NULL,
  `balancepaid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `costtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `thecharge` decimal(10,2) NOT NULL DEFAULT 0.00,
  `mainservice` varchar(200) NOT NULL DEFAULT '',
  `owner` varchar(150) NOT NULL DEFAULT '',
  `end_session` int(11) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  `whodelete` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`logid`),
  KEY `logunq` (`logunq`),
  KEY `timestamp` (`timestamp`,`deleted`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- transactions: individual payments against a cash_log entry
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `transactions`;
CREATE TABLE `transactions` (
  `tid` int(11) NOT NULL AUTO_INCREMENT,
  `dedate` varchar(50) NOT NULL DEFAULT '',
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `logunq` varchar(150) NOT NULL DEFAULT '',
  `paymentmenthod` varchar(150) NOT NULL DEFAULT '',
  `balancepaid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `costtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `isbalancepayment` int(11) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`tid`),
  KEY `logunq` (`logunq`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- reports: per-entry fee breakdown used by the reporting screens
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `reports`;
CREATE TABLE `reports` (
  `rid` int(11) NOT NULL AUTO_INCREMENT,
  `doctorfee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `lab` decimal(10,2) NOT NULL DEFAULT 0.00,
  `labreads` decimal(10,2) NOT NULL DEFAULT 0.00,
  `fac` decimal(10,2) NOT NULL DEFAULT 0.00,
  `machines` decimal(10,2) NOT NULL DEFAULT 0.00,
  `other` decimal(10,2) NOT NULL DEFAULT 0.00,
  `dedate` varchar(20) NOT NULL DEFAULT '',
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `plogunq` varchar(100) NOT NULL DEFAULT '',
  `owner` varchar(100) NOT NULL DEFAULT '',
  `storedoc` varchar(200) NOT NULL DEFAULT '',
  `storepatient` varchar(200) NOT NULL DEFAULT '',
  `storepaymenthod` varchar(100) NOT NULL DEFAULT '',
  `storeparty` varchar(200) NOT NULL DEFAULT '',
  `paidfull` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`rid`),
  KEY `plogunq` (`plogunq`),
  KEY `timestamp` (`timestamp`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- machine_options: services attached to a cash_log entry
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `machine_options`;
CREATE TABLE `machine_options` (
  `mid` int(11) NOT NULL AUTO_INCREMENT,
  `logid` varchar(150) NOT NULL DEFAULT '',
  `machineoption` varchar(150) NOT NULL DEFAULT '',
  `serviceprice` decimal(10,2) NOT NULL DEFAULT 0.00,
  `docpct` decimal(10,2) NOT NULL DEFAULT 0.00,
  `adminpct` decimal(10,2) NOT NULL DEFAULT 0.00,
  `isfixed` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `dedate` varchar(10) NOT NULL DEFAULT '',
  `demonth` varchar(50) NOT NULL DEFAULT '',
  `deyear` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`mid`),
  KEY `logid` (`logid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- funds_distr: income split per payment type
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `funds_distr`;
CREATE TABLE `funds_distr` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `logunq` varchar(50) NOT NULL DEFAULT '',
  `fundtype` varchar(50) NOT NULL DEFAULT '',
  `fundamt` decimal(10,2) NOT NULL DEFAULT 0.00,
  `finalamt` decimal(10,2) NOT NULL DEFAULT 0.00,
  `shareamt` decimal(10,2) NOT NULL DEFAULT 0.00,
  `docfee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `facfee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `timestamp` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `logunq` (`logunq`),
  KEY `timestamp` (`timestamp`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- insuranceout: claims sent to insurers
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `insuranceout`;
CREATE TABLE `insuranceout` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `insurance` varchar(200) NOT NULL DEFAULT '',
  `dedate` varchar(50) NOT NULL DEFAULT '',
  `policyno` varchar(100) NOT NULL DEFAULT '',
  `claimname` varchar(200) NOT NULL DEFAULT '',
  `service` text NULL,
  `claim` decimal(10,2) NOT NULL DEFAULT 0.00,
  `logunq` varchar(50) NOT NULL DEFAULT '',
  `timestampout` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `logunq` (`logunq`),
  KEY `timestampout` (`timestampout`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- insurance_in: claim payments received from insurers
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `insurance_in`;
CREATE TABLE `insurance_in` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `insurance` varchar(200) NOT NULL DEFAULT '',
  `timefrom` int(11) NOT NULL DEFAULT 0,
  `timeto` int(11) NOT NULL DEFAULT 0,
  `party` varchar(200) NOT NULL DEFAULT '',
  `claimname` varchar(200) NOT NULL DEFAULT '',
  `claimamount` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- cashoutlog / floatlog / loginattempts: petty cash + login audit
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `cashoutlog`;
CREATE TABLE `cashoutlog` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `cashier` varchar(50) NOT NULL DEFAULT '',
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `dedate` varchar(10) NOT NULL DEFAULT '',
  `cashinputs` decimal(10,2) NOT NULL DEFAULT 0.00,
  `xcdcashinhand` decimal(10,2) NOT NULL DEFAULT 0.00,
  `usdcashinhand` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cashinhand` decimal(10,2) NOT NULL DEFAULT 0.00,
  `expectedbalance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `othercash` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cashnotes` text NULL,
  `cashdiff` decimal(10,2) NOT NULL DEFAULT 0.00,
  `isclosed` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`cid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `floatlog`;
CREATE TABLE `floatlog` (
  `fid` int(11) NOT NULL AUTO_INCREMENT,
  `userfloatid` varchar(50) NOT NULL DEFAULT '',
  `manunq` varchar(50) NOT NULL DEFAULT '',
  `datefull` varchar(10) NOT NULL DEFAULT '',
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `floatentry` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cashout` decimal(10,2) NOT NULL DEFAULT 0.00,
  `isopen` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`fid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `loginattempts`;
CREATE TABLE `loginattempts` (
  `logid` int(11) NOT NULL AUTO_INCREMENT,
  `tryemail` varchar(200) NOT NULL DEFAULT '',
  `ipaddress` varchar(200) NOT NULL DEFAULT '',
  `citystate` varchar(200) NOT NULL DEFAULT '',
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `status` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`logid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- soap_records: doctor SOAP notes per patient visit
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `soap_records`;
CREATE TABLE `soap_records` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `token` varchar(50) NOT NULL DEFAULT '',
  `clientid` varchar(50) NOT NULL DEFAULT '',
  `docid` varchar(50) NOT NULL DEFAULT '',
  `docname` varchar(200) NOT NULL DEFAULT '',
  `hpi` text NULL,
  `past_medical_history_dropdown` varchar(200) NOT NULL DEFAULT '',
  `past_medical_history_notes` text NULL,
  `ros_dropdown` text NULL,
  `ros_notes` text NULL,
  `family_history` text NULL,
  `family_history_notes` text NULL,
  `current_medication_notes` text NULL,
  `vital_notes` text NULL,
  `social_history_notes` text NULL,
  `exam_finding_notes` text NULL,
  `assesment_notes` text NULL,
  `lab_images_notes` text NULL,
  `plan_notes` text NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `clientid` (`clientid`,`deleted`),
  KEY `token` (`token`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- static_history: one-per-patient standing history
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `static_history`;
CREATE TABLE `static_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clientid` varchar(50) NOT NULL DEFAULT '',
  `ssocial_history_notes` text NULL,
  `sfamily_history` text NULL,
  `sfamily_history_notes` text NULL,
  `past_medical_history` varchar(200) NOT NULL DEFAULT '',
  `past_medical_notes` text NULL,
  `current_medical_history` text NULL,
  `tstamp` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `clientid` (`clientid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- medicalhistory: per-record past-medical-history line items
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `medicalhistory`;
CREATE TABLE `medicalhistory` (
  `sid` int(11) NOT NULL AUTO_INCREMENT,
  `stoken` varchar(50) NOT NULL DEFAULT '',
  `past_medical_history_dropdown` varchar(200) NOT NULL DEFAULT '',
  `past_medical_history_notes` text NULL,
  `listid` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`sid`),
  KEY `stoken` (`stoken`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- symptoms: per-record review-of-systems line items
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `symptoms`;
CREATE TABLE `symptoms` (
  `sid` int(11) NOT NULL AUTO_INCREMENT,
  `stoken` varchar(50) NOT NULL DEFAULT '',
  `ros_dropdown` varchar(200) NOT NULL DEFAULT '',
  `ros_subdropdown` varchar(200) NOT NULL DEFAULT '',
  `ros_notes` text NULL,
  `listid` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`sid`),
  KEY `stoken` (`stoken`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- pfiles + uploadnotes: uploaded patient files and their notes
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `pfiles`;
CREATE TABLE `pfiles` (
  `pid` int(11) NOT NULL AUTO_INCREMENT,
  `filename` varchar(200) NOT NULL DEFAULT '',
  `token` varchar(50) NOT NULL DEFAULT '',
  `recordnum` varchar(50) NOT NULL DEFAULT '',
  `filepath` varchar(255) NOT NULL DEFAULT '',
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`pid`),
  KEY `token` (`token`),
  KEY `recordnum` (`recordnum`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `uploadnotes`;
CREATE TABLE `uploadnotes` (
  `uid` int(11) NOT NULL AUTO_INCREMENT,
  `upid` int(11) NOT NULL DEFAULT 0,
  `uploadtext` text NULL,
  PRIMARY KEY (`uid`),
  KEY `upid` (`upid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- headings + subcategories: review-of-systems picklists
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `headings`;
CREATE TABLE `headings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

INSERT INTO `headings` (`id`,`name`) VALUES
(1,'Constitutional / General'),
(2,'HEENT'),
(3,'Cardiovascular'),
(4,'Respiratory'),
(5,'Gastrointestinal'),
(6,'Genitourinary'),
(7,'Musculoskeletal'),
(8,'Neurological'),
(9,'Psychiatric'),
(10,'Endocrine'),
(11,'Hematologic / Lymphatic'),
(12,'Allergic / Immunologic'),
(13,'Skin / Integumentary');

DROP TABLE IF EXISTS `subcategories`;
CREATE TABLE `subcategories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `heading_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `heading_id` (`heading_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

INSERT INTO `subcategories` (`heading_id`,`name`) VALUES
(1,'Fever'),(1,'Chills'),(1,'Fatigue'),(1,'Weight loss'),(1,'Weight gain'),(1,'Night sweats'),
(2,'Headache'),(2,'Blurred vision'),(2,'Hearing loss'),(2,'Sore throat'),(2,'Nasal congestion'),(2,'Ear pain'),
(3,'Chest pain'),(3,'Palpitations'),(3,'Edema'),(3,'Orthopnea'),(3,'Syncope'),
(4,'Cough'),(4,'Shortness of breath'),(4,'Wheezing'),(4,'Hemoptysis'),
(5,'Nausea'),(5,'Vomiting'),(5,'Diarrhea'),(5,'Constipation'),(5,'Abdominal pain'),(5,'Heartburn'),
(6,'Dysuria'),(6,'Frequency'),(6,'Urgency'),(6,'Hematuria'),(6,'Incontinence'),
(7,'Joint pain'),(7,'Muscle pain'),(7,'Back pain'),(7,'Stiffness'),(7,'Swelling'),
(8,'Dizziness'),(8,'Numbness'),(8,'Tingling'),(8,'Weakness'),(8,'Seizures'),(8,'Tremor'),
(9,'Anxiety'),(9,'Depression'),(9,'Sleep disturbance'),(9,'Memory loss'),
(10,'Heat intolerance'),(10,'Cold intolerance'),(10,'Excessive thirst'),(10,'Excessive hunger'),
(11,'Easy bruising'),(11,'Bleeding'),(11,'Swollen glands'),(11,'Anemia'),
(12,'Seasonal allergies'),(12,'Hives'),(12,'Food allergies'),
(13,'Rash'),(13,'Itching'),(13,'Skin lesion'),(13,'Hair loss');

-- ---------------------------------------------------------------------
-- countries: nationality picklist
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS `countries`;
CREATE TABLE `countries` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `countryname` varchar(200) NOT NULL DEFAULT '',
  `iso` varchar(10) NOT NULL DEFAULT '',
  `tzone` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

INSERT INTO `countries` (`countryname`,`iso`) VALUES
('Anguilla','AI'),('Antigua and Barbuda','AG'),('Aruba','AW'),('Bahamas','BS'),('Barbados','BB'),
('Belize','BZ'),('Bermuda','BM'),('British Virgin Islands','VG'),('Cayman Islands','KY'),('Cuba','CU'),
('Curacao','CW'),('Dominica','DM'),('Dominican Republic','DO'),('Grenada','GD'),('Guadeloupe','GP'),
('Guyana','GY'),('Haiti','HT'),('Jamaica','JM'),('Martinique','MQ'),('Montserrat','MS'),
('Puerto Rico','PR'),('Saint Kitts and Nevis','KN'),('Saint Lucia','LC'),('Saint Martin','MF'),
('Saint Vincent and the Grenadines','VC'),('Sint Maarten','SX'),('Suriname','SR'),
('Trinidad and Tobago','TT'),('Turks and Caicos Islands','TC'),('US Virgin Islands','VI'),
('United States','US'),('Canada','CA'),('Mexico','MX'),('Argentina','AR'),('Bolivia','BO'),
('Brazil','BR'),('Chile','CL'),('Colombia','CO'),('Costa Rica','CR'),('Ecuador','EC'),
('El Salvador','SV'),('Guatemala','GT'),('Honduras','HN'),('Nicaragua','NI'),('Panama','PA'),
('Paraguay','PY'),('Peru','PE'),('Uruguay','UY'),('Venezuela','VE'),
('United Kingdom','GB'),('Ireland','IE'),('France','FR'),('Germany','DE'),('Spain','ES'),
('Portugal','PT'),('Italy','IT'),('Netherlands','NL'),('Belgium','BE'),('Switzerland','CH'),
('Austria','AT'),('Sweden','SE'),('Norway','NO'),('Denmark','DK'),('Finland','FI'),
('Poland','PL'),('Czech Republic','CZ'),('Greece','GR'),('Romania','RO'),('Hungary','HU'),
('Russia','RU'),('Ukraine','UA'),('Turkey','TR'),
('China','CN'),('Japan','JP'),('South Korea','KR'),('India','IN'),('Pakistan','PK'),
('Bangladesh','BD'),('Sri Lanka','LK'),('Nepal','NP'),('Philippines','PH'),('Indonesia','ID'),
('Malaysia','MY'),('Singapore','SG'),('Thailand','TH'),('Vietnam','VN'),('Taiwan','TW'),
('Hong Kong','HK'),('United Arab Emirates','AE'),('Saudi Arabia','SA'),('Israel','IL'),
('Lebanon','LB'),('Jordan','JO'),('Qatar','QA'),('Kuwait','KW'),
('Egypt','EG'),('Morocco','MA'),('Algeria','DZ'),('Tunisia','TN'),('Nigeria','NG'),
('Ghana','GH'),('Kenya','KE'),('Ethiopia','ET'),('Tanzania','TZ'),('Uganda','UG'),
('South Africa','ZA'),('Zimbabwe','ZW'),('Zambia','ZM'),('Cameroon','CM'),('Senegal','SN'),
('Ivory Coast','CI'),('Australia','AU'),('New Zealand','NZ'),('Fiji','FJ');
