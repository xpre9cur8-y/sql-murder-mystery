-- KEY DESCRIPTIONS BASED ON TWO WITNESSES EXCERPTS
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
