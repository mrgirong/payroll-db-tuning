DROP TABLE IF EXISTS contract_pay_history;
DROP TABLE IF EXISTS employee;


CREATE TABLE employee   --직원 신상정보
(
    emp_id      VARCHAR(8) PRIMARY KEY,   --사번
    name        VARCHAR(20) NOT NULL,
    birth_date  DATE,
    hire_date   DATE        NOT NULL,
    resign_date DATE,
    CHECK ( resign_date >= hire_date )
);

CREATE TABLE contract_pay_history  --근로계약서(고정급여)
( --값을 안넣으면 0, NULL들어가면 오류발생
    emp_id      VARCHAR(8) REFERENCES employee (emp_id),
    apply_date  DATE,   --적용연월
    basic_pay   NUMERIC NOT NULL DEFAULT 0,
    ot_pay  NUMERIC NOT NULL DEFAULT 0,          --고정연장수당
    night_pay   NUMERIC NOT NULL DEFAULT 0,
    holiday_pay NUMERIC NOT NULL DEFAULT 0,
    meal_pay    NUMERIC NOT NULL DEFAULT 0,
    position_pay NUMERIC NOT NULL DEFAULT 0,
    PRIMARY KEY (emp_id, apply_date)
);

