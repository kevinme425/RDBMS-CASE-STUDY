CREATE DATABASE university_db;
USE university_db;
CREATE TABLE classroom(
    classroom_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(20) NOT NULL,
    building VARCHAR(100) NOT NULL
);
CREATE TABLE course(
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    credits INT NOT NULL,
    syllabus TEXT
);
CREATE TABLE prerequisite(
    course_id INT NOT NULL,
    prereq_id INT NOT NULL,
    PRIMARY KEY (course_id, prereq_id),
    FOREIGN KEY (course_id) REFERENCES course (course_id),
    FOREIGN KEY (prereq_id) REFERENCES course (course_id)
);
CREATE TABLE student(
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    program VARCHAR(100)
);
CREATE TABLE instructor(
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    title VARCHAR(50)
);
CREATE TABLE course_offering(
    offering_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    classrooom_id INT NOT NULL,
    YEAR INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    section_number VARCHAR(20) NOT NULL,
    timing VARCHAR(50),
    FOREIGN KEY (course_id) REFERENCES course (course_id),
    FOREIGN KEY (classroom_id) REFERENCES classroom (classroom_id)
);
CREATE TABLE offering_instructor(
    offering_id INT NOT NULL,
    instructor_id INT NOT NULL,
    PRIMARY KEY (offering_id, instructor_id),
    FOREIGN KEY (offering_id) REFERENCES course_offering (offering_id),
    FOREIGN KEY (instructor_id) REFERENCES instructor (instructor_id)
);
CREATE TABLE enrollment(
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY
    student_id INT NOT NULL,
    offering_id INT NOT NULL,
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES student (student_id),
    FOREIGN KEY (offering_id) REFERENCES course_offering (offering_id)
);
CREATE DATABASE exam_db;
USE exam_db;
CREATE TABLE course(
    c_number VARCHAR(20) PRIMARY KEY,
    c_name VARCHAR(100) NOT NULL,
    d_name VARCHAR(100) NOT NULL
);
CREATE TABLE room(
    r_number VARCHAR(20) PRIMARY KEY,
    capacity INT NOT NULL,
    building VARCHAR(100)NOT NULL
);

CREATE TABLE section(
    section_id INT AUTO_INCREMENT PRIMARY KEY,
    c_number VARCHAR(20) NOT NULL,
    s_number VARCHAR(20) NOT NULL,
    enrollment INT NOT NULL,
    FOREIGN KEY (c_number) REFERENCES course (c_number)
);
CREATE TABLE exam(
    exam_id INT AUTO_INCREMENT PRIMARY KEY,
    section_id INT NOT NULL,
    r_number VARCHAR(20) NOT NULL,
    time VARCHAR(50) NOT NULL,
    FOREIGN KEY (section_id) REFERENCES section (section_id),
    FOREIGN KEY (r_number) REFERENCES room (r_number)
);
 CREATE DATABASE IF NOT EXISTS company_db;
 USE company_db;
 
CREATE TABLE employee(
    ssno INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(200),
    salary DECIMAL(10, 2),
    sex CHAR(1),
    birth_date DATE,
    dept_id INT,
    supervisor_ssno INT,
    FOREIGN KEY (supervisor_ssno) REFERENCES employee (ssno)
);
CREATE TABLE department (
    dept_id INT AUTO_INCREMENTENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    manager_ssno INT,
    manager_start_date DATE,
    FOREIGN KEY (manager_ssno) REFERENCES employee (ssno) 
);
ALTER TABLE employee
ADD FOREIGN KEY (dept_id) REFERENCES department(dept_id);
 CREATE TABLE dept_location(
    location_id INT AUTO AUTO_INCREMENT PRIMARY KEY,
    dept_id INT NOT NULL,
    location VARCHAR(100) NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES department (dept_id)
 );
 CREATE TABLE works_on(
    ssno INT NOT NULL,
    project_id INT NOT NULL,
    hours_per_week DECIMAL(5, 2) NOT NULL,
    PRIMARY key (ssno, project_id),
    FOREIGN KEY (ssno) REFERENCES employee (ssno),
    FOREIGN KEY (project_id) REFERENCES project (project_id)
 );
 CREATE TABLE dependent(
    dependenet_id INT AUTO_INCREMENT PRIMARY KEY,
    ssno INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    birth_date DATE,
    relationship VARCHAR(50),
    FOREIGN KEY (ssno) REFERENCES employee (ssno)
 );
 