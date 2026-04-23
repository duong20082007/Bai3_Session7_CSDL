-- Cơ chế của EXISTS:
-- Khi Database Engine kiểm tra bảng Payments cho học viên X, 
-- ngay khi nó tìm thấy dòng đầu tiên thỏa mãn điều kiện thanh toán năm 2024, 
-- nó lập tức dừng lại, trả về kết quả TRUE và chuyển sang học viên tiếp theo
-- Nó không cần quét hết bảng Payments, không cần tạo danh sách tạm trong bộ nhớ

-- code :
select s.email
from students s
left join payments p 
on s.id = p.student_id
and p.payment_date between '2024-01-01' and '2024-12-31'
where p.id is null;