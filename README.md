# Phân tích về ảnh hưởng của không khí và hiệu suất của bệnh viện Nhi Hà Nội

## 1. Mô tả dự án
Đây là dự án được thực hiện nhằm đánh giá mức độ ảnh hưởng của không khí đến hiệu suất của bệnh viện Nhi Hà Nội. Các bước làm bao gồm thu thập dữ liệu, xử lý và trực quan hóa dữ liệu và thực hiện phân tích các insight quan trọng.

## 2. Sơ lược về hệ thống
<img width="3149" height="2464" alt="Datawarehouse" src="https://github.com/user-attachments/assets/f426b794-71df-45d9-9fcd-955b630554ed" />
## 3. Cấu trúc thư mục 

```
.
├── data                              # Thư mục chứa dữ liệu thu thập được
├── ETL/                              # Script để thực hiện chỉnh sửa và chuẩn hóa dữ liệu
├── dashboard.pbix/                   # File Power BI Dashboard
├── eda_comprehensive.ipynb           # Script để thực hiện khai phá dữ liệu                  
├── input_data.ipynb                  # Script để thực hiện import dữ liệu vào cơ sở dữ liệu
├── database.sql                      # Thực hiện xây cơ sở dữ liệu theo mô hình OLTP
├── datawarehouse.sql                 # Thực hiện xây kho dữ liệu theo mô hình OLAP
└── report.pdf                        # Báo cáo của dự án
```

## 4. Các bước thực hiện 
### 4.1 Thu thập dữ liệu 
Dữ liệu về y tế được thu thập từ cơ sở dữ liệu của bệnh viện Nhi Hà Nội trong khoảng thời gian từ năm 2016 -> 2019
Dữ liệu về chất lượng không khí được thu thập từ Trung tâm Quan trắc Tài nguyên và Môi trường thuộc Sở Tài Nguyên Môi Trường Hà Nội 

### 4.2 Khai phá dữ liệu 
Thực hiện khai phá dữ liệu theo trình tự các bước: Tổng quan -> Phân bố -> Đặc trung -> Tương quan -> Khunh hướng mùa vụ.
Từ việc khai phá dữ liệu, ta có thể phân nhóm dữ liệu để xây dựng các chiều khái niệm và lựa chọn được công cụ xử lý cho hệ thống

### 4.3 Xử lý và chuẩn hóa dữ liệu
Sử dụng python để thực hiện tách các bảng theo OLTP, Xử lý việc trùng lặp và xử lý việc thiếu dữ liệu
Sử dùng Power Query để thực hiện bổ sung các cột theo việc phân nhóm dữ liệu đã được làm trước đó

### 4.4 Xây dựng cơ sở dữ liệu và kho dữ liệu
Tiến hành xây dựng cơ sở dữ liệu để lưu trữ dữ liệu thô 
Xây dựng kho dữ liệu theo mô hình OLAP với các bảng Fact và Dimension được xác định trước đó
<img width="1837" height="802" alt="Screenshot 2026-01-18 163801" src="https://github.com/user-attachments/assets/d4d96c6e-602e-4ad7-af75-7279d685e060" />

### 4.5 Xây dựng doasboard
<img width="1043" height="592" alt="dash" src="https://github.com/user-attachments/assets/08bed82e-9215-409d-b54e-b18c26710112" />

<img width="1078" height="726" alt="dash2" src="https://github.com/user-attachments/assets/14044991-003a-45da-a6e8-a13173676dfd" />

<img width="1072" height="590" alt="dash3" src="https://github.com/user-attachments/assets/0c4d63cf-4d8c-4619-8dea-5cfca58b49b3" />

### 4.5 Kết luận 
Qua kết quả phân tích, ta rút được các kết luận như sau:
+ Chất lượng không khí của Hà Nội ảnh hưởng trực tiếp đến số ca khám và nhập viện tại bệnh viện Nhi Hà Nội
+ Ở những tháng cao điểm, nếu số ca khám vượt mức 900 ca trên 1 ngày sẽ dẫn đến hệ thống khám bệnh của bệnh viện bị quá tải

## License

Dự án này được phát triển cho mục đích học tập và nghiên cứu.
