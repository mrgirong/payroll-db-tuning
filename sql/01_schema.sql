CREATE TABLE employee
(
    emp_id      VARCHAR(8) PRIMARY KEY,
    name        VARCHAR(20) NOT NULL,
    birth_date  DATE,
    hire_date   DATE        NOT NULL,
    resign_date DATE,
    CHECK ( resign_date >= hire_date )
);

