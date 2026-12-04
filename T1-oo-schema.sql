/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T1-oo-schema.sql

/* drop table statements - do not remove*/

DROP TABLE address CASCADE CONSTRAINTS PURGE;

DROP TABLE manifest CASCADE CONSTRAINTS PURGE;

DROP TABLE passenger CASCADE CONSTRAINTS PURGE;

/* end of drop table statements*/

-- Task 1 Add Create table statements for the Missing TABLES below.
-- The columns/attributes must be in the same order as shown in the model.
-- Ensure all column comments, and constraints (other than FK's)are included.
-- FK constraints are to be added at the end of this script.

-- ADDRESS
CREATE TABLE address (
    address_id     NUMBER(6) NOT NULL,
    address_street VARCHAR2(50) NOT NULL,
    address_town   VARCHAR2(30) NOT NULL,
    address_pcode  VARCHAR2(10) NOT NULL,
    country_code   CHAR(3) NOT NULL
);

-- Comments in ADDRESS table
COMMENT ON COLUMN address.address_id IS
    'Address unique identifier';

COMMENT ON COLUMN address.address_street IS
    'Address street';

COMMENT ON COLUMN address.address_town IS
    'Address town';

COMMENT ON COLUMN address.address_pcode IS
    'Address post code';

COMMENT ON COLUMN address.country_code IS
    'Ship unique identifier';

-- Primary key and unique attributes in ADDRESS table
ALTER TABLE address ADD CONSTRAINT address_pk PRIMARY KEY ( address_id );

ALTER TABLE address
    ADD CONSTRAINT uq_address_street UNIQUE ( address_street,
                                              address_town,
                                              address_pcode,
                                              country_code );



-- MANIFEST
CREATE TABLE manifest (
    manifest_id             NUMBER(8) NOT NULL,
    passenger_id            NUMBER(6) NOT NULL,
    cruise_id               NUMBER(6) NOT NULL,
    manifest_board_datetime DATE,
    ship_code               NUMBER(4) NOT NULL,
    cabin_no                VARCHAR2(5) NOT NULL
);

-- Comments int MANIFEST table
COMMENT ON COLUMN manifest.manifest_id IS
    'Manifest unique identifier';

COMMENT ON COLUMN manifest.passenger_id IS
    'Passenger unique identifier';

COMMENT ON COLUMN manifest.cruise_id IS
    'Cruise unique identifier';

COMMENT ON COLUMN manifest.manifest_board_datetime IS
    'Date/time passenger boarded ship';

COMMENT ON COLUMN manifest.ship_code IS
    'Ship unique identifier';

COMMENT ON COLUMN manifest.cabin_no IS
    'Cabin unique identifier';

-- Primary key and unique attributes in in MANIFEST table 
ALTER TABLE manifest ADD CONSTRAINT manifest_pk PRIMARY KEY ( manifest_id );

ALTER TABLE manifest ADD CONSTRAINT uq_passenger_id UNIQUE ( passenger_id,
                                                             cruise_id );


-- PASSENGER
CREATE TABLE passenger (
    passenger_id          NUMBER(6) NOT NULL,
    passenger_fname       VARCHAR2(25),
    passenger_lname       VARCHAR2(25),
    passenger_dob         DATE NOT NULL,
    passenger_gender      CHAR(1) NOT NULL,
    passenger_contact     VARCHAR2(15),
    passenger_specialneed CHAR(1) NOT NULL,
    address_id            NUMBER(6) NOT NULL,
    guardian_id           NUMBER(6)
);

-- Comments in PASSENGER table
COMMENT ON COLUMN passenger.passenger_id IS
    'Passenger unique identifier';

COMMENT ON COLUMN passenger.passenger_fname IS
    'Passenger first name';

COMMENT ON COLUMN passenger.passenger_lname IS
    'Passenger last name';

COMMENT ON COLUMN passenger.passenger_dob IS
    'Passenger date of birth';

COMMENT ON COLUMN passenger.passenger_gender IS
    'Passenger gender';

COMMENT ON COLUMN passenger.passenger_contact IS
    'Passenger contact phone number';

COMMENT ON COLUMN passenger.passenger_specialneed IS
    'Passenger requires special arrangements';

COMMENT ON COLUMN passenger.address_id IS
    'Passenger address';

COMMENT ON COLUMN passenger.guardian_id IS
    'Passenger guardian unique identifier';

--  Primary key in PASSENGER table
ALTER TABLE passenger ADD CONSTRAINT passenger_pk PRIMARY KEY ( passenger_id );

-- Passenger gender 
-- M: Male, 
-- F: Female, 
-- X: non-binary/indeterminate/intersex/unspecified/other
ALTER TABLE passenger
    ADD CONSTRAINT ck_passenger_gender
        CHECK ( passenger_gender IN ( 'M',
                                      'F',
                                      'X' ) );

-- Passenger requires special arrangements 
-- Y: Yes
-- N: No)
ALTER TABLE passenger
    ADD CONSTRAINT ck_pasenger_specneed CHECK ( passenger_specialneed IN ( 'Y',
                                                                           'N' ) );


-- Add all missing FK Constraints below here
-- You must use the default delete rule (i.e. no action/restrict) 
-- for all foreign keys.

ALTER TABLE address
    ADD CONSTRAINT country_address_fk FOREIGN KEY ( country_code )
        REFERENCES country ( country_code );


ALTER TABLE manifest
    ADD CONSTRAINT passenger_manifest_fk FOREIGN KEY ( passenger_id )
        REFERENCES passenger ( passenger_id );

ALTER TABLE manifest
    ADD CONSTRAINT cruise_manifest_fk FOREIGN KEY ( cruise_id )
        REFERENCES cruise ( cruise_id );

ALTER TABLE manifest
    ADD CONSTRAINT cabin_manifest_fk
        FOREIGN KEY ( ship_code,
                      cabin_no )
            REFERENCES cabin ( ship_code,
                               cabin_no );


ALTER TABLE passenger
    ADD CONSTRAINT address_passenger_fk FOREIGN KEY ( address_id )
        REFERENCES address ( address_id );

ALTER TABLE passenger
    ADD CONSTRAINT passenger_passenger_fk FOREIGN KEY ( passenger_id )
        REFERENCES passenger ( passenger_id );