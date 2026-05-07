-- Theo logic toán học trong sql 
-- Khi viết id not in (1,2,null) ,sql sẽ phân tách nó thành : id!=1 and id!=2 and id!=null
-- trong sql bất kỳ phép so sánh nào với null (như id!= null) đều trả về kq là unkow không xác định ,chứ k phải là true 
-- theo quy tắc của toán tử and : true and unknow là kết quả vẫn unknow 

-- Kết luận : Vì điều kiện ở mệnh đề where chỉ cho phép những dòng có kq true đi qua,nên khi gặp unknow  .sql lập tức lọa bỏ tất cả các dòng . Đó là lý do tại sao hệ thống trả về 0 kết quả dù thực tế có rất nhiều  khóa học chưa có ai đăng ký 

-- Dọn dẹp bảng cũ nếu đã tồn tại để tránh lỗi
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;

-- Tạo lại bảng Khóa học
CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(255)
);

-- Tạo lại bảng Đăng ký (Enrollments)
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NULL
);

-- Chèn dữ liệu mẫu bám sát hiện trường giả
INSERT INTO Courses (id, title) VALUES 
(1, 'SQL Basic'), 
(2, 'Java Web'), 
(3, 'Python Data');


INSERT INTO Enrollments (course_id) VALUES 
(1), 
(NULL);

-- Cách 1 : Vá mệnh đề where vào subquery (dùng cho not in )
SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);
-- Cách 2 Sử dụng NOT EXISTS (Giải pháp an toàn tuyệt đối - Khuyên dùng)

SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);
