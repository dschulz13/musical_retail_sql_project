/*
NOTE: These are just SELECT statements that create the
      correspondingly cleaned tables. To actually create
      the views used directly in the project, statements of
      the form "CREATE VIEW view_name AS" have to be prepended.
*/

USE musical_retail_germany

/* Clean customers table*/

/*
DATA CLEANING – CUSTOMERS

1. first_name:
   - Removes leading and trailing spaces using TRIM().
   - Capitalizes the first letter.
   - Converts the remaining letters to lowercase.

2. last_name:
   - Removes leading and trailing spaces using TRIM().
   - Capitalizes the first letter.
   - Converts the remaining letters to lowercase.

3. company_name:
   - Removes leading and trailing spaces using TRIM().

4. email:
   - Removes leading and trailing spaces using TRIM().
   - Converts all letters to lowercase.

5. phone:
   - Removes leading and trailing spaces using TRIM().
   - Replaces the German country code '+49' with '0'.
   - Removes hyphens (-).
   - Removes spaces.

6. street:
   - Removes leading and trailing spaces using TRIM().
   - Capitalizes the first letter of the first two words.
   - Converts the remaining letters of those words to lowercase.
   - Replaces 'strasse' with 'straße'.
   - Replaces 'str.' with 'straße'.

7. house_number:
   - Removes leading and trailing spaces using TRIM().

8. address_line2:
   - Removes leading and trailing spaces using TRIM().

9. postal_code:
   - Checks whether the postal code contains exactly four characters.
   - Adds a leading zero if the postal code has four characters.
   - Preserves postal codes with any other length.

10. city:
    - Removes leading and trailing spaces using TRIM().

11. federal_state:
    - Removes leading and trailing spaces using TRIM().

12. All other columns:
    - Remain unchanged.
    - Includes customer_id, date_of_birth,
      signup_timestamp and customer_type.

PURPOSE:
Standardizes customer names, contact information and addresses.
Also ensures consistent German phone number formatting,
postal codes and street naming conventions.
*/

WITH pre_clean_tab AS (
    SELECT
        customer_id,

        CONCAT(
            UPPER(SUBSTR(TRIM(first_name), 1, 1)),
            LOWER(SUBSTR(TRIM(first_name), 2))
        ) AS first_name,

        CONCAT(
            UPPER(SUBSTR(TRIM(last_name), 1, 1)),
            LOWER(SUBSTR(TRIM(last_name), 2))
        ) AS last_name,

        TRIM(company_name) AS company_name,
        LOWER(TRIM(email)) AS email,
        TRIM(phone) AS phone,

        CASE
            WHEN TRIM(street) LIKE '% %' THEN
                CONCAT(
                    UPPER(SUBSTR(TRIM(street), 1, 1)),
                    LOWER(SUBSTR(TRIM(street), 2,
                        LOCATE(' ', TRIM(street)) - 2)),
                    ' ',
                    UPPER(SUBSTR(TRIM(street),
                        LOCATE(' ', TRIM(street)) + 1, 1)),
                    LOWER(SUBSTR(TRIM(street),
                        LOCATE(' ', TRIM(street)) + 2))
                )
            ELSE
                CONCAT(
                    UPPER(SUBSTR(TRIM(street), 1, 1)),
                    LOWER(SUBSTR(TRIM(street), 2))
                )
        END AS street,

        TRIM(house_number) AS house_number,
        TRIM(address_line2) AS address_line2,

        CASE
            WHEN LENGTH(postal_code) = 4
                THEN CONCAT('0', postal_code)
            ELSE postal_code
        END AS postal_code,

        TRIM(city) AS city,
        TRIM(federal_state) AS federal_state,
        date_of_birth,
        signup_timestamp,
        customer_type

    FROM customers
)

SELECT
    customer_id,
    first_name,
    last_name,
    company_name,
    email,

    REPLACE(
        REPLACE(
            REPLACE(phone, '+49', '0'),
            '-', ''
        ),
        ' ', ''
    ) AS phone,

    CASE
        WHEN street LIKE '%strasse%' THEN
            REPLACE(street, 'strasse', 'straße')
        WHEN street LIKE '%str.%' THEN
            REPLACE(street, 'str.', 'straße')
        ELSE street
    END AS street,

    house_number,
    address_line2,
    postal_code,
    city,
    federal_state,
    date_of_birth,
    signup_timestamp,
    customer_type

FROM pre_clean_tab;


/* Clean products table*/

/*
DATA CLEANING – PRODUCTS

1. product_name:
   - Removes leading and trailing spaces using TRIM().

2. brand:
   - Removes leading and trailing spaces using TRIM().

3. color_finish:
   - Removes leading and trailing spaces using TRIM().
   - Capitalizes the first letter of each of the first two words.
   - Converts the remaining letters of those words to lowercase.
   - If there is no space, only the first letter is capitalized
     and the remaining letters are converted to lowercase.

4. All other columns:
   - Remain unchanged.
   - Includes product_id, sku, category, subcategory,
     weight_kg, origin_country, primary_supplier_id,
     available_from, discontinued_at, status and msrp_eur.

PURPOSE:
Standardizes product names, brand names and color/finish
descriptions for consistent data presentation.
*/

SELECT
    product_id,
    sku,
    TRIM(product_name) AS product_name,
    TRIM(brand) AS brand,
    category,
    subcategory,

    CASE
        WHEN TRIM(color_finish) LIKE '% %' THEN
            CONCAT(
                UPPER(SUBSTR(TRIM(color_finish), 1, 1)),
                LOWER(SUBSTR(TRIM(color_finish), 2,
                    LOCATE(' ', TRIM(color_finish)) - 2)),
                ' ',
                UPPER(SUBSTR(TRIM(color_finish),
                    LOCATE(' ', TRIM(color_finish)) + 1, 1)),
                LOWER(SUBSTR(TRIM(color_finish),
                    LOCATE(' ', TRIM(color_finish)) + 2))
            )
        ELSE
            CONCAT(
                UPPER(SUBSTR(TRIM(color_finish), 1, 1)),
                LOWER(SUBSTR(TRIM(color_finish), 2))
            )
    END AS color_finish,

    weight_kg,
    origin_country,
    primary_supplier_id,
    available_from,
    discontinued_at,
    status,
    msrp_eur

FROM products;



/* Clean suppliers table*/

/*
DATA CLEANING – SUPPLIERS

1. supplier_name:
   - Removes leading and trailing spaces using TRIM().

2. contact_first_name:
   - Removes leading and trailing spaces using TRIM().
   - Capitalizes the first letter.
   - Converts the remaining letters to lowercase.

3. contact_last_name:
   - Removes leading and trailing spaces using TRIM().
   - Capitalizes the first letter.
   - Converts the remaining letters to lowercase.

4. email:
   - Removes leading and trailing spaces using TRIM().
   - Converts all letters to lowercase.

5. phone:
   - Removes leading and trailing spaces using TRIM().
   - Replaces the German country code '+49' with '0'.
   - Removes hyphens (-).
   - Removes spaces.

6. street:
   - Removes leading and trailing spaces using TRIM().

7. house_number:
   - Removes leading and trailing spaces using TRIM().

8. postal_code:
   - Removes leading and trailing spaces using TRIM().

9. city:
   - Removes leading and trailing spaces using TRIM().

10. state_or_region:
    - Removes leading and trailing spaces using TRIM().

11. country_code:
    - Removes leading and trailing spaces using TRIM().

12. All other columns:
    - Remain unchanged.
    - Includes supplier_id, supplier_since
      and payment_terms_days.

PURPOSE:
Standardizes supplier names, contact person names,
email addresses, telephone numbers and address information
to improve data consistency.
*/

SELECT
    supplier_id,
    TRIM(supplier_name) AS supplier_name,

    CONCAT(
        UPPER(SUBSTR(TRIM(contact_first_name), 1, 1)),
        LOWER(SUBSTR(TRIM(contact_first_name), 2))
    ) AS contact_first_name,

    CONCAT(
        UPPER(SUBSTR(TRIM(contact_last_name), 1, 1)),
        LOWER(SUBSTR(TRIM(contact_last_name), 2))
    ) AS contact_last_name,

    LOWER(TRIM(email)) AS email,

    REPLACE(
        REPLACE(
            REPLACE(TRIM(phone), '+49', '0'),
            '-', ''
        ),
        ' ', ''
    ) AS phone,

    TRIM(street) AS street,
    TRIM(house_number) AS house_number,
    TRIM(postal_code) AS postal_code,
    TRIM(city) AS city,
    TRIM(state_or_region) AS state_or_region,
    TRIM(country_code) AS country_code,
    supplier_since,
    payment_terms_days

FROM suppliers;


