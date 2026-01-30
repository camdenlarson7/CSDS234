-- Drop in dependency order
DROP TABLE IF EXISTS lab_results;
DROP TABLE IF EXISTS diagnoses;
DROP TABLE IF EXISTS medications;
DROP TABLE IF EXISTS visits;
DROP TABLE IF EXISTS users;

-- USERS
 CREATE TABLE users (
  user_id  INT PRIMARY KEY,
  name     TEXT NOT NULL,
  age      INT  NOT NULL CHECK (age > 0),
  gender   CHAR(1) NOT NULL CHECK (gender IN ('M','F')),
  city     TEXT NOT NULL
);

-- VISITS
CREATE TABLE visits (
  visit_id   INT PRIMARY KEY,
  user_id    INT NOT NULL,
  visit_date DATE NOT NULL,
  provider   TEXT NOT NULL,
  CONSTRAINT fk_visits_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- MEDICATIONS
CREATE TABLE medications (
  med_id     INT PRIMARY KEY,
  user_id    INT NOT NULL,
  drug_name  TEXT NOT NULL,
  dose       TEXT NOT NULL,
  start_date DATE NOT NULL,
  CONSTRAINT fk_meds_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- DIAGNOSES (tied to a visit)
CREATE TABLE diagnoses (
  diag_id      INT PRIMARY KEY,
  visit_id     INT NOT NULL,
  code         TEXT NOT NULL,
  description  TEXT NOT NULL,
  CONSTRAINT fk_diag_visit
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

-- LAB RESULTS
CREATE TABLE lab_results (
  lab_id    INT PRIMARY KEY,
  user_id   INT NOT NULL,
  test_name TEXT NOT NULL,
  value     NUMERIC NOT NULL,
  unit      TEXT NOT NULL,
  test_date DATE NOT NULL,
  CONSTRAINT fk_labs_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Insert users
INSERT INTO unsers (user_id, name, age, gender, city) VALUES
  (1,  'Alex Chen',     29, 'M', 'Cleveland'),
  (2,  'Priya Iyer',    34, 'F', 'Cleveland'),
  (3,  'Sam Lee',       41, 'M', 'Beachwood'),
  (4,  'Mei Zhang',     27, 'F', 'Cleveland'),
  (5,  'Jordan Smith',  31, 'M', 'Shaker Heights'),
  (6,  'Nina Patel',    36, 'F', 'Cleveland'),
  (7,  'Omar Hassan',   33, 'M', 'Cleveland'),
  (8,  'Lily Wang',     24, 'F', 'Cleveland'),
  (9,  'Ethan Brooks',  45, 'M', 'Solon'),
  (10, 'Grace Kim',     38, 'F', 'Cleveland');

-- Insert visits (ISO date format)
INSERT INTO visits (visit_id, user_id, visit_date, provider) VALUES
  (101, 1,  '2026-01-10', 'Dr. Smith'),
  (102, 2,  '2026-01-12', 'Dr. Patel'),
  (103, 3,  '2026-01-15', 'Dr. Gomez'),
  (104, 4,  '2026-01-18', 'Dr. Smith'),
  (105, 5,  '2026-01-20', 'Dr. Patel'),
  (106, 6,  '2026-01-22', 'Dr. Ahmed'),
  (107, 7,  '2026-01-23', 'Dr. Gomez'),
  (108, 2,  '2026-02-02', 'Dr. Patel'),
  (109, 1,  '2026-02-05', 'Dr. Smith'),
  (110, 9,  '2026-02-08', 'Dr. Ahmed'),
  (111, 10, '2026-02-10', 'Dr. Patel'),
  (112, 8,  '2026-02-12', 'Dr. Smith');

-- Insert medications
INSERT INTO medications (med_id, user_id, drug_name, dose, start_date) VALUES
  (2001, 2,  'Lisinopril',      '10 mg',  '2026-01-12'),
  (2002, 3,  'Metformin',       '500 mg', '2026-01-15'),
  (2003, 1,  'Ibuprofen',       '200 mg', '2026-01-10'),
  (2004, 6,  'Melatonin',       '3 mg',   '2026-01-22'),
  (2005, 7,  'Omeprazole',      '20 mg',  '2026-01-23'),
  (2006, 9,  'Lisinopril',      '5 mg',   '2026-02-08'),
  (2007, 10, 'Ibuprofen',       '200 mg', '2026-02-10'),
  (2008, 5,  'Orlistat',        '120 mg', '2026-01-20'),
  (2009, 8,  'Sertraline',      '50 mg',  '2026-02-12'),
  (2010, 4,  'Acetaminophen',   '500 mg', '2026-01-18');

-- Insert diagnoses
INSERT INTO diagnoses (diag_id, visit_id, code, description) VALUES
  (1001, 101, 'R53', 'Fatigue'),
  (1002, 101, 'R51', 'Headache'),
  (1003, 102, 'I10', 'Hypertension'),
  (1004, 103, 'E11', 'Type 2 diabetes'),
  (1005, 104, 'J06', 'Common cold'),
  (1006, 105, 'E66', 'Obesity'),
  (1007, 106, 'G47', 'Sleep disorder'),
  (1008, 107, 'R07', 'Chest pain'),
  (1009, 108, 'I10', 'Hypertension'),
  (1010, 110, 'I10', 'Hypertension'),
  (1011, 111, 'R53', 'Fatigue'),
  (1012, 112, 'F41', 'Anxiety');

-- Insert lab results
INSERT INTO lab_results (lab_id, user_id, test_name, value, unit, test_date) VALUES
  (3001, 2,  'BloodPressureSys', 145,   'mmHg',   '2026-01-12'),
  (3002, 2,  'BloodPressureDia', 92,    'mmHg',   '2026-01-12'),
  (3003, 3,  'Glucose',          180,   'mg/dL',  '2026-01-15'),
  (3004, 1,  'Glucose',          98,    'mg/dL',  '2026-01-10'),
  (3005, 6,  'SleepHours',       4.5,   'hours',  '2026-01-22'),
  (3006, 7,  'Troponin',         0.01,  'ng/mL',  '2026-01-23'),
  (3007, 9,  'BloodPressureSys', 155,   'mmHg',   '2026-02-08'),
  (3008, 9,  'BloodPressureDia', 95,    'mmHg',   '2026-02-08'),
  (3009, 5,  'BMI',              33.2,  'kg/m^2', '2026-01-20'),
  (3010, 10, 'Glucose',          110,   'mg/dL',  '2026-02-10'),
  (3011, 8,  'SleepHours',       5.5,   'hours',  '2026-02-12'),
  (3012, 4,  'Temperature',      100.4, 'F',      '2026-01-18'),
  (3013, 7,  'HeartRate',        96,    'bpm',    '2026-01-23');

-- Verify
SELECT * FROM users ORDER BY user_id;
SELECT * FROM visits ORDER BY visit_id;
SELECT * FROM medications ORDER BY med_id;
SELECT * FROM diagnoses ORDER BY diag_id;
SELECT * FROM lab_results ORDER BY lab_id;
