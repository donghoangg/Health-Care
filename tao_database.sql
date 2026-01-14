CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

-- Table: benh_nhan (Patient)
CREATE TABLE IF NOT EXISTS benh_nhan (
    ma_benh_nhan INT PRIMARY KEY ,
    ten_benh_nhan VARCHAR(100) NOT NULL,
    gioi_tinh VARCHAR(10) NOT NULL,
    ngay_sinh DATE NOT NULL,
    xa_phuong VARCHAR(100),
    quan_huyen VARCHAR(100),
    tinh VARCHAR(100),
    so_dien_thoai VARCHAR(20),
    vung VARCHAR(100)
);

-- Table: benh (Disease)
CREATE TABLE IF NOT EXISTS benh (
    ma_benh VARCHAR(50)  PRIMARY KEY ,
    ten_benh VARCHAR(255) NOT NULL,
    nhom_benh VARCHAR(255) NOT NULL
);

-- Table: phong_kham (Examination Room)
CREATE TABLE IF NOT EXISTS phong_kham (
    ma_phong INT PRIMARY KEY ,
    ten_phong VARCHAR(100) NOT NULL,
    loai_phong VARCHAR(100) NOT NULL
);

-- Table: nhan_vien (Staff/Doctor)
CREATE TABLE IF NOT EXISTS nhan_vien (
    ma_nhan_vien INT PRIMARY KEY ,
    ten_nhan_vien VARCHAR(100) NOT NULL,
    ma_phong INT,
    FOREIGN KEY (ma_phong) REFERENCES phong_kham(ma_phong)
);

ALTER TABLE nhan_vien
DROP PRIMARY KEY,
ADD PRIMARY KEY (ma_nhan_vien, ma_phong);

CREATE TABLE IF NOT EXISTS air_quality_data (
    ngay DATE NOT NULL,
    gso_pcode INT NOT NULL,
    pm10 DOUBLE, pm25 DOUBLE, pm1 DOUBLE,
    so2 DOUBLE, no2 DOUBLE, co DOUBLE,
    o3a DOUBLE, o3mx DOUBLE, temp DOUBLE,
    humi DOUBLE, wisp DOUBLE, holiday INT,
    dow VARCHAR(20),
    PRIMARY KEY (ngay, gso_pcode) -- Khóa chính kết hợp
);

-- Table: lan_kham (Examination Visit)
CREATE TABLE IF NOT EXISTS lan_kham (
    ma_lan_kham INT PRIMARY KEY ,
    ma_tiep_nhan INT UNIQUE NOT NULL, 
    ma_benh_nhan INT NOT NULL,
    ngay_kham DATE NOT NULL,
    tuoi int, nhom_tuoi varchar(20),
    id_phong_kham INT, id_nhan_vien_kham INT,
    ma_benh_chan_doan VARCHAR(50), phuong_phap_dieu_tri VARCHAR(255),
    ten_doi_tuong VARCHAR(100), hoa_don DOUBLE, respi int, pneumonia int,
    bronchitis int, asthma int, URD int, influenza int, dup int,
    FOREIGN KEY (ma_benh_nhan) REFERENCES benh_nhan(ma_benh_nhan),
    FOREIGN KEY (ngay_kham) REFERENCES air_quality_data(ngay),
    FOREIGN KEY (id_phong_kham) REFERENCES phong_kham(ma_phong),
    FOREIGN KEY (id_nhan_vien_kham) REFERENCES nhan_vien(ma_nhan_vien),
    FOREIGN KEY (ma_benh_chan_doan) REFERENCES benh(ma_benh)
);

