CREATE DATABASE ass1;

CREATE TABLE NHANVIEN(
    MaNV INT PRIMARY KEY AUTO_INCREMENT,
    HoTenNV VARCHAR(50),
    GioiTinh VARCHAR(10),
    QueQuan VARCHAR(50),
    Tuoi INT
)
CREATE TABLE LOAISP(
    MaLoaiSP INT PRIMARY KEY AUTO_INCREMENT,
    TenLoaiSP VARCHAR(50)
)

CREATE TABLE SANPHAM(
    MaSP INT PRIMARY KEY AUTO_INCREMENT,
    TenSP VARCHAR(50),
    GiaBan DECIMAL(10,2),
    CONSTRAINT FK_LOAISP FOREIGN KEY (MaLoaiSP) REFERENCES LOAISP(MaLoaiSP)
)

CREATE TABLE BANHANG(
    SoLuongDaBan INT,
    CONSTRAINT FK_SANPHAM  FOREIGN KEY (MaSP) REFERENCES SANPHAM(MaSP),
    CONSTRAINT FK_NHANVIEN FOREIGN KEY (MaNV) REFERENCES NHANVIEN(MaNV)
)


-- Liệt kê mã loại sản phẩm và số lượng sản phẩm của từng loại sản phẩm
SELECT LSP.MaLoaiSP, SUM(BH.SoLuongDaBan) AS SoLuong FROM LOAISP AS LSP 
    INNER JOIN SANPHAM AS SP ON LSP.MaLoaiSP = SP.MaLoaiSP 
    INNER JOIN BANHANG AS BH ON SP.MaSP = BH.MaSP 
    WHERE BH.SoLuongDaBan > 0 GROUP BY LSP.MaLoaiSP;

-- Liệt kê mã nhân viên, họ tên nhân viên và mã sản phẩm của những sản phẩm mà nhân viên đó đã bán
SELECT NV.MaNV, NV.HoTenNV FROM NHANVIEN AS NV 
    INNER JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV 
    WHERE BH.SoLuongDaBan > 0;

-- Liệt kê mã nhân viên, họ tên nhân viên và mã sản phẩm của những sản phẩm mà nhân viên đó đã bán
-- (nếu nhân viên nào chưa bán được sản phầm nào thì vẫn liệt kê nhân viên đó ra)
SELECT NV.MaNV, NV.HoTenNV FROM NHANVIEN AS NV 
    LEFT JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV 
    WHERE BH.SoLuongDaBan > 0;

-- Liệt kê mã sản phẩm, tên sản phẩm, mã loại sản phẩm, tên loại sản phẩm của tất cả các sản phẩm hiện có
SELECT SP.MaSP, SP.TenSP, LSP.MaLoaiSP, LSP.TenLoaiSP FROM SANPHAM AS SP 
    INNER JOIN LOAISP AS LSP ON SP.MaLoaiSP = LSP.MaLoaiSP;


-- Liệt kê những nhân viên đã từng bán được ít nhất 10 sản phẩm
SELECT NV.* FROM NHANVIEN AS NV 
    INNER JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV 
    WHERE COUNT(DISTINCT(BH.MaSP)) >= 10;

-- Liệt kê các loại sản phẩm có ít nhất 20 sản phẩm, ngoại trừ loại sản phẩm: Kem dưỡng da
SELECT LSP.* FROM LOAISP AS LSP 
    INNER JOIN SANPHAM AS SP ON LSP.MaLoaiSP = SP.MaLoaiSP 
    WHERE COUNT(SP.TenSP) >= 20 AND LSP.TenLoaiSP != "Kem dụng da";

-- Liệt kê số lượng nhân viên phân loại theo giới tính, quê quán và tuổi (cùng giới tính, quê quán và tuổi thì cùng nhóm)


-- Liệt kê mã nhân viên, tên sản phẩm, loại sản phẩm của sản phẩm mà nhân viên đó đã bán cho mỗi một nhân viên
SELECT NV.MaNV, SP.TenSP, LSP.TenLoaiSP FROM NHANVIEN AS NV 
    INNER JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV 
    INNER JOIN SANPHAM AS SP ON BH.MaSP = SP.MaSP 
    INNER JOIN LOAISP AS LSP ON SP.MaLoaiSP = LSP.MaLoaiSP
    WHERE BH.SoLuongDaBan > 0;

-- Đếm số lượng nhân viên đã bán sản phẩm có mã sản phẩm là 'SP001'
SELECT COUNT(DISTINCT(BH.MaNV)) FROM BANHANG AS BH 
    WHERE BH.MaSP = "SP001" AND BH.SoLuongDaBan > 0;

-- Đếm số lượng nhân viên có quê ở Hà Tĩnh từng bán các sản phẩm thuộc loại sản phẩm có tên là 'Bột giặt'
SELECT COUNT(DISTINCT(BH.MaNV)) FROM NHANVIEN AS NV 
    INNER JOIN BANHANG AS BH ON NV.MaNV = BH.MaNV 
    INNER JOIN SANPHAM AS SP ON BH.MaSP = SP.MaSP 
    INNER JOIN LOAISP AS LSP ON SP.MaLoaiSP = LSP.MaLoaiSP 
    WHERE NV.QueQuan = "Hà Tĩnh" AND LSP.TenLoaiSP = "Bót giặt";
