SELECT 
    hotel_id,
    COUNT(*) AS total_completed_bookings,
    AVG(total_price) AS average_revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED' -- Lọc sớm: Loại bỏ đơn rác ngay từ đầu
GROUP BY 
    hotel_id
HAVING 
    COUNT(*) >= 50 -- Điều kiện 1: Ít nhất 50 đơn thành công
    AND AVG(total_price) > 3000000; -- Điều kiện 2: Doanh thu trung bình > 3 triệu