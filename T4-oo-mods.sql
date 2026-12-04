--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-oo-mods.sql

--(a)
-- Drop table statements;
DROP TABLE maintenance CASCADE CONSTRAINTS PURGE;
DROP TABLE ship_maintenance CASCADE CONSTRAINTS PURGE;


-- adding MAINTENANCE table
-- Assumption: actual start and end datetime cannot be NOT NULL
--             because some ships may yet to do maintenance.
CREATE TABLE maintenance (
    main_id                 NUMBER(8) NOT NULL,
    main_sch_start_dt       DATE NOT NULL,
    main_sch_end_dt         DATE NOT NULL,
    main_type               VARCHAR2(30) NOT NULL,
    main_act_start_datetime DATE,
    main_act_end_datetime   DATE
);

-- Comments in MAINTENANCE
COMMENT ON COLUMN maintenance.main_id IS
    'Maintenance unique identifier';

COMMENT ON COLUMN maintenance.main_sch_start_dt IS
    'Maintenance scheduled start date';

COMMENT ON COLUMN maintenance.main_sch_end_dt IS
    'Maintenance scheduled end date';

COMMENT ON COLUMN maintenance.main_type IS
    'Maintenance Type';

COMMENT ON COLUMN maintenance.main_act_start_datetime IS
    'Maintenance actual start date and time';

COMMENT ON COLUMN maintenance.main_act_end_datetime IS
    'Maintenance actual end date and time';


-- Add primary key and check constraints
ALTER TABLE maintenance ADD CONSTRAINT maintenance_pk PRIMARY KEY ( main_id );

ALTER TABLE maintenance
    ADD CONSTRAINT ck_main_type
        CHECK ( main_type IN ( 'Preventive Maintenance',
                               'Breakdown Maintenance',
                               'Condition-Based Maintenance' ) );


-- adding SHIP_MAINTENANCE table
CREATE TABLE ship_maintenance (
    ship_code NUMBER(4) NOT NULL,
    main_id   NUMBER(8) NOT NULL
);

--  Comments in SHIP_MAINTENANCE
COMMENT ON COLUMN ship_maintenance.ship_code IS
    'Unique identifier for ship requiring maintenance';

COMMENT ON COLUMN ship_maintenance.main_id IS
    'Maintenance unique identifier';

-- Add primary keys
ALTER TABLE ship_maintenance ADD CONSTRAINT ship_maintenance_pk PRIMARY KEY ( ship_code
,
                                                                              main_id
                                                                              );
-- Adding foreign keys
ALTER TABLE ship_maintenance
    ADD CONSTRAINT ship_shipmain_fk FOREIGN KEY ( ship_code )
        REFERENCES ship ( ship_code );

ALTER TABLE ship_maintenance
    ADD CONSTRAINT main_shipmain_fk FOREIGN KEY ( main_id )
        REFERENCES maintenance ( main_id );


-- Show the structural change of MAINTENANCE and SHIP_MAINTENANCE
DESC maintenance;
DESC ship_maintenance;



--(b)
-- Drop table statements;
DROP TABLE special_support CASCADE CONSTRAINTS PURGE;
DROP TABLE passenger_special_support CASCADE CONSTRAINTS PURGE;


-- adding SPECIAL_SUPPORT table
CREATE TABLE special_support (
    support_code CHAR(3) NOT NULL,
    support_name VARCHAR2(30) NOT NULL
);

-- Comments in SPECIAL_SUPPORT
COMMENT ON COLUMN special_support.support_code IS
    'Special support category unique identifier';

COMMENT ON COLUMN special_support.support_name IS
    'Special support category name';

-- Add primary key
ALTER TABLE special_support ADD CONSTRAINT special_support_pk PRIMARY KEY ( support_code
);

-- Insert special support categories into SPECIAL_SUPPORT
INSERT INTO special_support VALUES ( 'GEN',
                                     'General' );

INSERT INTO special_support VALUES ( 'MOB',
                                     'Mobility' );

INSERT INTO special_support VALUES ( 'HEA',
                                     'Hearing' );

INSERT INTO special_support VALUES ( 'VIS',
                                     'Visual' );

INSERT INTO special_support VALUES ( 'OTH',
                                     'Others' );


-- adding PASSENGER_SPECIAL_SUPPORT table
CREATE TABLE passenger_special_support (
    passenger_id     NUMBER(6) NOT NULL,
    support_code     CHAR(3) NOT NULL,
    pass_sup_details VARCHAR2(300)
);

-- Comments in PASSENGER_SPECIAL_SUPPORT
COMMENT ON COLUMN passenger_special_support.passenger_id IS
    'Unique identifier for passenger requiring special support';

COMMENT ON COLUMN passenger_special_support.support_code IS
    'Special support category unique identifier';

COMMENT ON COLUMN passenger_special_support.pass_sup_details IS
    'Details of the special need category';

-- Add primary keys
ALTER TABLE passenger_special_support ADD CONSTRAINT pass_spec_support_fk PRIMARY KEY
( passenger_id,
                                                                                  support_code
                                                                                  );

-- Adding foreign keys
ALTER TABLE passenger_special_support
    ADD CONSTRAINT passenger_pass_specsupp_fk FOREIGN KEY ( passenger_id )
        REFERENCES passenger ( passenger_id );

ALTER TABLE passenger_special_support
    ADD CONSTRAINT specsupp_pass_specsupp_fk FOREIGN KEY ( support_code )
        REFERENCES special_support ( support_code );


-- Insert existing passengers with special need into 
-- PASSENGER_SPECIAL_NEED database with General as default support
INSERT INTO passenger_special_support (
    passenger_id,
    support_code,
    pass_sup_details
)
    SELECT passenger_id,
           (
               SELECT support_code
                 FROM special_support
                WHERE upper(support_name) = upper('General')
           ),
           NULL
      FROM passenger
     WHERE upper(passenger_specialneed) = upper('Y');


-- Show the structural change and table for SPECIAL_SUPPORT
DESC special_support;
SELECT *
  FROM special_support;

-- Show the structural change and table for PASSENGER_SPECIAL_SUPPORT
DESC passenger_special_support;
SELECT *
  FROM passenger_special_support;



COMMIT;