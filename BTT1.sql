CREATE DATABASE book_worm;
USE book_worm;

CREATE TABLE authors(
      authors_id INT PRIMARY KEY AUTO_INCREMENT,
      full_name VARCHAR(255) NOT NULL,
      birth_year INT NOT NULL,
      nationality VARCHAR(255)
);

CREATE TABLE books(
	books_id INT PRIMARY KEY AUTO_INCREMENT,
    books_name VARCHAR(255) NOT NULL,
    category VARCHAR(255),
	author_id INT,
    price DECIMAL(10, 2) DEFAULT 0 CHECK (price > 0),
    publish_year INT NOT NULL,
	FOREIGN KEY (author_id) REFERENCES authors( authors_id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL, 
    phone VARCHAR(20) UNIQUE NOT NULL, 
    registration_date DATE DEFAULT (CURRENT_DATE) 
);
