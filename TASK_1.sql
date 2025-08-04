drop database Library;
CREATE DATABASE Library;
USE Library;
CREATE TABLE student (
	student_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE Author (
    author_id INT PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE Publisher (
    publisher_id INT PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Book (
    book_id INT PRIMARY KEY,
    title VARCHAR(200),
    author_id INT,
    publisher_id INT,
    year_published INT,
    FOREIGN KEY (author_id) REFERENCES Author(author_id),
    FOREIGN KEY (publisher_id) REFERENCES Publisher(publisher_id)
); 	

CREATE TABLE Loan (
    loan_id INT PRIMARY KEY,
    student_id INT,
    book_id INT,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

INSERT INTO student values(1,'jaya','jaya@mail.com','cse');
INSERT INTO student values(2,'moni','moni@mail.com','ece');
INSERT INTO student values(3,'hari','hari@mail.com','cse');
INSERT INTO student values(4,'priya','priya@mail.com','it');
INSERT INTO student values(5,'gopi','gopi@mail.com','cse');

select * from student;