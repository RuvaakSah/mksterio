CREATE TABLE crime_scene_report (
    date INT,
    type VARCHAR(50),
    description TEXT,
    city VARCHAR(50)
);

SELECT * FROM crime_scene_report 
WHERE date = 20180115 
  AND type = 'murder' 
  AND city = 'SQL City';
  
  -- Testigo 1: Última casa de Northwestern Dr
SELECT * FROM person 
WHERE address_street_name = 'Northwestern Dr' 
ORDER BY address_number DESC 
LIMIT 1;

-- Testigo 2: Annabel en Franklin Ave
SELECT * FROM person 
WHERE address_street_name = 'Franklin Ave' 
  AND name LIKE 'Annabel%';
  
  -- Unimos gimnasio, personas y licencias para dar con el asesino
SELECT p.name, m.membership_status, dl.plate_number
FROM get_fit_now_member AS m
JOIN person AS p ON m.person_id = p.id
JOIN drivers_license AS dl ON p.license_id = dl.id
WHERE m.id LIKE '48Z%' 
  AND m.membership_status = 'gold'
  AND dl.plate_number LIKE '%H42W%';
  
  -- Leemos la entrevista del asesino para ver quién le pagó
SELECT transcript FROM interview WHERE person_id = 67318;


SELECT description 
FROM crime_scene_report 
WHERE date = 20180115 
  AND type = 'murder' 
  AND city = 'SQL City';
              
SELECT id, name, address_number 
FROM person 
WHERE address_street_name = 'Northwestern Dr' 
ORDER BY address_number DESC 
LIMIT 1;

SELECT id, name 
FROM person 
WHERE address_street_name = 'Franklin Ave' 
  AND name LIKE 'Annabel%';
  
  SELECT person_id, transcript 
FROM interview 
WHERE person_id IN (14887, 16371);

SELECT p.name
FROM get_fit_now_member m
JOIN person p ON m.person_id = p.id
JOIN drivers_license dl ON p.license_id = dl.id
WHERE m.id LIKE '48Z%' 
  AND m.membership_status = 'gold'
  AND dl.plate_number LIKE '%H42W%';

INSERT INTO solution VALUES (1, 'Jeremy Bowers');
SELECT value FROM solution;