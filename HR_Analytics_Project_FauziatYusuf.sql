-- Create project database
CREATE DATABASE Hr_Dataset;

-- using the HR_Project
USE Hr_Dataset;

CREATE TABLE hr_employees (
    employee_id     VARCHAR(20)     NULL,
    first_name      VARCHAR(50)     NULL,
    last_name       VARCHAR(50)     NULL,
    birthdate       DATE            NULL,
    gender          VARCHAR(20)     NULL,
    race            VARCHAR(100)    NULL,
    department      VARCHAR(100)    NULL,
    job_title       VARCHAR(200)    NULL,
    location_state       VARCHAR(50)     NULL,
    hire_date       DATE            NULL,
    termdate        DATE            NULL,
    location_city   VARCHAR(100)    NULL,
    location  VARCHAR(100)    NULL
);

BULK INSERT hr_employees
FROM 'C:\Users\user\Documents\SQL_PROJECTS\Cleaned_HRD.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR   = '\n',
    FIRSTROW        = 2
);

-- Check total rows came in correctly
SELECT COUNT(*) AS total_rows FROM hr_employees;

-- Preview the first 10 rows
SELECT TOP 10 * FROM hr_employees;

-- Confirm date columns look clean
SELECT TOP 10 birthdate, hire_date, termdate
FROM hr_employees;