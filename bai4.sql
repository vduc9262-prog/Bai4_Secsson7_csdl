create database bai4;
use bai4;

-- Khám nghiệm tử thi:
-- NOT IN thực chất là một chuỗi các phép so sánh <> kết hợp với toán tử AND
-- Giải pháp kiến trúc: 
-- Thêm điều kiện loại trừ NULL ngay trong Subquery

select * from courses 
where id not in (
	select course_id
    from enrollments 
    where course_id is not null 
);