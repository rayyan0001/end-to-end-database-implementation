-- T6-pat-json.sql
-- Generates structured JSON documents from relational database data
-- Transforms driver and trip information into nested JSON format
-- Demonstrates mapping from relational schema to document-based representation

-- Creating the query to generate the JSON documents which will be used 
-- to be inserted into MongoDB.

SELECT
    JSON_OBJECT( '_id' VALUE d.driver_id, 
    'name' VALUE d.driver_given 
    || ' ' || d.driver_family, 
    'licence_num' VALUE d.driver_licence, 
    'no_of_trips' VALUE count(t.trip_id), 
    'suspended' VALUE d.driver_suspended, 
    'trips_info' VALUE 
        JSON_ARRAYAGG( 
            JSON_OBJECT( 
                'trip_id' VALUE t.trip_id, 
                'veh_vin' VALUE t.veh_vin, 
                'pick-up' VALUE 
                    JSON_OBJECT( 
                        'location_id' VALUE t.pickup_locn_id, 
                        'location_name' VALUE p_loc.locn_name, 
                        'intended_datetime' VALUE to_char(t.trip_int_pickupdt, 'MM/DD/YYYY HH24:MI'), 
                        'actual_datetime' VALUE to_char(t.trip_act_pickupdt, 'MM/DD/YYYY HH24:MI') ), 
                        'drop off' VALUE 
                            JSON_OBJECT( 
                                'location_id' VALUE t.dropoff_locn_id, 
                                'location_name' VALUE d_loc.locn_name, 
                                'intended_datetime' VALUE to_char(t.trip_int_dropoffdt, 'MM/DD/YYYY HH24:MI'), 
                                'actual_datetime' VALUE to_char(t.trip_act_dropoffdt, 'MM/DD/YYYY HH24:MI') ) ) ) ) 
                                    AS driver_info
FROM
    driver   d
    JOIN trip t
    ON d.driver_id = t.driver_id
    JOIN location p_loc
    ON t.pickup_locn_id = p_loc.locn_id
    JOIN location d_loc
    ON t.dropoff_locn_id = d_loc.locn_id
WHERE
    t.trip_act_dropoffdt IS NOT NULL
GROUP BY
    d.driver_id,
    d.driver_given,
    d.driver_family,
    d.driver_licence,
    d.driver_suspended;