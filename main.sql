-- 1-misol
SELECT nomi, tavsifi
FROM kategoriyalar
WHERE parent_id IS NULL;

--------------------------------------------------------------

-- 2-misol
SELECT p.nomi AS asosiy_kategoriya,
       COUNT(c.id) AS ichki_kategoriyalar_soni
FROM kategoriyalar AS p
LEFT JOIN kategoriyalar AS c
       ON c.parent_id = p.id
WHERE p.parent_id IS NULL
GROUP BY p.id, p.nomi;

--------------------------------------------------------------

-- 3-misol
SELECT *
FROM kategoriyalar
WHERE yaratilgan_sana > '2024-01-16'
ORDER BY yaratilgan_sana;

--------------------------------------------------------------

-- 4-misol
SELECT c.*
FROM kategoriyalar AS c
JOIN kategoriyalar AS p
     ON c.parent_id = p.id
WHERE p.nomi = 'Elektronika';

--------------------------------------------------------------

-- 5-misol
SELECT id, nomi, yaratilgan_sana
FROM kategoriyalar
WHERE nomi LIKE '%lar';

--------------------------------------------------------------

-- 6-misol
SELECT *
FROM kategoriyalar
ORDER BY yaratilgan_sana ASC
LIMIT 3;
