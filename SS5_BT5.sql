CREATE DATABASE IF NOT EXISTS SS5_BT;
USE SS5_BT;
DROP TABLE IF EXISTS scores;
CREATE TABLE scores (
    student_id INT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    score DECIMAL(4,2) NOT NULL CHECK (score >= 0 AND score <= 10),
    PRIMARY KEY (student_id, subject)
);
INSERT INTO scores (student_id, subject, score)
VALUES
    (1, 'Math', 8.5),
    (1, 'SQL', 9.0),
    (1, 'English', 7.5),
    (2, 'Math', 6.5),
    (2, 'SQL', 7.0),
    (2, 'English', 6.0),
    (3, 'Math', 9.5),
    (3, 'SQL', 9.0),
    (3, 'English', 8.5),
    (4, 'Math', 5.5),
    (4, 'SQL', 6.5),
    (4, 'English', 7.0);

SELECT student_id, AVG(score) AS 'Diem trung binh'
FROM scores
GROUP BY student_id;

SELECT student_id, AVG(score) AS 'Diem trung binh'
FROM scores
GROUP BY student_id
HAVING AVG(score) > 7.5;

-- điểm trung bình cao nhất trong toàn bộ danh sách
SELECT student_id, AVG(score) AS 'Diem trung binh'
FROM scores
GROUP BY student_id
HAVING AVG(score) =(
    SELECT MAX(student_avg)
    FROM (
        SELECT AVG(score) AS student_avg
        FROM scores
        GROUP BY student_id
    ) AS avg_table
);

















