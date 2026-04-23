-- T2-pat-insert.sql
-- Loads realistic test data into OFFICIAL, VEHICLE, and TRIP tables
-- Includes trip scheduling data designed to support downstream operations and reporting
-- All inserts are executed as a single transaction to establish an initial database state

--------------------------------------
--INSERT INTO official
--------------------------------------

INSERT INTO official VALUES (
    '1',
    'John',
    'Smith',
    'MAS',
    NULL
);

INSERT INTO official VALUES (
    '2',
    'Michael',
    'Johnson',
    'MAS',
    '1'
);

INSERT INTO official VALUES (
    '3',
    'David',
    'Brown',
    'MEX',
    NULL
);

INSERT INTO official VALUES (
    '4',
    'Sarah',
    'Davis',
    'MEX',
    '3'
);

INSERT INTO official VALUES (
    '5',
    'Emily',
    'Wilson',
    'MAR',
    NULL
);

INSERT INTO official VALUES (
    '6',
    'James',
    'Taylor',
    'MAR',
    '5'
);

INSERT INTO official VALUES (
    '7',
    'Jessica',
    'Moore',
    'NED',
    NULL
);

INSERT INTO official VALUES (
    '8',
    'Robert',
    'Anderson',
    'NED',
    '7'
);

INSERT INTO official VALUES (
    '9',
    'Mary',
    'Harris',
    'NED',
    '7'
);

INSERT INTO official VALUES (
    '10',
    'William',
    'Clark',
    'NED',
    '7'
);

--------------------------------------
--INSERT INTO vehicle
--------------------------------------

INSERT INTO vehicle VALUES (
    'D6XOV0D9I6SRMKOC3',
    'BUNSKFE',
    TO_DATE('2018', 'YYYY'),
    35000,
    34,
    2
);

INSERT INTO vehicle VALUES (
    'A9CNVQI7X5RQQIFIS',
    '2Z94UHO',
    TO_DATE('2019', 'YYYY'),
    45000,
    11,
    6
);

INSERT INTO vehicle VALUES (
    'JRYTJ0DV5N2KJW395',
    'JWW1URP',
    TO_DATE('2020', 'YYYY'),
    28000,
    7,
    7
);

INSERT INTO vehicle VALUES (
    'YV1L0ILFG8HTC83ZO',
    'TCXJOAF',
    TO_DATE('2017', 'YYYY'),
    60000,
    54,
    3
);

INSERT INTO vehicle VALUES (
    'VVTDLTDAGQ1U9TKGT',
    'UFX455Z',
    TO_DATE('2021', 'YYYY'),
    20000,
    54,
    3
);

INSERT INTO vehicle VALUES (
    '417PRPH4RDJDBYO97',
    'B70FDF0',
    TO_DATE('2018', 'YYYY'),
    72000,
    7,
    7
);

INSERT INTO vehicle VALUES (
    'EXQJ14HDW0H3KGTXA',
    'X7TF8H2',
    TO_DATE('2022', 'YYYY'),
    12000,
    11,
    6
);

INSERT INTO vehicle VALUES (
    'A1THIAR0VI2N0NX19',
    'SAZ3W1B',
    TO_DATE('2015', 'YYYY'),
    88000,
    34,
    2
);

INSERT INTO vehicle VALUES (
    'T3R38KGM4H8F5V0S0',
    '4R8U3AV',
    TO_DATE('2023', 'YYYY'),
    10000,
    11,
    6
);

INSERT INTO vehicle VALUES (
    'GANGNYKPQ04E86KW1',
    'SXX9PKY',
    TO_DATE('2018', 'YYYY'),
    40000,
    7,
    7
);

--------------------------------------
--INSERT INTO trip
--------------------------------------

INSERT INTO trip VALUES (
    1,
    5,
    TO_DATE('2024-07-21 09:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-21 10:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'D6XOV0D9I6SRMKOC3',
    2003,
    101,
    102,
    'en',
    1
);

INSERT INTO trip VALUES (
    2,
    4,
    TO_DATE('2024-07-21 09:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-21 10:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'A9CNVQI7X5RQQIFIS',
    2004,
    101,
    102,
    'en',
    2
);

INSERT INTO trip VALUES (
    3,
    7,
    TO_DATE('2024-07-22 14:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-22 15:45', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'JRYTJ0DV5N2KJW395',
    2005,
    103,
    104,
    'es',
    3
);

INSERT INTO trip VALUES (
    4,
    7,
    TO_DATE('2024-07-23 08:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-23 10:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'JRYTJ0DV5N2KJW395',
    2003,
    103,
    104,
    'en',
    1
);

INSERT INTO trip VALUES (
    5,
    4,
    TO_DATE('2024-07-24 10:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-24 11:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'YV1L0ILFG8HTC83ZO',
    2006,
    105,
    106,
    'es',
    4
);

INSERT INTO trip VALUES (
    6,
    5,
    TO_DATE('2024-07-25 09:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-25 10:15', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'VVTDLTDAGQ1U9TKGT',
    2007,
    107,
    108,
    'en',
    5
);

INSERT INTO trip VALUES (
    7,
    8,
    TO_DATE('2024-07-26 11:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-26 12:45', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'VVTDLTDAGQ1U9TKGT',
    2008,
    107,
    108,
    'fr',
    6
);

INSERT INTO trip VALUES (
    8,
    4,
    TO_DATE('2024-07-27 09:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-27 10:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    '417PRPH4RDJDBYO97',
    2004,
    109,
    110,
    'nl',
    7
);

INSERT INTO trip VALUES (
    9,
    4,
    TO_DATE('2024-07-27 09:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-27 10:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    '417PRPH4RDJDBYO97',
    2005,
    109,
    110,
    'en',
    3
);

INSERT INTO trip VALUES (
    10,
    2,
    TO_DATE('2024-07-28 15:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-28 16:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'EXQJ14HDW0H3KGTXA',
    2003,
    111,
    112,
    'en',
    8
);

INSERT INTO trip VALUES (
    11,
    6,
    TO_DATE('2024-07-29 12:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-29 13:45', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'A1THIAR0VI2N0NX19',
    2006,
    113,
    114,
    'ar',
    5
);

INSERT INTO trip VALUES (
    12,
    7,
    TO_DATE('2024-07-30 08:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-30 09:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'T3R38KGM4H8F5V0S0',
    2007,
    115,
    116,
    'en',
    9
);

INSERT INTO trip VALUES (
    13,
    5,
    TO_DATE('2024-07-31 10:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-07-31 11:45', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'GANGNYKPQ04E86KW1',
    2008,
    117,
    118,
    'de',
    10
);

INSERT INTO trip VALUES (
    14,
    3,
    TO_DATE('2024-08-01 14:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-08-01 15:15', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'D6XOV0D9I6SRMKOC3',
    2004,
    101,
    102,
    'en',
    1
);

INSERT INTO trip VALUES (
    15,
    6,
    TO_DATE('2024-08-02 13:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-08-02 14:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'A9CNVQI7X5RQQIFIS',
    2005,
    103,
    104,
    'es',
    3
);

INSERT INTO trip VALUES (
    16,
    4,
    TO_DATE('2024-08-03 11:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-08-03 12:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'JRYTJ0DV5N2KJW395',
    2003,
    105,
    106,
    'nl',
    8
);

INSERT INTO trip VALUES (
    17,
    5,
    TO_DATE('2024-08-04 09:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-08-04 10:45', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'YV1L0ILFG8HTC83ZO',
    2007,
    107,
    108,
    'en',
    4
);

INSERT INTO trip VALUES (
    18,
    3,
    TO_DATE('2024-08-05 10:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-08-05 11:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'VVTDLTDAGQ1U9TKGT',
    2006,
    109,
    110,
    'ar',
    5
);

INSERT INTO trip VALUES (
    19,
    8,
    TO_DATE('2024-08-06 12:30', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-08-06 14:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    '417PRPH4RDJDBYO97',
    2008,
    111,
    112,
    'fr',
    9
);

INSERT INTO trip VALUES (
    20,
    2,
    TO_DATE('2024-08-07 15:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    TO_DATE('2024-08-07 16:00', 'YYYY-MM-DD HH24:MI'),
    NULL,
    'EXQJ14HDW0H3KGTXA',
    2004,
    113,
    114,
    'es',
    2
);

-- Updating the values for TRIP to meet the requirements for
-- completing the requirements for Task 5b.

UPDATE trip
SET
    trip_act_pickupdt = trip_int_pickupdt,
    trip_act_dropoffdt = trip_int_dropoffdt
WHERE
    trip_int_pickupdt BETWEEN TO_DATE('2024-08-01', 'YYYY-MM-DD') AND TO_DATE('2024-08-08', 'YYYY-MM-DD');

COMMIT;

------------------------------------------------------
-- TESTING IF INSERTS WERE CARRIED OUT CORRECTLY
------------------------------------------------------

/* Selecting the list of all officials and their CDMs, grouped by country.
*/

SELECT
    cr_ioc_code   AS country_region,
    off_id        AS official_id,
    off_given
    || ' '
    || off_family AS full_name,
    off_cdm       AS chef_de_mission
FROM
    official
ORDER BY
    cr_ioc_code,
    full_name;

/* Counting the number of vehicles and grouping them by their manufacture year.
*/

SELECT
    to_char(veh_year, 'YYYY') AS manufacture_year,
    count(veh_vin)            AS num_vehicles
FROM
    vehicle
GROUP BY
    to_char(veh_year, 'YYYY')
ORDER BY
    manufacture_year DESC;

/* Listing all trips showing intended pickup and dropoff date-times, 
and the associated vehicle and driver.
 */

SELECT
    trip_id,
    to_char(trip_int_pickupdt, 'YYYY-MM-DD HH24:MI')  AS intended_pickup,
    to_char(trip_int_dropoffdt, 'YYYY-MM-DD HH24:MI') AS intended_dropoff,
    trip_nopassengers                                 AS no_passengers,
    veh_vin,
    driver_id
FROM
    trip
ORDER BY
    intended_pickup;

/* Selecting all trips involving the vehicle model ID number 2.
 */

SELECT
    u1.trip_id,
    to_char(u1.trip_int_pickupdt, 'YYYY-MM-DD HH24:MI')  AS intended_pickup,
    to_char(u1.trip_int_dropoffdt, 'YYYY-MM-DD HH24:MI') AS intended_dropoff,
    u1.veh_vin,
    u1.driver_id
FROM
    trip    u1
    JOIN vehicle u2
    ON u1.veh_vin = u2.veh_vin
WHERE
    u2.vm_model_id = 2
ORDER BY
    intended_pickup;

/* Selecting all trips booked by the official with ID number 3.
 */

SELECT
    u1.trip_id,
    u2.off_id                                            AS official_id,
    to_char(u1.trip_int_pickupdt, 'YYYY-MM-DD HH24:MI')  AS intended_pickup,
    to_char(u1.trip_int_dropoffdt, 'YYYY-MM-DD HH24:MI') AS intended_dropoff,
    u1.veh_vin,
    u1.driver_id,
    u1.lang_iso_code                                     AS language
FROM
    trip     u1
    JOIN official u2
    ON u1.off_id = u2.off_id
WHERE
    u2.off_id = 3
ORDER BY
    intended_pickup;