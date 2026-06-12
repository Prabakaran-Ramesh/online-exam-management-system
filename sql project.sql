CREATE DATABASE online_examination_system;

USE online_examination_system;

-- ROLES TABLE

CREATE TABLE roles
(
    role_id INT AUTO_INCREMENT,
    role_name VARCHAR(50) NOT NULL,
    PRIMARY KEY (role_id),
    UNIQUE (role_name)
);

-- USERS TABLE
CREATE TABLE users
(
    user_id INT AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL,
    role_id INT NOT NULL,
    account_status VARCHAR(20)
    DEFAULT 'ACTIVE',
    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id),
    UNIQUE (username),
    UNIQUE (email),
    FOREIGN KEY (role_id)
    REFERENCES roles(role_id)
);

-- STUDENTS TABLE
CREATE TABLE students
(
    student_id INT AUTO_INCREMENT,
    registration_no VARCHAR(30) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    email VARCHAR(100) NOT NULL,
    mobile_number VARCHAR(15) NOT NULL,
    address VARCHAR(255),
    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (student_id),
    UNIQUE (registration_no),
    UNIQUE (email),
    UNIQUE (mobile_number)
);

-- COURSES TABLE
CREATE TABLE courses
(
    course_id INT AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    duration_months INT
    DEFAULT 36,
    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (course_id),
    UNIQUE (course_name),
    UNIQUE (course_code)
);


-- SUBJECTS TABLE
CREATE TABLE subjects
(
    subject_id INT AUTO_INCREMENT,
    course_id INT NOT NULL,
    subject_name VARCHAR(100) NOT NULL,
    subject_code VARCHAR(20) NOT NULL,
    credits INT
    DEFAULT 4,
    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (subject_id),
    UNIQUE (subject_code),
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

-- DIFFICULTY LEVELS
CREATE TABLE difficulty_levels
(
    difficulty_id INT AUTO_INCREMENT,
    difficulty_name VARCHAR(30) NOT NULL,
    PRIMARY KEY (difficulty_id),
    UNIQUE (difficulty_name)
);

-- QUESTION BANK
CREATE TABLE question_bank
(
    question_id INT AUTO_INCREMENT,
    subject_id INT NOT NULL,
    difficulty_id INT NOT NULL,
    question_text TEXT NOT NULL,
    marks DECIMAL(5,2)
    DEFAULT 1.00,
    is_active BOOLEAN
    DEFAULT TRUE,
    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (question_id),
    FOREIGN KEY (subject_id)
    REFERENCES subjects(subject_id),
    FOREIGN KEY (difficulty_id)
    REFERENCES difficulty_levels(difficulty_id)
);


-- QUESTION OPTIONS
CREATE TABLE question_options
(
    option_id INT AUTO_INCREMENT,
    question_id INT NOT NULL,
    option_text VARCHAR(255) NOT NULL,
    is_correct BOOLEAN
    DEFAULT FALSE,
    PRIMARY KEY (option_id),
    FOREIGN KEY (question_id)
    REFERENCES question_bank(question_id)
);


-- EXAM STATUS
CREATE TABLE exam_status
(
    status_id INT AUTO_INCREMENT,
    status_name VARCHAR(30) NOT NULL,
    PRIMARY KEY (status_id),
    UNIQUE (status_name)
);


-- EXAMS
CREATE TABLE exams
(
    exam_id INT AUTO_INCREMENT,
    exam_name VARCHAR(100) NOT NULL,
    status_id INT NOT NULL,
    total_marks DECIMAL(6,2)
    DEFAULT 100,
    duration_minutes INT
    DEFAULT 60,
    exam_date DATE,
    start_time TIME,
    end_time TIME,
    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (exam_id),
    FOREIGN KEY (status_id)
    REFERENCES exam_status(status_id)
);


-- STUDENT COURSE
CREATE TABLE student_course
(
    student_course_id INT AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE
    DEFAULT (CURRENT_DATE),
    PRIMARY KEY (student_course_id),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);


-- EXAM QUESTIONS
CREATE TABLE exam_questions
(
    exam_question_id INT AUTO_INCREMENT,
    exam_id INT NOT NULL,
    question_id INT NOT NULL,
    question_order INT
    DEFAULT 1,
    assigned_marks DECIMAL(5,2)
    DEFAULT 1.00,
    PRIMARY KEY (exam_question_id),
    UNIQUE (exam_id, question_id),
    FOREIGN KEY (exam_id)
    REFERENCES exams(exam_id),
    FOREIGN KEY (question_id)
    REFERENCES question_bank(question_id)
);



-- STUDENT EXAMS
CREATE TABLE student_exams
(
    student_exam_id INT AUTO_INCREMENT,
    student_id INT NOT NULL,
    exam_id INT NOT NULL,
    start_time DATETIME,
    end_time DATETIME,
    exam_status VARCHAR(20)
    DEFAULT 'NOT_STARTED',
    PRIMARY KEY (student_exam_id),
    UNIQUE (student_id, exam_id),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (exam_id)
    REFERENCES exams(exam_id)
);


-- STUDENT ANSWERS
CREATE TABLE student_answers
(
    answer_id INT AUTO_INCREMENT,
    student_exam_id INT NOT NULL,
    question_id INT NOT NULL,
    selected_option_id INT,
    is_correct BOOLEAN
    DEFAULT FALSE,
    PRIMARY KEY (answer_id),
    UNIQUE (student_exam_id, question_id),
    FOREIGN KEY (student_exam_id)
    REFERENCES student_exams(student_exam_id),
    FOREIGN KEY (question_id)
    REFERENCES question_bank(question_id),
    FOREIGN KEY (selected_option_id)
    REFERENCES question_options(option_id)
);


-- RESULTS
CREATE TABLE results
(
    result_id INT AUTO_INCREMENT,
    student_exam_id INT NOT NULL,
    total_marks DECIMAL(6,2)
    DEFAULT 0,
    percentage DECIMAL(5,2)
    DEFAULT 0,
    result_status VARCHAR(20)
    DEFAULT 'PENDING',
    generated_date DATE
    DEFAULT (CURRENT_DATE),
    PRIMARY KEY (result_id),
    UNIQUE (student_exam_id),
    FOREIGN KEY (student_exam_id)
    REFERENCES student_exams(student_exam_id)
);

INSERT INTO roles (role_name)
VALUES
('Admin'),
('Faculty'),
('Student');

INSERT INTO courses
(course_name,course_code,duration_months)
VALUES
('Bachelor of Computer Applications','BCA',36),
('Bachelor of Science Computer Science','BSC-CS',36),
('Bachelor of Technology Information Technology','BTECH-IT',48),
('Master of Computer Applications','MCA',24),
('Master of Science Computer Science','MSC-CS',24),
('Bachelor of Engineering Computer Science','BE-CSE',48),
('Bachelor of Technology Artificial Intelligence','BTECH-AI',48),
('Bachelor of Science Data Science','BSC-DS',36),
('Bachelor of Commerce Computer Applications','BCOM-CA',36),
('Diploma in Computer Engineering','DCE',36);


INSERT INTO difficulty_levels
(difficulty_name)
VALUES
('Easy'),
('Medium'),
('Hard');


INSERT INTO exam_status
(status_name)
VALUES
('Scheduled'),
('Active'),
('Completed'),
('Cancelled');

INSERT INTO users
(username, password, email, role_id)
VALUES
('admin01','admin123','admin01@example.com',1),

('faculty01','faculty123','faculty01@example.com',2),
('faculty02','faculty123','faculty02@example.com',2),
('faculty03','faculty123','faculty03@example.com',2),
('faculty04','faculty123','faculty04@example.com',2),
('faculty05','faculty123','faculty05@example.com',2),
('faculty06','faculty123','faculty06@example.com',2),
('faculty07','faculty123','faculty07@example.com',2),
('faculty08','faculty123','faculty08@example.com',2),
('faculty09','faculty123','faculty09@example.com',2),

('student01','student123','student01@example.com',3),
('student02','student123','student02@example.com',3),
('student03','student123','student03@example.com',3),
('student04','student123','student04@example.com',3),
('student05','student123','student05@example.com',3),
('student06','student123','student06@example.com',3),
('student07','student123','student07@example.com',3),
('student08','student123','student08@example.com',3),
('student09','student123','student09@example.com',3),
('student10','student123','student10@example.com',3),
('student11','student123','student11@example.com',3),
('student12','student123','student12@example.com',3),
('student13','student123','student13@example.com',3),
('student14','student123','student14@example.com',3),
('student15','student123','student15@example.com',3),
('student16','student123','student16@example.com',3),
('student17','student123','student17@example.com',3),
('student18','student123','student18@example.com',3),
('student19','student123','student19@example.com',3),
('student20','student123','student20@example.com',3);

INSERT INTO users
(username, password, email, role_id)
VALUES
('admin02','admin123','admin02@example.com',1),

('faculty10','faculty123','faculty10@example.com',2),

('student21','student123','student21@example.com',3),
('student22','student123','student22@example.com',3),
('student23','student123','student23@example.com',3),
('student24','student123','student24@example.com',3),
('student25','student123','student25@example.com',3),
('student26','student123','student26@example.com',3),
('student27','student123','student27@example.com',3),
('student28','student123','student28@example.com',3),
('student29','student123','student29@example.com',3),
('student30','student123','student30@example.com',3),
('student31','student123','student31@example.com',3),
('student32','student123','student32@example.com',3),
('student33','student123','student33@example.com',3),
('student34','student123','student34@example.com',3),
('student35','student123','student35@example.com',3),
('student36','student123','student36@example.com',3),
('student37','student123','student37@example.com',3),
('student38','student123','student38@example.com',3),
('student39','student123','student39@example.com',3),
('student40','student123','student40@example.com',3),
('student41','student123','student41@example.com',3),
('student42','student123','student42@example.com',3),
('student43','student123','student43@example.com',3),
('student44','student123','student44@example.com',3),
('student45','student123','student45@example.com',3),
('student46','student123','student46@example.com',3),
('student47','student123','student47@example.com',3),
('student48','student123','student48@example.com',3);

INSERT INTO users
(username, password, email, role_id)
VALUES
('student49','student123','student49@example.com',3),
('student50','student123','student50@example.com',3),
('student51','student123','student51@example.com',3),
('student52','student123','student52@example.com',3),
('student53','student123','student53@example.com',3),
('student54','student123','student54@example.com',3),
('student55','student123','student55@example.com',3),
('student56','student123','student56@example.com',3),
('student57','student123','student57@example.com',3),
('student58','student123','student58@example.com',3),
('student59','student123','student59@example.com',3),
('student60','student123','student60@example.com',3);

INSERT INTO students
(registration_no, first_name, last_name, gender,
date_of_birth, email, mobile_number, address)
VALUES
('REG001','Arun','Kumar','Male','2003-01-10','arun01@gmail.com','9000000001','Chennai'),
('REG002','Bala','Raj','Male','2003-02-15','bala02@gmail.com','9000000002','Madurai'),
('REG003','Charan','Mohan','Male','2003-03-12','charan03@gmail.com','9000000003','Salem'),
('REG004','Deepak','Suresh','Male','2003-04-18','deepak04@gmail.com','9000000004','Trichy'),
('REG005','Eswar','Kumar','Male','2003-05-20','eswar05@gmail.com','9000000005','Erode'),
('REG006','Farooq','Ali','Male','2003-06-14','farooq06@gmail.com','9000000006','Coimbatore'),
('REG007','Gokul','Raj','Male','2003-07-17','gokul07@gmail.com','9000000007','Chennai'),
('REG008','Hari','Prasad','Male','2003-08-09','hari08@gmail.com','9000000008','Vellore'),
('REG009','Irfan','Ahmed','Male','2003-09-21','irfan09@gmail.com','9000000009','Karur'),
('REG010','Jagan','Nathan','Male','2003-10-11','jagan10@gmail.com','9000000010','Namakkal'),
('REG011','Karthik','S','Male','2003-11-05','karthik11@gmail.com','9000000011','Thanjavur'),
('REG012','Lokesh','R','Male','2003-12-03','lokesh12@gmail.com','9000000012','Chennai'),
('REG013','Manoj','V','Male','2003-01-16','manoj13@gmail.com','9000000013','Madurai'),
('REG014','Naveen','P','Male','2003-02-19','naveen14@gmail.com','9000000014','Salem'),
('REG015','Praveen','K','Male','2003-03-23','praveen15@gmail.com','9000000015','Erode'),
('REG016','Rakesh','S','Male','2003-04-07','rakesh16@gmail.com','9000000016','Trichy'),
('REG017','Saravanan','R','Male','2003-05-08','saravanan17@gmail.com','9000000017','Chennai'),
('REG018','Tamil','M','Male','2003-06-22','tamil18@gmail.com','9000000018','Coimbatore'),
('REG019','Udhay','K','Male','2003-07-30','udhay19@gmail.com','9000000019','Vellore'),
('REG020','Vignesh','P','Male','2003-08-15','vignesh20@gmail.com','9000000020','Madurai'),
('REG021','Ajith','Kumar','Male','2003-09-17','ajith21@gmail.com','9000000021','Chennai'),
('REG022','Bharath','Raj','Male','2003-10-19','bharath22@gmail.com','9000000022','Salem'),
('REG023','Chetan','Das','Male','2003-11-10','chetan23@gmail.com','9000000023','Trichy'),
('REG024','Dinesh','R','Male','2003-12-01','dinesh24@gmail.com','9000000024','Erode'),
('REG025','Elango','S','Male','2003-01-29','elango25@gmail.com','9000000025','Karur'),
('REG026','Francis','A','Male','2003-02-11','francis26@gmail.com','9000000026','Coimbatore'),
('REG027','Ganesh','M','Male','2003-03-09','ganesh27@gmail.com','9000000027','Vellore'),
('REG028','Hemant','R','Male','2003-04-05','hemant28@gmail.com','9000000028','Chennai'),
('REG029','Indran','K','Male','2003-05-18','indran29@gmail.com','9000000029','Madurai'),
('REG030','Jeeva','S','Male','2003-06-24','jeeva30@gmail.com','9000000030','Salem');


INSERT INTO students
(registration_no, first_name, last_name, gender,
date_of_birth, email, mobile_number, address)
VALUES
('REG031','Kiran','Kumar','Male','2003-07-12','kiran31@gmail.com','9000000031','Trichy'),
('REG032','Logan','Raj','Male','2003-08-21','logan32@gmail.com','9000000032','Chennai'),
('REG033','Madhan','S','Male','2003-09-18','madhan33@gmail.com','9000000033','Madurai'),
('REG034','Nithin','K','Male','2003-10-15','nithin34@gmail.com','9000000034','Salem'),
('REG035','Omprakash','R','Male','2003-11-22','om35@gmail.com','9000000035','Coimbatore'),
('REG036','Prakash','M','Male','2003-12-10','prakash36@gmail.com','9000000036','Erode'),
('REG037','Rahul','V','Male','2003-01-14','rahul37@gmail.com','9000000037','Karur'),
('REG038','Sathish','P','Male','2003-02-28','sathish38@gmail.com','9000000038','Vellore'),
('REG039','Tharun','K','Male','2003-03-20','tharun39@gmail.com','9000000039','Namakkal'),
('REG040','Vinoth','S','Male','2003-04-16','vinoth40@gmail.com','9000000040','Chennai'),
('REG041','Yogesh','R','Male','2003-05-11','yogesh41@gmail.com','9000000041','Madurai'),
('REG042','Abinesh','K','Male','2003-06-19','abinesh42@gmail.com','9000000042','Trichy'),
('REG043','Balaji','M','Male','2003-07-09','balaji43@gmail.com','9000000043','Salem'),
('REG044','Chandru','P','Male','2003-08-30','chandru44@gmail.com','9000000044','Erode'),
('REG045','Dharan','S','Male','2003-09-12','dharan45@gmail.com','9000000045','Coimbatore'),
('REG046','Ezhil','R','Male','2003-10-18','ezhil46@gmail.com','9000000046','Karur'),
('REG047','Fahim','A','Male','2003-11-08','fahim47@gmail.com','9000000047','Vellore'),
('REG048','Gowtham','K','Male','2003-12-23','gowtham48@gmail.com','9000000048','Chennai'),
('REG049','Harish','M','Male','2003-01-27','harish49@gmail.com','9000000049','Madurai'),
('REG050','Iniyan','S','Male','2003-02-17','iniyan50@gmail.com','9000000050','Trichy'),
('REG051','Jothi','R','Male','2003-03-13','jothi51@gmail.com','9000000051','Salem'),
('REG052','Kishore','P','Male','2003-04-25','kishore52@gmail.com','9000000052','Erode'),
('REG053','Lakshman','K','Male','2003-05-16','lakshman53@gmail.com','9000000053','Coimbatore'),
('REG054','Mithun','V','Male','2003-06-07','mithun54@gmail.com','9000000054','Karur'),
('REG055','Naren','S','Male','2003-07-29','naren55@gmail.com','9000000055','Vellore'),
('REG056','Pranav','R','Male','2003-08-14','pranav56@gmail.com','9000000056','Namakkal'),
('REG057','Rohith','K','Male','2003-09-06','rohith57@gmail.com','9000000057','Chennai'),
('REG058','Sanjay','M','Male','2003-10-20','sanjay58@gmail.com','9000000058','Madurai'),
('REG059','Umesh','P','Male','2003-11-15','umesh59@gmail.com','9000000059','Trichy'),
('REG060','Varun','S','Male','2003-12-05','varun60@gmail.com','9000000060','Coimbatore');



INSERT INTO subjects
(course_id, subject_name, subject_code, credits)
VALUES
-- Course 1 : BCA
(1,'Programming in C','BCA101',4),
(1,'Digital Electronics','BCA102',4),
(1,'Database Management Systems','BCA103',4),
(1,'Data Structures','BCA104',4),
(1,'Operating Systems','BCA105',4),
(1,'Computer Networks','BCA106',4),
-- Course 2 : BSC-CS
(2,'Programming in C++','BCS201',4),
(2,'Java Programming','BCS202',4),
(2,'Software Engineering','BCS203',4),
(2,'Python Programming','BCS204',4),
(2,'Computer Graphics','BCS205',4),
(2,'Web Technology','BCS206',4),
-- Course 3 : BTECH-IT
(3,'Engineering Mathematics','BIT301',4),
(3,'Object Oriented Programming','BIT302',4),
(3,'Computer Architecture','BIT303',4),
(3,'Database Systems','BIT304',4),
(3,'Cloud Computing','BIT305',4),
(3,'Cyber Security','BIT306',4),
-- Course 4 : MCA
(4,'Advanced Java','MCA401',4),
(4,'Advanced DBMS','MCA402',4),
(4,'Data Mining','MCA403',4),
(4,'Artificial Intelligence','MCA404',4),
(4,'Machine Learning','MCA405',4),
(4,'Mobile Computing','MCA406',4),
-- Course 5 : MSC-CS
(5,'Advanced Python','MSC501',4),
(5,'Big Data Analytics','MSC502',4),
(5,'Deep Learning','MSC503',4),
(5,'Natural Language Processing','MSC504',4),
(5,'Image Processing','MSC505',4),
(5,'Research Methodology','MSC506',4),
-- Course 6 : BE-CSE
(6,'C Programming','BEC601',4),
(6,'Java','BEC602',4),
(6,'DBMS','BEC603',4),
(6,'Data Structures','BEC604',4),
(6,'Computer Networks','BEC605',4),
(6,'Compiler Design','BEC606',4),
-- Course 7 : BTECH-AI
(7,'AI Fundamentals','BAI701',4),
(7,'Machine Learning','BAI702',4),
(7,'Deep Learning','BAI703',4),
(7,'Neural Networks','BAI704',4),
(7,'Computer Vision','BAI705',4),
(7,'AI Ethics','BAI706',4),
-- Course 8 : BSC-DS
(8,'Statistics','BDS801',4),
(8,'Data Analytics','BDS802',4),
(8,'Python for Data Science','BDS803',4),
(8,'Data Visualization','BDS804',4),
(8,'Predictive Analytics','BDS805',4),
(8,'Business Intelligence','BDS806',4),
-- Course 9 : BCOM-CA
(9,'Financial Accounting','BCA901',4),
(9,'Business Mathematics','BCA902',4),
(9,'Office Automation','BCA903',4),
(9,'E-Commerce','BCA904',4),
(9,'Business Communication','BCA905',4),
(9,'Management Information Systems','BCA906',4),
-- Course 10 : DCE
(10,'Engineering Drawing','DCE1001',4),
(10,'Basic Electronics','DCE1002',4),
(10,'Electrical Technology','DCE1003',4),
(10,'Computer Fundamentals','DCE1004',4),
(10,'Workshop Practice','DCE1005',4),
(10,'Microprocessors','DCE1006',4);

INSERT INTO question_bank
(subject_id,difficulty_id,question_text,marks,is_active)
VALUES
(1,1,'What is the size of int in C?',1,1),
(2,1,'What is a logic gate?',1,1),
(3,1,'What does DBMS stand for?',1,1),
(4,1,'What is a linked list?',1,1),
(5,1,'Which OS is open source?',1,1),
(6,1,'What is an IP address?',1,1),
(7,2,'What is polymorphism in C++?',2,1),
(8,2,'Explain JVM.',2,1),
(9,2,'What is SDLC?',2,1),
(10,2,'What is a Python list?',2,1),
(11,2,'What is raster graphics?',2,1),
(12,2,'What is HTTP?',2,1),
(13,3,'Define matrix determinant.',3,1),
(14,3,'What is encapsulation?',3,1),
(15,3,'Explain cache memory.',3,1),
(16,3,'What is normalization?',3,1),
(17,3,'What is virtualization?',3,1),
(18,3,'Define cryptography.',3,1),
(19,2,'What is multithreading?',2,1),
(20,2,'Explain indexing in DBMS.',2,1),
(21,1,'What is data mining?',1,1),
(22,1,'Define artificial intelligence.',1,1),
(23,1,'What is machine learning?',1,1),
(24,1,'What is mobile computing?',1,1),
(25,1,'What is big data?',1,1),
(26,1,'Define deep learning.',1,1),
(27,1,'What is natural language processing?',1,1),
(28,1,'What is image processing?',1,1),
(29,1,'What is research methodology?',1,1),
(30,1,'What is a compiler?',1,1),
(31,2,'Explain functions in C.',2,1),
(32,2,'What is inheritance in Java?',2,1),
(33,2,'Explain entity relationship model.',2,1),
(34,2,'What is stack data structure?',2,1),
(35,2,'Explain network topology.',2,1),
(36,2,'What is lexical analysis?',2,1),
(37,2,'What is supervised learning?',2,1),
(38,2,'Explain neural networks.',2,1),
(39,2,'What is computer vision?',2,1),
(40,2,'Explain AI ethics.',2,1),
(41,3,'What is hypothesis testing?',3,1),
(42,3,'Explain data analytics process.',3,1),
(43,3,'What are NumPy arrays?',3,1),
(44,3,'Explain data visualization.',3,1),
(45,3,'What is predictive analytics?',3,1),
(46,3,'Explain business intelligence.',3,1),
(47,3,'What is journal entry?',3,1),
(48,3,'Explain business mathematics.',3,1),
(49,3,'What is office automation?',3,1),
(50,3,'Explain e-commerce.',3,1),
(51,1,'What is business communication?',1,1),
(52,1,'Define management information system.',1,1),
(53,1,'What is engineering drawing?',1,1),
(54,1,'What is basic electronics?',1,1),
(55,1,'Define electrical technology.',1,1),
(56,1,'What is computer hardware?',1,1),
(57,2,'Explain workshop practice.',2,1),
(58,2,'What is a microprocessor?',2,1),
(59,3,'Explain interrupt handling.',3,1),
(60,3,'What is pipelining in processors?',3,1);

INSERT INTO question_options
(question_id, option_text, is_correct)
VALUES
-- Question 1
(1,'2 Bytes',0),
(1,'4 Bytes',1),
(1,'8 Bytes',0),
(1,'16 Bytes',0),
-- Question 2
(2,'Electronic Circuit',1),
(2,'Programming Language',0),
(2,'Database',0),
(2,'Network Device',0),
-- Question 3
(3,'Database Management System',1),
(3,'Digital Management System',0),
(3,'Data Memory Storage',0),
(3,'Database Machine Software',0),
-- Question 4
(4,'Linear Data Structure',1),
(4,'Tree Structure',0),
(4,'Graph Structure',0),
(4,'Queue Structure',0),
-- Question 5
(5,'Linux',1),
(5,'MS Paint',0),
(5,'Photoshop',0),
(5,'Oracle',0),
-- Question 6
(6,'Unique Network Address',1),
(6,'Internet Program',0),
(6,'Input Port',0),
(6,'Internal Protocol',0),
-- Question 7
(7,'Method Overloading and Overriding',1),
(7,'Variable Declaration',0),
(7,'Loop Statement',0),
(7,'Conditional Statement',0),
-- Question 8
(8,'Java Virtual Machine',1),
(8,'Java Variable Method',0),
(8,'Joint Virtual Memory',0),
(8,'Java Verified Module',0),
-- Question 9
(9,'Software Development Life Cycle',1),
(9,'System Data Logic Control',0),
(9,'Software Data Link Control',0),
(9,'System Design Logic Cycle',0),
-- Question 10
(10,'Ordered Collection',1),
(10,'Database Table',0),
(10,'Network Device',0),
(10,'Compiler',0),
-- Question 11
(11,'Pixel Based Image',1),
(11,'Audio File',0),
(11,'Database',0),
(11,'Programming Language',0),
-- Question 12
(12,'HyperText Transfer Protocol',1),
(12,'High Transfer Text Process',0),
(12,'Hyper Terminal Transfer Program',0),
(12,'Host Transfer Text Protocol',0),
-- Question 13
(13,'Scalar Value',1),
(13,'Vector Value',0),
(13,'Matrix Row',0),
(13,'Matrix Column',0),
-- Question 14
(14,'Wrapping Data and Methods Together',1),
(14,'Loop Structure',0),
(14,'Data Type',0),
(14,'Compiler Technique',0),
-- Question 15
(15,'High Speed Memory',1),
(15,'Permanent Storage',0),
(15,'Input Device',0),
(15,'Output Device',0),
-- Question 16
(16,'Reducing Data Redundancy',1),
(16,'Increasing Data',0),
(16,'Sorting Records',0),
(16,'Creating Tables',0),
-- Question 17
(17,'Creating Virtual Resources',1),
(17,'Formatting Disk',0),
(17,'Compressing Files',0),
(17,'Installing OS',0),
-- Question 18
(18,'Securing Information',1),
(18,'Deleting Files',0),
(18,'Creating Networks',0),
(18,'Managing Hardware',0),
-- Question 19
(19,'Executing Multiple Threads',1),
(19,'Single Program Execution',0),
(19,'Data Storage',0),
(19,'Memory Allocation',0),
-- Question 20
(20,'Improves Data Retrieval Speed',1),
(20,'Deletes Records',0),
(20,'Creates Tables',0),
(20,'Stores Images',0),
-- Question 21
(21,'Knowledge Discovery Process',1),
(21,'Programming Language',0),
(21,'Database Table',0),
(21,'Operating System',0),
-- Question 22
(22,'Simulation of Human Intelligence',1),
(22,'Programming Technique',0),
(22,'Database Model',0),
(22,'Network Protocol',0),
-- Question 23
(23,'Learning from Data',1),
(23,'Data Storage',0),
(23,'Operating System',0),
(23,'Compiler Design',0),
-- Question 24
(24,'Computing While Moving',1),
(24,'Desktop Computing',0),
(24,'Parallel Computing',0),
(24,'Cloud Storage',0),
-- Question 25
(25,'Large Volume Data',1),
(25,'Small Dataset',0),
(25,'Database Index',0),
(25,'Programming Variable',0),
-- Question 26
(26,'Multi-layer Neural Networks',1),
(26,'Database Query',0),
(26,'Sorting Algorithm',0),
(26,'Compiler',0),
-- Question 27
(27,'Computer Understanding Human Language',1),
(27,'Computer Graphics',0),
(27,'Database Security',0),
(27,'Network Design',0),
-- Question 28
(28,'Digital Image Analysis',1),
(28,'Audio Processing',0),
(28,'Database Management',0),
(28,'Compiler Construction',0),
-- Question 29
(29,'Scientific Investigation Method',1),
(29,'Programming Method',0),
(29,'Network Model',0),
(29,'Database Table',0),
-- Question 30
(30,'Software Translator',1),
(30,'Database Manager',0),
(30,'Network Device',0),
(30,'Memory Unit',0),
-- Question 31
(31,'Reusable Code Block',1),
(31,'Database Table',0),
(31,'Memory Unit',0),
(31,'Compiler',0),
-- Question 32
(32,'Acquiring Parent Properties',1),
(32,'Loop Statement',0),
(32,'Conditional Block',0),
(32,'Variable Type',0),
-- Question 33
(33,'Database Design Model',1),
(33,'Programming Language',0),
(33,'Network Device',0),
(33,'Memory Allocation',0),
-- Question 34
(34,'LIFO Data Structure',1),
(34,'FIFO Data Structure',0),
(34,'Tree Structure',0),
(34,'Graph Structure',0),
-- Question 35
(35,'Arrangement of Network Devices',1),
(35,'Programming Logic',0),
(35,'Database Schema',0),
(35,'Operating System',0),
-- Question 36
(36,'First Compiler Phase',1),
(36,'Database Phase',0),
(36,'Memory Phase',0),
(36,'Linker Phase',0),
-- Question 37
(37,'Learning with Labelled Data',1),
(37,'Random Search',0),
(37,'Data Compression',0),
(37,'Memory Allocation',0),
-- Question 38
(38,'Artificial Brain Model',1),
(38,'Database Engine',0),
(38,'Network Protocol',0),
(38,'Compiler Module',0),
-- Question 39
(39,'Image Understanding by Computers',1),
(39,'Audio Editing',0),
(39,'Database Query',0),
(39,'Web Hosting',0),
-- Question 40
(40,'Responsible AI Development',1),
(40,'Database Backup',0),
(40,'Programming Style',0),
(40,'Memory Management',0),
-- Question 41
(41,'Statistical Decision Method',1),
(41,'Programming Method',0),
(41,'Database Join',0),
(41,'Sorting Algorithm',0),
-- Question 42
(42,'Extract Insights from Data',1),
(42,'Store Data',0),
(42,'Delete Data',0),
(42,'Compress Data',0),
-- Question 43
(43,'N-Dimensional Array',1),
(43,'Database Table',0),
(43,'Network Device',0),
(43,'Compiler',0),
-- Question 44
(44,'Visual Representation of Data',1),
(44,'Database Design',0),
(44,'Programming Model',0),
(44,'File Storage',0),
-- Question 45
(45,'Forecast Future Outcomes',1),
(45,'Delete Records',0),
(45,'Store Data',0),
(45,'Compress Files',0),
-- Question 46
(46,'Business Decision Support',1),
(46,'Programming Language',0),
(46,'Compiler',0),
(46,'Operating System',0),
-- Question 47
(47,'Accounting Transaction Record',1),
(47,'Database Table',0),
(47,'Network Device',0),
(47,'Program Statement',0),
-- Question 48
(48,'Mathematics for Business',1),
(48,'Computer Graphics',0),
(48,'Compiler Design',0),
(48,'Operating System',0),
-- Question 49
(49,'Office Productivity Software',1),
(49,'Database Server',0),
(49,'Memory Chip',0),
(49,'Network Card',0),
-- Question 50
(50,'Online Business Activity',1),
(50,'Database Query',0),
(50,'Programming Tool',0),
(50,'File Manager',0),
-- Question 51
(51,'Exchange of Business Information',1),
(51,'Database Query',0),
(51,'Programming Loop',0),
(51,'Network Address',0),
-- Question 52
(52,'Information System for Management',1),
(52,'Programming Language',0),
(52,'Database Index',0),
(52,'Operating System',0),
-- Question 53
(53,'Technical Drawing',1),
(53,'Database Design',0),
(53,'Compiler Phase',0),
(53,'Memory Block',0),
-- Question 54
(54,'Basic Electronic Components',1),
(54,'Database Records',0),
(54,'Programming Structure',0),
(54,'Network Layer',0),
-- Question 55
(55,'Application of Electricity',1),
(55,'Programming Logic',0),
(55,'Database Table',0),
(55,'Compiler Module',0),
-- Question 56
(56,'Physical Components of Computer',1),
(56,'Programming Variable',0),
(56,'Database View',0),
(56,'Network Switch',0),
-- Question 57
(57,'Practical Engineering Skills',1),
(57,'Database Backup',0),
(57,'Operating System',0),
(57,'Memory Cache',0),
-- Question 58
(58,'CPU Processing Unit',1),
(58,'Database Engine',0),
(58,'Programming Tool',0),
(58,'Network Device',0),
-- Question 59
(59,'Signal to CPU for Immediate Action',1),
(59,'Database Query',0),
(59,'Programming Statement',0),
(59,'Memory Register',0),
-- Question 60
(60,'Instruction Pipeline Technique',1),
(60,'Database Pipeline',0),
(60,'Network Pipeline',0),
(60,'Memory Pipeline',0),
-- Question 51
(51,'Exchange of Business Information',1),
(51,'Database Query',0),
(51,'Programming Loop',0),
(51,'Network Address',0),
-- Question 52
(52,'Information System for Management',1),
(52,'Programming Language',0),
(52,'Database Index',0),
(52,'Operating System',0),
-- Question 53
(53,'Technical Drawing',1),
(53,'Database Design',0),
(53,'Compiler Phase',0),
(53,'Memory Block',0),
-- Question 54
(54,'Basic Electronic Components',1),
(54,'Database Records',0),
(54,'Programming Structure',0),
(54,'Network Layer',0),
-- Question 55
(55,'Application of Electricity',1),
(55,'Programming Logic',0),
(55,'Database Table',0),
(55,'Compiler Module',0),
-- Question 56
(56,'Physical Components of Computer',1),
(56,'Programming Variable',0),
(56,'Database View',0),
(56,'Network Switch',0),
-- Question 57
(57,'Practical Engineering Skills',1),
(57,'Database Backup',0),
(57,'Operating System',0),
(57,'Memory Cache',0),
-- Question 58
(58,'CPU Processing Unit',1),
(58,'Database Engine',0),
(58,'Programming Tool',0),
(58,'Network Device',0),
-- Question 59
(59,'Signal to CPU for Immediate Action',1),
(59,'Database Query',0),
(59,'Programming Statement',0),
(59,'Memory Register',0),
-- Question 60
(60,'Instruction Pipeline Technique',1),
(60,'Database Pipeline',0),
(60,'Network Pipeline',0),
(60,'Memory Pipeline',0);

INSERT INTO exams
(exam_name,status_id,total_marks,duration_minutes,exam_date,start_time,end_time)
VALUES
('Programming in C Mid Exam',1,100,60,'2026-07-01','09:00:00','10:00:00'),
('Digital Electronics Mid Exam',1,100,60,'2026-07-02','09:00:00','10:00:00'),
('DBMS Mid Exam',1,100,60,'2026-07-03','09:00:00','10:00:00'),
('Data Structures Mid Exam',1,100,60,'2026-07-04','09:00:00','10:00:00'),
('Operating Systems Mid Exam',1,100,60,'2026-07-05','09:00:00','10:00:00'),
('Computer Networks Mid Exam',1,100,60,'2026-07-06','09:00:00','10:00:00'),
('C++ Mid Exam',2,100,60,'2026-07-07','09:00:00','10:00:00'),
('Java Mid Exam',2,100,60,'2026-07-08','09:00:00','10:00:00'),
('Software Engineering Mid Exam',2,100,60,'2026-07-09','09:00:00','10:00:00'),
('Python Mid Exam',2,100,60,'2026-07-10','09:00:00','10:00:00'),
('Computer Graphics Mid Exam',2,100,60,'2026-07-11','09:00:00','10:00:00'),
('Web Technology Mid Exam',2,100,60,'2026-07-12','09:00:00','10:00:00'),
('Engineering Mathematics',3,100,60,'2026-07-13','09:00:00','10:00:00'),
('OOP Mid Exam',3,100,60,'2026-07-14','09:00:00','10:00:00'),
('Computer Architecture',3,100,60,'2026-07-15','09:00:00','10:00:00'),
('Database Systems',3,100,60,'2026-07-16','09:00:00','10:00:00'),
('Cloud Computing',3,100,60,'2026-07-17','09:00:00','10:00:00'),
('Cyber Security',3,100,60,'2026-07-18','09:00:00','10:00:00'),
('Advanced Java',1,100,60,'2026-07-19','09:00:00','10:00:00'),
('Advanced DBMS',1,100,60,'2026-07-20','09:00:00','10:00:00'),
('Data Mining',1,100,60,'2026-07-21','09:00:00','10:00:00'),
('Artificial Intelligence',1,100,60,'2026-07-22','09:00:00','10:00:00'),
('Machine Learning',1,100,60,'2026-07-23','09:00:00','10:00:00'),
('Mobile Computing',1,100,60,'2026-07-24','09:00:00','10:00:00'),
('Advanced Python',2,100,60,'2026-07-25','09:00:00','10:00:00'),
('Big Data Analytics',2,100,60,'2026-07-26','09:00:00','10:00:00'),
('Deep Learning',2,100,60,'2026-07-27','09:00:00','10:00:00'),
('Natural Language Processing',2,100,60,'2026-07-28','09:00:00','10:00:00'),
('Image Processing',2,100,60,'2026-07-29','09:00:00','10:00:00'),
('Research Methodology',2,100,60,'2026-07-30','09:00:00','10:00:00'),
('C Programming',3,100,60,'2026-08-01','09:00:00','10:00:00'),
('Java Programming',3,100,60,'2026-08-02','09:00:00','10:00:00'),
('DBMS',3,100,60,'2026-08-03','09:00:00','10:00:00'),
('Data Structures',3,100,60,'2026-08-04','09:00:00','10:00:00'),
('Computer Networks',3,100,60,'2026-08-05','09:00:00','10:00:00'),
('Compiler Design',3,100,60,'2026-08-06','09:00:00','10:00:00'),
('AI Fundamentals',1,100,60,'2026-08-07','09:00:00','10:00:00'),
('Machine Learning AI',1,100,60,'2026-08-08','09:00:00','10:00:00'),
('Deep Learning AI',1,100,60,'2026-08-09','09:00:00','10:00:00'),
('Neural Networks',1,100,60,'2026-08-10','09:00:00','10:00:00'),
('Computer Vision',1,100,60,'2026-08-11','09:00:00','10:00:00'),
('AI Ethics',1,100,60,'2026-08-12','09:00:00','10:00:00'),
('Statistics',2,100,60,'2026-08-13','09:00:00','10:00:00'),
('Data Analytics',2,100,60,'2026-08-14','09:00:00','10:00:00'),
('Python for Data Science',2,100,60,'2026-08-15','09:00:00','10:00:00'),
('Data Visualization',2,100,60,'2026-08-16','09:00:00','10:00:00'),
('Predictive Analytics',2,100,60,'2026-08-17','09:00:00','10:00:00'),
('Business Intelligence',2,100,60,'2026-08-18','09:00:00','10:00:00'),
('Financial Accounting',3,100,60,'2026-08-19','09:00:00','10:00:00'),
('Business Mathematics',3,100,60,'2026-08-20','09:00:00','10:00:00'),
('Office Automation',3,100,60,'2026-08-21','09:00:00','10:00:00'),
('E-Commerce',3,100,60,'2026-08-22','09:00:00','10:00:00'),
('Business Communication',3,100,60,'2026-08-23','09:00:00','10:00:00'),
('MIS',3,100,60,'2026-08-24','09:00:00','10:00:00'),
('Engineering Drawing',1,100,60,'2026-08-25','09:00:00','10:00:00'),
('Basic Electronics',1,100,60,'2026-08-26','09:00:00','10:00:00'),
('Electrical Technology',1,100,60,'2026-08-27','09:00:00','10:00:00'),
('Computer Fundamentals',1,100,60,'2026-08-28','09:00:00','10:00:00'),
('Workshop Practice',1,100,60,'2026-08-29','09:00:00','10:00:00'),
('Microprocessors',1,100,60,'2026-08-30','09:00:00','10:00:00');

INSERT INTO student_course
(student_id, course_id, enrollment_date)
VALUES
(1,1,'2025-06-01'),
(2,1,'2025-06-01'),
(3,1,'2025-06-01'),
(4,1,'2025-06-01'),
(5,1,'2025-06-01'),
(6,1,'2025-06-01'),
(7,2,'2025-06-02'),
(8,2,'2025-06-02'),
(9,2,'2025-06-02'),
(10,2,'2025-06-02'),
(11,2,'2025-06-02'),
(12,2,'2025-06-02'),
(13,3,'2025-06-03'),
(14,3,'2025-06-03'),
(15,3,'2025-06-03'),
(16,3,'2025-06-03'),
(17,3,'2025-06-03'),
(18,3,'2025-06-03'),
(19,4,'2025-06-04'),
(20,4,'2025-06-04'),
(21,4,'2025-06-04'),
(22,4,'2025-06-04'),
(23,4,'2025-06-04'),
(24,4,'2025-06-04'),
(25,5,'2025-06-05'),
(26,5,'2025-06-05'),
(27,5,'2025-06-05'),
(28,5,'2025-06-05'),
(29,5,'2025-06-05'),
(30,5,'2025-06-05'),
(31,6,'2025-06-06'),
(32,6,'2025-06-06'),
(33,6,'2025-06-06'),
(34,6,'2025-06-06'),
(35,6,'2025-06-06'),
(36,6,'2025-06-06'),
(37,7,'2025-06-07'),
(38,7,'2025-06-07'),
(39,7,'2025-06-07'),
(40,7,'2025-06-07'),
(41,7,'2025-06-07'),
(42,7,'2025-06-07'),
(43,8,'2025-06-08'),
(44,8,'2025-06-08'),
(45,8,'2025-06-08'),
(46,8,'2025-06-08'),
(47,8,'2025-06-08'),
(48,8,'2025-06-08'),
(49,9,'2025-06-09'),
(50,9,'2025-06-09'),
(51,9,'2025-06-09'),
(52,9,'2025-06-09'),
(53,9,'2025-06-09'),
(54,9,'2025-06-09'),
(55,10,'2025-06-10'),
(56,10,'2025-06-10'),
(57,10,'2025-06-10'),
(58,10,'2025-06-10'),
(59,10,'2025-06-10'),
(60,10,'2025-06-10');

INSERT INTO exam_questions
(exam_id, question_id, question_order,assigned_marks)
VALUES
(1,1,1,1),
(2,2,1,1),
(3,3,1,1),
(4,4,1,1),
(5,5,1,1),
(6,6,1,1),
(7,7,1,2),
(8,8,1,2),
(9,9,1,2),
(10,10,1,2),
(11,11,1,2),
(12,12,1,2),
(13,13,1,3),
(14,14,1,3),
(15,15,1,3),
(16,16,1,3),
(17,17,1,3),
(18,18,1,3),
(19,19,1,2),
(20,20,1,2),
(21,21,1,1),
(22,22,1,1),
(23,23,1,1),
(24,24,1,1),
(25,25,1,1),
(26,26,1,1),
(27,27,1,1),
(28,28,1,1),
(29,29,1,1),
(30,30,1,1),
(31,31,1,2),
(32,32,1,2),
(33,33,1,2),
(34,34,1,2),
(35,35,1,2),
(36,36,1,2),
(37,37,1,2),
(38,38,1,2),
(39,39,1,2),
(40,40,1,2),
(41,41,1,3),
(42,42,1,3),
(43,43,1,3),
(44,44,1,3),
(45,45,1,3),
(46,46,1,3),
(47,47,1,3),
(48,48,1,3),
(49,49,1,3),
(50,50,1,3),
(51,51,1,1),
(52,52,1,1),
(53,53,1,1),
(54,54,1,1),
(55,55,1,1),
(56,56,1,1),
(57,57,1,2),
(58,58,1,2),
(59,59,1,3),
(60,60,1,3);

INSERT INTO student_exams
(student_id, exam_id, attempt_date, score, status)
VALUES
(1,1,'2026-07-01',85,'Completed'),
(2,2,'2026-07-02',78,'Completed'),
(3,3,'2026-07-03',92,'Completed'),
(4,4,'2026-07-04',67,'Completed'),
(5,5,'2026-07-05',88,'Completed'),
(6,6,'2026-07-06',74,'Completed'),
(7,7,'2026-07-07',81,'Completed'),
(8,8,'2026-07-08',69,'Completed'),
(9,9,'2026-07-09',90,'Completed'),
(10,10,'2026-07-10',76,'Completed'),
(11,11,'2026-07-11',83,'Completed'),
(12,12,'2026-07-12',72,'Completed'),
(13,13,'2026-07-13',91,'Completed'),
(14,14,'2026-07-14',65,'Completed'),
(15,15,'2026-07-15',87,'Completed'),
(16,16,'2026-07-16',79,'Completed'),
(17,17,'2026-07-17',84,'Completed'),
(18,18,'2026-07-18',71,'Completed'),
(19,19,'2026-07-19',89,'Completed'),
(20,20,'2026-07-20',75,'Completed'),
(21,21,'2026-07-21',82,'Completed'),
(22,22,'2026-07-22',68,'Completed'),
(23,23,'2026-07-23',93,'Completed'),
(24,24,'2026-07-24',77,'Completed'),
(25,25,'2026-07-25',86,'Completed'),
(26,26,'2026-07-26',73,'Completed'),
(27,27,'2026-07-27',80,'Completed'),
(28,28,'2026-07-28',70,'Completed'),
(29,29,'2026-07-29',94,'Completed'),
(30,30,'2026-07-30',78,'Completed'),
(31,31,'2026-08-01',85,'Completed'),
(32,32,'2026-08-02',74,'Completed'),
(33,33,'2026-08-03',88,'Completed'),
(34,34,'2026-08-04',69,'Completed'),
(35,35,'2026-08-05',90,'Completed'),
(36,36,'2026-08-06',76,'Completed'),
(37,37,'2026-08-07',84,'Completed'),
(38,38,'2026-08-08',72,'Completed'),
(39,39,'2026-08-09',91,'Completed'),
(40,40,'2026-08-10',75,'Completed'),
(41,41,'2026-08-11',83,'Completed'),
(42,42,'2026-08-12',71,'Completed'),
(43,43,'2026-08-13',89,'Completed'),
(44,44,'2026-08-14',67,'Completed'),
(45,45,'2026-08-15',92,'Completed'),
(46,46,'2026-08-16',79,'Completed'),
(47,47,'2026-08-17',86,'Completed'),
(48,48,'2026-08-18',73,'Completed'),
(49,49,'2026-08-19',87,'Completed'),
(50,50,'2026-08-20',78,'Completed'),
(51,51,'2026-08-21',82,'Completed'),
(52,52,'2026-08-22',70,'Completed'),
(53,53,'2026-08-23',90,'Completed'),
(54,54,'2026-08-24',76,'Completed'),
(55,55,'2026-08-25',85,'Completed'),
(56,56,'2026-08-26',74,'Completed'),
(57,57,'2026-08-27',88,'Completed'),
(58,58,'2026-08-28',72,'Completed'),
(59,59,'2026-08-29',91,'Completed'),
(60,60,'2026-08-30',77,'Completed');

INSERT INTO student_exams
(student_id, exam_id, start_time, end_time, exam_status)
VALUES
(1,1,'2026-07-01 09:00:00','2026-07-01 10:00:00','COMPLETED'),
(2,2,'2026-07-02 09:00:00','2026-07-02 10:00:00','COMPLETED'),
(3,3,'2026-07-03 09:00:00','2026-07-03 10:00:00','COMPLETED'),
(4,4,'2026-07-04 09:00:00','2026-07-04 10:00:00','COMPLETED'),
(5,5,'2026-07-05 09:00:00','2026-07-05 10:00:00','COMPLETED'),
(6,6,'2026-07-06 09:00:00','2026-07-06 10:00:00','COMPLETED'),
(7,7,'2026-07-07 09:00:00','2026-07-07 10:00:00','COMPLETED'),
(8,8,'2026-07-08 09:00:00','2026-07-08 10:00:00','COMPLETED'),
(9,9,'2026-07-09 09:00:00','2026-07-09 10:00:00','COMPLETED'),
(10,10,'2026-07-10 09:00:00','2026-07-10 10:00:00','COMPLETED'),
(11,11,'2026-07-11 09:00:00','2026-07-11 10:00:00','COMPLETED'),
(12,12,'2026-07-12 09:00:00','2026-07-12 10:00:00','COMPLETED'),
(13,13,'2026-07-13 09:00:00','2026-07-13 10:00:00','COMPLETED'),
(14,14,'2026-07-14 09:00:00','2026-07-14 10:00:00','COMPLETED'),
(15,15,'2026-07-15 09:00:00','2026-07-15 10:00:00','COMPLETED'),
(16,16,'2026-07-16 09:00:00','2026-07-16 10:00:00','COMPLETED'),
(17,17,'2026-07-17 09:00:00','2026-07-17 10:00:00','COMPLETED'),
(18,18,'2026-07-18 09:00:00','2026-07-18 10:00:00','COMPLETED'),
(19,19,'2026-07-19 09:00:00','2026-07-19 10:00:00','COMPLETED'),
(20,20,'2026-07-20 09:00:00','2026-07-20 10:00:00','COMPLETED'),
(21,21,'2026-07-21 09:00:00','2026-07-21 10:00:00','COMPLETED'),
(22,22,'2026-07-22 09:00:00','2026-07-22 10:00:00','COMPLETED'),
(23,23,'2026-07-23 09:00:00','2026-07-23 10:00:00','COMPLETED'),
(24,24,'2026-07-24 09:00:00','2026-07-24 10:00:00','COMPLETED'),
(25,25,'2026-07-25 09:00:00','2026-07-25 10:00:00','COMPLETED'),
(26,26,'2026-07-26 09:00:00','2026-07-26 10:00:00','COMPLETED'),
(27,27,'2026-07-27 09:00:00','2026-07-27 10:00:00','COMPLETED'),
(28,28,'2026-07-28 09:00:00','2026-07-28 10:00:00','COMPLETED'),
(29,29,'2026-07-29 09:00:00','2026-07-29 10:00:00','COMPLETED'),
(30,30,'2026-07-30 09:00:00','2026-07-30 10:00:00','COMPLETED'),
(31,31,'2026-08-01 09:00:00','2026-08-01 10:00:00','COMPLETED'),
(32,32,'2026-08-02 09:00:00','2026-08-02 10:00:00','COMPLETED'),
(33,33,'2026-08-03 09:00:00','2026-08-03 10:00:00','COMPLETED'),
(34,34,'2026-08-04 09:00:00','2026-08-04 10:00:00','COMPLETED'),
(35,35,'2026-08-05 09:00:00','2026-08-05 10:00:00','COMPLETED'),
(36,36,'2026-08-06 09:00:00','2026-08-06 10:00:00','COMPLETED'),
(37,37,'2026-08-07 09:00:00','2026-08-07 10:00:00','COMPLETED'),
(38,38,'2026-08-08 09:00:00','2026-08-08 10:00:00','COMPLETED'),
(39,39,'2026-08-09 09:00:00','2026-08-09 10:00:00','COMPLETED'),
(40,40,'2026-08-10 09:00:00','2026-08-10 10:00:00','COMPLETED'),
(41,41,'2026-08-11 09:00:00','2026-08-11 10:00:00','COMPLETED'),
(42,42,'2026-08-12 09:00:00','2026-08-12 10:00:00','COMPLETED'),
(43,43,'2026-08-13 09:00:00','2026-08-13 10:00:00','COMPLETED'),
(44,44,'2026-08-14 09:00:00','2026-08-14 10:00:00','COMPLETED'),
(45,45,'2026-08-15 09:00:00','2026-08-15 10:00:00','COMPLETED'),
(46,46,'2026-08-16 09:00:00','2026-08-16 10:00:00','COMPLETED'),
(47,47,'2026-08-17 09:00:00','2026-08-17 10:00:00','COMPLETED'),
(48,48,'2026-08-18 09:00:00','2026-08-18 10:00:00','COMPLETED'),
(49,49,'2026-08-19 09:00:00','2026-08-19 10:00:00','COMPLETED'),
(50,50,'2026-08-20 09:00:00','2026-08-20 10:00:00','COMPLETED'),
(51,51,'2026-08-21 09:00:00','2026-08-21 10:00:00','COMPLETED'),
(52,52,'2026-08-22 09:00:00','2026-08-22 10:00:00','COMPLETED'),
(53,53,'2026-08-23 09:00:00','2026-08-23 10:00:00','COMPLETED'),
(54,54,'2026-08-24 09:00:00','2026-08-24 10:00:00','COMPLETED'),
(55,55,'2026-08-25 09:00:00','2026-08-25 10:00:00','COMPLETED'),
(56,56,'2026-08-26 09:00:00','2026-08-26 10:00:00','COMPLETED'),
(57,57,'2026-08-27 09:00:00','2026-08-27 10:00:00','COMPLETED'),
(58,58,'2026-08-28 09:00:00','2026-08-28 10:00:00','COMPLETED'),
(59,59,'2026-08-29 09:00:00','2026-08-29 10:00:00','COMPLETED'),
(60,60,'2026-08-30 09:00:00','2026-08-30 10:00:00','COMPLETED');

INSERT INTO student_answers
(student_exam_id, question_id, selected_option_id, is_correct)
VALUES
(1,1,2,1),
(2,2,5,1),
(3,3,9,1),
(4,4,13,1),
(5,5,17,1),
(6,6,21,1),
(7,7,25,1),
(8,8,29,1),
(9,9,33,1),
(10,10,37,1),
(11,11,41,1),
(12,12,45,1),
(13,13,49,1),
(14,14,53,1),
(15,15,57,1),
(16,16,61,1),
(17,17,65,1),
(18,18,69,1),
(19,19,73,1),
(20,20,77,1);

SELECT option_id, question_id, is_correct
FROM question_options
LIMIT 20;

SELECT option_id, question_id, is_correct
FROM question_options
WHERE is_correct = 1
ORDER BY question_id;

INSERT INTO student_answers
(student_exam_id, question_id, selected_option_id, is_correct)
VALUES
(21,21,81,1),
(22,22,85,1),
(23,23,89,1),
(24,24,93,1),
(25,25,97,1),
(26,26,101,1),
(27,27,105,1),
(28,28,109,1),
(29,29,113,1),
(30,30,117,1),
(31,31,121,1),
(32,32,125,1),
(33,33,129,1),
(34,34,133,1),
(35,35,137,1),
(36,36,141,1),
(37,37,145,1),
(38,38,149,1),
(39,39,153,1),
(40,40,157,1),
(41,41,161,1),
(42,42,165,1),
(43,43,169,1),
(44,44,173,1),
(45,45,177,1),
(46,46,181,1),
(47,47,185,1),
(48,48,189,1),
(49,49,193,1),
(50,50,197,1),
(51,51,201,1),
(52,52,205,1),
(53,53,209,1),
(54,54,213,1),
(55,55,217,1),
(56,56,221,1),
(57,57,225,1),
(58,58,229,1),
(59,59,233,1),
(60,60,237,1);

INSERT INTO results
(student_exam_id, total_marks, percentage, result_status, generated_date)
VALUES
(1,85.00,85.00,'PASS','2026-07-01'),
(2,78.00,78.00,'PASS','2026-07-02'),
(3,92.00,92.00,'PASS','2026-07-03'),
(4,67.00,67.00,'PASS','2026-07-04'),
(5,88.00,88.00,'PASS','2026-07-05'),
(6,74.00,74.00,'PASS','2026-07-06'),
(7,81.00,81.00,'PASS','2026-07-07'),
(8,69.00,69.00,'PASS','2026-07-08'),
(9,90.00,90.00,'PASS','2026-07-09'),
(10,76.00,76.00,'PASS','2026-07-10'),
(11,83.00,83.00,'PASS','2026-07-11'),
(12,72.00,72.00,'PASS','2026-07-12'),
(13,91.00,91.00,'PASS','2026-07-13'),
(14,65.00,65.00,'PASS','2026-07-14'),
(15,87.00,87.00,'PASS','2026-07-15'),
(16,79.00,79.00,'PASS','2026-07-16'),
(17,84.00,84.00,'PASS','2026-07-17'),
(18,71.00,71.00,'PASS','2026-07-18'),
(19,89.00,89.00,'PASS','2026-07-19'),
(20,75.00,75.00,'PASS','2026-07-20'),
(21,82.00,82.00,'PASS','2026-07-21'),
(22,68.00,68.00,'PASS','2026-07-22'),
(23,93.00,93.00,'PASS','2026-07-23'),
(24,77.00,77.00,'PASS','2026-07-24'),
(25,86.00,86.00,'PASS','2026-07-25'),
(26,73.00,73.00,'PASS','2026-07-26'),
(27,80.00,80.00,'PASS','2026-07-27'),
(28,70.00,70.00,'PASS','2026-07-28'),
(29,94.00,94.00,'PASS','2026-07-29'),
(30,78.00,78.00,'PASS','2026-07-30'),
(31,85.00,85.00,'PASS','2026-08-01'),
(32,74.00,74.00,'PASS','2026-08-02'),
(33,88.00,88.00,'PASS','2026-08-03'),
(34,69.00,69.00,'PASS','2026-08-04'),
(35,90.00,90.00,'PASS','2026-08-05'),
(36,76.00,76.00,'PASS','2026-08-06'),
(37,84.00,84.00,'PASS','2026-08-07'),
(38,72.00,72.00,'PASS','2026-08-08'),
(39,91.00,91.00,'PASS','2026-08-09'),
(40,75.00,75.00,'PASS','2026-08-10'),
(41,83.00,83.00,'PASS','2026-08-11'),
(42,71.00,71.00,'PASS','2026-08-12'),
(43,89.00,89.00,'PASS','2026-08-13'),
(44,67.00,67.00,'PASS','2026-08-14'),
(45,92.00,92.00,'PASS','2026-08-15'),
(46,79.00,79.00,'PASS','2026-08-16'),
(47,86.00,86.00,'PASS','2026-08-17'),
(48,73.00,73.00,'PASS','2026-08-18'),
(49,87.00,87.00,'PASS','2026-08-19'),
(50,78.00,78.00,'PASS','2026-08-20'),
(51,82.00,82.00,'PASS','2026-08-21'),
(52,70.00,70.00,'PASS','2026-08-22'),
(53,90.00,90.00,'PASS','2026-08-23'),
(54,76.00,76.00,'PASS','2026-08-24'),
(55,85.00,85.00,'PASS','2026-08-25'),
(56,74.00,74.00,'PASS','2026-08-26'),
(57,88.00,88.00,'PASS','2026-08-27'),
(58,72.00,72.00,'PASS','2026-08-28'),
(59,91.00,91.00,'PASS','2026-08-29'),
(60,77.00,77.00,'PASS','2026-08-30');



