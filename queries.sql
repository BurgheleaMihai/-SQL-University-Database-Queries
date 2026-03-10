-- JOIN between multiple tables
SELECT s.nume AS Nume_Student, c.titlu AS Titlu_Curs, sala.CODS AS Nume_Sala, cn.nota
FROM contract cn
JOIN student s ON cn.SID = s.SID
JOIN curs c ON cn.CID = c.CID
JOIN sala ON c.SALA = sala.CODS
WHERE cn.nota <= 8;

-- LEFT JOIN example
SELECT s.nume AS Nume_Student, s.an AS An_Student
FROM student s
LEFT JOIN contract c ON s.SID = c.SID
WHERE c.SID IS NULL
ORDER BY s.an, s.nume;

-- Subquery example
SELECT *
FROM curs
WHERE curs.sala IN (
    SELECT cods
    FROM sala
    WHERE nrlocuri > 100
);

-- EXISTS example
SELECT s.sid, s.nume
FROM Student s
WHERE s.fid = 'MEC'
AND EXISTS (
    SELECT sid
    FROM Contract
    WHERE s.sid = contract.sid
);

-- GROUP BY and HAVING
SELECT grad, COUNT(pid) AS Numar_profesori
FROM profesor
GROUP BY grad
HAVING COUNT(pid) > 5;

-- Aggregation example
SELECT 
    Facultate.nume AS Facultate,
    SUM(Student.bursa) AS Suma_burselor,
    AVG(Student.bursa) AS Media_burselor
FROM Student
JOIN Facultate ON Student.fid = Facultate.fid
GROUP BY Facultate.nume;

















GROUP BY Facultate.nume;