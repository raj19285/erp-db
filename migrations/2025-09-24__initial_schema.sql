-- seeds/seed_initial.sql
INSERT INTO branches (name, code, address, phone, email) VALUES
('Shikhar Dehradun', 'SHK-DEH', 'Dehradun, Uttarakhand', '9999999999', 'dehradun@shikhar.edu');

INSERT INTO courses (branch_id, name, code, description)
VALUES ((SELECT id FROM branches WHERE code='SHK-DEH'), 'Foundation Maths', 'MATH-F', 'Foundation course');

INSERT INTO batches (course_id, branch_id, batch_name, start_date, duration_weeks, timing, active)
VALUES (
  (SELECT id FROM courses WHERE code='MATH-F'),
  (SELECT id FROM branches WHERE code='SHK-DEH'),
  'Batch A - Morning',
  '2025-10-01',
  24,
  'Mon-Fri 7am-9am',
  true
);

INSERT INTO users (branch_id, email, password_hash, full_name, mobile, role)
VALUES ((SELECT id FROM branches WHERE code='SHK-DEH'), 'raj.faculty@institute.local', 'hash-placeholder', 'Raj Singh', '9876543210','faculty');

INSERT INTO faculties (user_id, employee_code, joining_date, designation)
VALUES ((SELECT id FROM users WHERE email='raj.faculty@institute.local'),'FAC1001','2023-01-15','Assistant Faculty');

INSERT INTO users (branch_id, email, password_hash, full_name, mobile, role)
VALUES ((SELECT id FROM branches WHERE code='SHK-DEH'), 'student1@institute.local', 'hash-placeholder', 'Aman Kumar', '9123456780','student');

INSERT INTO students (user_id, father_name, mother_name, dob, batch_id, roll_number)
VALUES ((SELECT id FROM users WHERE email='student1@institute.local'), 'Mr Kumar', 'Mrs Kumar', '2008-05-12', (SELECT id FROM batches WHERE batch_name LIKE 'Batch A%'), 'R001');
