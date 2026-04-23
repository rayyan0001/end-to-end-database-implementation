-- T1-pat-schema.sql
-- Defines core database structures for the Paris Arrow Transit system
-- Includes creation of OFFICIAL, VEHICLE, and TRIP tables
-- Implements primary keys, unique constraints, column comments, and foreign key relationships


DROP TABLE official CASCADE CONSTRAINTS PURGE;

DROP TABLE trip CASCADE CONSTRAINTS PURGE;

DROP TABLE vehicle CASCADE CONSTRAINTS PURGE;

-- OFFICIAL

CREATE TABLE official (
    off_id NUMBER(4) NOT NULL,
    off_given VARCHAR2(30),
    off_family VARCHAR2(30),
    cr_ioc_code CHAR(3) NOT NULL,
    off_cdm NUMERIC(4)
);

-- Adding OFFICIAL attribute comments

COMMENT ON COLUMN official.off_id IS
'Identifier for an official';

COMMENT ON COLUMN official.off_given IS
'Given name for the official';

COMMENT ON COLUMN official.off_family IS
'Family name for the official';

COMMENT ON COLUMN official.cr_ioc_code IS
'IOC country code for the official';

COMMENT ON COLUMN official.off_cdm IS
'Identifier for Chef De Mission for the official';

-- Adding primary key constraint for OFFICIAL

ALTER TABLE official
    ADD CONSTRAINT official_pk PRIMARY KEY (
        off_id
    );

-- VEHICLE

CREATE TABLE vehicle (
    veh_vin CHAR(17) NOT NULL,
    veh_rego CHAR(7) NOT NULL,
    veh_year DATE NOT NULL,
    veh_curr_odo NUMBER(6) NOT NULL,
    veh_nopassengers NUMBER(2) NOT NULL,
    vm_model_id NUMBER(4) NOT NULL
);

-- Adding VEHICLE attribute comments

COMMENT ON COLUMN vehicle.veh_vin IS
'Identifier for vehicle';

COMMENT ON COLUMN vehicle.veh_rego IS
'Registration plate of vehicle';

COMMENT ON COLUMN vehicle.veh_year IS
'Year of manufacture of vehicle';

COMMENT ON COLUMN vehicle.veh_curr_odo IS
'Current odometer reading of vehicle';

COMMENT ON COLUMN vehicle.veh_nopassengers IS
'Number of passengers vehicle can seat';

COMMENT ON COLUMN vehicle.vm_model_id IS
'Identifier for vehicle_model';

-- Adding primary key constraint for VEHICLE

ALTER TABLE vehicle
    ADD CONSTRAINT vehicle_pk PRIMARY KEY (
        veh_vin
    );

-- TRIP

CREATE TABLE trip (
    trip_id NUMBER(4) NOT NULL,
    trip_nopassengers NUMBER(2) NOT NULL,
    trip_int_pickupdt DATE NOT NULL,
    trip_act_pickupdt DATE,
    trip_int_dropoffdt DATE NOT NULL,
    trip_act_dropoffdt DATE,
    veh_vin CHAR(17) NOT NULL,
    driver_id NUMBER(4) NOT NULL,
    pickup_locn_id NUMBER(3) NOT NULL,
    dropoff_locn_id NUMBER(3) NOT NULL,
    lang_iso_code CHAR(2) NOT NULL,
    off_id NUMBER(4) NOT NULL
);

-- Adding TRIP attribute comments

COMMENT ON COLUMN trip.trip_id IS
'Identifier for a trip';

COMMENT ON COLUMN trip.trip_nopassengers IS
'Number of passengers for the trip';

COMMENT ON COLUMN trip.trip_int_pickupdt IS
'Intended pickup date and time for the trip';

COMMENT ON COLUMN trip.trip_act_pickupdt IS
'Actual pickup date and time for the trip';

COMMENT ON COLUMN trip.trip_int_dropoffdt IS
'Intended drop-off date and time for the trip';

COMMENT ON COLUMN trip.trip_act_dropoffdt IS
'Actual drop-off date and time for the trip';

COMMENT ON COLUMN trip.veh_vin IS
'Identifier for a vehicle';

COMMENT ON COLUMN trip.driver_id IS
'Identifier for a driver';

COMMENT ON COLUMN trip.pickup_locn_id IS
'Identifier for the pick-up location';

COMMENT ON COLUMN trip.dropoff_locn_id IS
'Identifier for the drop-off location';

COMMENT ON COLUMN trip.lang_iso_code IS
'ISO639-1 two-character language codes';

COMMENT ON COLUMN trip.off_id IS
'Identifier for an official';

-- Adding primary key and unique constraints for TRIP

ALTER TABLE trip
    ADD CONSTRAINT trip_pk PRIMARY KEY (
        trip_id
    );

ALTER TABLE trip
    ADD CONSTRAINT uq_trip UNIQUE (
        trip_int_pickupdt,
        trip_int_dropoffdt,
        veh_vin,
        driver_id
    );

-- Add all missing FK Constraints below here

-- FK constraint for official from country_region
ALTER TABLE official
    ADD CONSTRAINT country_region_official_fk FOREIGN KEY (
        cr_ioc_code
    )
        REFERENCES country_region (
            cr_ioc_code
        );

-- FK constraint for official from official (unary relationship)
ALTER TABLE official
    ADD CONSTRAINT official_off_cdm_fk FOREIGN KEY (
        off_cdm
    )
        REFERENCES official (
            off_id
        );

-- FK constraint for vehicle from vehicle_model
ALTER TABLE vehicle
    ADD CONSTRAINT vehicle_model_vehicle_fk FOREIGN KEY (
        vm_model_id
    )
        REFERENCES vehicle_model (
            vm_model_id
        );

-- FK constraint for trip from official
ALTER TABLE trip
    ADD CONSTRAINT official_trip_fk FOREIGN KEY (
        off_id
    )
        REFERENCES official (
            off_id
        );

-- FK constraint for trip from language
ALTER TABLE trip
    ADD CONSTRAINT language_trip_fk FOREIGN KEY (
        lang_iso_code
    )
        REFERENCES language (
            lang_iso_code
        );

-- FK constraint for trip from location (dropoff_locn_id)
ALTER TABLE trip
    ADD CONSTRAINT location_trip_dropoff_fk FOREIGN KEY (
        dropoff_locn_id
    )
        REFERENCES location (
            locn_id
        );

-- FK constraint for trip from location (pickup_locn_id)
ALTER TABLE trip
    ADD CONSTRAINT location_trip_pickup_fk FOREIGN KEY (
        pickup_locn_id
    )
        REFERENCES location (
            locn_id
        );

-- FK constraint for trip from driver
ALTER TABLE trip
    ADD CONSTRAINT driver_trip_fk FOREIGN KEY (
        driver_id
    )
        REFERENCES driver (
            driver_id
        );

-- FK constraint for trip from vehicle
ALTER TABLE trip
    ADD CONSTRAINT vehicle_trip_fk FOREIGN KEY (
        veh_vin
    )
        REFERENCES vehicle (
            veh_vin
        );