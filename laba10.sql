-- Задание 1: Приведение к Первой нормальной форме (1НФ)
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    team_members VARCHAR(1000) -- Пример: 'Алексеев, Борисов, Васильева'
);
-- В одной строке могут храниться несколько значений, что нарушает 1НФ.
-- Сложно понять в каких проектах участвует конкретный сотрудник.
-- Для исправления создадим две таблицы: Projects и ProjectMembers. 
-- Связь между сотрудниками и проектами осуществляется через внешний ключ.
CREATE TABLE Projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255)
);

CREATE TABLE ProjectMembers (
    project_id SERIAL PRIMARY KEY,
    member_name VARCHAR(255),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

-- Задание 2: Приведение ко Второй нормальной форме (2НФ)
CREATE TABLE EquipmentRentals (
    client_id INT,
    equipment_id INT,
    client_name VARCHAR(255),    -- Имя клиента
    client_email VARCHAR(255),   -- Email клиента
    equipment_name VARCHAR(255), -- Название оборудования
    rental_date DATE,            -- Дата аренды
    PRIMARY KEY (client_id, equipment_id)
);
-- client_name, client_email зависят только от client_id
-- equipment_name зависит только от equipment_id
-- Для исправления необходимо создать три отдельные таблицы: Clients, Equipment и EquipmentRentals.
CREATE TABLE Clients (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    client_email VARCHAR(255)
);

CREATE TABLE Equipment (
    equipment_id SERIAL PRIMARY KEY,
    equipment_name VARCHAR(255)
);
-- Таблица EquipmentRentals теперь будет содержать только внешние ключи и дату аренды.
CREATE TABLE EquipmentRentals (
    rental_id SERIAL PRIMARY KEY,
    client_id INT,
    equipment_id INT,
    rental_date DATE,
    FOREIGN KEY (client_id) REFERENCES Clients(client_id),
    FOREIGN KEY (equipment_id) REFERENCES Equipment(equipment_id)
);

-- Задание 3 (со звездочкой): Комплексная нормализация
CREATE TABLE StudentGrades (
    student_id INT,
    course_id INT,
    student_name VARCHAR(255),
    course_professor VARCHAR(255),
    assignments_and_grades TEXT, -- Пример содержимого: '{"Quiz 1": 85, "Midterm": 92, "Essay": 88}'
    PRIMARY KEY (student_id, course_id)
);
-- assignments_and_grades нарушает 1НФ, так как хранит несколько значений в одном поле.
-- student_name зависит только от student_id, а course_professor зависит только от course_id.
-- Для исправления создадим четыре отдельные таблицы: Students, Courses, Assignments и StudentGrades.
CREATE TABLE Students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(255)
);
CREATE TABLE Courses (
    course_id SERIAL PRIMARY KEY,
    course_professor VARCHAR(255)
);
CREATE TABLE Assignments (
    assignment_id SERIAL PRIMARY KEY,
    assignment_name VARCHAR(255)
);
CREATE TABLE StudentGrades (
    grade_id SERIAL PRIMARY KEY,
    student_id INT,
    course_id INT,
    assignment_id INT,
    grade INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    FOREIGN KEY (assignment_id) REFERENCES Assignments(assignment_id)
);