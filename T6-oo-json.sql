/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-oo-json.sql

-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
   SET PAGESIZE 100

-- Assumptions: Since the PASSENGER table records all registered passenger
--              when they make their fist cruise booking with Ocean Odyssey,
--              data for passengers who have booked and cancelled their booking 
--              will not be removed from the PASSENGER table. The NULL for cruise_id
--              will be represented by 0 instead of '-'.
SELECT
    JSON_OBJECT(
        '_id' VALUE p.passenger_id,
                'passenger_name' VALUE TRIM(p.passenger_fname
                                            || ' ' || p.passenger_lname),
                'passenger_dob' VALUE to_char(
            p.passenger_dob,
            'DD-Mon-YYYY'
        ),
                'passenger_contact' VALUE nvl(
            p.passenger_contact,
            '-'
        ),
                'guardian_name' VALUE nvl(
            (
                SELECT TRIM(g.passenger_fname
                            || ' ' || g.passenger_lname)
                  FROM passenger g
                 WHERE g.passenger_id = p.guardian_id
            ),
            '-'
        ),
                'address' VALUE
            JSON_OBJECT(
                'street' VALUE a.address_street,
                        'town' VALUE a.address_town,
                        'postcode' VALUE a.address_pcode,
                        'country' VALUE ct.country_name
            ),
                'no_of_cruises' VALUE COUNT(m.cruise_id),
                'cruises' VALUE JSON_ARRAYAGG(
            JSON_OBJECT(
                'cruise_id' VALUE nvl(
                    m.cruise_id,
                    0
                ),
                        'cruise_name' VALUE nvl(
                    c.cruise_name,
                    '-'
                ),
                        'board_datetime' VALUE nvl(
                    to_char(
                        manifest_board_datetime,
                        'DD-Mon-YYYY HH24:MI'
                    ),
                    '-'
                ),
                        'cabin_no' VALUE nvl(
                    m.cabin_no,
                    '-'
                ),
                        'cabin_class' VALUE(
                    CASE upper(cb.cabin_class)
                        WHEN 'I' THEN
                            'Interior'
                        WHEN 'O' THEN
                            'Ocean View'
                        WHEN 'B' THEN
                            'Balcony'
                        WHEN 'S' THEN
                            'Suite'
                        ELSE
                            '-'
                    END
                )
            )
        )
    FORMAT JSON)
    || ','
  FROM passenger p
  LEFT OUTER JOIN manifest m
ON ( p.passenger_id = m.passenger_id )
  LEFT OUTER JOIN cruise c
ON ( m.cruise_id = c.cruise_id )
  LEFT OUTER JOIN cabin cb
ON ( m.ship_code = cb.ship_code
   AND m.cabin_no = cb.cabin_no )
  LEFT OUTER JOIN address a
ON ( p.address_id = a.address_id )
  LEFT OUTER JOIN country ct
ON ( a.country_code = ct.country_code )
 GROUP BY p.passenger_id,
          p.passenger_fname,
          p.passenger_lname,
          p.passenger_dob,
          p.passenger_contact,
          p.guardian_id,
          a.address_street,
          a.address_town,
          a.address_pcode,
          ct.country_name
 ORDER BY p.passenger_id;

COMMIT;