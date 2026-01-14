use hospital_db;
-- Tạo bảng dim_date
CREATE TABLE IF NOT EXISTS dim_date (
    idDate DATE PRIMARY KEY,
    day INT,
    month INT,
    quarter INT,
    year INT
);

-- Sau đó, chạy thủ tục để điền dữ liệu vào dim_date
-- (Đoạn code thủ tục bạn đã cung cấp ở trên)
DELIMITER //
CREATE PROCEDURE Dates (startDate DATE, endDate DATE)
BEGIN
    WHILE startDate <= endDate DO
        INSERT INTO dim_date (idDate, day, month, quarter, year)
        VALUES (startDate, DAY(startDate), MONTH(startDate), QUARTER(startDate), YEAR(startDate));
        SET startDate = DATE_ADD(startDate, INTERVAL 1 DAY);
    END WHILE;
END //
DELIMITER ;

-- Gọi thủ tục để điền dữ liệu (ví dụ từ 2019-01-01 đến 2025-12-31 để có đủ dữ liệu cho tương lai)
CALL Dates('2016-01-01', '2019-12-31');


-- Xóa khóa chính cũ để có thể thêm khóa ngoại mới nếu cần (hoặc nếu bạn muốn thay đổi PK)
-- Nếu bạn muốn giữ PK (ngay, gso_pcode) thì không cần DROP PRIMARY KEY.
-- Tuy nhiên, để ngay có thể tham chiếu đến dim_date.idDate, ngay phải là một phần của PK hoặc UNIQUE KEY.
-- Vì nó đã là một phần của PK, bạn có thể thêm FK trực tiếp.

ALTER TABLE air_quality_data
ADD CONSTRAINT fk_air_quality_date
FOREIGN KEY (ngay) REFERENCES dim_date(idDate);

SHOW CREATE TABLE lan_kham;

ALTER TABLE lan_kham
DROP FOREIGN KEY lan_kham_ibfk_2; 
-------------
ALTER TABLE lan_kham
ADD CONSTRAINT fk_lan_kham_dim_date
FOREIGN KEY (ngay_kham) REFERENCES dim_date(idDate);
-----------------

-- 1. Dim_Date 
CREATE VIEW view_dim_Date AS
SELECT
    idDate AS Date,
    year AS Year,
    month AS Month,
    day AS Day_of_Month, -- Đổi tên để tránh nhầm lẫn với Day_of_Week
    quarter AS Quarter,
    DAYNAME(idDate) AS Day_of_Week
FROM dim_date;


-- 2. Dim_Nhom_Tuoi
CREATE VIEW Dim_Nhom_Tuoi AS
SELECT DISTINCT
    nhom_tuoi AS Ma_Nhom_Tuoi,
    nhom_tuoi AS Khoang_Tuoi
FROM
    lan_kham
WHERE
    nhom_tuoi IS NOT NULL;
    
-- 3. Dim_Gioi_Tinh
CREATE VIEW Dim_Gioi_Tinh AS
SELECT DISTINCT
    gioi_tinh AS Ma_Gioi_Tinh,
    gioi_tinh AS Ten_Gioi_Tinh
FROM
    benh_nhan
WHERE
    gioi_tinh IS NOT NULL;


-- 4. Dim_Ma_Khu_Vuc
CREATE VIEW Dim_Ma_Khu_Vuc AS
SELECT DISTINCT
    CONCAT(vung, '-', tinh) AS Ma_Khu_Vuc,
    vung AS Ten_Vung
FROM
    benh_nhan
WHERE
    vung IS NOT NULL AND tinh IS NOT NULL;

-- 5. Dim_Nhom_Benh
CREATE VIEW Dim_Nhom_Benh AS
SELECT DISTINCT
    nhom_benh AS Ma_Nhom_Benh,
    nhom_benh AS Ten_Nhom_Benh
FROM
    benh
WHERE
    nhom_benh IS NOT NULL;


-- 6. Dim_PP_DT
CREATE VIEW Dim_PP_DT AS
SELECT DISTINCT
    phuong_phap_dieu_tri AS Ma_PP_DT,
    phuong_phap_dieu_tri AS Ten_PP_DT
FROM
    lan_kham
WHERE
    phuong_phap_dieu_tri IS NOT NULL;
    

-- 7. Dim_Doi_Tuong
CREATE VIEW Dim_Doi_Tuong AS
SELECT DISTINCT
    ten_doi_tuong AS Ma_Doi_Tuong,
    ten_doi_tuong AS Ten_Doi_Tuong
FROM
    lan_kham
WHERE
    ten_doi_tuong IS NOT NULL;
    

-- 8. Dim_Loai_Phong
CREATE VIEW Dim_Loai_Phong AS
SELECT DISTINCT
    loai_phong AS Ma_Loai_Phong,
    loai_phong AS Ten_Loai_Phong
FROM
    phong_kham
WHERE
    loai_phong IS NOT NULL;
    

-- 9. Fact_Air_Quality
CREATE VIEW Fact_Air_Quality AS
SELECT
    aq.ngay AS Date, aq.pm10 AS pm10, aq.pm25 AS pm25,
    aq.pm1  AS pm1, aq.so2 as so2, aq.no2 as no2,
    aq.co as co, aq.o3a as o3a, aq.o3mx as o3mx,
    aq.temp AS temp, aq.humi AS humi, aq.wisp AS wisp,
    aq.holiday AS Is_Holiday
FROM
    air_quality_data aq;
    

-- 10. Fact_Medical_Visit
CREATE VIEW Fact_Medical_Visit AS
SELECT
    lk.ma_lan_kham AS Ma_Lan_Kham, lk.ma_benh_nhan AS Ma_Benh_Nhan_ID,
    lk.ngay_kham AS Date_Kham, lk.tuoi AS Tuoi,
    lk.nhom_tuoi AS Ma_Nhom_Tuoi, bn.gioi_tinh AS Ma_Gioi_Tinh,
    CONCAT(bn.vung, '-', bn.tinh) AS Ma_Khu_Vuc,
    b.nhom_benh AS Ma_Nhom_Benh, -- Lấy nhom_benh từ bảng benh
    lk.phuong_phap_dieu_tri AS Ma_PP_DT, lk.ten_doi_tuong AS Ma_Doi_Tuong,
    pk.loai_phong AS Ma_Loai_Phong, lk.hoa_don AS Hoa_Don,
    lk.respi AS Respi,
    lk.pneumonia AS Pneumonia, lk.bronchitis AS Bronchitis, lk.asthma AS Asthma,
    lk.URD AS URD, lk.influenza AS Influenza, lk.dup AS DUP
FROM
    lan_kham lk
JOIN
    benh_nhan bn ON lk.ma_benh_nhan = bn.ma_benh_nhan
JOIN
    phong_kham pk ON lk.id_phong_kham = pk.ma_phong
JOIN
    benh b ON lk.ma_benh_chan_doan = b.ma_benh;

select * from Fact_Medical_Visit;
-------------------------
use hospital_db;
select * from benh_nhan;
select * from benh;
select * from nhan_vien;
select * from phong_kham;
select * from lan_kham;
select * from air_quality_data;

