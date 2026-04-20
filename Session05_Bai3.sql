/*

	Phần dữ liệu đầu vào của 'min_trust_score' sẽ là số nguyên, ta dùng if/else để 
    kiểm soát phần dữ liệu trước khi gửi lên sever 
    if( min_trust_score =< 0){
		min_trust_score = 0;
	}
    Sau đó, ta thê những điều kiện để lọc dữ liệu thuận lời cho việc ship hàng của 
    tài xế, cần qua 3 điều kiện. Trạng thái đang sẵn sàng, điểm uy tín trên 80 và 
    khoảng cách với đơn hàng gần nhất

*/

SELECT *
FROM Drivers 
WHERE status_driver = 'AVAILABLE'
AND trust_score > 80
ORDER BY distance_km DESC
LIMIT 1;