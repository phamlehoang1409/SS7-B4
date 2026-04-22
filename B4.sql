use session7;
/*
Vì điều kiện WHERE chỉ lọc ra những dòng có giá trị TRUE, nên khi tập dữ liệu trong subquery chứa NULL
toàn bộ câu truy vấn sẽ trả về rỗng,bất kể các id khác có khớp hay không

mệnh đề cần thêm :
WHERE course_id IS NOT NULL
*/
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL
);