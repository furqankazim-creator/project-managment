-- ============================================================
-- Projex — MySQL Database Schema
-- Run this once to set up the database
-- ============================================================

CREATE DATABASE IF NOT EXISTS projex_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE projex_db;

-- Project types (configurable from Settings)
CREATE TABLE IF NOT EXISTS project_types (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_type_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Seed default types
INSERT IGNORE INTO project_types (name) VALUES
  ('Design'),
  ('Development'),
  ('Marketing'),
  ('Research');

-- Projects
CREATE TABLE IF NOT EXISTS projects (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(255) NOT NULL,
  type        VARCHAR(100) NOT NULL,
  status      ENUM('active','on-hold','draft') NOT NULL DEFAULT 'active',
  description TEXT,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_status (status),
  INDEX idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Uploaded files linked to projects
CREATE TABLE IF NOT EXISTS project_files (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  project_id    INT UNSIGNED NOT NULL,
  original_name VARCHAR(255) NOT NULL,
  stored_name   VARCHAR(255) NOT NULL,
  file_size     INT UNSIGNED NOT NULL DEFAULT 0,
  uploaded_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_files_project
    FOREIGN KEY (project_id) REFERENCES projects(id)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
