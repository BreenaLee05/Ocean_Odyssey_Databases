/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T5-oo-select.sql

/* (a) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT c.country_code,
       country_name,
       COUNT(*) AS no_passengers,
    -- (ROUND( COUNT(*) * 100 / (SELECT COUNT(*) FROM passenger), 2 )) 
    -- AS PERCENT_PASSENGERS
       lpad(
           ltrim(to_char(
               COUNT(*) * 100 /(
                   SELECT COUNT(*)
                     FROM passenger
               ),
               '990.0'
           ) || '%'),
           18,
           ' '
       ) AS percent_passengers
  FROM passenger p
  JOIN address a
ON ( p.address_id = a.address_id )
  JOIN country c
ON ( a.country_code = c.country_code )
 GROUP BY c.country_code,
          country_name
HAVING COUNT(*) = (
    SELECT MAX(passenger_count)
      FROM (
        SELECT COUNT(*) AS passenger_count
          FROM passenger p2
          JOIN address a2
        ON ( p2.address_id = a2.address_id )
         GROUP BY a2.country_code
    )
)
 ORDER BY c.country_code;


/* (b) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT *
  FROM (
    SELECT c.cruise_id,
           cruise_name,
           TRIM(to_char(
               cruise_depart_dt,
               'Dy DD FMMonth YYYY HH:'
           ))
           || lpad(
               to_char(
                   cruise_depart_dt,
                   'MI'
               ),
               2,
               '0'
           )
           || to_char(
               cruise_depart_dt,
               ' AM'
           ) AS departure_date_time,
           s.ship_code
           || ' '
           || ship_name AS ship_details,
           CASE upper(passenger_gender)
               WHEN 'M' THEN
                   'Male'
               WHEN 'F' THEN
                   'Female'
               WHEN 'X' THEN
                   'Other'
           END AS category,
           COUNT(p.passenger_id) AS passenger_count
      FROM manifest m
      JOIN passenger p
    ON ( m.passenger_id = p.passenger_id )
      JOIN cruise c
    ON ( m.cruise_id = c.cruise_id )
      JOIN ship s
    ON ( m.ship_code = s.ship_code )
     GROUP BY c.cruise_id,
              cruise_name,
              TRIM(to_char(
                  cruise_depart_dt,
                  'Dy DD FMMonth YYYY HH:'
              ))
              || lpad(
                  to_char(
                      cruise_depart_dt,
                      'MI'
                  ),
                  2,
                  '0'
              )
              || to_char(
                  cruise_depart_dt,
                  ' AM'
              ),
              s.ship_code
              || ' '
              || s.ship_name,
              CASE upper(passenger_gender)
                  WHEN 'M' THEN
                      'Male'
                  WHEN 'F' THEN
                      'Female'
                  WHEN 'X' THEN
                      'Other'
              END
    HAVING COUNT(*) > 0
    UNION ALL
    SELECT c.cruise_id,
           cruise_name,
           TRIM(to_char(
               cruise_depart_dt,
               'Dy DD FMMonth YYYY HH:'
           ))
           || lpad(
               to_char(
                   cruise_depart_dt,
                   'MI'
               ),
               2,
               '0'
           )
           || to_char(
               cruise_depart_dt,
               ' AM'
           ) AS departure_date_time,
           s.ship_code
           || ' '
           || ship_name AS ship_details,
           'Total Count' AS category,
           COUNT(p.passenger_id) AS passenger_count
      FROM manifest m
      JOIN passenger p
    ON ( m.passenger_id = p.passenger_id )
      JOIN cruise c
    ON ( m.cruise_id = c.cruise_id )
      JOIN ship s
    ON ( m.ship_code = s.ship_code )
     GROUP BY c.cruise_id,
              cruise_name,
              TRIM(to_char(
                  cruise_depart_dt,
                  'Dy DD FMMonth YYYY HH:'
              ))
              || lpad(
                  to_char(
                      cruise_depart_dt,
                      'MI'
                  ),
                  2,
                  '0'
              )
              || to_char(
                  cruise_depart_dt,
                  ' AM'
              ),
              s.ship_code
              || ' '
              || s.ship_name
)
 ORDER BY cruise_id,
          CASE
              WHEN category = 'Female'      THEN
                  1
              WHEN category = 'Male'        THEN
                  2
              WHEN category = 'Other'       THEN
                  3
              WHEN category = 'Total Count' THEN
                  4
          END;



/* (c) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT c.cruise_id
       || ' : '
       || cruise_name AS cruise,
       trunc(cruise_arrive_dt - cruise_depart_dt)
       || ' days '
       || trunc(MOD(
           (cruise_arrive_dt - cruise_depart_dt) * 24,
           24
       ))
       || ' hours' AS cruise_duration,
       COUNT(m.passenger_id) AS total_passengers,
       SUM(
           CASE
               WHEN guardian_id IS NOT NULL THEN
                   1
               ELSE
                   0
           END
       ) AS minors,
       round(
           avg(trunc(months_between(
               sysdate,
               passenger_dob
           )) / 12),
           1
       ) AS avg_age,
       COUNT(DISTINCT a.country_code) AS countries,
       ltrim(to_char(
           cruise_cost_pp,
           '$99,990.00'
       )) AS cruisecost,
       ship_name,
       oper_comp_name,
       country_name AS ship_country
  FROM manifest m
  JOIN cruise c
ON ( m.cruise_id = c.cruise_id )
  JOIN passenger p
ON ( m.passenger_id = p.passenger_id )
  JOIN address a
ON ( p.address_id = a.address_id )
  JOIN ship s
ON ( m.ship_code = s.ship_code )
  JOIN country ct
ON ( s.country_code = ct.country_code )
  JOIN operator o
ON ( s.oper_id = o.oper_id )
 GROUP BY c.cruise_id
          || ' : '
          || cruise_name,
          trunc(cruise_arrive_dt - cruise_depart_dt)
          || ' days '
          || trunc(MOD(
              (cruise_arrive_dt - cruise_depart_dt) * 24,
              24
          ))
          || ' hours',
          ltrim(to_char(
              cruise_cost_pp,
              '$99,990.00'
          )),
          ship_name,
          oper_comp_name,
          country_name
HAVING COUNT(m.passenger_id) > (
    SELECT AVG(passenger_count)
      FROM (
        SELECT COUNT(passenger_id) AS passenger_count
          FROM manifest
         GROUP BY cruise_id
    )
)
 ORDER BY total_passengers DESC,
          cruise;



COMMIT;