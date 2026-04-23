-- T4-pat-mods.sql
-- Applies structural changes to a live database to support new business requirements
-- Includes schema alterations, new tables, and additional constraints
-- Introduces support for official roles and driver complaint tracking
-- Ensures data integrity is maintained during database evolution

/*(a)*/

-- Creating a new table OFFICIAL_ROLE to store unique role types
DROP TABLE official_role CASCADE CONSTRAINTS;

CREATE TABLE official_role (
    off_role_id NUMBER(2) NOT NULL,
    off_role_name VARCHAR2(20) NOT NULL
);

-- Adding OFFICIAL_ROLE attribute comments
COMMENT ON COLUMN official_role.off_role_id IS
'Identifier for official role type';

COMMENT ON COLUMN official_role.off_role_name IS
'The name of the role as identified by its ID';

-- Adding primary key constraint for OFFICIAL_ROLE
ALTER TABLE official_role
    ADD CONSTRAINT official_role_pk PRIMARY KEY (
        off_role_id
    );

-- Taking a look at the structure of the new table OFFICIAL_ROLE
desc official_role;

-- Viewing that there are no values inside this table
SELECT
    *
FROM
    official_role;

-- Inserting required values into OFFICIAL_ROLE
INSERT INTO official_role (
    off_role_id,
    off_role_name
) VALUES (
    '1',
    'General'
);

INSERT INTO official_role (
    off_role_id,
    off_role_name
) VALUES (
    '2',
    'Administrator'
);

INSERT INTO official_role (
    off_role_id,
    off_role_name
) VALUES (
    '3',
    'Head Coach'
);

INSERT INTO official_role (
    off_role_id,
    off_role_name
) VALUES (
    '4',
    'Coach'
);

INSERT INTO official_role (
    off_role_id,
    off_role_name
) VALUES (
    '5',
    'Physician'
);

-- Viewing the values after adding them
SELECT
    *
FROM
    official_role;

-- Viewing that there are no default values set in the OFFICIAL table
SELECT
    *
FROM
    official;

-- Setting default values for an official's role
ALTER TABLE official
    ADD off_role_id NUMBER(
        2
    ) DEFAULT '1' NOT NULL;

-- Adding the foreign key constraint for OFFICIAL from OFFICIAL_ROLE
ALTER TABLE official
    ADD CONSTRAINT off_role_off_fk FOREIGN KEY (
        off_role_id
    )
        REFERENCES official_role (
            off_role_id
        );

UPDATE official
SET
    off_role_id = (
        SELECT
            off_role_id
        FROM
            official_role
        WHERE
            upper(off_role_name) = upper('Administrator')
    )
WHERE
    off_cdm IS NULL;

-- Viewing the default values for CDM and non-CDM officials set in the OFFICIAL table
SELECT
    *
FROM
    official;

/*(b)*/

-- Creating a new table COMPLAINT_cATEGORY to store complaint categories

DROP TABLE complaint CASCADE CONSTRAINTS;

DROP TABLE complaint_category CASCADE CONSTRAINTS;

CREATE TABLE complaint_category (
    cat_id NUMBER(2) NOT NULL,
    cat_desc VARCHAR2(50) NOT NULL,
    dem_pts NUMBER(2) NOT NULL
);

-- Adding COMPLAINT_cATEGORY attribute comments

COMMENT ON COLUMN complaint_category.cat_id IS
'Identifier for complaint category type';

COMMENT ON COLUMN complaint_category.cat_desc IS
'The description of the category as identified by its ID';

COMMENT ON COLUMN complaint_category.dem_pts IS
'The number of demerit points associated received the complaint';

-- Checking the data type of the new COMPLAINT_cATEGORY table

desc complaint_category;

-- Adding primary key constraint for COMPLAINT_cATEGORY

ALTER TABLE complaint_category
    ADD CONSTRAINT complaint_category_pk PRIMARY KEY (
        cat_id
    );

-- Checking the new primary key constraint
desc complaint_category;

-- Checking the empty table first
SELECT
    *
FROM
    complaint_category;

-- Inserting required values into COMPLAINT_cATEGORY

INSERT INTO complaint_category (
    cat_id,
    cat_desc,
    dem_pts
) VALUES (
    '1',
    'late arrival',
    '1'
);

INSERT INTO complaint_category (
    cat_id,
    cat_desc,
    dem_pts
) VALUES (
    '2',
    'rude behaviour',
    '2'
);

INSERT INTO complaint_category (
    cat_id,
    cat_desc,
    dem_pts
) VALUES (
    '3',
    'poor driving',
    '2'
);

INSERT INTO complaint_category (
    cat_id,
    cat_desc,
    dem_pts
) VALUES (
    '4',
    'failing to assist',
    '1'
);

-- Showing the table after data insertion
SELECT
    *
FROM
    complaint_category;

-- Creating a new table COMPLAINT to store complaints

CREATE TABLE complaint (
    comp_id NUMBER(5) NOT NULL,
    comp_date DATE NOT NULL,
    comp_time DATE NOT NULL,
    cat_id NUMBER(2) NOT NULL,
    comp_comment VARCHAR2(100),
    trip_id NUMBER(4) NOT NULL
);

-- Adding COMPLAINT attribute comments

COMMENT ON COLUMN complaint.comp_id IS
'Identifier for a complaint';

COMMENT ON COLUMN complaint.comp_date IS
'The date the complaint was made';

COMMENT ON COLUMN complaint.comp_time IS
'The time that the complaint was made at';

COMMENT ON COLUMN complaint.cat_id IS
'Identifier for complaint category type';

COMMENT ON COLUMN complaint.comp_comment IS
'The comment made by the official about the complaint';

COMMENT ON COLUMN complaint.trip_id IS
'Identifier for a trip';

-- Checking the data type of the new complaint table
desc complaint;

-- Adding primary key, foreign key, and unique constraints for COMPLAINT

ALTER TABLE complaint
    ADD CONSTRAINT complaint_pk PRIMARY KEY (
        comp_id
    );

ALTER TABLE complaint
    ADD CONSTRAINT comp_cat_fk FOREIGN KEY (
        cat_id
    )
        REFERENCES complaint_category (
            cat_id
        );

ALTER TABLE complaint
    ADD CONSTRAINT uq_complaint UNIQUE (
        comp_id,
        comp_date,
        comp_time,
        trip_id
    );

-- Checking the data type of COMPLAINT after adding constraints
desc complaint;

-- Adding a new attribute to handle complaint flags

ALTER TABLE complaint
    ADD comp_flag CHAR(
        5
    ) DEFAULT NULL;

-- Checking the new structure of the table
desc complaint;

COMMIT;