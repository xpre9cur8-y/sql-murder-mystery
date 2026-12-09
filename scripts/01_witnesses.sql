SELECT person_id 
	FROM interview;

-- SQL MURDER MYSTERY: WHAT DO WE KNOW?
-- MURDER DATE: JAN 15 2018
-- PLACE: SQL CITY

SELECT COUNT(*) 
FROM person;

-- STEP 1: FINDING THE REPORT (RESULT = ONE)
-- Security footage shows that there were 2 witnesses. The first witness lives at the last house on "Northwestern Dr". The second witness, named Annabel, lives somewhere on "Franklin Ave".
SELECT *
FROM crime_scene_report csr
WHERE type = 'murder'
	AND city = 'SQL City'
	AND date = 20180115;

-- WITNESS 1: MORTY SCHAPIRO EXCERPT 
WITH morty_info AS (
	SELECT *
	FROM person p
	WHERE address_street_name LIKE '%Northwestern%'
	ORDER BY address_number DESC
	LIMIT 1 -- 14887
) 
SELECT i.*
FROM interview i 
JOIN morty_info minfo ON i.person_id = minfo.id;
-- I heard a gunshot and then saw a man run out. He had a "Get Fit Now Gym" bag. The membership number on the bag started with "48Z". Only gold members have those bags. The man got into a car with a plate that included "H42W".


-- WITNESS 2: ANNABEL MILLER EXCERPT
WITH annabel_info AS (
    SELECT *
    FROM person p 
    WHERE name LIKE '%Annabel%' 
      AND address_street_name LIKE '%Franklin%' -- 16371
)
SELECT i.*
FROM interview i 
JOIN annabel_info ainfo ON i.person_id = ainfo.id; -- annabel's interview
-- I saw the murder happen, and I recognized the killer from my gym when I was working out last week on January the 9th.

-- KEY DESCRIPTIONS BASED ON EXCERPTS
-- "Get Fit Now Gym" member
-- Gold member
-- Membership starts with 48Z
-- Car plate includes H42W
-- Visited on Jan 9th

SELECT *
FROM get_fit_now_member gfnm
WHERE id LIKE '48Z%'
	AND gfnm.membership_status = 'gold';

WITH suspects_info AS (
	SELECT *
	FROM get_fit_now_member gfnm
	WHERE id LIKE '48Z%'
		AND gfnm.membership_status = 'gold' -- two suspects
) 
SELECT gfnci.*
FROM get_fit_now_check_in gfnci 
JOIN suspects_info ON gfnci.membership_id = suspects_info.id
WHERE CAST(gfnci.check_in_date AS TEXT) LIKE '%0109'; -- still two suspects


WITH suspects_info AS (
	SELECT *
	FROM get_fit_now_member gfnm
	WHERE id LIKE '48Z%'
		AND gfnm.membership_status = 'gold' -- two suspects
), checked_in_suspects AS (
	SELECT *
	FROM get_fit_now_check_in gfnci 
	JOIN suspects_info ON gfnci.membership_id = suspects_info.id
	WHERE CAST(gfnci.check_in_date AS TEXT) LIKE '%0109' -- still two suspects
) 
SELECT p.* 
FROM checked_in_suspects 
JOIN person p ON checked_in_suspects.person_id = p.id
JOIN drivers_license dl ON p.license_id = dl.id
WHERE dl.plate_number LIKE '%H42W%';

-- SUSPECT: JEREMY BOWERS
-- READING JEREMY BOWERS EXCERPT

WITH suspects_info AS (
	SELECT *
	FROM get_fit_now_member gfnm
	WHERE id LIKE '48Z%'
		AND gfnm.membership_status = 'gold' -- two suspects
), checked_in_suspects AS (
	SELECT *
	FROM get_fit_now_check_in gfnci 
	JOIN suspects_info ON gfnci.membership_id = suspects_info.id
	WHERE CAST(gfnci.check_in_date AS TEXT) LIKE '%0109' -- still two suspects
), final_suspect AS (
	SELECT p.* 
	FROM checked_in_suspects 
	JOIN person p ON checked_in_suspects.person_id = p.id
	JOIN drivers_license dl ON p.license_id = dl.id
	WHERE dl.plate_number LIKE '%H42W%' -- SUSPECT: JEREMY BOWERS
)
SELECT *
FROM interview i 
JOIN final_suspect ON i.person_id = final_suspect.id;
-- I was hired by a woman with a lot of money. I don't know her name but I know she's around 5'5" (65") or 5'7" (67"). She has red hair and she drives a Tesla Model S. I know that she attended the SQL Symphony Concert 3 times in December 2017.

-- WHAT WE NOW KNOW: HE WAS A HITMAN. THERE IS STILL THE MAIN KILLER. 
-- MAIN KILLER DESCRIPTION
-- female
-- around 5'5" (65") or 5'7" (67")
-- red hair
-- Tesla Model S
-- attended SQL Symphony Concert 3 times in December 2017

SELECT *
FROM drivers_license dl
WHERE gender = 'female'
	AND hair_color = 'red'
	AND height between 65 AND 67
	AND car_make = 'Tesla'
	AND car_model = 'Model S';

WITH main_suspects AS (
	SELECT *
	FROM drivers_license dl
	WHERE gender = 'female'
		AND hair_color = 'red'
		AND height between 65 AND 67
		AND car_make = 'Tesla'
		AND car_model = 'Model S'
	)
SELECT p.*
FROM main_suspects
JOIN person p ON p.license_id = main_suspects.id
JOIN facebook_event_checkin fec ON p.id = fec.person_id
WHERE fec.event_name = 'SQL Symphony Concert'
	AND CAST(fec.date AS TEXT) LIKE '201712%'
GROUP BY p.id
HAVING COUNT(*) = 3; -- MAIN SUSPECT: MIRANDA PRIESTLY


-- CHECKING ANSWER 
INSERT INTO solution VALUES (1, 'Miranda Priestly');
        
        SELECT value FROM solution;