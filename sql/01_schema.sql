DROP TABLE IF EXISTS monthly_allowance;
DROP TABLE IF EXISTS contract_pay_history;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS insurance_rate;

DROP TABLE IF EXISTS allowance_type;

CREATE TABLE employee --직원 신상정보
(
    emp_id      VARCHAR(8) PRIMARY KEY, --사번
    name        VARCHAR(20) NOT NULL,
    birth_date  DATE,
    hire_date   DATE        NOT NULL,
    resign_date DATE,
    CHECK ( resign_date >= hire_date )
);

CREATE TABLE contract_pay_history --근로계약서(고정급여)
(                                            --값을 안넣으면 0, NULL들어가면 오류발생
    emp_id       VARCHAR(8) REFERENCES employee (emp_id),
    apply_date   DATE,                       --적용연월
    basic_pay    NUMERIC NOT NULL,
    ot_pay       NUMERIC NOT NULL DEFAULT 0, --고정연장수당
    night_pay    NUMERIC NOT NULL DEFAULT 0,
    holiday_pay  NUMERIC NOT NULL DEFAULT 0,
    meal_pay     NUMERIC NOT NULL DEFAULT 0,
    position_pay NUMERIC NOT NULL DEFAULT 0,
    PRIMARY KEY (emp_id, apply_date)
);

CREATE TABLE insurance_rate
(
    insurance_type VARCHAR(4) CHECK (insurance_type IN (
                                                        '국민연금', '건강보험',
                                                        '장기요양', '고용보험')),
    /* 장기요양은 건강보험료에 곱하고 산재보험은 0%라서 제외. %입력하면 자동으로 100을 나눠서 요율을 저장*/
    apply_date     DATE,
    rate_pct       NUMERIC NOT NULL CHECK ( 0 < rate_pct AND rate_pct < 100 ), --%단위로 입력
    rate           NUMERIC GENERATED ALWAYS AS ( rate_pct / 100 ) STORED,
    PRIMARY KEY (insurance_type, apply_date)
);

CREATE TABLE allowance_type
(
    allowance_code VARCHAR(20) PRIMARY KEY, --수당코드
    allowance_name VARCHAR(20) NOT NULL     --수당이름(한글)
);

CREATE TABLE monthly_allowance
(
    emp_id         VARCHAR(8) REFERENCES employee (emp_id),
    apply_month    DATE,
    allowance_code VARCHAR(20) REFERENCES allowance_type (allowance_code),
    monthly_pay    NUMERIC NOT NULL DEFAULT 0,
    PRIMARY KEY (emp_id, apply_month, allowance_code)
);