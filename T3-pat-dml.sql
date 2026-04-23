-- T3-pat-dml.sql
-- Performs operational database actions using DML statements
-- Includes sequence creation, record insertion, updates, and deletions
-- Simulates real-world booking scenarios, trip updates, and cancellation workflows
-- Demonstrates transaction handling and dynamic key generation

/*(a)*/

-- Dropping the sequences and creating the required sequences

DROP SEQUENCE official_seq;

CREATE SEQUENCE official_seq START WITH 100 INCREMENT BY 10;

DROP SEQUENCE trip_seq;

CREATE SEQUENCE trip_seq START WITH 100 INCREMENT BY 10;

/*(b)*/

-- Inserting information for Franklin Gateau
INSERT INTO official (
    off_id,
    off_given,
    off_family,
    cr_ioc_code,
    off_cdm
) VALUES (
    official_seq.NEXTVAL,
    'Franklin',
    'Gateau',
    (SELECT cr_ioc_code FROM country_region WHERE upper(cr_name) = upper('St Vincent and the Grenadines')),
    NULL
);

-- Inserting information for the Toyota Alphard
INSERT INTO vehicle (
    veh_vin,
    veh_rego,
    veh_year,
    veh_curr_odo,
    veh_nopassengers,
    vm_model_id
) VALUES (
    '1C4SDHCT9FC614231',
    'SF9410F',
    TO_DATE('2021', 'YYYY'),
    '50000',
    '6',
    (SELECT vm_model_id FROM vehicle_model WHERE man_id = ( SELECT man_id FROM manufacturer WHERE upper(man_name) = upper('Toyota') ) AND upper(vm_model) = upper('ALPHARD'))
);

COMMIT;

/*(c)*/

-- Inserting information about Franklin's trips with the driver Claire Robert
-- Trip 1
INSERT INTO trip (
    trip_id,
    trip_nopassengers,
    trip_int_pickupdt,
    trip_act_pickupdt,
    trip_int_dropoffdt,
    trip_act_dropoffdt,
    veh_vin,
    driver_id,
    pickup_locn_id,
    dropoff_locn_id,
    lang_iso_code,
    off_id
) VALUES (
    trip_seq.NEXTVAL,
    '4',
    TO_DATE('2024-07-30 12:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-30 14:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    '1C4SDHCT9FC614231',
    (SELECT driver_id FROM driver WHERE upper(driver_given) = upper('Claire') AND upper(driver_family) = upper('Robert') AND driver_licence = '55052a543210'),
    (SELECT locn_id FROM location WHERE upper(locn_name) = upper('Olympic and Paralympic Village')),
    (SELECT locn_id FROM location WHERE upper(locn_name) = upper('Porte de la Chapelle Arena')),
    (SELECT lang_iso_code FROM driver_language WHERE driver_id = (SELECT driver_id FROM driver WHERE upper(driver_given) = upper('Claire') AND upper(driver_family) = upper('Robert') AND driver_licence = '55052a543210') AND lang_iso_code = (SELECT lang_iso_code FROM language WHERE upper(lang_name) = upper('english'))),
    (SELECT off_id FROM official WHERE upper(off_given) = upper('Franklin') AND upper(off_family) = upper('Gateau'))
);

-- Trip 2
INSERT INTO trip (
    trip_id,
    trip_nopassengers,
    trip_int_pickupdt,
    trip_act_pickupdt,
    trip_int_dropoffdt,
    trip_act_dropoffdt,
    veh_vin,
    driver_id,
    pickup_locn_id,
    dropoff_locn_id,
    lang_iso_code,
    off_id
) VALUES (
    trip_seq.NEXTVAL,
    '4',
    TO_DATE('2024-07-30 20:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-30 21:15', 'YYYY-MM-DD HH24:MI'),
    NULL,
    '1C4SDHCT9FC614231',
    (SELECT driver_id FROM driver WHERE upper(driver_given) = upper('Claire') AND upper(driver_family) = upper('Robert') AND driver_licence = '55052a543210'),
    (SELECT locn_id FROM location WHERE upper(locn_name) = upper('Porte de la Chapelle Arena')),
    (SELECT locn_id FROM location WHERE upper(locn_name) = upper('Olympic and Paralympic Village')),
    (SELECT lang_iso_code FROM driver_language WHERE driver_id = (SELECT driver_id FROM driver WHERE upper(driver_given) = upper('Claire') AND upper(driver_family) = upper('Robert') AND driver_licence = '55052a543210') AND lang_iso_code = (SELECT lang_iso_code FROM language WHERE upper(lang_name) = upper('english'))),
    (SELECT off_id FROM official WHERE upper(off_given) = upper('Franklin') AND upper(off_family) = upper('Gateau'))
);

COMMIT;

/*(d)*/

-- Updating values as a result of Claire's accident

UPDATE trip
SET
    trip_act_pickupdt = TO_DATE(
        '2024-07-30 12:30',
        'YYYY-MM-DD HH24:MI'
    ),
    trip_act_dropoffdt = TO_DATE(
        '2024-07-30 14:15',
        'YYYY-MM-DD HH24:MI'
    )
WHERE
    trip_int_pickupdt = TO_DATE('2024-07-30 12:30', 'YYYY-MM-DD HH24:MI')
    AND driver_id = (
        SELECT
            driver_id
        FROM
            driver
        WHERE
            upper(driver_given) = upper('Claire')
            AND upper(driver_family) = upper('Robert')
            AND driver_licence = '55052a543210'
    )
    AND pickup_locn_id = (
        SELECT
            locn_id
        FROM
            location
        WHERE
            upper(locn_name) = upper('Olympic and Paralympic Village')
    )
    AND dropoff_locn_id = (
        SELECT
            locn_id
        FROM
            location
        WHERE
            upper(locn_name) = upper('Porte de la Chapelle Arena')
    );

DELETE FROM trip
WHERE
    driver_id = (
        SELECT
            driver_id
        FROM
            driver
        WHERE
            upper(driver_given) = upper('Claire')
            AND upper(driver_family) = upper('Robert')
            AND driver_licence = '55052a543210'
    )
    AND trip_int_pickupdt > TO_DATE('2024-07-30 17:00', 'YYYY-MM-DD HH24:MI');

COMMIT;