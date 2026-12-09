-- =====================================================
-- Show first name, last name, and gender of patients whose gender is 'M'.
-- =====================================================

SELECT	
	first_name,
    last_name,
    gender
FROM
	patients
WHERE
	gender = "M";


-- =====================================================
-- Show first name and last name of patients who does not have allergies. (null).
-- =====================================================

SELECT	
	first_name,
    last_name
FROM
	patients
WHERE
	allergies IS NULL;


-- =====================================================
-- Show first name of patients that start with the letter 'C'.
-- =====================================================

SELECT	
	first_name
FROM
	patients
WHERE
	first_name LIKE "C%";


-- =====================================================
-- Show first name and last name of patients that weight within the range of 100 to 120 (inclusive).
-- =====================================================

SELECT	
	first_name,
    last_name
FROM
	patients
WHERE
	weight between 100 AND 120;


-- =====================================================
-- Update the patients table for the allergies column. If the patient's allergies is null then replace it with 'NKA'.
-- =====================================================

UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;


-- =====================================================
-- Show first name and last name concatinated into one column to show their full name.
-- =====================================================

select
	concat(first_name," ",last_name) AS full_name
FROM
	patients;


-- =====================================================
-- Show first name, last name, and the full province name of each patient.
-- =====================================================

select
	p.first_name,
    p.last_name,
 	pro.province_name
FROM
	patients p 
JOIn
	province_names pro ON p.province_id = pro.province_id;


-- =====================================================
-- Show how many patients have a birth_date with 2010 as the birth year.
-- =====================================================

select
	COUNT(distinct patient_id) AS total_patients
FROM
	patients 
WHERE
	YEAR(birth_date) = 2010;



-- =====================================================
-- Show the first_name, last_name, and height of the patient with the greatest height.
-- =====================================================

select
	first_name,
    last_name,
    height
FROM
	patients 
WHERE
	height = (
    	select
      		mAX(height)
      	from
      		patients
    );


-- =====================================================
-- Show all columns for patients who have one of the following patient_ids: 1,45,534,879,1000
-- =====================================================

select
	*
FROM
	patients 
WHERE
	patient_id IN (1,45,534,879,1000);


-- =====================================================
-- Show the total number of admissions
-- =====================================================

select
	COUNT(*) AS total_admissions
FROM
	admissions;


-- =====================================================
-- Show all the columns from admissions where the patient was admitted and discharged on the same day.
-- =====================================================

select
	*
FROM
	admissions
WHERE
	admission_date = discharge_date;


-- =====================================================
-- Show the patient id and the total number of admissions for patient_id 579.
-- =====================================================

select
	patient_id,
    COUNT(patient_id) AS total_admissions
FROM
	admissions
WHERE
	patient_id = 579;


-- =====================================================
-- Based on the cities that our patients live in, show unique cities that are in province_id 'NS'.
-- =====================================================

select
	distinct city AS unique_cities
FROM
	patients 
WHERE
	province_id = "NS";



-- =====================================================
-- Write a query to find the first_name, last name and birth date of patients who has height greater than 160 and weight greater than 70
-- =====================================================

select
	first_name,
    last_name,
    birth_date
FROM
	patients 
WHERE
	height > 160 AND weight > 70;


-- =====================================================
-- Write a query to find list of patients first_name, last_name, and allergies where allergies are not null and are from the city of 'Hamilton'
-- =====================================================

select
	first_name,
    last_name,
    allergies
FROM
	patients 
WHERE
	allergies IS not NULL 
    AND
    city = "Hamilton";


-- =====================================================
-- Show unique birth years from patients and order them by ascending.
-- =====================================================

select
	distinct YEAR(birth_date) AS birth_year
FROM
	patients 
ORDER BY
    birth_year ASC;


-- =====================================================
-- Show unique first names from the patients table which only occurs once in the list.
-- =====================================================

select
	first_name
FROM
	patients 
group bY
    first_name
having
	count(first_name) = 1;


-- =====================================================
-- Show patient_id and first_name from patients where their first_name start and ends with 's' and is at least 6 characters long.
-- =====================================================

select
	patient_id,
    first_name
FROM
	patients
WHERE
	first_name LIKE "S%S"
    AND
	LEN(first_name) >= 6;


-- =====================================================
-- Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia'.
-- =====================================================

select
	p.patient_id,
    p.first_name,
    p.last_name
FROM
	patients p
JOIN admissions a ON p.patient_id = a.patient_id
WHERE
	a.diagnosis = "Dementia";


-- =====================================================
-- Display every patient's first_name. Order the list by the length of each name and then by alphabetically.
-- =====================================================

select 
	first_name
FROM 
	patients
ORDER BY 
	LEN(first_name) ASC,first_name ASC;


-- =====================================================
-- Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
-- =====================================================

-- Using SUM
SELECT 
    SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_count,
    SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_count
FROM patients;

-- Using Count
SELECT 
    COUNT(CASE WHEN gender = 'M' THEN 1 END) AS male_count,
    COUNT(CASE WHEN gender = 'F' THEN 1 END) AS female_count
FROM patients;


-- =====================================================
-- Show first and last name, allergies from patients which have allergies to either 'Penicillin' or 'Morphine'. Show results ordered ascending by allergies then by first_name then by last_name.
-- =====================================================

select
	first_name,
    last_name,
    allergies
FROM 
	patients
where
	allergies IN ('Penicillin','Morphine')
ORDER BY
	allergies, first_name, last_name;


-- =====================================================
-- Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.
-- =====================================================

SELECT 
    patient_id,
    diagnosis
FROM admissions
GROUP BY 
    patient_id, 
    diagnosis
HAVING COUNT(*) > 1;


-- =====================================================
-- Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.
-- =====================================================

SELECT 
    city,
    COUNT(distinct patient_id) AS num_patients
FROM
	patients
GROUP BY 
   	city
order by
	num_patients DESC, city ASC;


-- =====================================================
-- Show first name, last name and role of every person that is either patient or doctor.
-- =====================================================

SELECT 
    first_name, 
    last_name, 
    'Patient' AS role
FROM 
	patients
UNION ALL
SELECT 
    first_name, 
    last_name, 
    'Doctor' AS role
FROM 
	doctors;



-- =====================================================
-- Show all allergies ordered by popularity. Remove NULL values from query.
-- =====================================================

SELECT 
    allergies,
    COUNT(allergies) AS total_diagnosis
FROM 
    patients
WHERE 
    allergies IS NOT NULL
GROUP BY 
    allergies
ORDER BY 
    total_diagnosis DESC;


-- =====================================================
-- Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date.
-- =====================================================



































