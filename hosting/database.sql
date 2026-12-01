-- Run in Hostinger phpMyAdmin only if creating the tables for the first time.
-- If tables already exist, do not run this CREATE TABLE script again.
-- The attendance foreign key correctly references userss(id).

CREATE TABLE userss (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  user_code VARCHAR(50) NOT NULL UNIQUE,
  face_vector TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE face_attendance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  att_date DATE NOT NULL,
  marked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY one_per_day (user_id, att_date),
  CONSTRAINT fk_attendance_userss
    FOREIGN KEY (user_id) REFERENCES userss(id)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
