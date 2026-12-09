-- WHAT WE NOW KNOW: HE WAS A HITMAN. THERE IS STILL THE MAIN ORCHESTRATER. 
-- MAIN ORCHESTRATER DESCRIPTION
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
HAVING COUNT(*) = 3; 
-- MAIN SUSPECT: MIRANDA PRIESTLY


-- CHECKING ANSWER 
INSERT INTO solution VALUES (1, 'Miranda Priestly');
        
        SELECT value FROM solution;