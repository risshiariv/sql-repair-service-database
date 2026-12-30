-- SC2207 group coursework (2026), SDAE Team 4.
-- Reconstructed from the team report for portfolio review; not solely authored by one member.
-- Dialect: SQL Server T-SQL.

-- Contact and organisation details replaced with dummy values.

INSERT INTO CLIENT (CLIENTID, EMAIL, NAME, CONTACT_NO, ADDRESS,
  ACCOUNT_CREATION_DATE) VALUES
('C01', 'c01@example.invalid', 'Client C01', NULL, NULL, '2024-03-15'),
  ('C02', 'c02@example.invalid', 'Client C02', NULL, NULL, '2024-06-02'),
  ('C03', 'c03@example.invalid', 'Client C03', NULL, NULL, '2024-09-20'),
  ('C04', 'c04@example.invalid', 'Client C04', NULL, NULL, '2025-01-11'),
  ('C05', 'c05@example.invalid', 'Client C05', NULL, NULL, '2025-04-28'),
  ('C06', 'c06@example.invalid', 'Client C06', NULL, NULL, '2025-08-05'),
  ('C07', 'c07@example.invalid', 'Client C07', NULL, NULL, '2026-02-17'),
  ('C08', 'c08@example.invalid', 'Client C08', NULL, NULL, '2024-07-01'),
  ('C09', 'c09@example.invalid', 'Client C09', NULL, NULL, '2025-02-10'),
  ('C10', 'c10@example.invalid', 'Client C10', NULL, NULL, '2025-10-23');

INSERT INTO CORPORATE (CLIENTID, COMPANY_NAME) VALUES
('C08', 'Example Company C08'),
  ('C09', 'Example Company C09'),
  ('C10', 'Example Company C10');

INSERT INTO MASTERCATALOG (CATALOGID, MANUFACTURER_NAME, MODEL_NAME,
DEVICE_CATEGORY, WARRANTY_DURATION) VALUES
('CAT01', 'Apple',     'iPhone 15',                  'Smartphone', 12),
('CAT02', 'Samsung', 'Galaxy S24',                   'Smartphone', 12),
('CAT03', 'Google',    'Pixel 8',                    'Smartphone', 12),
('CAT04', 'Apple',     'iPad Air (M2)',              'Tablet',    12),
('CAT05', 'Samsung', 'Galaxy Tab S9',                'Tablet',    24),
('CAT06', 'Apple',     'Apple Watch Series 9',       'Smartwatch', 12),
('CAT07', 'Samsung', 'Galaxy Watch6',                'Smartwatch', 12),
('CAT08', 'Apple',     'AirPods Pro (2nd gen)', 'Earbuds',        12),
('CAT09', 'Sony',      'WF-1000XM5',                 'Earbuds',   12),
('CAT10', 'Sony',      'WH-1000XM5',                 'Headphones', 24);

INSERT INTO EMPLOYEE (EMPLOYEEID, NAME, ROLE) VALUES
('E01', 'Employee E01', 'Clerk'),
('E02', 'Employee E02', 'Clerk'),
('E03', 'Employee E03', 'Clerk'),
('E04', 'Employee E04', 'Workshop Manager'),
('E05', 'Employee E05', 'Workshop Manager'),
('E06', 'Employee E06', 'Inventory Manager'),
('E07', 'Employee E07', 'Technician'),
('E08', 'Employee E08', 'Technician'),
('E09', 'Employee E09', 'Technician'),
('E10', 'Employee E10', 'Technician'),
('E11', 'Employee E11', 'Technician'),
('E12', 'Employee E12', 'Technician');

INSERT INTO TECHNICIAN (EMPLOYEEID, PRIMARY_SPECIALISATION,
HOURLY_LABOR_BILLING_RATE, CERTIFICATION_LEVEL) VALUES
('E07', 'Display',           45.00, 'Senior'),
('E08', 'Battery',           30.00, 'Junior'),
('E09', 'Audio',             42.00, 'Senior'),
('E10', 'Micro-Soldering', 60.00, 'Expert'),
('E11', 'Enclosure',         28.00, 'Junior'),
('E12', 'Display',           32.00, 'Junior');

INSERT INTO WORKSTATION (STATIONID, STATION_TYPE, CURRENT_STATUS, MANAGERID)
VALUES
('W01', 'Display Repair Bench',        'Occupied',      'E04'),
('W02', 'Battery Service Bay',         'Free',          'E04'),
('W03', 'Micro-Soldering Station', 'Occupied',          'E05'),
('W04', 'Audio Testing Booth',         'Free',          'E05'),
('W05', 'General Diagnostic Bench','Maintenance', 'E04');

INSERT INTO PARTS (PART_CODE, PART_DESC, PART_CATEGORY, STANDARD_SALE_PRICE,
  CURRENT_QTY, MIN_REORDER) VALUES
  ('P01', 'iPhone 15 OLED display assembly',         'Display',         389.00, 25, 10),
  ('P02', 'Galaxy S24 AMOLED display assembly','Display',               329.00, 18,    8),
  ('P03', 'iPhone 15 replacement battery',           'Battery',          89.00, 40, 15),
  ('P04', 'Galaxy S24 replacement battery',          'Battery',          79.00, 35, 15),
  ('P05', 'iPad Air replacement battery',            'Battery',         129.00,   15, 20),
  ('P06', 'Earbud speaker driver',                   'Audio',            39.00, 60, 20),
  ('P07', 'Smartwatch rear glass panel',             'Enclosure',        59.00, 22, 10),
  ('P08', 'USB-C charging port flex cable',          'Charging Port',    26.00, 50, 20),
  ('P09', 'Smartphone loudspeaker module',           'Audio',            35.00, 30, 10),
  ('P10', 'Smartphone rear housing',                 'Enclosure',        99.00, 14,    6),
  ('P11', 'Over-ear headphone speaker driver', 'Audio',         49.00, 20, 8),
  ('P12', 'Pixel 8 OLED display assembly',       'Display', 299.00, 10, 5);

INSERT INTO SUPPLIER (SUPPLIERID, NAME, EMAIL, PHONE_NO, PAYMENT_TERMS) VALUES
('SUP01', 'Supplier SUP01', 'sup01@example.invalid', '0000000000', 'Credit'),
  ('SUP02', 'Supplier SUP02', 'sup02@example.invalid', '0000000000', 'Cash'),
  ('SUP03', 'Supplier SUP03', 'sup03@example.invalid', '0000000000', 'Credit');

WITH DATES AS (
      SELECT CAST('2026-09-01' AS DATE) AS DT
      UNION ALL
      SELECT DATEADD(DAY, 1, DT) FROM DATES WHERE DT < '2026-10-31'
  )
  INSERT INTO TAXRATE (BILL_DATE, TAX_RATE)
  SELECT DT, 0.09 FROM DATES
  OPTION (MAXRECURSION 100);

INSERT INTO DEVICE (SERIALID, COLOR, INTERNAL_STORAGE_CAPACITY,
 GENERAL_STATE, CATALOGID, CLIENTID) VALUES
('S100', 'Black', '128GB', 'Good', 'CAT01', 'C01'),
('S101', 'Silver', '256GB', 'Fair', 'CAT02', 'C01'),
('S102', 'Blue', '128GB', 'Poor', 'CAT02', 'C03'),
('S103', 'Starlight', '64GB', 'Good', 'CAT04', 'C02'),
('S104', 'Graphite', '256GB', 'Fair', 'CAT04', 'C06'),
('S105', 'Midnight', '32GB', 'Good', 'CAT06', 'C03'),
('S106', 'White', NULL, 'Fair', 'CAT08', 'C08'),
('S107', 'Black', NULL, 'Poor', 'CAT10', 'C05');

INSERT INTO SERVICETICKET (TICKETID, DATETIME_RECEIVED, CLIENTID, CLERKID) VALUES
       ('T100', '2026-09-14 09:42:00', 'C03', 'E02'),
       ('T101', '2026-09-16 14:18:00', 'C01', 'E01'),
       ('T102', '2026-09-21 11:06:00', 'C06', 'E03'),
       ('T103', '2026-10-02 16:37:00', 'C02', 'E02'),
       ('T104', '2026-10-08 10:23:00', 'C08', 'E01'),
       ('T105', '2026-10-19 13:51:00', 'C05', 'E03');

INSERT INTO SERVICEITEM
(TICKETID, SERIALID, PROBLEM_DESCRIPTION, CURRENT_STATUS, EST_REPAIR_COST) VALUES
('T100', 'S102', 'Screen flickers intermittently due to a faulty display connector', 'Completed', 185),
('T100', 'S105', 'Smartwatch rear glass panel is cracked and requires replacement', 'Completed', 95),
('T101', 'S100', 'Charging port only works when cable is held at an angle',
'Completed', 120),
('T101', 'S101', 'Rear housing is damaged and rear camera produces blurry images',
'Completed', 165),
('T102', 'S104', 'Tablet battery drains rapidly and does not hold charge', 'In Progress', 210),
('T103', 'S103', 'Device randomly restarts during normal usage', 'Completed',
135),
('T104', 'S106', 'Left earbud produces distorted audio at higher volume', 'In Progress', 75),
('T105', 'S107', 'Audio output is intermittent and Bluetooth connection drops frequently', 'Completed', 85);

INSERT INTO REPAIRPROCEDURE (TICKETID, SERIALID, PROCEDURE_NO, TYPE_OF_PROCEDURE,
STATIONID) VALUES
('T100', 'S102', 1, 'Display', 'W01'),
('T100', 'S102', 2, 'Micro-Soldering', 'W03'),

('T100', 'S105', 1, 'Enclosure', 'W05'),
('T101', 'S100', 1, 'Micro-Soldering', 'W03'),
('T101', 'S101', 1, 'Enclosure', 'W05'),
('T102', 'S104', 1, 'Battery', 'W02'),
('T102', 'S104', 2, 'Micro-Soldering', 'W03'),
('T103', 'S103', 1, 'Battery', 'W02'),
('T103', 'S103', 2, 'Micro-Soldering', 'W03'),
('T104', 'S106', 1, 'Audio', 'W04'),
('T105', 'S107', 1, 'Audio', 'W04'),
('T105', 'S107', 2, 'Micro-Soldering', 'W03');

INSERT INTO WORKSESSION (TICKETID, SERIALID, PROCEDURE_NO, WORKSESSION_NO,
 TECHNICIANID, START_TIME, END_TIME, ACTUAL_BILLABLE_HOURS) VALUES
('T100','S102',1,1,'E07','2026-09-15 09:12','2026-09-15 10:36',1.40),
('T100','S102',1,2,'E12','2026-09-15 11:07','2026-09-15 12:43',1.60),
('T100','S102',2,1,'E10','2026-09-16 09:18','2026-09-16 11:27',2.15),
('T100','S102',2,2,'E10','2026-09-16 13:06','2026-09-16 14:42',1.60),
('T100','S105',1,1,'E11','2026-09-17 09:24','2026-09-17 10:39',1.25),
('T101','S100',1,1,'E10','2026-09-17 11:13','2026-09-17 12:47',1.57),
('T101','S100',1,2,'E10','2026-09-17 14:08','2026-09-17 15:51',1.72),
('T101','S101',1,1,'E11','2026-09-18 09:16','2026-09-18 10:42',1.43),
('T102','S104',1,1,'E08','2026-09-22 09:11','2026-09-22 10:57',1.77),
('T102','S104',1,2,'E08','2026-09-22 11:23','2026-09-22 12:48',1.42),
('T102','S104',2,1,'E10','2026-09-23 09:14','2026-09-23 11:46',2.53),
('T103','S103',1,1,'E08','2026-10-03 09:26','2026-10-03 10:48',1.37),
('T103','S103',2,1,'E10','2026-10-03 11:19','2026-10-03 13:27',2.13),
('T103','S103',2,2,'E10','2026-10-03 14:11','2026-10-03 15:46',1.58),
('T104','S106',1,1,'E09','2026-10-09 09:17','2026-10-09 10:29',1.20),
('T104','S106',1,2,'E09','2026-10-09 11:06','2026-10-09 12:34',1.47),
('T105','S107',1,1,'E09','2026-10-20 09:23','2026-10-20 10:51',1.47),
('T105','S107',1,2,'E09','2026-10-20 11:14','2026-10-20 12:19',1.08),
('T105','S107',2,1,'E10','2026-10-21 09:09','2026-10-21 11:18',2.15),
('T105','S107',2,2,'E10','2026-10-21 13:17','2026-10-21 14:53',1.60);

INSERT INTO PROCEDURE_CONSUMES_PART (TICKETID, SERIALID, PROCEDURE_NO,
PART_CODE,ASSIGNED_DATETIME, QUANTITY, LOCKEDIN_PRICE) VALUES
    ('T100','S102',1,'P02','2026-09-15 09:05',1,329),
    ('T100','S102',2,'P08','2026-09-16 09:05',1,26),
    ('T100','S105',1,'P07','2026-09-17 09:10',1,59),
    ('T101','S100',1,'P08','2026-09-17 11:00',1,26),
    ('T101','S101',1,'P10','2026-09-18 09:05',1,99),
    ('T102','S104',1,'P05','2026-09-22 09:00',1,129),
    ('T102','S104',2,'P08','2026-09-23 09:00',1,26),
    ('T103','S103',1,'P05','2026-10-03 09:15',1,129),
    ('T104','S106',1,'P06','2026-10-09 09:05',1,39),

         ('T105','S107',1,'P06','2026-10-20 09:10',1,39);

INSERT INTO FINALBILL (TICKETID, BILL_DATE, PROMOTION_DISCOUNTS,
   NET_BALANCE, PAYMENT_STATUS) VALUES
  ('T100', '2026-09-17', 0.00, 859.14, 'Paid'),
  ('T101', '2026-09-19', 0.00, 395.06, 'Unpaid'),
  ('T103', '2026-10-04', 0.00, 428.04, 'Paid'),
  ('T105', '2026-10-22', 0.00, 404.50, 'Unpaid');

INSERT INTO DEVICE (SERIALID, COLOR, INTERNAL_STORAGE_CAPACITY, GENERAL_STATE,
  CATALOGID, CLIENTID) VALUES
  ('S200', 'Black',       '256GB', 'Fair',    'CAT01', 'C01'),
  ('S201', 'Violet',      '128GB', 'Good',    'CAT02', 'C02'),
  ('S202', 'Black',       NULL,     'Good',   'CAT10', 'C03'),
  ('S203', 'Graphite', NULL,        'Fair',   'CAT07', 'C07'),
  ('S204', 'Obsidian', '128GB', 'Poor',       'CAT03', 'C04'),
  ('S205', 'Silver',      '256GB', 'Good',    'CAT04', 'C03');

INSERT INTO SERVICETICKET (TICKETID, DATETIME_RECEIVED, CLIENTID, CLERKID) VALUES
  ('T200', '2026-09-02 09:30:00', 'C01', 'E01'),
  ('T201', '2026-09-05 11:15:00', 'C02', 'E02'),
  ('T202', '2026-09-09 14:00:00', 'C03', 'E03'),
  ('T203', '2026-09-12 10:45:00', 'C07', 'E01'),
  ('T204', '2026-09-16 16:20:00', 'C04', 'E02'),
  ('T205', '2026-09-20 13:10:00', 'C03', 'E03');

INSERT INTO SERVICEITEM (TICKETID, SERIALID, PROBLEM_DESCRIPTION, CURRENT_STATUS,
  EST_REPAIR_COST) VALUES
  ('T200', 'S200', 'Cracked screen after water exposure', 'Completed', 520.00),
  ('T201', 'S201', 'Battery drains within hours',                'Completed', 110.00),
  ('T202', 'S202', 'No sound from left ear cup',                 'Completed', 150.00),

('T203', 'S203', 'Cracked rear glass panel',                 'Completed',   95.00),
('T204', 'S204', 'Phone fell in pool, will not boot',        'Completed', 480.00),
('T205', 'S205', 'Swollen battery lifting screen',           'Completed', 190.00);

INSERT INTO DIAGNOSTICASSESSMENT (ASSESSMENTID, BATTERY_HEALTH_PCT,
LIQUID_DAMAGE_STATUS, ERROR_CODE, RECOMMENDED_COURSE_OF_ACTION, TECHNICIANID,
TICKETID, SERIALID) VALUES
('D200', 88,   'Tripped',        'Liquid Damage', 'Replace display, clean and re-solder corroded board', 'E07', 'T200', 'S200'),
('D201', 62,   'Not Tripped', NULL,                 'Replace battery',
'E08', 'T201', 'S201'),
('D202', NULL, 'Tripped',        'Liquid Damage', 'Replace audio driver, dry out housing',                 'E09', 'T202', 'S202'),
('D203', NULL, 'Not Tripped', NULL,                 'Replace rear glass panel',
'E11', 'T203', 'S203'),
('D204', 71,   'Tripped',        'Liquid Damage', 'Micro-solder board repair, replace display',            'E10', 'T204', 'S204'),
('D205', 54,   'Not Tripped', 'BATT-SWELL',         'Replace battery',
'E08', 'T205', 'S205');

INSERT INTO REPAIRPROCEDURE (TICKETID, SERIALID, PROCEDURE_NO, TYPE_OF_PROCEDURE,
STATIONID) VALUES
('T200', 'S200', 1, 'Display',           'W01'),
('T200', 'S200', 2, 'Micro-Soldering', 'W03'),
('T201', 'S201', 1, 'Battery',           'W02'),
('T202', 'S202', 1, 'Audio',             'W04'),
('T203', 'S203', 1, 'Enclosure',         'W05'),
('T204', 'S204', 1, 'Micro-Soldering', 'W03'),
('T204', 'S204', 2, 'Display',           'W01'),
('T205', 'S205', 1, 'Battery',           'W02');

INSERT INTO WORKSESSION (TICKETID, SERIALID, PROCEDURE_NO, WORKSESSION_NO,
TECHNICIANID, START_TIME, END_TIME, ACTUAL_BILLABLE_HOURS) VALUES
('T200', 'S200', 1, 1, 'E07', '2026-09-03 09:00:00', '2026-09-03 10:45:00', 1.75),
('T200', 'S200', 2, 1, 'E10', '2026-09-03 13:00:00', '2026-09-03 15:45:00', 2.75),
('T201', 'S201', 1, 1, 'E12', '2026-09-06 10:00:00', '2026-09-06 10:45:00', 0.75),
('T202', 'S202', 1, 1, 'E07', '2026-09-10 09:30:00', '2026-09-10 10:45:00', 1.25),
('T202', 'S202', 1, 2, 'E09', '2026-09-11 09:00:00', '2026-09-11 10:00:00', 1.00),
('T203', 'S203', 1, 1, 'E11', '2026-09-13 14:00:00', '2026-09-13 15:15:00', 1.25),
('T204', 'S204', 1, 1, 'E08', '2026-09-17 09:00:00', '2026-09-17 12:15:00', 3.25),
('T204', 'S204', 2, 1, 'E12', '2026-09-18 10:00:00', '2026-09-18 11:45:00', 1.75),
('T205', 'S205', 1, 1, 'E08', '2026-09-21 09:00:00', '2026-09-21 10:30:00', 1.50),

  ('T205', 'S205', 1, 2, 'E09', '2026-09-22 09:00:00', '2026-09-22 09:45:00', 0.75);

INSERT INTO PROCEDURE_CONSUMES_PART (TICKETID, SERIALID, PROCEDURE_NO, PART_CODE,
  ASSIGNED_DATETIME, QUANTITY, LOCKEDIN_PRICE) VALUES
  ('T200', 'S200', 1, 'P01', '2026-09-03 08:55:00', 1, 389.00),
  ('T201', 'S201', 1, 'P04', '2026-09-06 09:55:00', 1,        75.00),
  ('T202', 'S202', 1, 'P11', '2026-09-10 09:25:00', 1,        49.00),
  ('T203', 'S203', 1, 'P07', '2026-09-13 13:55:00', 1,        59.00),
  ('T204', 'S204', 1, 'P08', '2026-09-17 08:55:00', 1,        26.00),
  ('T204', 'S204', 2, 'P12', '2026-09-18 09:55:00', 1, 299.00),
  ('T205', 'S205', 1, 'P05', '2026-09-21 08:55:00', 1, 129.00);

INSERT INTO FINALBILL (TICKETID, BILL_DATE, PROMOTION_DISCOUNTS, NET_BALANCE,
  PAYMENT_STATUS) VALUES
  ('T200', '2026-09-08',     0.00, 689.70, 'Paid'),
  ('T201', '2026-09-10', 10.00,      97.01, 'Paid'),
  ('T202', '2026-09-15',     0.00, 160.50, 'Paid'),
  ('T203', '2026-09-18',     5.00,   97.01, 'Paid'),
  ('T204', '2026-09-24',     0.00, 521.57, 'Partial'),
  ('T205', '2026-09-28',     0.00, 224.00, 'Paid');

INSERT INTO WARRANTYCLAIM (TICKETID, BILL_DATE, SUBMISSION_DATE, REQUESTED_PAYOUT,
  REMEDY_VALUE, DESCRIPTION, REVIEW_STATUS, REWORK_TICKETID) VALUES
  ('T200', '2026-09-08', '2026-10-05', 520.00, 0.00,          'Screen flickering after repair (liquid damage job)', 'Rejected',         NULL),
  ('T200', '2026-09-08', '2026-10-22', 150.00, 0.00,          'Board fault returned after repair',                   'Under Review', NULL),
  ('T201', '2026-09-10', '2026-10-08', 110.00, 110.00, 'Battery still drains quickly after replacement',       'Approved',      NULL),
  ('T202', '2026-09-15', '2026-10-10', 150.00, 75.00,         'Left audio cuts out again',
  'Approved',      NULL),
  ('T202', '2026-09-15', '2026-10-20', 80.00,      0.00,      'Crackling noise after repair',                           'Under Review', NULL),
  ('T205', '2026-09-28', '2026-10-15', 190.00, 190.00, 'Battery swelling returned',
  'Approved',      NULL);

INSERT INTO PARTS (PART_CODE, PART_DESC, PART_CATEGORY, STANDARD_SALE_PRICE,
CURRENT_QTY, MIN_REORDER) VALUES
('P30', 'OLED Display Assembly', 'Display', 180.00,      3, 20),
('P31', 'Li-Ion Battery Module', 'Battery',   45.00, 40, 10);

INSERT INTO DEVICE (SERIALID, COLOR, INTERNAL_STORAGE_CAPACITY, GENERAL_STATE,
CATALOGID, CLIENTID) VALUES
('S300', 'Black',    '128GB', 'Good', 'CAT01', 'C08'),
('S301', 'Silver', '256GB', 'Fair', 'CAT04', 'C08'),
('S302', 'Blue',     '128GB', 'Good', 'CAT02', 'C01'),
('S303', 'White',    '128GB', 'Poor', 'CAT01', 'C01');

INSERT INTO SERVICETICKET (TICKETID, DATETIME_RECEIVED, CLIENTID, CLERKID) VALUES
('T300', '2026-10-26 09:15:00', 'C08', 'E01'),
('T301', '2026-10-27 10:30:00', 'C08', 'E02'),
('T302', '2026-10-15 14:00:00', 'C01', 'E03'),
('T303', '2026-11-02 11:20:00', 'C01', 'E01'),
('T304', '2026-10-31 16:00:00', 'C01', 'E03');

INSERT INTO SERVICEITEM (TICKETID, SERIALID, PROBLEM_DESCRIPTION, CURRENT_STATUS,
EST_REPAIR_COST) VALUES
('T300', 'S300', 'Battery drains within two hours',                'In Progress',
120.00),
('T301', 'S301', 'Cracked display with dead touch zones',          'In Progress',
260.00),
('T302', 'S302', 'Battery swollen and not holding charge',         'Completed',
120.00),
('T303', 'S303', 'Display flickers and shows green lines',         'Diagnosing',
260.00),
('T304', 'S302', 'Warranty rework: display fault after T302', 'In Progress',
0.00);

INSERT INTO REPAIRPROCEDURE (TICKETID, SERIALID, PROCEDURE_NO, TYPE_OF_PROCEDURE,
STATIONID) VALUES
('T300', 'S300', 1, 'Battery', 'W02'),
('T301', 'S301', 1, 'Display', 'W01'),

  ('T302', 'S302', 1, 'Battery', 'W02'),
  ('T303', 'S303', 1, 'Display', 'W01'),
  ('T304', 'S302', 1, 'Display', 'W01');

INSERT INTO WORKSESSION (TICKETID, SERIALID, PROCEDURE_NO, WORKSESSION_NO,
  TECHNICIANID, START_TIME, END_TIME, ACTUAL_BILLABLE_HOURS) VALUES
  ('T302', 'S302', 1, 1, 'E08', '2026-10-16 10:00:00', '2026-10-16 11:00:00', 1.00);

INSERT INTO PROCEDURE_CONSUMES_PART (TICKETID, SERIALID, PROCEDURE_NO, PART_CODE,
  ASSIGNED_DATETIME, QUANTITY, LOCKEDIN_PRICE) VALUES
  ('T302', 'S302', 1, 'P04', '2026-10-16 09:55:00', 1, 79.00);

INSERT INTO FINALBILL (TICKETID, BILL_DATE, PROMOTION_DISCOUNTS, NET_BALANCE,
  PAYMENT_STATUS) VALUES
  ('T302', '2026-10-22', 0.00, 118.81, 'Paid');

INSERT INTO WARRANTYCLAIM (TICKETID, BILL_DATE, SUBMISSION_DATE, REQUESTED_PAYOUT,
  REMEDY_VALUE, DESCRIPTION, REVIEW_STATUS, REWORK_TICKETID) VALUES
  ('T302', '2026-10-22', '2026-10-30', 180.00, 180.00, 'Display flex damaged during T302 battery replacement; display to be replaced under warranty.', 'Approved',
  'T304');

INSERT INTO DEVICE (SERIALID, COLOR, INTERNAL_STORAGE_CAPACITY, GENERAL_STATE,
  CATALOGID, CLIENTID) VALUES
  ('S401', 'Black', '128GB', 'Fair', 'CAT01', 'C01'),
  ('S402', 'Blue', '256GB', 'Fair', 'CAT02', 'C01'),
  ('S403', 'Black', '128GB', 'Fair', 'CAT03', 'C01'),
  ('S404', 'Pink', '256GB', 'Poor', 'CAT01', 'C01'),
  ('S405', 'Grey', '128GB', 'Fair', 'CAT02', 'C01'),

('S406', 'Blue', '128GB', 'Fair', 'CAT04', 'C01'),
('S407', 'Grey', '256GB', 'Fair', 'CAT05', 'C01'),
('S408', 'Purple', '128GB', 'Fair', 'CAT04', 'C01');

INSERT INTO SERVICETICKET (TICKETID, DATETIME_RECEIVED, CLIENTID, CLERKID) VALUES
('T401', '2026-10-03T09:15:00', 'C01', 'E01'),
('T402', '2026-10-08T11:30:00', 'C01', 'E02'),
('T403', '2026-10-14T14:00:00', 'C01', 'E03'),
('T404', '2026-10-21T10:45:00', 'C01', 'E01'),
('T405', '2026-10-28T16:20:00', 'C01', 'E02'),
('T406', '2026-09-05T10:00:00', 'C01', 'E01'),
('T407', '2026-09-19T13:25:00', 'C01', 'E02'),
('T408', '2026-08-25T15:40:00', 'C01', 'E03');

INSERT INTO SERVICEITEM (TICKETID, SERIALID, PROBLEM_DESCRIPTION, CURRENT_STATUS,
EST_REPAIR_COST) VALUES
('T401', 'S401', 'Screen scratches affecting visibility', 'Received', 180.00),
('T402', 'S402', 'Battery drains rapidly', 'Received', 100.00),
('T403', 'S403', 'Charging disconnects intermittently', 'Received', 90.00),
('T404', 'S404', 'Rear glass is cracked', 'Received', 130.00),
('T405', 'S405', 'Speaker volume is unusually low', 'Received', 80.00),
('T406', 'S406', 'Display flickers during use', 'Received', 220.00),
('T407', 'S407', 'Battery lasts less than two hours', 'Received', 150.00),
('T408', 'S408', 'Cable connection is loose', 'Received', 110.00);

INSERT INTO PURCHASEORDER (ORDER_NO, SUPPLIERID, ORDER_DATE, ORDER_STATUS,
EXPECTED_DELIVERY, TOTAL_COST) VALUES
('PO401', 'SUP01', '2026-09-15', 'Received', '2026-09-22', 2100.00),
('PO402', 'SUP02', '2026-10-05', 'Received', '2026-10-12', 2180.00),
('PO403', 'SUP03', '2026-10-20', 'Pending', '2026-11-02', 2200.00);

INSERT INTO RESTOCKREQUESTS (PART_CODE, REQ_NO, REQ_DATE, REQ_QTY, REQ_STATUS,
EMPLOYEEID, ORDER_NO) VALUES
('P05', 'R401', '2026-09-10', 20, 'Received', 'E06', 'PO401'),
('P05', 'R402', '2026-10-01', 12, 'Received', 'E06', 'PO402'),
('P05', 'R403', '2026-10-02', 8, 'Received', 'E06', 'PO402'),
('P05', 'R404', '2026-10-18', 20, 'Ordered', 'E06', 'PO403'),
('P05', 'R405', '2026-10-25', 10, 'Pending', 'E06', NULL),
('P05', 'R406', '2026-10-30', 15, 'Pending', 'E06', NULL);
