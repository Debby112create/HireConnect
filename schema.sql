CREATE TABLE IF NOT EXISTS jobs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  company TEXT NOT NULL,
  location TEXT NOT NULL,
  job_type TEXT NOT NULL,
  salary TEXT DEFAULT '',
  description TEXT NOT NULL,
  requirements TEXT DEFAULT '',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_open INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS applications (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  job_id INTEGER NOT NULL,
  full_name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT DEFAULT '',
  cover_letter TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(job_id) REFERENCES jobs(id)
);

INSERT INTO jobs (title, company, location, job_type, salary, description, requirements)
SELECT 'Customer Support Specialist', 'Northstar Services', 'Remote, United States', 'Full-time', '$22–$27 per hour',
'Help customers by answering questions, solving problems, and providing a thoughtful service experience. This is a sample listing to demonstrate the website.',
'Clear written communication; customer service experience is helpful; reliable internet connection.'
WHERE NOT EXISTS (SELECT 1 FROM jobs WHERE title = 'Customer Support Specialist');

INSERT INTO jobs (title, company, location, job_type, salary, description, requirements)
SELECT 'Administrative Assistant', 'BrightPath Group', 'New York, NY', 'Full-time', '$45,000–$52,000 per year',
'Support daily office operations, coordinate schedules, maintain records, and help the team stay organized. This is a sample listing.',
'Strong organization; comfortable with email and office software; attention to detail.'
WHERE NOT EXISTS (SELECT 1 FROM jobs WHERE title = 'Administrative Assistant');

INSERT INTO jobs (title, company, location, job_type, salary, description, requirements)
SELECT 'Marketing Coordinator', 'Evergreen Creative', 'Hybrid', 'Part-time', '$25–$30 per hour',
'Assist with campaign planning, social content, and marketing reports. This is a sample listing.',
'Good communication; interest in digital marketing; basic spreadsheet skills.'
WHERE NOT EXISTS (SELECT 1 FROM jobs WHERE title = 'Marketing Coordinator');
