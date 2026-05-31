# EXERCISE 01
## Tạo database
CREATE DATABASE sql_qlct;
USE sql_qlct;
## Tạo bảng architect
CREATE TABLE architect (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    birthday INT(4),
    sex TINYINT(1) DEFAULT 0,
    place VARCHAR(255),
    address VARCHAR(255)
);
## Tạo bảng contractor
CREATE TABLE contractor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    phone VARCHAR(45),
    address VARCHAR(255)
);
## Tạo bảng host
CREATE TABLE host (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    address VARCHAR(255)
);
## Tạo bảng worker
CREATE TABLE worker (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(45),
    birthday INT(4),
    year INT(4),
    skill VARCHAR(45)
);
## Tạo bảng building
CREATE TABLE building (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(255),
    cost FLOAT,
    start DATE,
    host_id INT NOT NULL,
    contractor_id INT NOT NULL
);
## Tạo bảng design
CREATE TABLE design (
    building_id INT NOT NULL,
    architect_id INT NOT NULL,
    benefit FLOAT,
    PRIMARY KEY (building_id, architect_id)
);
## Tạo bảng work
CREATE TABLE work (
    building_id INT NOT NULL,
    worker_id INT NOT NULL,
    date DATE,
    total INT(4),
    PRIMARY KEY (building_id, worker_id)
);

# EXERCISE 02
## Tạo khóa ngoại building → host
ALTER TABLE building
ADD CONSTRAINT fk_building_host
FOREIGN KEY (host_id)
REFERENCES host(id);
## Tạo khóa ngoại building → contractor
ALTER TABLE building
ADD CONSTRAINT fk_building_contractor
FOREIGN KEY (contractor_id)
REFERENCES contractor(id);
## Tạo khóa ngoại design → building
ALTER TABLE design
ADD CONSTRAINT fk_design_building
FOREIGN KEY (building_id)
REFERENCES building(id);
## Tạo khóa ngoại design → architect
ALTER TABLE design
ADD CONSTRAINT fk_design_architect
FOREIGN KEY (architect_id)
REFERENCES architect(id);
## Tạo khóa ngoại work → building
ALTER TABLE work
ADD CONSTRAINT fk_work_building
FOREIGN KEY (building_id)
REFERENCES building(id);
## Tạo khóa ngoại work → worker
ALTER TABLE work
ADD CONSTRAINT fk_work_worker
FOREIGN KEY (worker_id)
REFERENCES worker(id);

# EXERCISE 03
## Hiển thị toàn bộ nội dung bảng architect
SELECT *
FROM architect;
## Hiển thị danh sách gồm họ tên và giới tính của kiến trúc sư
SELECT name, sex
FROM architect;
## Hiển thị những năm sinh có thể có của các kiến trúc sư
SELECT DISTINCT birthday
FROM architect;
## Hiển thị danh sách kiến trúc sư theo năm sinh tăng dần
SELECT name, birthday
FROM architect
ORDER BY birthday ASC;
## Hiển thị danh sách kiến trúc sư theo năm sinh giảm dần
SELECT name, birthday
FROM architect
ORDER BY birthday DESC;
## Hiển thị danh sách công trình theo chi phí tăng dần
SELECT *
FROM building
ORDER BY cost ASC, city ASC;

# EXERCISE 04
## Hiển thị tất cả thông tin của kiến trúc sư "le thanh tung"
SELECT *
FROM architect
WHERE name = 'le thanh tung';
## Hiển thị tên, năm sinh các công nhân có chuyên môn hàn hoặc điện
SELECT name, birthday
FROM worker
WHERE skill = 'han'
   OR skill = 'dien';
## Hiển thị tên công nhân có chuyên môn hàn hoặc điện và năm sinh lớn hơn 1948
SELECT name, birthday
FROM worker
WHERE (skill = 'han' OR skill = 'dien')
  AND birthday > 1948;
## Hiển thị công nhân bắt đầu vào nghề khi dưới 20 tuổi
SELECT *
FROM worker
WHERE birthday + 20 > year;
## Hiển thị công nhân có năm sinh 1945, 1940, 1948 (Cách 1)
SELECT *
FROM worker
WHERE birthday = 1945
   OR birthday = 1940
   OR birthday = 1948;
## Hiển thị công nhân có năm sinh 1945, 1940, 1948 (Cách 2)
SELECT *
FROM worker
WHERE birthday IN (1945, 1940, 1948);
## Tìm công trình có chi phí từ 200 đến 500 (Cách 1)
SELECT *
FROM building
WHERE cost BETWEEN 200 AND 500;
## Tìm công trình có chi phí từ 200 đến 500 (Cách 2)
SELECT *
FROM building
WHERE cost >= 200
  AND cost <= 500;
## Tìm kiến trúc sư có họ là nguyen
SELECT *
FROM architect
WHERE name LIKE 'nguyen%';
## Tìm kiến trúc sư có tên đệm là anh
SELECT *
FROM architect
WHERE name LIKE '% anh %';
## Tìm kiến trúc sư có tên bắt đầu bằng th và có 3 ký tự
SELECT *
FROM architect
WHERE name LIKE '% th_';
## Tìm chủ thầu không có phone
SELECT *
FROM contractor
WHERE phone IS NULL;