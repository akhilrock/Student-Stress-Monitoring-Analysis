CREATE TABLE Stress_Dataset61 (
    serial_number INT PRIMARY KEY,
    Gender INT,
    Age INT,
    "Have you recently experienced stress in your life?" INT,
    "Have you noticed a rapid heartbeat or palpitations?" INT,
    "Have you been dealing with anxiety or tension recently?" INT,
    "Do you face any sleep problems or difficulties falling asleep?" INT,
    "Have you been dealing with anxiety or tension recently?.1" INT,
    "Have you been getting headaches more often than usual?" INT,
    "Do you get irritated easily?" INT,
    "Do you have trouble concentrating on your academic tasks?" INT,
    "Have you been feeling sadness or low mood?" INT,
    "Have you been experiencing any illness or health issues?" INT,
    "Do you often feel lonely or isolated?" INT,
    "Do you feel overwhelmed with your academic workload?" INT,
    "Are you in competition with your peers, and does it affect you?" INT,
    "Do you find that your relationship often causes you stress?" INT,
    "Are you facing any difficulties with your professors or instructors?" INT,
    "Is your working environment unpleasant or stressful?" INT,
    "Do you struggle to find time for relaxation and leisure activities?" INT,
    "Is your hostel or home environment causing you difficulties?" INT,
    "Do you lack confidence in your academic performance?" INT,
    "Do you lack confidence in your choice of academic subjects?" INT,
    "Academic and extracurricular activities conflicting for you?" INT,
    "Do you attend classes regularly?" INT,
    "Have you gained/lost weight?" INT,
    "Which type of stress do you primarily experience?" VARCHAR(500)
);



select * from Stress_Dataset61;

copy Stress_Dataset61 from 'C:\CUVETTE\Stress_Dataset.csv'CSV header;



ALTER TABLE Stress_Dataset61
ALTER COLUMN Gender TYPE VARCHAR;

UPDATE Stress_Dataset61
SET gender = CASE 
               WHEN gender = '0' THEN 'Female'
               WHEN gender = '1' THEN 'Male'
             END;



UPDATE Stress_Dataset61
SET "Which type of stress do you primarily experience?" = INITCAP("Which type of stress do you primarily experience?");

ALTER TABLE Stress_Dataset61 ADD COLUMN age_valid INT;

UPDATE Stress_Dataset61
SET age_valid = CASE 
                  WHEN age BETWEEN 15 AND 30 THEN 1
                  ELSE 0
                END;

ALTER TABLE Stress_Dataset61 ADD COLUMN composite_score INT;


UPDATE Stress_Dataset61
SET composite_score = ("Have you recently experienced stress in your life?" +
    "Have you noticed a rapid heartbeat or palpitations?" +
    "Have you been dealing with anxiety or tension recently?" +
    "Do you face any sleep problems or difficulties falling asleep?" +
    "Have you been dealing with anxiety or tension recently?.1" +
    "Have you been getting headaches more often than usual?" +
    "Do you get irritated easily?" +
    "Do you have trouble concentrating on your academic tasks?" +
    "Have you been feeling sadness or low mood?" +
    "Have you been experiencing any illness or health issues?" +
    "Do you often feel lonely or isolated?" +
    "Do you feel overwhelmed with your academic workload?" +
    "Are you in competition with your peers, and does it affect you?" +
    "Do you find that your relationship often causes you stress?" +
    "Are you facing any difficulties with your professors or instructors?" +
    "Is your working environment unpleasant or stressful?" +
    "Do you struggle to find time for relaxation and leisure activities?" +
    "Is your hostel or home environment causing you difficulties?" +
    "Do you lack confidence in your academic performance?" +
    "Do you lack confidence in your choice of academic subjects?" +
    "Academic and extracurricular activities conflicting for you?" +
    "Do you attend classes regularly?" +
    "Have you gained/lost weight?");



SELECT "Which type of stress do you primarily experience?",
       COUNT(*) AS total_students,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM Stress_Dataset61
GROUP BY "Which type of stress do you primarily experience?";




SELECT 'Have you recently experienced stress in your life?' AS question,
       (SELECT AVG("Have you recently experienced stress in your life?") 
        FROM Stress_Dataset61 
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Have you recently experienced stress in your life?") 
        FROM Stress_Dataset61) AS delta
UNION ALL
SELECT 'Have you noticed a rapid heartbeat or palpitations?',
       (SELECT AVG("Have you noticed a rapid heartbeat or palpitations?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Have you noticed a rapid heartbeat or palpitations?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Have you been dealing with anxiety or tension recently?',
       (SELECT AVG("Have you been dealing with anxiety or tension recently?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Have you been dealing with anxiety or tension recently?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you face any sleep problems or difficulties falling asleep?',
       (SELECT AVG("Do you face any sleep problems or difficulties falling asleep?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you face any sleep problems or difficulties falling asleep?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Have you been dealing with anxiety or tension recently?.1',
       (SELECT AVG("Have you been dealing with anxiety or tension recently?.1") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Have you been dealing with anxiety or tension recently?.1") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Have you been getting headaches more often than usual?',
       (SELECT AVG("Have you been getting headaches more often than usual?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Have you been getting headaches more often than usual?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you get irritated easily?',
       (SELECT AVG("Do you get irritated easily?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you get irritated easily?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you have trouble concentrating on your academic tasks?',
       (SELECT AVG("Do you have trouble concentrating on your academic tasks?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you have trouble concentrating on your academic tasks?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Have you been feeling sadness or low mood?',
       (SELECT AVG("Have you been feeling sadness or low mood?") 
        FROM Stress_Dataset61 
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Have you been feeling sadness or low mood?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Have you been experiencing any illness or health issues?',
       (SELECT AVG("Have you been experiencing any illness or health issues?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Have you been experiencing any illness or health issues?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you often feel lonely or isolated?',
       (SELECT AVG("Do you often feel lonely or isolated?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you often feel lonely or isolated?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you feel overwhelmed with your academic workload?',
       (SELECT AVG("Do you feel overwhelmed with your academic workload?") 
        FROM Stress_Dataset61 
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you feel overwhelmed with your academic workload?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Are you in competition with your peers, and does it affect you?',
       (SELECT AVG("Are you in competition with your peers, and does it affect you?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Are you in competition with your peers, and does it affect you?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you find that your relationship often causes you stress?',
       (SELECT AVG("Do you find that your relationship often causes you stress?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you find that your relationship often causes you stress?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Are you facing any difficulties with your professors or instructors?',
       (SELECT AVG("Are you facing any difficulties with your professors or instructors?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Are you facing any difficulties with your professors or instructors?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Is your working environment unpleasant or stressful?',
       (SELECT AVG("Is your working environment unpleasant or stressful?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Is your working environment unpleasant or stressful?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you struggle to find time for relaxation and leisure activities?',
       (SELECT AVG("Do you struggle to find time for relaxation and leisure activities?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you struggle to find time for relaxation and leisure activities?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Is your hostel or home environment causing you difficulties?',
       (SELECT AVG("Is your hostel or home environment causing you difficulties?") 
        FROM Stress_Dataset61
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Is your hostel or home environment causing you difficulties?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you lack confidence in your academic performance?',
       (SELECT AVG("Do you lack confidence in your academic performance?") 
        FROM Stress_Dataset61 
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you lack confidence in your academic performance?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you lack confidence in your choice of academic subjects?',
       (SELECT AVG("Do you lack confidence in your choice of academic subjects?") 
        FROM Stress_Dataset61 
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you lack confidence in your choice of academic subjects?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Academic and extracurricular activities conflicting for you?',
       (SELECT AVG("Academic and extracurricular activities conflicting for you?") 
        FROM Stress_Dataset61 
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Academic and extracurricular activities conflicting for you?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Do you attend classes regularly?',
       (SELECT AVG("Do you attend classes regularly?") 
        FROM Stress_Dataset61 
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Do you attend classes regularly?") 
        FROM Stress_Dataset61)
UNION ALL
SELECT 'Have you gained/lost weight?',
       (SELECT AVG("Have you gained/lost weight?") 
        FROM Stress_Dataset61 
        WHERE "Which type of stress do you primarily experience?" ILIKE '%distress%')
     - (SELECT AVG("Have you gained/lost weight?") 
        FROM Stress_Dataset61)
ORDER BY delta DESC
LIMIT 10;



WITH scored AS (
  SELECT
    gender,
    age,
    "Which type of stress do you primarily experience?" AS stress_type,
    composite_score
  FROM Stress_Dataset61
  WHERE age BETWEEN 15 AND 30
),
ranked AS (
  SELECT
    gender,
    age,
    stress_type,
    composite_score,
    DENSE_RANK() OVER (
        PARTITION BY gender, age, stress_type
        ORDER BY composite_score DESC
    ) AS rank_in_segment
  FROM scored
)
SELECT *
FROM ranked
WHERE rank_in_segment <= 10
  AND gender ILIKE '%male%'       
  AND stress_type ILIKE '%distress%'  
ORDER BY gender, age, stress_type, rank_in_segment;