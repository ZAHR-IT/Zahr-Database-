-- ZAHR Management Database System
-- ITEC 211: Database Concepts and Design
-- MySQL 8.0.16 or later
-- Run once on a new academic schema.

CREATE DATABASE IF NOT EXISTS zahr_management
    CHARACTER SET utf8mb4;
USE zahr_management;

CREATE TABLE users (
    user_id INT NOT NULL PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    email VARCHAR(254) NOT NULL UNIQUE,
    registration_date DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE stream_sources (
    stream_id INT NOT NULL PRIMARY KEY,
    source_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE subtitle_sources (
    subtitle_id INT NOT NULL PRIMARY KEY,
    source_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE fonts (
    font_id INT NOT NULL PRIMARY KEY,
    font_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE user_settings (
    user_id INT NOT NULL PRIMARY KEY,
    font_id INT NOT NULL,
    language CHAR(2) NOT NULL,
    subtitle_size INT NOT NULL,
    CONSTRAINT fk_settings_user FOREIGN KEY (user_id)
        REFERENCES users(user_id),
    CONSTRAINT fk_settings_font FOREIGN KEY (font_id)
        REFERENCES fonts(font_id),
    CONSTRAINT chk_language CHECK (language IN ('ar', 'en')),
    CONSTRAINT chk_subtitle_size CHECK (subtitle_size > 0)
) ENGINE=InnoDB;

CREATE TABLE user_stream_sources (
    user_id INT NOT NULL,
    stream_id INT NOT NULL,
    priority INT NOT NULL,
    PRIMARY KEY (user_id, stream_id),
    CONSTRAINT fk_stream_user FOREIGN KEY (user_id)
        REFERENCES users(user_id),
    CONSTRAINT fk_stream_source FOREIGN KEY (stream_id)
        REFERENCES stream_sources(stream_id),
    CONSTRAINT uq_stream_priority UNIQUE (user_id, priority),
    CONSTRAINT chk_stream_priority CHECK (priority > 0)
) ENGINE=InnoDB;

CREATE TABLE user_subtitle_sources (
    user_id INT NOT NULL,
    subtitle_id INT NOT NULL,
    priority INT NOT NULL,
    PRIMARY KEY (user_id, subtitle_id),
    CONSTRAINT fk_subtitle_user FOREIGN KEY (user_id)
        REFERENCES users(user_id),
    CONSTRAINT fk_subtitle_source FOREIGN KEY (subtitle_id)
        REFERENCES subtitle_sources(subtitle_id),
    CONSTRAINT uq_subtitle_priority UNIQUE (user_id, priority),
    CONSTRAINT chk_subtitle_priority CHECK (priority > 0)
) ENGINE=InnoDB;
