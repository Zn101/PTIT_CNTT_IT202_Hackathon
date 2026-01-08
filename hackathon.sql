DROP DATABASE KN24_CNTT1_NguyenThacHung;
CREATE DATABASE KN24_CNTT1_NguyenThacHung;
USE KN24_CNTT1_NguyenThacHung;

-- Tạo bảng (10 điểm) Tạo 4 bảng Patients, Doctors, Appointments, Payments với cấu trúc và kiểu dữ liệu hợp lý. Đảm bảo có các khóa chính (PK) và khóa ngoại (FK) để liên kết các bảng.
CREATE TABLE Patients (
patient_id VARCHAR(10) PRIMARY KEY,
full_name VARCHAR(100),
dob DATE NOT NULL,
gender ENUM ('Male', 'Female', 'Other'),
phone VARCHAR(15) NOT NULL UNIQUE,
address VARCHAR(200) NOT NULL
);

CREATE TABLE Doctors (
doctor_id VARCHAR(10) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
specialization VARCHAR(50) NOT NULL,
years_of_experience INT CHECK (years_of_experience >= 0),
consultation_fee DECIMAL(10, 2) NOT NULL CHECK (consultation_fee >= 0)
);

CREATE TABLE Appointments (
appointment_id INT PRIMARY KEY,
patient_id VARCHAR(10),
FOREIGN KEY (patient_id) REFERENCES Patients(patient_id), 
doctor_id VARCHAR(10),
FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id), 
appointment_date TIMESTAMP NOT NULL,
status ENUM ('Scheduled', 'Completed', 'Cancelled')
);

CREATE TABLE PAYMENT  (
payment_id INT PRIMARY KEY,
appointment_id INT UNIQUE,
payment_method VARCHAR(50) NOT NULL,
payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
amount DECIMAL(10, 2) NOT NULL CHECK (amount >= 0)
);

-- Chèn dữ liệu (8 điểm) Thêm dữ liệu vào 4 bảng đã tạo:
INSERT INTO Patients (patient_id, full_name, dob, gender, phone, address) VALUES
('P001', 'Nguyen Van An', '1995-03-15', 'Male', '0912345678', 'Hanoi, Vietnam'),
('P002', 'Tran Thi Binh', '1998-07-22', 'Female', '0923456789', 'Ho Chi Minh, Vietnam'),
('P003', 'Le Minh Chau', '2000-12-05', 'Other', '0934567890', 'Da Nang, Vietnam'),
('P004', 'Pham Hoang Duc', '1987-09-10', 'Male', '0945678901', 'Can Tho, Vietnam'),
('P005', 'Vu Thi Hoa', '1992-01-28', 'Female', '0956789012', 'Hai Phong, Vietnam');

INSERT INTO Doctors (doctor_id, full_name, specialization, years_of_experience, consultation_fee) VALUES
('D001', 'Nguyen Van Minh', 'Nội', 10, 500.00),
('D002', 'Tran Thi Lan', 'Ngoại', 15, 700.00),
('D003', 'Le Hoang Nam', 'Nhi', 8, 400.00),
('D004', 'Pham Quang Huy', 'Tim mạch', 20, 900.00),
('D005', 'Vu Thi Mai', 'Da liễu', 5, 350.00),
('D006', 'Nguyen Thanh Tung', 'Thần kinh', 12, 800.00),
('D007', 'Do Minh Khoa', 'Chấn thương', 7, 450.00),
('D008', 'Bui Ngoc Anh', 'Sản khoa', 18, 850.00);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(1, 'P001', 'D001', '2025-03-01 08:00:00', 'Completed'),
(2, 'P002', 'D002', '2025-03-01 09:30:00', 'Completed'),
(3, 'P003', 'D003', '2025-03-02 10:00:00', 'Scheduled'),
(4, 'P004', 'D004', '2025-03-02 14:00:00', 'Completed'),
(5, 'P005', 'D005', '2025-03-03 15:30:00', 'Cancelled');

INSERT INTO Payment (payment_id, appointment_id, payment_method, payment_date, amount) VALUES
(1, 1, 'Cash', '2025-03-01 08:45:00', 500.00),
(2, 2, 'Credit Card', '2025-03-01 10:00:00', 700.00),
(3, 4, 'Bank Transfer', '2025-03-02 15:00:00', 900.00),
(4, 7, 'Credit Card', '2025-03-04 11:00:00', 700.00),
(5, 9, 'Cash', '2025-03-05 14:00:00', 850.00);

-- 3. Cập nhật thông tin bệnh nhân. Viết câu lệnh thay đổi số điện thoại của bệnh nhân có patient_id = 'P003' thành "0999888777".
UPDATE Patients
SET phone = '0999888777'
WHERE patient_id = 'P003';

-- 4. Thay đổi trạng thái bác sĩ. Bác sĩ có mã D001 vừa được thăng chức, hãy cập nhật years_of_experience tăng thêm 1 và tăng consultation_fee lên 20%.
UPDATE Doctors
SET 
years_of_experience = years_of_experience + 1,
consultation_fee = consultation_fee + consultation_fee/100*20 
WHERE doctor_id = 'D001';

-- 5. Xóa dữ liệu có điều kiện. Viết câu lệnh xóa tất cả các bản ghi trong bảng Appointments có trạng thái là "Cancelled" và lịch khám trước ngày "2025-03-01".
DELETE FROM Appointments
WHERE status = 'Cancelled' AND appointment_date < '2025-03-01';

-- 6. Liệt kê danh sách các bác sĩ gồm: doctor_id, full_name, specialization có số năm kinh nghiệm (years_of_experience) trên 5 năm.
SELECT 
doctor_id,
full_name,
specialization
FROM Doctors WHERE years_of_experience > 5;

-- 7. Lấy thông tin patient_id, full_name, phone của những bệnh nhân có tên chứa từ  khóa "Nguyen".
SELECT 
patient_id,
full_name,
phone
FROM Patients WHERE full_name = "Nguyen%";

-- 8. Hiển thị danh sách tất cả các lịch hẹn gồm: appointment_id, appointment_date, status. Kết quả sắp xếp theo ngày khám (appointment_date) tăng dần.
SELECT
appointment_id,
appointment_date,
status
FROM Appointments ORDER BY appointment_date ASC;

-- 9. Lấy thông tin 3 bản ghi đầu tiên trong bảng Payments có phương thức thanh toán là 'Cash'
-- SELECT *
-- FROM Payments 
-- WHERE payment_method = 'Cash'
-- LIMIT 3;

-- 10. Hiển thị thông tin gồm mã bác sĩ (doctor_id) và tên bác sĩ (full_name) từ bảng Doctors, bỏ qua 1 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (LIMIT và OFFSET).
SELECT 
doctor_id,
full_name
FROM DOCTORS 
LIMIT 3 OFFSET 1;

-- 11. Hiển thị danh sách lịch hẹn gồm: appointment_id, patient_name (từ bảng Patients), doctor_name (từ bảng Doctors) và status. Chỉ lấy những lịch hẹn có trạng thái là 'Completed'.
SELECT 
a.appointment_id,
p.full_name AS patient_name,
d.full_name AS doctor_name,
a.status
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
HAVING a.status = 'Completed';

-- 12. Liệt kê tất cả các bác sĩ trong hệ thống gồm: doctor_id, full_name và appointment_id tương ứng. Kết quả phải bao gồm cả những bác sĩ chưa từng được đặt lịch khám nào.
SELECT 
d.doctor_id,
d.full_name,
a.appointment_id
FROM Doctors d
LEFT JOIN Appointments a ON  d.doctor_id = a.doctor_id;

-- 13. Tính tổng doanh thu (SUM(amount)) theo từng phương thức thanh toán (payment_method). Kết quả hiển thị 2 cột: payment_method và Total_Revenue.
SELECT
payment_method,
SUM(amount) AS Total_Revenue
FROM Payment
GROUP BY payment_method;

-- 14. Thống kê số lượng lịch hẹn của mỗi bác sĩ. Hiển thị doctor_id, full_name và Total_Appointments. Chỉ hiện những bác sĩ có từ 2 lịch hẹn trở lên.
SELECT 
d.doctor_id,
d.full_name,
COUNT(a.appointment_id) AS Total_Appointments
FROM Doctors d
JOIN Appointments a ON  d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.full_name
HAVING COUNT(a.appointment_id) >= 2;

-- 15. Lấy thông tin chi tiết các bác sĩ (doctor_id, full_name, consultation_fee) có phí khám cao hơn phí khám trung bình của tất cả các bác sĩ.
SELECT
    d.doctor_id,
    d.full_name
FROM Doctors d
GROUP BY d.doctor_id, d.full_name
ORDER BY consultation_fee DESC
LIMIT 1;

-- 16. Hiển thị patient_id và full_name của những bệnh nhân đã từng khám tại chuyên khoa 'Cardiology' (Tim mạch).
-- SELECT
--     p.patient_id,
--     p.full_name
-- FROM
-- (

-- ) t
-- GROUP BY p.patient_id, p.full_name;

