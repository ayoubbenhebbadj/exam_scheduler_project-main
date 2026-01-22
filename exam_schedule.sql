-- =========================================
-- DATABASE (اختياري)
-- =========================================
CREATE DATABASE IF NOT EXISTS exam_scheduler
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE exam_scheduler;

-- =========================================
-- Departments
-- =========================================
CREATE TABLE departments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- =========================================
-- Formations
-- =========================================
CREATE TABLE formations (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    department_id INT UNSIGNED NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================================
-- Professors
-- =========================================
CREATE TABLE professors (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department_id INT UNSIGNED NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================================
-- Students
-- =========================================
CREATE TABLE students (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    formation_id INT UNSIGNED NOT NULL,
    academic_year INT NOT NULL,

    FOREIGN KEY (formation_id)
        REFERENCES formations(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================================
-- Modules (with prerequisite)
-- =========================================
CREATE TABLE modules (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    credits INT NOT NULL,
    formation_id INT UNSIGNED NOT NULL,
    pre_req_id INT UNSIGNED DEFAULT NULL,

    FOREIGN KEY (formation_id)
        REFERENCES formations(id)
        ON DELETE CASCADE,

    FOREIGN KEY (pre_req_id)
        REFERENCES modules(id)
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- =========================================
-- Enrollments (Students ↔ Modules)
-- =========================================
CREATE TABLE enrollments (
    student_id INT UNSIGNED NOT NULL,
    module_id INT UNSIGNED NOT NULL,

    PRIMARY KEY (student_id, module_id),

    FOREIGN KEY (student_id)
        REFERENCES students(id)
        ON DELETE CASCADE,

    FOREIGN KEY (module_id)
        REFERENCES modules(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================================
-- Rooms
-- =========================================
CREATE TABLE rooms (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    capacity INT NOT NULL,
    type ENUM('room', 'amphitheater') NOT NULL
) ENGINE=InnoDB;

-- =========================================
-- Exams
-- =========================================
CREATE TABLE exams (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    module_id INT UNSIGNED NOT NULL,
    professor_id INT UNSIGNED NOT NULL,
    room_id INT UNSIGNED NOT NULL,
    exam_date DATE NOT NULL,
    start_time TIME NOT NULL,
    duration_minutes INT NOT NULL,

    FOREIGN KEY (module_id)
        REFERENCES modules(id),

    FOREIGN KEY (professor_id)
        REFERENCES professors(id),

    FOREIGN KEY (room_id)
        REFERENCES rooms(id)
) ENGINE=InnoDB;

-- =========================================
-- Indexes (Performance)
-- =========================================
CREATE INDEX idx_exams_date ON examenss(date_heure);
CREATE INDEX idx_exams_professor ON examens(prof_id);
CREATE INDEX idx_exams_room ON examens(sall_id);
CREATE INDEX idx_enrollments_module ON inscriptions(module_id);
CREATE INDEX idx_stu_exam ON inscriptions(etudiant_id, module_id);