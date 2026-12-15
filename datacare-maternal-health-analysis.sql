CREATE TABLE maternal_records (
    Patient_ID VARCHAR(100),
    State VARCHAR(100),
    Geopolitical_Zone VARCHAR(100),
    LGA VARCHAR(100),
    Age VARCHAR(50),
    Age_Group VARCHAR(50),
    Marital_Status VARCHAR(100),
    Education_Level VARCHAR(100),
    Occupation VARCHAR(100),
    Religion VARCHAR(100),
    Parity VARCHAR(50),
    ANC_Visits VARCHAR(50),
    Gestational_Age_Weeks VARCHAR(50),
    Booking_Status VARCHAR(100),
    Delivery_Mode VARCHAR(100),
    Place_of_Delivery VARCHAR(100),
    Skilled_Birth_Attendant VARCHAR(100),
    Distance_to_Facility_km VARCHAR(100),
    Distance_Category VARCHAR(100),
    Referral_Status VARCHAR(100),
    BP_Systolic VARCHAR(50),
    BP_Diastolic VARCHAR(50),
    Hemoglobin_g_dl VARCHAR(50),
    Cause_of_Complication VARCHAR(150),
    Blood_Transfusion_Given VARCHAR(100),
    Maternal_Outcome VARCHAR(100),
    Newborn_Outcome VARCHAR(100),
    Admission_Date VARCHAR(100),
    Discharge_Date VARCHAR(100),
    Household_Income_Naira VARCHAR(100),
    Insurance_Status VARCHAR(100),
    Maternal_Death_Flag VARCHAR(50)
);




SELECT 
    State,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY State
ORDER BY total_records DESC;SELECT 
    State,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY State
ORDER BY total_records DESC;SELECT 
    State,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY State
ORDER BY total_records DESC;


SELECT
    COUNT(*) AS total_records,
    COUNT(ANC_Visits) AS records_with_anc,
    COUNT(Booking_Status) AS records_with_booking_status,
    COUNT(Referral_Status) AS records_with_referral_status
FROM maternal_records;


-- Question 1

-- What are the recorded maternal outcomes in the DATACARE dataset?
SELECT
    Maternal_Outcome,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY Maternal_Outcome
ORDER BY total_records DESC;
-- explanation
-- This query identifies the different maternal outcomes recorded in the dataset and counts how many records fall under each outcome. It gives us a starting point for understanding the maternal outcomes we are analysing in DATACARE.

-- Question 2
-- How do recorded maternal outcomes vary by distance to the healthcare facility?
SELECT
    Distance_Category,
    Maternal_Outcome,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY Distance_Category, Maternal_Outcome
ORDER BY Distance_Category, total_records DESC;

-- Explanation
-- This query examines the relationship between healthcare access and recorded maternal outcomes by comparing outcomes across facility-distance categories.

-- Question 3

-- How does referral status relate to recorded maternal outcomes?

SELECT
    Referral_Status,
    Maternal_Outcome,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY Referral_Status, Maternal_Outcome
ORDER BY Referral_Status, total_records DESC; 

-- Explanation
-- This query examines whether recorded maternal outcomes differ according to referral status. It helps us investigate how information about referral and continuity of care is reflected in maternal outcomes within the DATACARE dataset.

-- Question 4
-- How does booking status relate to recorded maternal outcomes?

SELECT
    Booking_Status,
    Maternal_Outcome,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY Booking_Status, Maternal_Outcome
ORDER BY Booking_Status, total_records DESC;
-- Explanation
-- This query examines whether recorded maternal outcomes differ between women with different booking statuses. It helps us investigate how information about antenatal-care engagement is reflected in maternal outcomes within the DATACARE records.

-- Question 5
-- How do recorded maternal outcomes vary across different places of delivery?

SELECT
    Place_of_Delivery,
    Maternal_Outcome,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY Place_of_Delivery, Maternal_Outcome
ORDER BY Place_of_Delivery, total_records DESC;
-- Explanation
-- This query examines whether maternal outcomes differ according to where delivery took place. It helps us investigate how the care setting captured in maternal records relates to recorded outcomes.

--  Question 6
-- How do recorded maternal outcomes vary across different age groups?


SELECT
    Age_Group,
    Maternal_Outcome,
    COUNT(*) AS total_records
FROM maternal_records
GROUP BY Age_Group, Maternal_Outcome
ORDER BY Age_Group, total_records DESC;

-- Question 7
-- How do maternal deaths vary by education level?

SELECT
    Education_Level,
    COUNT(*) AS maternal_deaths
FROM maternal_records
WHERE Maternal_Outcome = 'Maternal Death'
GROUP BY Education_Level
ORDER BY maternal_deaths DESC;
-- Explanation
-- This query focuses only on recorded maternal deaths and examines how those deaths are distributed across education levels. It helps us investigate whether patient characteristics captured in the maternal record reveal different patterns among the recorded deaths.

-- Question 8
-- How do maternal deaths vary by skilled birth attendant status?

SELECT
    Skilled_Birth_Attendant,
    COUNT(*) AS maternal_deaths
FROM maternal_records
WHERE Maternal_Outcome = 'Maternal Death'
GROUP BY Skilled_Birth_Attendant
ORDER BY maternal_deaths DESC;
-- Explanation
-- This query focuses on recorded maternal deaths and compares them based on whether a skilled birth attendant was recorded. It directly examines the quality and type of care received during delivery, which is more closely connected to our maternal-health problem than education level.

-- Question 8
-- How do maternal deaths vary by cause of complication?

SELECT
    Cause_of_Complication,
    COUNT(*) AS maternal_deaths
FROM maternal_records
WHERE Maternal_Outcome = 'Maternal Death'
GROUP BY Cause_of_Complication
ORDER BY maternal_deaths DESC;
-- Explanation
-- This query focuses on recorded maternal deaths and examines the complications documented in those records. It helps us identify which recorded complications appear most frequently among the maternal deaths in the DATACARE dataset.

-- Question 9
-- How do maternal deaths vary by insurance status?

SELECT
    Insurance_Status,
    COUNT(*) AS maternal_deaths
FROM maternal_records
WHERE Maternal_Outcome = 'Maternal Death'
GROUP BY Insurance_Status
ORDER BY maternal_deaths DESC;

-- Explanation
-- This query focuses on recorded maternal deaths and examines how they are distributed across insurance-status categories. It helps us investigate the financial and healthcare-access dimension captured in the DATACARE records.

-- Question 10
-- How do maternal deaths vary by household income level?

SELECT
    Household_Income_Naira,
    COUNT(*) AS maternal_deaths
FROM maternal_records
WHERE Maternal_Outcome = 'Maternal Death'
GROUP BY Household_Income_Naira
ORDER BY maternal_deaths DESC;
-- Explanation
-- This query focuses on recorded maternal deaths and examines their distribution across household-income levels. It helps us investigate the financial dimension of healthcare access captured in the DATACARE records.

-- Question 11
-- How do maternal deaths vary by parity?
SELECT
    Parity,
    COUNT(*) AS maternal_deaths
FROM maternal_records
WHERE Maternal_Outcome = 'Maternal Death'
GROUP BY Parity
ORDER BY maternal_deaths DESC;
-- Explanation
-- This query focuses on recorded maternal deaths and examines how they are distributed across different parity levels. It helps us investigate whether the number of previous pregnancies or births recorded for a mother shows different patterns among the maternal deaths in the DATACARE dataset.
