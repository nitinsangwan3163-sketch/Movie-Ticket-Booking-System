-- insert_data.sql
-- Sample data for Online Learning Platform

-- USERS
INSERT INTO users (user_id, username, full_name, email, role) VALUES (users_seq.NEXTVAL, 'alice', 'Alice Johnson', 'alice@example.com', 'student');
INSERT INTO users (user_id, username, full_name, email, role) VALUES (users_seq.NEXTVAL, 'bob', 'Bob Patel', 'bob@example.com', 'student');
INSERT INTO users (user_id, username, full_name, email, role) VALUES (users_seq.NEXTVAL, 'carla', 'Carla Singh', 'carla@example.com', 'instructor');

-- COURSES
INSERT INTO courses (course_id, title, description, instructor_id, is_published) VALUES (courses_seq.NEXTVAL, 'Intro to Databases', 'Relational databases, SQL and design', 3, 1);
INSERT INTO courses (course_id, title, description, instructor_id, is_published) VALUES (courses_seq.NEXTVAL, 'Web Development 101', 'Basics of HTML, CSS and JS', 3, 1);

-- MODULES and CONTENT
INSERT INTO modules (module_id, course_id, title, position) VALUES (modules_seq.NEXTVAL, 1, 'Relational Models', 1);
INSERT INTO modules (module_id, course_id, title, position) VALUES (modules_seq.NEXTVAL, 1, 'SQL Queries', 2);

INSERT INTO content (content_id, module_id, title, content_type, uri, body, position) VALUES (content_seq.NEXTVAL, 1, 'ER Diagrams', 'article', NULL, 'Introduction to ER modelling', 1);
INSERT INTO content (content_id, module_id, title, content_type, uri, body, position) VALUES (content_seq.NEXTVAL, 2, 'SELECT & JOIN', 'video', 'https://example.com/select_join', 'Video about SELECT and JOIN', 1);

-- ENROLLMENTS
INSERT INTO enrollments (enrollment_id, user_id, course_id, status) VALUES (enrollments_seq.NEXTVAL, 1, 1, 'active');
INSERT INTO enrollments (enrollment_id, user_id, course_id, status) VALUES (enrollments_seq.NEXTVAL, 2, 1, 'active');

-- PROGRESS
INSERT INTO progress (progress_id, user_id, content_id, status) VALUES (progress_seq.NEXTVAL, 1, 1, 'completed');
INSERT INTO progress (progress_id, user_id, content_id, status) VALUES (progress_seq.NEXTVAL, 2, 1, 'in-progress');

-- ASSESSMENTS
INSERT INTO assessments (assessment_id, course_id, title, description, due_date, max_score, assessment_type) VALUES (assessments_seq.NEXTVAL, 1, 'Quiz 1', 'Covers ER and basic SELECT', SYSDATE + 7, 50, 'quiz');

-- SUBMISSIONS
INSERT INTO submissions (submission_id, assessment_id, user_id, content, score) VALUES (submissions_seq.NEXTVAL, 1, 1, 'Answers by Alice', 45);
INSERT INTO submissions (submission_id, assessment_id, user_id, content, score) VALUES (submissions_seq.NEXTVAL, 1, 2, 'Answers by Bob', 38);

-- GRADES
INSERT INTO grades (grade_id, enrollment_id, final_score, grade_letter) VALUES (grades_seq.NEXTVAL, 1, 88, 'A');
