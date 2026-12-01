-- JavaWeb 待办清单 数据库初始化脚本
-- 数据库名需与 DBUtil.java 中的 URL 保持一致

CREATE DATABASE IF NOT EXISTS javaweb_login DEFAULT CHARACTER SET utf8mb4;
USE javaweb_login;

CREATE TABLE IF NOT EXISTS users (
                                     id INT AUTO_INCREMENT PRIMARY KEY,
                                     username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    role VARCHAR(20) DEFAULT 'user'
    );

CREATE TABLE IF NOT EXISTS todos (
                                     id INT AUTO_INCREMENT PRIMARY KEY,
                                     user_id INT NOT NULL,
                                     title VARCHAR(200) NOT NULL,
    done TINYINT(1) DEFAULT 0
    );

-- 如需测试管理员页面，把某个用户的 role 改为 admin：
-- UPDATE users SET role='admin' WHERE username='你的用户名';
