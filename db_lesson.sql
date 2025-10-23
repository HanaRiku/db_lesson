Q1
create table departments (
    -> department_id INT unsigned NOT NULL AUTO_INCREMENT PRIMARY KEY,
    -> name VARCHAR(20) NOT NULL,
    -> created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -> updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    -> );

Q2
ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

Q3
INSERT INTO departments (neme)
    -> VALUES
    -> ("営業").
    -> ("開発"),
    -> ("経理"),
    -> ("人事"),
    -> ("情報システム");

NSERT INTO people (name, email, department_id, age, gender)
    -> VALUES
    -> ('本田まさき', 'honda@beyond-works.co.jp', 3, 55, 1),
    '> ('豊田あきこ', 'toyota@beyond-works.co.jp', 4, 48, 2),
    -> ('松田そうた', 'matsuda@beyond-works.co.jp', 5, 32, 1),
    '> ('三井すず', 'mitsui@beyond-works.co.jp', 2, 37, 2),
    -> ('川崎まり', 'kawasaki@beyond-works.co.jp', 1, 28, 2);

UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 2 WHERE person_id = 3;
UPDATE people SET department_id = 2 WHERE person_id = 4;
UPDATE people SET department_id = 1 WHERE person_id = 6;
    

INSERT INTO reports (person_id, content)
    -> VALUES
    -> (1, 'あいうえおぁぃぅぇぉ'),
    '> (3, 'かきくけこがぎぐげご'),
    -> (3, 'さしすせそざじずぜぞ'),
    '> (5, 'たちつてとだぢづでど'),
    -> (4, 'なにぬねのはひふへほ'),
    '> (2, 'ばびぶべぼぱぴぷぺぽ'),
    -> (1, 'まみむめもabcdefg'),
    '> (3, 'やゆよゃゅょhijklmn'),
    -> (2, 'らりるれろopqrstu'),
    '> (4, 'わゐゑをんvwxyz');

Q4(Q3で行ってしまったため、同じ内容です。)
UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 2 WHERE person_id = 3;
UPDATE people SET department_id = 2 WHERE person_id = 4;
UPDATE people SET department_id = 1 WHERE person_id = 6;

Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

Q6
peopleテーブルから、department_idが1のレコードのnameとemailとageをcreated_atの昇順で表示する。

Q7
SELECT name FROM people WHERE gender = 1 AND age > 39 AND age < 50 OR gender = 2 AND age > 19 AND age < 30;

Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

Q9
SELECT department_id FROM people GROUP BY department_id;
SELECT AVG(age) AS average_age FROM people  WHERE department_id = 2 GROUP BY department_id;

Q10
SELECT people.name, departments.neme, reports.content FROM people JOIN reports ON people.person_id = reports.person_id LEFT JOIN departments ON people.department_id = departments.department_id;

Q11
SELECT people.name, reports.content FROM people LEFT OUTER JOIN reports USING (person_id) WHERE reports.content IS NULL;
