/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-oo-insert.sql

-- Task 2 Load the ADDRESS, PASSENGER and MANIFEST tables with your own
-- test data following the data requirements expressed in the brief

-- =======================================
-- ADDRESS
-- =======================================
INSERT INTO address VALUES ( 1,
                             '123 Main St',
                             'Melbourne',
                             '3000',
                             'AUS' );
INSERT INTO address VALUES ( 2,
                             '45 King Rd',
                             'Sydney',
                             '2000',
                             'AUS' );
INSERT INTO address VALUES ( 3,
                             '8 Bay Rd',
                             'Perth',
                             '6000',
                             'AUS' );
INSERT INTO address VALUES ( 4,
                             '10 Queen Ave',
                             'Auckland',
                             '1010',
                             'NZL' );
INSERT INTO address VALUES ( 5,
                             '78 River Dr',
                             'Christchurch',
                             '8011',
                             'NZL' );
INSERT INTO address VALUES ( 6,
                             '15 Harbor Way',
                             'Wellington',
                             '6011',
                             'NZL' );
INSERT INTO address VALUES ( 7,
                             '22 Ocean Blvd',
                             'Honolulu',
                             '96815',
                             'USA' );
INSERT INTO address VALUES ( 8,
                             '56 Sunset St',
                             'Los Angeles',
                             '90001',
                             'USA' );
INSERT INTO address VALUES ( 9,
                             '77 Palm St',
                             'Toronto',
                             'M4B1B3',
                             'CAN' );
INSERT INTO address VALUES ( 10,
                             '99 Broadway Ave',
                             'Vancouver',
                             'V5K0A1',
                             'CAN' );



-- =======================================
-- PASSENGER
-- =======================================
INSERT INTO passenger VALUES ( 1,
                               'Alice',
                               'Brown',
                               TO_DATE('14-May-2008','dd-Mon-yyyy'),
                               'F',
                               '+61412000001',
                               'N',
                               1,
                               8 );   -- under 18
INSERT INTO passenger VALUES ( 2,
                               'Ben',
                               'Lee',
                               TO_DATE('22-Nov-1990','dd-Mon-yyyy'),
                               'M',
                               '+61412000002',
                               'Y',
                               2,
                               NULL );
INSERT INTO passenger VALUES ( 3,
                               'Chloe',
                               'Smith',
                               TO_DATE('03-Jan-2012','dd-Mon-yyyy'),
                               'F',
                               '+61412000003',
                               'N',
                               3,
                               2 );    -- under 18
INSERT INTO passenger VALUES ( 4,
                               'Daniel',
                               'Ng',
                               TO_DATE('17-Feb-1985','dd-Mon-yyyy'),
                               'X',
                               '+64412000004',
                               'N',
                               4,
                               NULL );
INSERT INTO passenger VALUES ( 5,
                               'Ella',
                               'Tan',
                               TO_DATE('05-Sep-2010','dd-Mon-yyyy'),
                               'F',
                               '+64412000005',
                               'N',
                               5,
                               4 );        -- under 18
INSERT INTO passenger VALUES ( 6,
                               'Frank',
                               'Wong',
                               TO_DATE('25-Dec-1978','dd-Mon-yyyy'),
                               'M',
                               '+64412000006',
                               'N',
                               6,
                               NULL );
INSERT INTO passenger VALUES ( 7,
                               'Grace',
                               'Adams',
                               TO_DATE('19-Jul-2011','dd-Mon-yyyy'),
                               'X',
                               '+11412000007',
                               'Y',
                               7,
                               6 );     -- under 18
INSERT INTO passenger VALUES ( 8,
                               'Henry',
                               'Lim',
                               TO_DATE('08-Mar-2005','dd-Mon-yyyy'),
                               'M',
                               '+61412000008',
                               'N',
                               1,
                               NULL );
INSERT INTO passenger VALUES ( 9,
                               'Ivy',
                               'Wells',
                               TO_DATE('12-Jun-1995','dd-Mon-yyyy'),
                               'F',
                               '+10412000009',
                               'N',
                               9,
                               NULL );
INSERT INTO passenger VALUES ( 10,
                               'Jack',
                               'Nguyen',
                               TO_DATE('01-Aug-1980','dd-Mon-yyyy'),
                               'X',
                               '+10412000010',
                               'N',
                               10,
                               NULL );
INSERT INTO passenger VALUES ( 11,
                               'Karen',
                               'Lopez',
                               TO_DATE('18-Feb-2013','dd-Mon-yyyy'),
                               'F',
                               '+61041200001',
                               'Y',
                               3,
                               10 );   -- under 18
INSERT INTO passenger VALUES ( 12,
                               'Liam',
                               'Patel',
                               TO_DATE('24-May-1999','dd-Mon-yyyy'),
                               'M',
                               '+61412000012',
                               'N',
                               2,
                               NULL );
INSERT INTO passenger VALUES ( 13,
                               'Mia',
                               'Chong',
                               TO_DATE('03-Nov-2000','dd-Mon-yyyy'),
                               'X',
                               '+11412000013',
                               'N',
                               8,
                               NULL );
INSERT INTO passenger VALUES ( 14,
                               'Noah',
                               'Singh',
                               TO_DATE('21-Sep-1988','dd-Mon-yyyy'),
                               'M',
                               '+61412000014',
                               'N',
                               1,
                               NULL );
INSERT INTO passenger VALUES ( 15,
                               'Olivia',
                               'King',
                               TO_DATE('30-Apr-1993','dd-Mon-yyyy'),
                               'F',
                               '+10412000015',
                               'N',
                               9,
                               NULL );
INSERT INTO passenger VALUES ( 16,
                               'Peter',
                               'Hall',
                               TO_DATE('16-Jun-2000','dd-Mon-yyyy'),
                               'X',
                               '+10412000016',
                               'Y',
                               7,
                               NULL );
INSERT INTO passenger VALUES ( 17,
                               'Quinn',
                               'Olsen',
                               TO_DATE('25-Jan-1975','dd-Mon-yyyy'),
                               'X',
                               '+64412000017',
                               'N',
                               4,
                               NULL );
INSERT INTO passenger VALUES ( 18,
                               'Ruby',
                               'Ng',
                               TO_DATE('22-Oct-2000','dd-Mon-yyyy'),
                               'F',
                               '+64412000018',
                               'N',
                               5,
                               NULL );
INSERT INTO passenger VALUES ( 19,
                               'Sam',
                               'Harris',
                               TO_DATE('04-Mar-1984','dd-Mon-yyyy'),
                               'M',
                               '+64412000019',
                               'N',
                               6,
                               NULL );
INSERT INTO passenger VALUES ( 20,
                               'Tina',
                               'White',
                               TO_DATE('09-Jul-1992','dd-Mon-yyyy'),
                               'F',
                               '+10412000020',
                               'N',
                               10,
                               NULL );



-- =======================================
-- MANIFEST
-- =======================================
-- Cruise 1 on ship 101 (departure: 02-Jun-2025 10:00)
INSERT INTO manifest VALUES ( 1,
                              1,
                              1,
                              TO_DATE('01-Jun-2025 17:00','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1011' );
INSERT INTO manifest VALUES ( 2,
                              8,
                              1,
                              TO_DATE('01-Jun-2025 17:00','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1011' ); -- passenger 8 1st cruise
INSERT INTO manifest VALUES ( 3,
                              3,
                              1,
                              TO_DATE('02-Jun-2025 08:45','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1012' );
INSERT INTO manifest VALUES ( 4,
                              2,
                              1,
                              TO_DATE('02-Jun-2025 08:45','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1012' );
INSERT INTO manifest VALUES ( 5,
                              4,
                              1,
                              NULL,
                              101,
                              '1013' ); -- no show

-- Cruise 2 on ship 102 (departure: 16-Jun-2025 9:00)
INSERT INTO manifest VALUES ( 6,
                              17,
                              2,
                              TO_DATE('16-Jun-2025 07:30','dd-Mon-yyyy hh24:mi'),
                              102,
                              '2001' ); -- passenger 17 1st cruise 
INSERT INTO manifest VALUES ( 7,
                              2,
                              2,
                              TO_DATE('16-Jun-2025 07:30','dd-Mon-yyyy hh24:mi'),
                              102,
                              '2002' ); 

-- Cruise 3 on ship 103 (departure: 16-Jun-2025 9:00)
INSERT INTO manifest VALUES ( 8,
                              7,
                              3,
                              NULL,
                              103,
                              '210' ); -- no show
INSERT INTO manifest VALUES ( 9,
                              6,
                              3,
                              TO_DATE('11-Nov-2025 07:30','dd-Mon-yyyy hh24:mi'),
                              103,
                              '210' ); -- future
INSERT INTO manifest VALUES ( 10,
                              8,
                              3,
                              TO_DATE('11-Nov-2025 07:45','dd-Mon-yyyy hh24:mi'),
                              103,
                              '110' ); -- future -- passenger 8 2nd cruise
INSERT INTO manifest VALUES ( 11,
                              12,
                              3,
                              TO_DATE('15-Jun-2025 14:30','dd-Mon-yyyy hh24:mi'),
                              103,
                              '111' );
INSERT INTO manifest VALUES ( 12,
                              4,
                              3,
                              TO_DATE('15-Jun-2025 15:45','dd-Mon-yyyy hh24:mi'),
                              103,
                              '112' );
INSERT INTO manifest VALUES ( 13,
                              5,
                              3,
                              TO_DATE('15-Jun-2025 15:45','dd-Mon-yyyy hh24:mi'),
                              103,
                              '112' );
INSERT INTO manifest VALUES ( 14,
                              9,
                              3,
                              TO_DATE('16-Jun-2025 06:15','dd-Mon-yyyy hh24:mi'),
                              103,
                              '113' );
INSERT INTO manifest VALUES ( 15,
                              10,
                              3,
                              TO_DATE('16-Jun-2025 07:50','dd-Mon-yyyy hh24:mi'),
                              103,
                              '114' );

-- Cruise 4 on ship 101 (departure: 07-Jul-2025 14:00)
INSERT INTO manifest VALUES ( 16,
                              1,
                              4,
                              TO_DATE('06-Jul-2025 23:00','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1012' );
INSERT INTO manifest VALUES ( 17,
                              8,
                              4,
                              TO_DATE('06-Jul-2025 23:00','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1012' ); -- passenger 8 3rd cruise
INSERT INTO manifest VALUES ( 18,
                              11,
                              4,
                              TO_DATE('07-Jul-2025 7:30','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1011' );
INSERT INTO manifest VALUES ( 19,
                              10,
                              4,
                              TO_DATE('07-Jul-2025 7:35','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1011' );
INSERT INTO manifest VALUES ( 20,
                              13,
                              4,
                              TO_DATE('07-Jul-2025 13:00','dd-Mon-yyyy hh24:mi'),
                              101,
                              '1004' );

-- Cruise 5 on ship 102 (departure: 08-Jul-2025 10:30)
INSERT INTO manifest VALUES ( 21,
                              14,
                              5,
                              TO_DATE('07-Jul-2025 15:30','dd-Mon-yyyy hh24:mi'),
                              102,
                              '2001' );
INSERT INTO manifest VALUES ( 22,
                              15,
                              5,
                              TO_DATE('07-Jul-2025 17:45','dd-Mon-yyyy hh24:mi'),
                              102,
                              '2001' );
INSERT INTO manifest VALUES ( 23,
                              16,
                              5,
                              TO_DATE('08-Jul-2025 05:00','dd-Mon-yyyy hh24:mi'),
                              102,
                              '2003' );
INSERT INTO manifest VALUES ( 24,
                              17,
                              5,
                              TO_DATE('08-Jul-2025 06:35','dd-Mon-yyyy hh24:mi'),
                              102,
                              '2004' ); -- passenger 17 2nd cruise
INSERT INTO manifest VALUES ( 25,
                              18,
                              5,
                              TO_DATE('08-Jul-2025 07:35','dd-Mon-yyyy hh24:mi'),
                              102,
                              '2011' );
INSERT INTO manifest VALUES ( 26,
                              19,
                              5,
                              TO_DATE('08-Jul-2025 09:00','dd-Mon-yyyy hh24:mi'),
                              102,
                              '4002' );

-- Additional rows to reach 30 entries (assume cruise 6 departure: 18-Sep-2025 16:00)
INSERT INTO manifest VALUES ( 27,
                              20,
                              6,
                              TO_DATE('18-Sep-2025 08:45','dd-Mon-yyyy hh24:mi'),
                              103,
                              '111' );
INSERT INTO manifest VALUES ( 28,
                              6,
                              6,
                              TO_DATE('18-Sep-2025 10:50','dd-Mon-yyyy hh24:mi'),
                              103,
                              '112' );
INSERT INTO manifest VALUES ( 29,
                              8,
                              6,
                              TO_DATE('18-Sep-2025 12:55','dd-Mon-yyyy hh24:mi'),
                              103,
                              '113' ); -- passenger 8 4th cruise
INSERT INTO manifest VALUES ( 30,
                              17,
                              6,
                              TO_DATE('18-Sep-2025 14:00','dd-Mon-yyyy hh24:mi'),
                              103,
                              '114' ); -- passenger 17 3rd cruise

COMMIT;