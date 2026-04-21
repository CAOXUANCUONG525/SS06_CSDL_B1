-- Phân tích lỗi: Dưới góc độ kiến trúc Execution Order (Thứ tự thực thi), giải thích vì sao đoạn code trên bị Database Engine từ chối.
-- => Vì mệnh đề where chạy trước group by,trong khi đó sum là hàm tổng hợp chỉ có giá trị khi dữ liệu đc nhóm bởi group by,khiến database không thể hiểu và báo lỗi

-- Cách viết đúng: đặt sum ở having
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;