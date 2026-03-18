-- Users (Passwords are 'password' encoded with BCrypt: $2a$10$AXMK28h3DryEvsz/9FaqCer7s1QF/7OS/PJjLQD3fkMdiFyexJhd6)
-- Admin
INSERT INTO users (username, password, email, role, status) VALUES 
('admin', '$2a$10$AXMK28h3DryEvsz/9FaqCer7s1QF/7OS/PJjLQD3fkMdiFyexJhd6', 'admin@evaluation.com', 'ADMIN', 'ACTIVE');

-- Initiators
INSERT INTO users (username, password, email, role, status) VALUES 
('initiator1', '$2a$10$AXMK28h3DryEvsz/9FaqCer7s1QF/7OS/PJjLQD3fkMdiFyexJhd6', 'initiator1@evaluation.com', 'INITIATOR', 'ACTIVE');

-- Teachers
INSERT INTO users (username, password, email, role, status) VALUES 
('teacher1', '$2a$10$AXMK28h3DryEvsz/9FaqCer7s1QF/7OS/PJjLQD3fkMdiFyexJhd6', 'teacher1@evaluation.com', 'TEACHER', 'ACTIVE'),
('teacher2', '$2a$10$AXMK28h3DryEvsz/9FaqCer7s1QF/7OS/PJjLQD3fkMdiFyexJhd6', 'teacher2@evaluation.com', 'TEACHER', 'ACTIVE'),
('teacher_pending', '$2a$10$AXMK28h3DryEvsz/9FaqCer7s1QF/7OS/PJjLQD3fkMdiFyexJhd6', 'pending@evaluation.com', 'TEACHER', 'PENDING');

-- Respondents
INSERT INTO users (username, password, email, role, status) VALUES 
('student1', '$2a$10$AXMK28h3DryEvsz/9FaqCer7s1QF/7OS/PJjLQD3fkMdiFyexJhd6', 'student1@evaluation.com', 'RESPONDENT', 'ACTIVE');

-- Sample courses
INSERT INTO courses (code, name, description) VALUES
('CS101', 'Introduction to Programming', 'Basic programming concepts'),
('CS201', 'Data Structures', 'Arrays, lists, trees and graphs'),
('CS301', 'Database Systems', 'Relational databases and SQL'),
('CS401', 'Software Engineering', 'SDLC and design patterns');

-- Teacher Assignments
INSERT INTO teacher_courses (teacher_id, course_id) VALUES
(3, 1), -- teacher1 teaches CS101
(3, 2), -- teacher1 teaches CS201
(4, 3); -- teacher2 teaches CS301

-- Sample Surveys
INSERT INTO surveys (title, description, course_id, created_by, access_type, status) VALUES
('Midterm Evaluation for CS101', 'Please provide feedback on the first half of the course.', 1, 2, 'AUTHENTICATED', 'PUBLISHED'),
('Final Evaluation for CS301', 'End of semester database feedback.', 3, 2, 'GUEST', 'PUBLISHED'),
('Draft Survey', 'Working in progress...', 2, 2, 'AUTHENTICATED', 'DRAFT');

-- Survey Questions and Options (For CS101 Survey)
INSERT INTO survey_questions (survey_id, question_text, order_num) VALUES
(1, 'How clear were the explanations of the programming concepts?', 1),
(1, 'Rate the difficulty of the assignments.', 2);

INSERT INTO survey_options (question_id, option_text) VALUES
(1, 'Very Clear'), (1, 'Clear'), (1, 'Neutral'), (1, 'Unclear'), (1, 'Very Unclear'),
(2, 'Too Hard'), (2, 'Just Right'), (2, 'Too Easy');

-- Survey Responses (For CS101 Survey)
INSERT INTO survey_responses (survey_id, question_id, option_id, respondent_email, user_id) VALUES
(1, 1, 1, 'student1@evaluation.com', 6),
(1, 2, 7, 'student1@evaluation.com', 6);
