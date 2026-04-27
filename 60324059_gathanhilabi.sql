-- =====================================================
-- DATABASE PERPUSTAKAAN LENGKAP
-- =====================================================

CREATE DATABASE perpustakaan_db;
USE perpustakaan_db;

-- =====================================================
-- 1. TABEL KATEGORI BUKU
-- =====================================================

CREATE TABLE kategori_buku (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL,
    deskripsi TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 2. TABEL PENERBIT
-- =====================================================

CREATE TABLE penerbit (
    id_penerbit INT AUTO_INCREMENT PRIMARY KEY,
    nama_penerbit VARCHAR(100) NOT NULL,
    alamat TEXT,
    telepon VARCHAR(20),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 3. TABEL RAK
-- =====================================================

CREATE TABLE rak (
    id_rak INT AUTO_INCREMENT PRIMARY KEY,
    kode_rak VARCHAR(20) NOT NULL,
    lokasi VARCHAR(100),
    kapasitas INT,
    is_deleted BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 4. TABEL BUKU
-- =====================================================

CREATE TABLE buku (
    id_buku INT AUTO_INCREMENT PRIMARY KEY,
    kode_buku VARCHAR(20) NOT NULL UNIQUE,
    judul VARCHAR(200) NOT NULL,
    id_kategori INT,
    pengarang VARCHAR(100),
    id_penerbit INT,
    id_rak INT,
    tahun_terbit INT,
    isbn VARCHAR(30),
    harga DECIMAL(10,2),
    stok INT DEFAULT 0,
    deskripsi TEXT,
    is_deleted BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (id_kategori) REFERENCES kategori_buku(id_kategori),
    FOREIGN KEY (id_penerbit) REFERENCES penerbit(id_penerbit),
    FOREIGN KEY (id_rak) REFERENCES rak(id_rak)
);

-- =====================================================
-- 5. TABEL ANGGOTA
-- =====================================================

CREATE TABLE anggota (
    id_anggota INT AUTO_INCREMENT PRIMARY KEY,
    kode_anggota VARCHAR(20) NOT NULL UNIQUE,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telepon VARCHAR(20),
    alamat TEXT,
    tanggal_lahir DATE,
    jenis_kelamin ENUM('L','P'),
    pekerjaan VARCHAR(100),
    tanggal_daftar DATE,
    status ENUM('aktif','nonaktif') DEFAULT 'aktif',
    is_deleted BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 6. TABEL TRANSAKSI
-- =====================================================

CREATE TABLE transaksi (
    id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
    id_buku INT,
    id_anggota INT,
    tanggal_pinjam DATE,
    tanggal_kembali DATE,
    tanggal_harus_kembali DATE,
    status ENUM('dipinjam','kembali','terlambat'),
    denda DECIMAL(10,2) DEFAULT 0,
    is_deleted BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_buku) REFERENCES buku(id_buku),
    FOREIGN KEY (id_anggota) REFERENCES anggota(id_anggota)
);




-- =====================================================
-- INSERT DATA KATEGORI BUKU
-- =====================================================

INSERT INTO kategori_buku (nama_kategori, deskripsi) VALUES
('Programming', 'Buku tentang pemrograman'),
('Database', 'Buku basis data'),
('Networking', 'Buku jaringan komputer'),
('Web Design', 'Buku desain website'),
('Cyber Security', 'Buku keamanan sistem');

-- =====================================================
-- INSERT DATA PENERBIT
-- =====================================================

INSERT INTO penerbit (nama_penerbit, alamat, telepon, email) VALUES
('Andi Publisher', 'Yogyakarta', '0811111111', 'andi@mail.com'),
('Informatika', 'Bandung', '0822222222', 'info@mail.com'),
('Gramedia', 'Jakarta', '0833333333', 'gramedia@mail.com'),
('Erlangga', 'Jakarta', '0844444444', 'erlangga@mail.com'),
('Graha Ilmu', 'Yogyakarta', '0855555555', 'graha@mail.com');

-- =====================================================
-- INSERT DATA RAK
-- =====================================================

INSERT INTO rak (kode_rak, lokasi, kapasitas) VALUES
('A1','Lantai 1',50),
('A2','Lantai 1',50),
('B1','Lantai 2',40),
('B2','Lantai 2',40),
('C1','Lantai 3',30);

-- =====================================================
-- INSERT DATA BUKU (15 DATA)
-- =====================================================

INSERT INTO buku
(kode_buku, judul, id_kategori, pengarang, id_penerbit, id_rak, tahun_terbit, isbn, harga, stok, deskripsi)
VALUES

('BK001','Dasar PHP',1,'Budi',1,1,2023,'111',75000,10,'Belajar PHP dasar'),
('BK002','Laravel Expert',1,'Andi',2,1,2024,'112',95000,8,'Framework Laravel'),
('BK003','JavaScript Modern',1,'Raka',3,1,2022,'113',88000,6,'JS modern'),

('BK004','MySQL Lengkap',2,'Deni',2,2,2023,'114',99000,7,'Database MySQL'),
('BK005','PostgreSQL Dasar',2,'Sinta',5,2,2024,'115',92000,5,'PostgreSQL'),
('BK006','Database Design',2,'Yoga',4,2,2021,'116',87000,4,'Desain database'),

('BK007','Cisco Dasar',3,'Fajar',4,3,2022,'117',101000,7,'Cisco networking'),
('BK008','TCP IP Lengkap',3,'Roni',3,3,2023,'118',97000,8,'TCP IP'),
('BK009','Mikrotik Pemula',3,'Ardi',1,3,2024,'119',105000,5,'Router mikrotik'),

('BK010','HTML CSS Modern',4,'Nina',1,4,2024,'120',76000,10,'Frontend web'),
('BK011','UI UX Web',4,'Putri',2,4,2023,'121',86000,6,'UI UX'),
('BK012','Bootstrap Cepat',4,'Lina',3,4,2022,'122',79000,9,'Bootstrap'),

('BK013','Ethical Hacking',5,'Asep',5,5,2024,'123',120000,3,'Hacking etis'),
('BK014','Cyber Security Basic',5,'Dito',4,5,2023,'124',118000,4,'Keamanan dasar'),
('BK015','Linux Security',5,'Rian',2,5,2022,'125',125000,2,'Linux server');

-- =====================================================
-- INSERT DATA ANGGOTA
-- =====================================================

INSERT INTO anggota
(kode_anggota,nama,email,telepon,alamat,tanggal_lahir,jenis_kelamin,pekerjaan,tanggal_daftar,status)
VALUES
('AG001','Haidar Ali','haidar@mail.com','08123','Batang','2003-03-03','L','Mahasiswa','2026-04-01','aktif'),
('AG002','Sinta Dewi','sinta@mail.com','08124','Pekalongan','2002-08-10','P','Mahasiswa','2026-04-02','aktif'),
('AG003','Raka Pratama','raka@mail.com','08125','Semarang','2001-05-11','L','Karyawan','2026-04-03','aktif');

-- =====================================================
-- INSERT DATA TRANSAKSI
-- =====================================================

INSERT INTO transaksi
(id_buku,id_anggota,tanggal_pinjam,tanggal_kembali,tanggal_harus_kembali,status,denda)
VALUES
(1,1,'2026-04-10',NULL,'2026-04-17','dipinjam',0),
(5,2,'2026-04-01','2026-04-08','2026-04-07','terlambat',5000),
(10,3,'2026-04-05','2026-04-09','2026-04-12','kembali',0);



DESCRIBE kategori_buku;
DESCRIBE penerbit;
DESCRIBE rak;
DESCRIBE buku;
DESCRIBE anggota;


SELECT * FROM kategori_buku;
SELECT * FROM penerbit;
SELECT * FROM rak;
SELECT * FROM buku;
SELECT * FROM anggota;


-- 1. JOIN Buku + Kategori + Penerbit
SELECT b.kode_buku, b.judul, k.nama_kategori, p.nama_penerbit
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit p ON b.id_penerbit = p.id_penerbit;

-- 2. Jumlah Buku per Kategori
SELECT k.nama_kategori, COUNT(*) AS jumlah_buku
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
GROUP BY k.nama_kategori;

-- 3. Jumlah Buku per Penerbit
SELECT p.nama_penerbit, COUNT(*) AS jumlah_buku
FROM buku b
JOIN penerbit p ON b.id_penerbit = p.id_penerbit
GROUP BY p.nama_penerbit;

-- 4. Detail Lengkap Buku
SELECT 
b.kode_buku,
b.judul,
b.pengarang,
k.nama_kategori,
p.nama_penerbit,
r.kode_rak,
b.harga,
b.stok
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit p ON b.id_penerbit = p.id_penerbit
JOIN rak r ON b.id_rak = r.id_rak;



-- Store Procedure
DELIMITER $$

CREATE PROCEDURE tampil_semua_buku()
BEGIN
    SELECT * FROM buku WHERE is_deleted = FALSE;
END $$

DELIMITER ;


-- soft delete
UPDATE buku
SET is_deleted = TRUE
WHERE id_buku = 3;