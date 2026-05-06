-- ta có hai hướng như trong hướng dẫn thì so sánh 2 cách, cách 1 việc không sử dụng where để lọc trước thì sẽ gây ảnh hưởng đến hiệu suất không nhỏ
-- vì khi không sử dụng where để lọc trước thì khi sử dụng having ram và cpu sẽ phải sử lý tất cả các dữ liệu có trong DB điều đó gây mất thời gian và sẽ khiến quá trình lãng phí tài nguyên
-- vì thế cách 2 việc sử dụng where để lọc trước là một bước quan trọng để làm giảm bớt lượng dữ liệu mà ram và cpu phải xử lý điều đó giúp tiết kiệm tài nguyên và thời gian nên ta sẽ chọn cách 2


select hotel_id, avg(total_price) as 'tổng tiền đã thanh toán',count(booking_Count) as 'số lượt thuê thành công'
from bookings
where bookings_status = 'COMPLETED'
group by hotel_id
having avg(total_price)>3000000 and count(booking_count) >=50
