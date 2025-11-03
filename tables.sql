-- tables.sql
-- DDL for Online Learning Platform (Oracle-friendly)
-- Run this first.

-- USERS / STUDENTS / INSTRUCTORS
CREATE TABLE users (
    user_id NUMBER PRIMARY KEY,
    username VARCHAR2(100) UNIQUE NOT NULL,
    full_name VARCHAR2(200) NOT NULL,
    email VARCHAR2(200) UNIQUE NOT NULL,
    role VARCHAR2(20) NOT NULL, -- 'student' | 'instructor' | 'admin'
    created_at DATE DEFAULT SYSDATE
);

CREATE SEQUENCE users_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_users_ai
BEFORE INSERT ON users
FOR EACH ROW
WHEN (NEW.user_id IS NULL)
BEGIN
  SELECT users_seq.NEXTVAL INTO :NEW.user_id FROM dual;
END;
/

-- COURSES
CREATE TABLE courses (
    course_id NUMBER PRIMARY KEY,
    title VARCHAR2(300) NOT NULL,
    description CLOB,
    instructor_id NUMBER REFERENCES users(user_id),
    created_at DATE DEFAULT SYSDATE,
    is_published NUMBER(1) DEFAULT 0
);

CREATE SEQUENCE courses_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_courses_ai
BEFORE INSERT ON courses
FOR EACH ROW
WHEN (NEW.course_id IS NULL)
BEGIN
  SELECT courses_seq.NEXTVAL INTO :NEW.course_id FROM dual;
END;
/

-- MODULES (a course has many modules)
CREATE TABLE modules (
    module_id NUMBER PRIMARY KEY,
    course_id NUMBER NOT NULL REFERENCES courses(course_id),
    title VARCHAR2(300) NOT NULL,
    position NUMBER NOT NULL -- ordering within course
);

CREATE SEQUENCE modules_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_modules_ai
BEFORE INSERT ON modules
FOR EACH ROW
WHEN (NEW.module_id IS NULL)
BEGIN
  SELECT modules_seq.NEXTVAL INTO :NEW.module_id FROM dual;
END;
/

-- CONTENT (videos, readings, quizzes)
CREATE TABLE content (
    content_id NUMBER PRIMARY KEY,
    module_id NUMBER NOT NULL REFERENCES modules(module_id),
    title VARCHAR2(300) NOT NULL,
    content_type VARCHAR2(50) NOT NULL, -- 'video' | 'article' | 'quiz' | 'file'
    uri VARCHAR2(1000),
    body CLOB,
    position NUMBER DEFAULT 0
);

CREATE SEQUENCE content_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_content_ai
BEFORE INSERT ON content
FOR EACH ROW
WHEN (NEW.content_id IS NULL)
BEGIN
  SELECT content_seq.NEXTVAL INTO :NEW.content_id FROM dual;
END;
/

-- ENROLLMENTS
CREATE TABLE enrollments (
    enrollment_id NUMBER PRIMARY KEY,
    user_id NUMBER NOT NULL REFERENCES users(user_id),
    course_id NUMBER NOT NULL REFERENCES courses(course_id),
    enrolled_at DATE DEFAULT SYSDATE,
    status VARCHAR2(20) DEFAULT 'active' -- 'active', 'completed', 'dropped'
);

CREATE SEQUENCE enrollments_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_enrollments_ai
BEFORE INSERT ON enrollments
FOR EACH ROW
WHEN (NEW.enrollment_id IS NULL)
BEGIN
  SELECT enrollments_seq.NEXTVAL INTO :NEW.enrollment_id FROM dual;
END;
/

-- PROGRESS (track content completion per user)
CREATE TABLE progress (
    progress_id NUMBER PRIMARY KEY,
    user_id NUMBER NOT NULL REFERENCES users(user_id),
    content_id NUMBER NOT NULL REFERENCES content(content_id),
    status VARCHAR2(20) DEFAULT 'not-started', -- 'not-started'|'in-progress'|'completed'
    last_updated DATE DEFAULT SYSDATE
);

CREATE SEQUENCE progress_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_progress_ai
BEFORE INSERT ON progress
FOR EACH ROW
WHEN (NEW.progress_id IS NULL)
BEGIN
  SELECT progress_seq.NEXTVAL INTO :NEW.progress_id FROM dual;
END;
/

-- ASSESSMENTS (quizzes, assignments)
CREATE TABLE assessments (
    assessment_id NUMBER PRIMARY KEY,
    course_id NUMBER NOT NULL REFERENCES courses(course_id),
    title VARCHAR2(300) NOT NULL,
    description CLOB,
    due_date DATE,
    max_score NUMBER DEFAULT 100,
    assessment_type VARCHAR2(50) -- 'quiz'|'assignment'|'exam'
);

CREATE SEQUENCE assessments_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_assessments_ai
BEFORE INSERT ON assessments
FOR EACH ROW
WHEN (NEW.assessment_id IS NULL)
BEGIN
  SELECT assessments_seq.NEXTVAL INTO :NEW.assessment_id FROM dual;
END;
/

-- SUBMISSIONS (student submissions for assessments)
CREATE TABLE submissions (
    submission_id NUMBER PRIMARY KEY,
    assessment_id NUMBER NOT NULL REFERENCES assessments(assessment_id),
    user_id NUMBER NOT NULL REFERENCES users(user_id),
    submitted_at DATE DEFAULT SYSDATE,
    content CLOB,
    score NUMBER,
    graded_by NUMBER REFERENCES users(user_id),
    graded_at DATE
);

CREATE SEQUENCE submissions_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_submissions_ai
BEFORE INSERT ON submissions
FOR EACH ROW
WHEN (NEW.submission_id IS NULL)
BEGIN
  SELECT submissions_seq.NEXTVAL INTO :NEW.submission_id FROM dual;
END;
/

-- GRADES (summary per enrollment)
CREATE TABLE grades (
    grade_id NUMBER PRIMARY KEY,
    enrollment_id NUMBER NOT NULL REFERENCES enrollments(enrollment_id),
    final_score NUMBER,
    grade_letter VARCHAR2(4),
    updated_at DATE DEFAULT SYSDATE
);

CREATE SEQUENCE grades_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER trg_grades_ai
BEFORE INSERT ON grades
FOR EACH ROW
WHEN (NEW.grade_id IS NULL)
BEGIN
  SELECT grades_seq.NEXTVAL INTO :NEW.grade_id FROM dual;
END;
/

-- Indexes (examples)
CREATE INDEX idx_enroll_user ON enrollments(user_id);
CREATE INDEX idx_progress_user ON progress(user_id);
CREATE INDEX idx_course_instructor ON courses(instructor_id);

-- Notes:
-- * For MySQL/Postgres replace NUMBER with INT and remove sequences/triggers.
-- * For Postgres you can use SERIAL or IDENTITY columns instead of sequences+triggers.
