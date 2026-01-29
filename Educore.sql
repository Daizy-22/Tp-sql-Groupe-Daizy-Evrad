CREATE DATABASE IF NOT EXISTS educore
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;
USE educore;
CREATE TABLE IF NOT EXISTS users (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(100) NOT NULL,
  email      VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_users_email UNIQUE (email)
) ENGINE=InnoDB;
DESCRIBE users;
CREATE TABLE IF NOT EXISTS courses (
  id    INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  CONSTRAINT chk_courses_price_positive CHECK (price > 0)
) ENGINE=InnoDB;
DESCRIBE courses;
CREATE TABLE IF NOT EXISTS enrollments (
  id        INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id   INT UNSIGNED NOT NULL,
  course_id INT UNSIGNED NOT NULL,
  progress  TINYINT UNSIGNED NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

  CONSTRAINT fk_enrollments_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE ON UPDATE CASCADE,

  CONSTRAINT fk_enrollments_course
    FOREIGN KEY (course_id) REFERENCES courses(id)
    ON DELETE RESTRICT ON UPDATE CASCADE,

  CONSTRAINT uq_enrollments_user_course UNIQUE (user_id, course_id),
  CONSTRAINT chk_enrollments_progress_range CHECK (progress BETWEEN 0 AND 100)
) ENGINE=InnoDB;
DESCRIBE enrollments;
CREATE TABLE IF NOT EXISTS payments (
  id      INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id INT UNSIGNED NOT NULL,
  amount  DECIMAL(10,2) NOT NULL,
  paid_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

  CONSTRAINT fk_payments_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE RESTRICT ON UPDATE CASCADE,

  CONSTRAINT chk_payments_amount_positive CHECK (amount > 0)
) ENGINE=InnoDB;
DESCRIBE payments;
INSERT INTO users (name, email) VALUES
  ('LAN EVRAD', 'LAN@gmail.com');
INSERT INTO users (name, email) VALUES
  ('LAN DSOH', 'LAN@gmail.com');
INSERT INTO enrollments (user_id, course_id, progress) VALUES
  (1, 1, 120);