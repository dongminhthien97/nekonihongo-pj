CREATE DATABASE IF NOT EXISTS `nekonihongo`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE `nekonihongo`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `question`;
DROP TABLE IF EXISTS `exercise`;
DROP TABLE IF EXISTS `activity_logs`;
DROP TABLE IF EXISTS `mini_test_submissions`;
DROP TABLE IF EXISTS `grammar_questions`;
DROP TABLE IF EXISTS `grammar_examples`;
DROP TABLE IF EXISTS `grammar_points`;
DROP TABLE IF EXISTS `grammar_lessons`;
DROP TABLE IF EXISTS `kanji_compounds`;
DROP TABLE IF EXISTS `kanji`;
DROP TABLE IF EXISTS `kanji_lessons`;
DROP TABLE IF EXISTS `vocabulary`;
DROP TABLE IF EXISTS `jlpt_vocabulary`;
DROP TABLE IF EXISTS `jlpt_level`;
DROP TABLE IF EXISTS `category`;
DROP TABLE IF EXISTS `kanji_jlpt`;
DROP TABLE IF EXISTS `grammar_pattern`;
DROP TABLE IF EXISTS `hiragana`;
DROP TABLE IF EXISTS `katakana`;
DROP TABLE IF EXISTS `users`;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `users` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `email` VARCHAR(100) NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    `username` VARCHAR(50) NULL,
    `full_name` VARCHAR(100) NULL,
    `avatar_url` VARCHAR(500) NULL,
    `role` VARCHAR(255) NOT NULL DEFAULT 'USER',
    `level` INT NOT NULL DEFAULT 1,
    `points` INT NOT NULL DEFAULT 0,
    `streak` INT NOT NULL DEFAULT 0,
    `last_login_date` DATETIME NULL,
    `longest_streak` INT NULL DEFAULT 0,
    `join_date` DATE NOT NULL,
    `status` VARCHAR(255) NOT NULL DEFAULT 'ACTIVE',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_users_email` (`email`),
    UNIQUE KEY `uk_users_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `category` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(255) NOT NULL,
    `display_name` VARCHAR(255) NOT NULL,
    `description` VARCHAR(255) NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_category_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `jlpt_level` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `level` VARCHAR(255) NOT NULL,
    `display_name` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_jlpt_level_level` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `activity_logs` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT NOT NULL,
    `action` VARCHAR(500) NOT NULL,
    `timestamp` DATETIME NOT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_activity_logs_user_id` (`user_id`),
    CONSTRAINT `fk_activity_logs_user`
        FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `exercise` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `category_id` INT NOT NULL,
    `level_id` INT NULL,
    `lesson_number` INT NOT NULL,
    `title` VARCHAR(255) NOT NULL,
    `description` VARCHAR(255) NULL,
    `total_questions` INT NOT NULL DEFAULT 10,
    `created_at` DATETIME NOT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_exercise_category_id` (`category_id`),
    KEY `idx_exercise_level_id` (`level_id`),
    CONSTRAINT `fk_exercise_category`
        FOREIGN KEY (`category_id`) REFERENCES `category` (`id`)
        ON DELETE RESTRICT,
    CONSTRAINT `fk_exercise_level`
        FOREIGN KEY (`level_id`) REFERENCES `jlpt_level` (`id`)
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `question` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `exercise_id` BIGINT NOT NULL,
    `display_order` INT NOT NULL,
    `question_text` TEXT NOT NULL,
    `option_a` VARCHAR(255) NOT NULL,
    `option_b` VARCHAR(255) NOT NULL,
    `option_c` VARCHAR(255) NOT NULL,
    `option_d` VARCHAR(255) NOT NULL,
    `correct_option` VARCHAR(255) NOT NULL,
    `explanation` VARCHAR(255) NULL,
    PRIMARY KEY (`id`),
    KEY `idx_question_exercise_id` (`exercise_id`),
    CONSTRAINT `fk_question_exercise`
        FOREIGN KEY (`exercise_id`) REFERENCES `exercise` (`id`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `hiragana` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `character` VARCHAR(255) NOT NULL,
    `romanji` VARCHAR(255) NOT NULL,
    `unicode` VARCHAR(255) NOT NULL,
    `stroke_order` INT NULL,
    `created_at` DATETIME NULL,
    `updated_at` DATETIME NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_hiragana_character` (`character`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `katakana` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `character` VARCHAR(255) NOT NULL,
    `romanji` VARCHAR(255) NOT NULL,
    `unicode` VARCHAR(255) NOT NULL,
    `stroke_order` INT NULL,
    `created_at` DATETIME NULL,
    `updated_at` DATETIME NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_katakana_character` (`character`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `kanji_lessons` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(255) NOT NULL,
    `icon` VARCHAR(255) NOT NULL DEFAULT 'Cat',
    `display_order` INT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_kanji_lessons_title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `kanji` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `lesson_id` INT NOT NULL,
    `kanji` VARCHAR(1) NOT NULL,
    `on_reading` VARCHAR(255) NOT NULL,
    `kun_reading` VARCHAR(255) NULL,
    `han_viet` VARCHAR(255) NOT NULL,
    `meaning` TEXT NOT NULL,
    `strokes` INT NOT NULL,
    `display_order` INT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_kanji_kanji` (`kanji`),
    KEY `idx_kanji_lesson_id` (`lesson_id`),
    CONSTRAINT `fk_kanji_lesson`
        FOREIGN KEY (`lesson_id`) REFERENCES `kanji_lessons` (`id`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `kanji_compounds` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `kanji_id` BIGINT NOT NULL,
    `word` VARCHAR(255) NOT NULL,
    `reading` VARCHAR(255) NOT NULL,
    `meaning` VARCHAR(255) NOT NULL,
    `display_order` INT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_kanji_compounds_kanji_id` (`kanji_id`),
    CONSTRAINT `fk_kanji_compounds_kanji`
        FOREIGN KEY (`kanji_id`) REFERENCES `kanji` (`id`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `kanji_jlpt` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `level` VARCHAR(10) NOT NULL,
    `kanji` VARCHAR(10) NOT NULL,
    `hanViet` VARCHAR(50) NULL,
    `meaning` VARCHAR(100) NOT NULL,
    `onYomi` VARCHAR(100) NULL,
    `kunYomi` VARCHAR(100) NULL,
    `stt` VARCHAR(20) NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `grammar_lessons` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(255) NOT NULL,
    `icon` VARCHAR(255) NOT NULL DEFAULT 'Cat',
    `created_at` DATETIME NULL,
    `updated_at` DATETIME NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_grammar_lessons_title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `grammar_points` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `lesson_id` INT NOT NULL,
    `title` VARCHAR(255) NOT NULL,
    `meaning` VARCHAR(255) NOT NULL,
    `explanation` TEXT NOT NULL,
    `display_order` INT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_grammar_points_lesson_id` (`lesson_id`),
    CONSTRAINT `fk_grammar_points_lesson`
        FOREIGN KEY (`lesson_id`) REFERENCES `grammar_lessons` (`id`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `grammar_examples` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `point_id` BIGINT NOT NULL,
    `japanese` TEXT NOT NULL,
    `vietnamese` TEXT NOT NULL,
    `display_order` INT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_grammar_examples_point_id` (`point_id`),
    CONSTRAINT `fk_grammar_examples_point`
        FOREIGN KEY (`point_id`) REFERENCES `grammar_points` (`id`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `grammar_questions` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `lesson_id` INT NOT NULL,
    `type` ENUM('fill_blank', 'multiple_choice', 'rearrange') NOT NULL,
    `example` TEXT NULL,
    `text` TEXT NOT NULL,
    `options` TEXT NULL,
    `correct_answer` TEXT NOT NULL,
    `points` INT NULL DEFAULT 10,
    `explanation` TEXT NULL,
    `created_at` DATETIME NULL,
    `updated_at` DATETIME NULL,
    PRIMARY KEY (`id`),
    KEY `idx_grammar_questions_lesson_id` (`lesson_id`),
    CONSTRAINT `fk_grammar_questions_lesson`
        FOREIGN KEY (`lesson_id`) REFERENCES `grammar_lessons` (`id`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `grammar_pattern` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `level` VARCHAR(10) NOT NULL,
    `pattern` VARCHAR(300) NOT NULL,
    `meaning` TEXT NOT NULL,
    `example` TEXT NOT NULL,
    `example_meaning` TEXT NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `jlpt_vocabulary` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `level` VARCHAR(255) NOT NULL,
    `stt` VARCHAR(255) NOT NULL,
    `tuVung` VARCHAR(255) NOT NULL,
    `hanTu` VARCHAR(255) NULL,
    `tiengViet` VARCHAR(255) NOT NULL,
    `viDu` VARCHAR(255) NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `vocabulary` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `lesson_id` INT NOT NULL,
    `japanese` VARCHAR(255) NOT NULL,
    `kanji` VARCHAR(255) NULL DEFAULT '',
    `vietnamese` VARCHAR(255) NOT NULL,
    `category` VARCHAR(100) NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `mini_test_submissions` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT NOT NULL,
    `lesson_id` INT NOT NULL,
    `answers` JSON NOT NULL,
    `time_spent` INT NULL DEFAULT 0,
    `submitted_at` DATETIME NULL,
    `feedback` TEXT NULL,
    `feedback_at` DATETIME NULL,
    `status` VARCHAR(255) NOT NULL DEFAULT 'pending',
    `score` INT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_mini_test_submissions_user_id` (`user_id`),
    KEY `idx_mini_test_submissions_lesson_id` (`lesson_id`),
    CONSTRAINT `fk_mini_test_submissions_user`
        FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `category` (`name`, `display_name`, `description`) VALUES
('VOCABULARY', 'Từ vựng', 'Bài tập từ vựng tiếng Nhật'),
('KANJI', 'Kanji', 'Bài tập chữ Hán'),
('GRAMMAR', 'Ngữ pháp', 'Bài tập ngữ pháp tiếng Nhật');

INSERT INTO `jlpt_level` (`level`, `display_name`) VALUES
('N5', 'JLPT N5'),
('N4', 'JLPT N4'),
('N3', 'JLPT N3'),
('N2', 'JLPT N2'),
('N1', 'JLPT N1');
