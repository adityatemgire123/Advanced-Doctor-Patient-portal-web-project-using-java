-- Add dummy specialists
INSERT INTO specialist (specialist_name) VALUES 
('Cardiologist'),
('Neurologist'),
('Pediatrician'),
('Orthopedic'),
('Dermatologist'),
('Gynecologist'),
('Psychiatrist'),
('General Physician'),
('ENT Specialist');

-- Add dummy doctors
INSERT INTO doctor (fullName, dateOfBirth, qualification, specialist, email, phone, password) VALUES 
('Dr. John Smith', '1980-05-15', 'MD, Cardiology', 'Cardiologist', 'john.smith@email.com', '9876543210', 'doctor123'),
('Dr. Sarah Johnson', '1975-08-22', 'MD, Neurology', 'Neurologist', 'sarah.j@email.com', '9876543211', 'doctor123'),
('Dr. Michael Brown', '1982-03-10', 'MD, Pediatrics', 'Pediatrician', 'michael.b@email.com', '9876543212', 'doctor123'),
('Dr. Emily Davis', '1978-11-30', 'MD, Orthopedics', 'Orthopedic', 'emily.d@email.com', '9876543213', 'doctor123'),
('Dr. Robert Wilson', '1973-07-18', 'MD, Dermatology', 'Dermatologist', 'robert.w@email.com', '9876543214', 'doctor123'),
('Dr. Lisa Anderson', '1981-09-25', 'MD, Gynecology', 'Gynecologist', 'lisa.a@email.com', '9876543215', 'doctor123'),
('Dr. James Taylor', '1976-12-08', 'MD, Psychiatry', 'Psychiatrist', 'james.t@email.com', '9876543216', 'doctor123'),
('Dr. Maria Garcia', '1979-04-12', 'MD, General Medicine', 'General Physician', 'maria.g@email.com', '9876543217', 'doctor123'),
('Dr. David Martinez', '1974-06-20', 'MD, ENT', 'ENT Specialist', 'david.m@email.com', '9876543218', 'doctor123');
