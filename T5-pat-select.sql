-- T5-pat-select.sql
-- Contains SQL queries to generate operational reports from the database
-- Includes aggregation, joins, and conditional logic
-- Produces insights such as location usage frequency and driver payment summaries
-- Demonstrates structured query design for real-world reporting requirements

/* (a) */

-- Creating a query that extracts how often a specific location has been
-- used as either a pickup or dropoff location. Trips that have not been
-- completed have not been included in this query.
SELECT
    a.location_id           AS locn_id,
    l.locn_name             AS locn_name,
    l.locn_address          AS locn_address,
    lt.locntype_description AS locntype_description,
    sum(cnt)                AS "PICKUP/DROPOFF_COUNT"
FROM
    (
        SELECT
            t.pickup_locn_id  location_id,
            count(*)          cnt
        FROM
            trip     t
            JOIN location l
            ON t.pickup_locn_id=l.locn_id
        WHERE
            t.trip_act_dropoffdt IS NOT NULL
        GROUP BY
            t.pickup_locn_id
        UNION
        SELECT
            t.dropoff_locn_id location_id,
            count(*)          cnt
        FROM
            trip     t
            JOIN location l
            ON t.pickup_locn_id=l.locn_id
        WHERE
            t.trip_act_dropoffdt IS NOT NULL
        GROUP BY
            t.dropoff_locn_id
    )a        
    INNER JOIN location l
    ON a.location_id=l.locn_id
    INNER JOIN location_type lt
    ON lt.locntype_id=l.locntype_id
GROUP BY
    a.location_id,
    l.locn_name,
    l.locn_address,
    lt.locntype_description
ORDER BY
    "PICKUP/DROPOFF_COUNT" DESC,
    a.location_id ASC;

/* (b) */

-- Creating a query that indicates the total amount a driver has earned
-- over the course of their trips, ordered by driver_id in ascending order.
SELECT
    b.driver_id,
    b.driver_given
    || ' '
    || b.driver_family AS fullname,
    (
        CASE
            WHEN b.total_period_payment IS NULL THEN
                'No Trips'
            ELSE
                '$'
                || ' '
                || lpad(to_char(b.total_period_payment, '9999.99'), 7)
        END)           total_period_payment
FROM
    (
        SELECT
            d.driver_id,
            d.driver_given,
            d.driver_family,
            sum(a.trip_payments) total_period_payment
        FROM
            driver d
            LEFT JOIN (
                SELECT
                    driver_id,
                    round((t.trip_act_dropoffdt - t.trip_act_pickupdt) * 24 *45.42, 2) trip_payments
                FROM
                    trip t
                WHERE
                    trip_int_pickupdt BETWEEN TO_DATE('2024-08-01', 'YYYY-MM-DD') AND TO_DATE('2024-08-08', 'YYYY-MM-DD')
            )a
            ON d.driver_id=a.driver_id
        GROUP BY
            d.driver_id,
            d.driver_given,
            d.driver_family
    )b
ORDER BY
    b.driver_id ASC;