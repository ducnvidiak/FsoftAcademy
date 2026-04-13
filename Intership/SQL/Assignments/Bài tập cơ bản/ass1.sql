-- CREATE DATABASE ass1;

DROP TABLE BANHANG;
DROP TABLE SANPHAM;
DROP TABLE LOAISP;
DROP TABLE NHANVIEN;

CREATE TABLE NHANVIEN(
    MaNV		VARCHAR(255) PRIMARY KEY,

    HoTenNV		NVARCHAR(50),
    GioiTinh	NVARCHAR(10),
    QueQuan		NVARCHAR(50),
    Tuoi		INT
);

CREATE TABLE LOAISP(
    MaLoaiSP	VARCHAR(255) PRIMARY KEY,

    TenLoaiSP	NVARCHAR(50)
);

CREATE TABLE SANPHAM(
    MaSP		VARCHAR(255) PRIMARY KEY,

    TenSP		NVARCHAR(50),
    MaLoaiSP	VARCHAR(255),
    GiaBan		DECIMAL(10,2),
    CONSTRAINT	FK_LOAISP FOREIGN KEY (MaLoaiSP) REFERENCES LOAISP(MaLoaiSP)
);

CREATE TABLE BANHANG(
    SoLuongDaBan	INT DEFAULT 0,
    MaNV			VARCHAR(255),
    MaSP			VARCHAR(255),

	PRIMARY KEY (MaNV, MaSP),
    CONSTRAINT FK_SANPHAM  FOREIGN KEY (MaSP) REFERENCES SANPHAM(MaSP),
    CONSTRAINT FK_NHANVIEN FOREIGN KEY (MaNV) REFERENCES NHANVIEN(MaNV)
);

-- 1. Thêm 1 nhân viên có MãNV là 'NV01', Tên là Nguyễn Chí Phèo, Nam, Quê ở Quảng Trị, 18 tuổi
INSERT INTO NHANVIEN(MaNV, HoTenNV, GioiTinh, QueQuan, Tuoi) 
    VALUES ('NV01', N'Nguyễn Chí Phèo', N'Nam', N'Quảng Trị', 18);

-- 2. Xóa những nhân viên nữ quê ở Kon Tum
DELETE FROM NHANVIEN 
    WHERE QueQuan = N'Kon Tum' AND GioiTinh = N'Nữ';

-- 3. Tăng giá bán lên gấp đôi cho những sản phẩm có mã loại sản phẩm là 'Type001'
UPDATE SP SET GiaBan = GiaBan * 2 FROM SANPHAM AS SP 
	WHERE MaLoaiSP = 'Type001';

-- 4. Hãy liệt kê thông tin toàn bộ nhân viên trong công ty
SELECT * FROM NHANVIEN;

-- 5. Hãy liệt kê toàn bộ thông tin của nhân viên từ 23 tuổi trở lên và có quê quán ở Bình Định
SELECT * FROM NHANVIEN 
    WHERE Tuoi >= 23 AND QueQuan = N'Bình Định';

-- 6. Hãy liệt kê Mã sản phẩm của những sản phẩm đã từng được bán
-- note: mặc định là các sản phẩm chưa bán thì không có trong bảng bán hàng
SELECT SP.MaSP FROM SANPHAM AS SP    
    INNER JOIN BANHANG AS BH ON SP.MaSP = BH.MaSP 
	GROUP BY BH.MaSP 
	HAVING SUM(BH.SoLuongDaBan) > 0;

-- 7. Hãy liệt kê những nhân viên có họ là Nguyễn
SELECT * FROM NHANVIEN 
    WHERE HoTenNV LIKE N'Nguyễn%';

-- 8. Hãy liệt kê những nhân viên có tên là Hoa
SELECT * FROM NHANVIEN 
    WHERE HoTenNV LIKE N'%Hoa';

-- 9. Hãy liệt kê những sản phẩm có tên bao gồm 12 ký tự
SELECT * FROM SANPHAM 
    WHERE LEN(TenSP) = 12;

-- 10. Hãy liệt kê những sản phẩm thuộc loại 'Mỹ phẩm'
SELECT SP.* FROM SANPHAM AS SP 
    INNER JOIN LOAISP AS LSP ON SP.MaLoaiSP = LSP.MaLoaiSP 
    WHERE LSP.TenLoaiSP = N'Mỹ phẩm';

-- 11. Hãy liệt kê những sản phẩm có giá bán dưới 20.000 hoặc chưa từng được bán lần nào
-- note: vì chưa từng được bán lần nào nên có thể sẽ không có tên trong bảng BANHANG
SELECT SP.* FROM SANPHAM AS SP 
    LEFT JOIN BANHANG AS BH ON SP.MaSP = BH.MaSP 
    WHERE BH.MaSP IS NULL OR SP.GiaBan < 20000
	GROUP BY BH.MaSP HAVING SUM(ISNULL(BH.SoLuongDaBan, 0)) = 0;

-- **TODO: Hard ** 12. Hãy liệt kê những nhưng viên chưa từng bán được sản phẩm nào và những nhân viên chỉ mới bán được sản phẩm Bột giặt OMO
SELECT NV.* FROM NHANVIEN AS NV
	LEFT JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV
	LEFT JOIN SANPHAM AS SP ON BH.MaSP = SP.MaSP
	WHERE BH.MaNV IS NULL OR BH.SoLuongDaBan = 0 -- OR SP.TenSP = N'Bột giặt OMO' 
		GROUP BY NV.MaNV 
			HAVING SUM(ISNULL(BH.SoLuongDaBan, 0)) = 0 OR 
				COUNT(DISTINCT(SP.MaSP)) = 1

-- 13. Hãy liệt kê mã nhân viên của những nhân viên có quê ở Gia Lai và chưa từng bán được sản phẩm nào
SELECT NV.MaNV FROM NHANVIEN AS NV 
    LEFT JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV 
    WHERE NV.QueQuan = N'Gia Lai' GROUP BY NV.MaNV HAVING SUM(ISNULL(BH.SoLuongDaBan, 0)) = 0;

-- 14. Hãy liệt kê MaSP, TênSP, Mã Loại SP, Giá Bán, Tên Loại SP của tất cả những sản phẩm đã có niêm yết giá bán
SELECT SP.MaSP, SP.TenSP, LSP.MaLoaiSP, SP.GiaBan, LSP.TenLoaiSP FROM SANPHAM AS SP 
    INNER JOIN LOAISP AS LSP ON SP.MaLoaiSP = LSP.MaLoaiSP 
    WHERE GiaBan IS NOT NULL;

-- 15. Hãy liệt kê MãNV, Họ tên NV, Giới Tính, Quê Quán của nhân viên và mã sản phẩm, tên sản phẩm, loại sản phẩm, 
-- tên loại sản phẩm, số lượng đã bán của tất cả các những nhân viên đã từng bán được hàng.

SELECT NV.MaNV, NV.HoTenNV, NV.GioiTinh, NV.QueQuan, SP.MaSP, SP.TenSP, LSP.MaLoaiSP, LSP.TenLoaiSP FROM NHANVIEN AS NV 
    INNER JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV 
    INNER JOIN SANPHAM AS SP ON BH.MaSP = SP.MaSP 
    INNER JOIN LOAISP AS LSP ON SP.MaLoaiSP = LSP.MaLoaiSP;

SELECT NV.*, SUM(BH.SoLuongDaBan) AS SoLuongDaBan FROM NHANVIEN AS NV 
    INNER JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV 
    WHERE BH.SoLuongDaBan > 0 GROUP BY NV.MaNV;

-- 16. Hãy liệt kê Mã Loại SP, Tên loại SP của những loại sản phẩm đã từng được bán
SELECT LSP.MaLoaiSP, LSP.TenLoaiSP FROM LOAISP AS LSP 
    INNER JOIN SANPHAM AS SP ON LSP.MaLoaiSP = SP.MaLoaiSP 
    INNER JOIN BANHANG AS BH ON SP.MaSP = BH.MaSP 
    WHERE BH.SoLuongDaBan > 0;

-- 17. Hãy liệt kê tên (họ + tên) của những nhân viên trong công ty (nếu có tên trùng nhau thì chỉ hiển thị tên đó 1 lần)
SELECT DISTINCT(HoTenNV) FROM NHANVIEN;

-- 18. Hãy liệt kê MaNV, TênNV, Quê Quán của tất cả nhân viên, nếu bạn nào chưa có quê quán thì mục quê quán sẽ hiển thị là 'Cõi trên xuống'
SELECT NV.MaNV, NV.HoTenNV, ISNULL(NV.QueQuan, N'Cõi trên xuống') AS "QueQuan" FROM NHANVIEN AS NV 
    WHERE NV.QueQuan IS NOT NULL;

-- 19. Hãy liệt kê 5 nhân viên có tuổi đời cao nhất trong công ty
SELECT TOP 5 * FROM NHANVIEN 
    ORDER BY Tuoi DESC;

-- 20. Hãy liệt kê những nhân viên có tuổi đời từ 25 đến 35 tuổi
SELECT * FROM NHANVIEN 
    WHERE Tuoi BETWEEN 25 AND 35;



-- Thêm dữ liệu ảo
INSERT INTO NHANVIEN(MaNV, HoTenNV, GioiTinh, QueQuan, Tuoi) 
    VALUES 
		('NV02', N'Nguyễn Thiên An', N'Nam', N'Quảng Trị', 18),
		('NV03', N'Nguyễn Anh Tuấn', N'Nam', N'Bình Định', 18),
		('NV04', N'Hồ Thị Hoa', N'Nữ', N'Bình Định', 17),
		('NV05', N'Nguyễn Quốc Nhân', N'Nam', N'Gia Lai', 18),
		('NV06', N'Hoàng Phong Ba', N'Nam', N'Bình Định', 23),
		('NV07', N'Hoàng Thanh Hoa', N'Nữ', N'Kon Tum', 18),
		('NV08', N'Nguyễn Nguyên Chí', N'Nam', N'Gia Lai', 18),
		('NV09', N'Nguyễn Gia Bảo', N'Nam', N'Quảng Trị', 18),
		('NV10', N'Lê Thiên Ân', N'Nữ', N'Kon Tum', 18),
		('NV11', N'Nguyễn Anh Khoa', N'Nam', N'Gia Lai', 18),
		('NV12', N'Lê Văn Toàn', N'Nam', N'Gia Lai', 18),
		('NV13', N'Lê Bát Bảo', N'Nam', N'Quảng Trị', 18),
		('NV14', N'Trần Công Anh', N'Nam', N'Gia Lai', 18),
		('NV15', N'Lê Nguyệt Hoa', N'Nữ', N'Kon Tum', 18),
		('NV16', N'Trần Bảo Khánh', N'Nữ', N'Gia Lai', 18),
		('NV17', N'Nguyễn Văn Phong', N'Nam', N'Bình Định', 45),
		('NV18', N'Trần Bình An', N'Nữ', N'Kon Tum', 18),
		('NV19', N'Nguyễn Ánh Hoa', N'Nữ', N'Kon Tum', 18),
		('NV20', N'Trần Văn An', N'Nam', N'Quảng Trị', 18),
		('NV21', N'Lê Bảo Bình', N'Nam', N'Bình Định', 25),
		('NV22', N'Chu Chỉ Nhược', N'Nữ', N'Quảng Trị', 18);


INSERT INTO LOAISP (MaLoaiSP, TenLoaiSP)
	VALUES 
		('', N''),
		('', N''),
		('', N''),
		('', N''),
		('', N''),
		('', N''),
		('', N'');


INSERT INTO SANPHAM (MaSP, TenSP, MaLoaiSP, GiaBan)
	VALUES
		('SP01', N'Bột giặt OMO', '', 18.2),
		('SP02', N'', '', 18.2),
		('SP03', N'', '', 18.2),
		('SP04', N'', '', 18.2),
		('SP05', N'', '', 18.2),
		('SP06', N'', '', 18.2),
		('SP07', N'', '', 18.2),
		('SP08', N'', '', 18.2),
		('SP09', N'', '', 18.2),
		('SP10', N'', '', 18.2);


INSERT INTO BANHANG (MaNV, MaSP, SoLuongDaBan)
	VALUES 
		('', '', 2),
		('', '', 2),
		('', '', 2),
		('', '', 2),
		('', '', 2),
		('', '', 2),
		('', '', 2),
		('', '', 2),
		('', '', 2);
		
		