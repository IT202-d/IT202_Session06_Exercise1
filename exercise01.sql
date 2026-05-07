/*
FROM vs WHERE: lấy các đơn hàng có trạng thái COMPLETED.
GROUP BY: Gom nhóm các đơn hàng đó theo từng thành phố
HAVING: Tỉnh tổng doanh thu từng thành phố và chỉ giữ lại những nhóm có tổng lớn hơn 0.
SELECT: HIển thị tên thành phố và tổng doanh thu tương ứng lên biển đồ.

Nguyên nhân gây lỗi: 
WHERE được dùng để lọc dữ liệu ở cấp độ từng dòng trước khi nhóm lại. Tại thời điểm WHERE thực thi, hệ thống chưa tính
xong giá trị Sum của cả nhóm, nên nó không hiểu SUM(total_price) là gì để so sánh.
*/

-- đoạn code sửa lại cho đúng: 
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;