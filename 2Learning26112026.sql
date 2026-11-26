-- STEP 1: Create your database and schema
CREATE OR REPLACE DATABASE PETS;
CREATE OR REPLACE SCHEMA PETS.PETS_SCHEMA;

-- STEP 2: Create the external stage
-- TO DO: Use the URL 's3://snowflake-dbt-hands-on/' and file format JSON

create or replace stage PETS.PETS_SCHEMA.PETS_STAGE URL='s3://snowflake-dbt-hands-on/' file_format = (type = json);

list @PETS.PETS_SCHEMA.PETS_STAGE;

select * from @PETS.PETS_SCHEMA.PETS_STAGE;

-- STEP 3: Explore the data structure
-- Run a SELECT from the stage using t.$1:... to understand the payload

-- STEP 4: Create your table structure
CREATE OR REPLACE TABLE PETS.PETS_SCHEMA.PETS (
  LASTNAME STRING,
  AGE INT,
  HOBBIE STRING,
  PET_NAME STRING,
  PET_TYPE STRING
);

-- STEP 5: COMPLETE AND EXECUTE THE COPY INTO STATEMENT ( Try and select the first Hobbie of the list per user)
-- below is sample data set
/*
{
  "age": 31,
  "hobbies": [
    "kayaking",
    "chess",
    "photography"
  ],
  "name": {
    "first": "Orion",
    "last": "Skylark"
  },
  "pet": {
    "name": "Nova",
    "type": "parrot",
    "vaccinated": true
  },
  "user_id": 201
}
*/
COPY INTO PETS.PETS_SCHEMA.PETS
FROM (
  -- COMPLETE THIS PART:
  select 
  t.$1:name:last as last_name,
  t.$1:age as age,
  t.$1:hobbies[0] as hobby,
  t.$1:pet:name::string as pet_name,
  t.$1:pet:type::string as pet_type
  from @PETS.PETS_SCHEMA.PETS_STAGE t
);

-- STEP 6: Validate your result
SELECT * FROM PETS.PETS_SCHEMA.PETS;

-- STEP 7: Clean up
DROP DATABASE PETS;
