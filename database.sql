CREATE TABLE students (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    admission_number TEXT UNIQUE NOT NULL,
    gender TEXT,
    course TEXT,
    email TEXT,
    academic_year TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
