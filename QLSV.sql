CREATE DATABASE UniversityDB;
CREATE SCHEMA university;
CREATE TABLE university.Students(
        student_id bigserial PRIMARY KEY,
        first_name varchar(50) NOT NULL,
        last_name varchar(50) NOT NULL,
        birth_date DATE CHECK (EXTRACT(YEAR FROM CURRENT_DATE) - EXTRACT(YEAR FROM birth_date) >= 18),
        email varchar(20) NOT NULL UNIQUE
);

/* Tạo bảng courses*/
CREATE TABLE university.Courses(
       course_id BIGSERIAL PRIMARY KEY,
       course_name varchar(100) NOT NULL,
       credits int
);

/*Bảng phụ Enrollment để lưu thông tin sinh viên đăng kí*/
CREATE TABLE university.Enrollment(
      enrollment_id SERIAL PRIMARY KEY,
      student_id INT,
      course_id INT,
      enroll_date DATE,
      CONSTRAINT fk_student FOREIGN KEY (student_id) REFERENCES university.Students(student_id),
      CONSTRAINT fk_course FOREIGN KEY (course_id) REFERENCES university.Courses(course_id)

);

DROP TABLE university.Enrollment;
DROP TABLE university.Students;
DROP TABLE university.Courses;