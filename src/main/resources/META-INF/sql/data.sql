-- =========================================================
-- MINI-LMS DATABASE SCHEMA (PostgreSQL)
-- =========================================================

-- Drop existing tables (in order of dependencies)
DROP TABLE IF EXISTS Submission CASCADE;
DROP TABLE IF EXISTS Assignment CASCADE;
DROP TABLE IF EXISTS APP_USER CASCADE;

-- =========================================================
-- USERS TABLE
-- =========================================================
CREATE TABLE APP_USER (
    userId VARCHAR(50) PRIMARY KEY,
    passwordHash VARCHAR(255) NOT NULL,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    course VARCHAR(100),
    role VARCHAR(20) NOT NULL CHECK (role IN ('STUDENT', 'LECTURER', 'ADMIN')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index for faster lookups
CREATE INDEX idx_app_user_role ON APP_USER(role);

-- =========================================================
-- ASSIGNMENTS TABLE
-- =========================================================
CREATE TABLE Assignment (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    courseCode VARCHAR(50),
    dueDate DATE NOT NULL,
    fileName VARCHAR(255),
    filePath VARCHAR(500)
);

-- =========================================================
-- SUBMISSIONS TABLE
-- =========================================================
CREATE TABLE Submission (
    id SERIAL PRIMARY KEY,
    assignment_id INTEGER NOT NULL,
    student_userid VARCHAR(50) NOT NULL,
    submissionTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    score NUMERIC(5,2),
    feedback TEXT,
    fileName VARCHAR(255),
    filePath VARCHAR(500),
    FOREIGN KEY (assignment_id) REFERENCES Assignment(id) ON DELETE CASCADE,
    FOREIGN KEY (student_userid) REFERENCES APP_USER(userId) ON DELETE CASCADE
);

-- =========================================================
-- SAMPLE DATA
-- =========================================================

-- Password hash for "password" (BCrypt)
-- You can generate your own using BCrypt in Java
-- $2a$10$wcrf2LpwtQ91jF.6kbs47u.aY3.qRPJns6/2/XgV6g5b.5t7g8b9G = "password"

INSERT INTO APP_USER(userId, passwordHash, firstName, lastName, course, role) 
VALUES
('student', '$2a$10$wcrf2LpwtQ91jF.6kbs47u.aY3.qRPJns6/2/XgV6g5b.5t7g8b9G', 'Alice', 'Johnson', 'Computer Science', 'STUDENT'),
('lecturer', '$2a$10$wcrf2LpwtQ91jF.6kbs47u.aY3.qRPJns6/2/XgV6g5b.5t7g8b9G', 'Ndabanhle', 'Zulu', NULL, 'LECTURER');

-- =========================================================
-- ASSIGNMENTS
-- =========================================================
INSERT INTO Assignment(id, title, description, courseCode, dueDate, fileName, filePath) VALUES
(1, 'Cloud Application Development', 'Design and build a scalable web application using modern cloud services.', 'CS101', '2025-10-20', 'cloud_assignment.pdf', '/assignments/cloud_assignment.pdf'),
(2, 'Advanced Database Design', 'Model a relational database for a large-scale e-commerce platform.', 'CS101', '2025-11-05', 'database_assignment.pdf', '/assignments/database_assignment.pdf'),
(3, 'Intro to Machine Learning', 'Implement a basic linear regression model from scratch.', 'CS102', '2025-10-01', 'ml_assignment.pdf', '/assignments/ml_assignment.pdf');

-- =========================================================
-- SUBMISSIONS
-- =========================================================
INSERT INTO Submission(id, assignment_id, student_userid, submissionTime, score, feedback, fileName, filePath) VALUES
(1, 1, 'student', '2025-10-15 10:30:00', 88.5, 'Great work on the architecture diagram, but the deployment script needs some adjustments.', 'CloudApp_Submission.pdf', '/submissions/cloud_submission.pdf'),
(2, 2, 'student', '2025-11-01 22:00:00', NULL, NULL, 'DB_Design.sql', '/submissions/db_design.sql'),
(3, 3, 'student', '2025-09-28 14:15:00', 92.0, 'Excellent implementation with clear documentation.', 'ML_Project.py', '/submissions/ml_project.py');