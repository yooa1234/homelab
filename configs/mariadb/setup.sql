CREATE DATABASE homelab CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'homelab'@'localhost' IDENTIFIED BY 'CHANGE_ME';
GRANT SELECT, INSERT ON homelab.* TO 'homelab'@'localhost';
USE homelab;
CREATE TABLE memo (id INT AUTO_INCREMENT PRIMARY KEY, content VARCHAR(200));
INSERT INTO memo (content) VALUES ('첫 메모'), ('2주차 진행 중');
