--****PLEASE ENTER YOUR DETAILS BELOW****
--T3-oo-dm.sql

--(a)

-- Drop sequence commands
DROP SEQUENCE address_seq;
DROP SEQUENCE passenger_seq;
DROP SEQUENCE manifest_seq;

-- Sequence for ADDRESS
CREATE SEQUENCE address_seq START WITH 500 INCREMENT BY 5;

-- Sequence for PASSENGER
CREATE SEQUENCE passenger_seq START WITH 500 INCREMENT BY 5;

-- Sequence for MANIFEST
CREATE SEQUENCE manifest_seq START WITH 500 INCREMENT BY 5;


--(b)

-- Add new address for the family of Dominik Kohl into ADDRESS
INSERT INTO address VALUES ( address_seq.NEXTVAL,
                             '23 Banksia Avenue',
                             'Melbourne',
                             '3000',
                             'AUS' );


-- Add new passenger - Dominik Kohl (Father) into PASSENGER
INSERT INTO passenger VALUES ( passenger_seq.NEXTVAL,
                               'Dominik',
                               'Kohl',
                               TO_DATE('09-Sep-1978','dd-Mon-yyyy'),
                               'M',
                               '+61493336312',
                               'N',
                               address_seq.CURRVAL,
                               NULL );

-- Add new passenger - Stella Kohl (Daughter 1) into PASSENGER
INSERT INTO passenger VALUES ( passenger_seq.NEXTVAL,
                               'Stella',
                               'Kohl',
                               TO_DATE('09-May-2010','dd-Mon-yyyy'),
                               'F',
                               NULL,
                               'N',
                               address_seq.CURRVAL,
                               (
                                   SELECT passenger_id
                                     FROM passenger
                                    WHERE upper(passenger_fname) = upper('Dominik')
                                      AND upper(passenger_lname) = upper('Kohl')
                               ) );

-- Add new passenger - Poppy Kohl (Daughter 2) into PASSENGER
INSERT INTO passenger VALUES ( passenger_seq.NEXTVAL,
                               'Poppy',
                               'Kohl',
                               TO_DATE('20-Sep-2022','dd-Mon-yyyy'),
                               'F',
                               NULL,
                               'N',
                               address_seq.CURRVAL,
                               (
                                   SELECT passenger_id
                                     FROM passenger
                                    WHERE upper(passenger_fname) = upper('Dominik')
                                      AND upper(passenger_lname) = upper('Kohl')
                               ) );


-- Add new manifest - Dominok Kohl (Father) into MANIFEST
INSERT INTO manifest VALUES ( manifest_seq.NEXTVAL,
                              (
                                  SELECT passenger_id
                                    FROM passenger
                                   WHERE upper(passenger_fname) = upper('Dominik')
                                     AND upper(passenger_lname) = upper('Kohl')
                              ),
                              (
                                  SELECT cruise_id
                                    FROM cruise
                                   WHERE upper(cruise_name) = upper('MELBOURNE TO SINGAPORE'
                                   )
                                     AND cruise_depart_dt = TO_DATE('30-Nov-2025 09:30'
                                     ,'dd-Mon-yyyy hh24:mi')
                              ),
                              TO_DATE('30-Nov-2025 09:30','dd-Mon-yyyy hh24:mi'),
                              (
                                  SELECT ship_code
                                    FROM cruise
                                   WHERE upper(cruise_name) = upper('MELBOURNE TO SINGAPORE'
                                   )
                                     AND cruise_depart_dt = TO_DATE('30-Nov-2025 09:30'
                                     ,'dd-Mon-yyyy hh24:mi')
                              ),
                              '8035' );

-- Add new manifest - Stella Kohl (Daughter 1) into MANIFEST
INSERT INTO manifest VALUES ( manifest_seq.NEXTVAL,
                              (
                                  SELECT passenger_id
                                    FROM passenger
                                   WHERE upper(passenger_fname) = upper('Stella')
                                     AND upper(passenger_lname) = upper('Kohl')
                              ),
                              (
                                  SELECT cruise_id
                                    FROM cruise
                                   WHERE upper(cruise_name) = upper('MELBOURNE TO SINGAPORE'
                                   )
                                     AND cruise_depart_dt = TO_DATE('30-Nov-2025 09:30'
                                     ,'dd-Mon-yyyy hh24:mi')
                              ),
                              TO_DATE('30-Nov-2025 09:30','dd-Mon-yyyy hh24:mi'),
                              (
                                  SELECT ship_code
                                    FROM cruise
                                   WHERE upper(cruise_name) = upper('MELBOURNE TO SINGAPORE'
                                   )
                                     AND cruise_depart_dt = TO_DATE('30-Nov-2025 09:30'
                                     ,'dd-Mon-yyyy hh24:mi')
                              ),
                              '8035' );

-- Add new manifest - Poppy Kohl (Daughter 2) into MANIFEST
INSERT INTO manifest VALUES ( manifest_seq.NEXTVAL,
                              (
                                  SELECT passenger_id
                                    FROM passenger
                                   WHERE upper(passenger_fname) = upper('Poppy')
                                     AND upper(passenger_lname) = upper('Kohl')
                              ),
                              (
                                  SELECT cruise_id
                                    FROM cruise
                                   WHERE upper(cruise_name) = upper('MELBOURNE TO SINGAPORE'
                                   )
                                     AND cruise_depart_dt = TO_DATE('30-Nov-2025 09:30'
                                     ,'dd-Mon-yyyy hh24:mi')
                              ),
                              TO_DATE('30-Nov-2025 09:30','dd-Mon-yyyy hh24:mi'),
                              (
                                  SELECT ship_code
                                    FROM cruise
                                   WHERE upper(cruise_name) = upper('MELBOURNE TO SINGAPORE'
                                   )
                                     AND cruise_depart_dt = TO_DATE('30-Nov-2025 09:30'
                                     ,'dd-Mon-yyyy hh24:mi')
                              ),
                              '8035' );

-- end of single transaction
COMMIT;


--(c)

-- Cancel booking for Stella Kohl
-- Assumption: Kohl family does not have any other cruise bookings
--             in the system, therefore, cruise_id not need to be
--             checked.
DELETE FROM manifest
 WHERE passenger_id = (
    SELECT passenger_id
      FROM passenger
     WHERE upper(passenger_fname) = upper('Stella')
       AND upper(passenger_lname) = upper('Kohl')
);

-- Update cabin from 8035 to 9015
-- Assumption: It is assumed that cabin '8035' can also be 
--             an existing cabin in other ships
SELECT *
  FROM manifest;

UPDATE manifest
   SET
    cabin_no = '9015'
 WHERE passenger_id IN (
    SELECT passenger_id
      FROM passenger
     WHERE upper(passenger_fname) = upper('Dominik')
        OR upper(passenger_fname) = upper('Poppy')
       AND upper(passenger_lname) = upper('Kohl')
);

COMMIT;



--(d)

-- Cancel booking for Dominik Kohl and Poppy Kohl
DELETE FROM manifest
 WHERE passenger_id IN (
    SELECT passenger_id
      FROM passenger
     WHERE upper(passenger_fname) = upper('Dominik')
        OR upper(passenger_fname) = upper('Poppy')
       AND upper(passenger_lname) = upper('Kohl')
)
   AND cruise_id = (
    SELECT cruise_id
      FROM cruise
     WHERE upper(cruise_name) = upper('MELBOURNE TO SINGAPORE')
       AND cruise_depart_dt = TO_DATE('30-Nov-2025 09:30','dd-Mon-yyyy hh24:mi')
);



COMMIT;