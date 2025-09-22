Q1
create table departments (
    -> department_id INT unsigned NOT NULL AUTO_INCREMENT PRIMARY KEY,
    -> name VARCHAR(20) NOT NULL,
    -> created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -> updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    -> );

Q2
ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

Q3(ここから再開)
INSERT INTO departments (neme)
    -> VALUES
    -> ("営業").
    -> ("開発"),
    -> ("経理"),
    -> ("人事"),
    -> ("情報システム");