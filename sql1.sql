drop database student_task_manager
create database student_task_manager;

use student_task_manager;

create table students
(
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_no varchar(20),
email varchar(100),
course_name varchar(100),
admission_date date
);

insert into students
(
first_name,
last_name,
gender,
mobile_no,
email,
course_name,
admission_date
)
values
('Ashutosh', 'Patil', 'Male', '8625816569', 'ashu6569gmail.com', 'Python', curdate());

select * from students;

use student_task_manager;

CREATE table attendance
(
	attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    attendance_status VARCHAR(20),
    FOREIGN KEY(student_id)
    references students(student_id)
    );
    
    select * from attendance;
    
    ALTER TABLE attendance
    ADD COLUMN remark TEXT;
    
    
USE student_task_manager;

CREATE TABLE tasks
(
    task_id INT PRIMARY KEY AUTO_INCREMENT,
    task_name VARCHAR(100),
    task_description TEXT,
    maximum_marks INT
);

SELECT * FROM tasks;

ALTER TABLE tasks
ADD COLUMN due_date DATE;

USE student_task_manager;

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks text,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);
USE student_task_manager;

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks TEXT,

    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

SELECT * FROM student_tasks;

USE students_task_manager;


CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

INSERT INTO users (username, password)
VALUES ('admin', 'admin123');
    