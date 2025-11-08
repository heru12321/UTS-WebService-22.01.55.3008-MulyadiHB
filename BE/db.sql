-- 1. Kategori
CREATE TABLE kategori (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    deskripsi TEXT
);

-- 2. Penulis  
CREATE TABLE penulis (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    biografi TEXT
);

-- 3. Penerbit
CREATE TABLE penerbit (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    alamat TEXT,
    telepon VARCHAR(20)
);

-- 4. Buku
CREATE TABLE buku (
    id INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(255) NOT NULL,
    isbn VARCHAR(20),
    kategori_id INT,
    penulis_id INT,
    penerbit_id INT,
    tahun_terbit INT,
    jumlah INT DEFAULT 1,
    jumlah_tersedia INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (kategori_id) REFERENCES kategori(id),
    FOREIGN KEY (penulis_id) REFERENCES penulis(id),
    FOREIGN KEY (penerbit_id) REFERENCES penerbit(id)
);

-- 5. Anggota
CREATE TABLE anggota (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode_anggota VARCHAR(20) UNIQUE NOT NULL,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telepon VARCHAR(20),
    alamat TEXT,
    tanggal_bergabung DATE,
    status ENUM('aktif', 'nonaktif') DEFAULT 'aktif'
);

-- 6. Staf
CREATE TABLE staf (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    peran ENUM('admin', 'pustakawan') DEFAULT 'pustakawan',
    dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 7. Peminjaman
CREATE TABLE peminjaman (
    id INT AUTO_INCREMENT PRIMARY KEY,
    anggota_id INT,
    buku_id INT,
    staf_id INT,
    tanggal_pinjam DATE NOT NULL,
    tanggal_jatuh_tempo DATE NOT NULL,
    tanggal_kembali DATE NULL,
    status ENUM('dipinjam', 'dikembalikan', 'terlambat') DEFAULT 'dipinjam',
    FOREIGN KEY (anggota_id) REFERENCES anggota(id),
    FOREIGN KEY (buku_id) REFERENCES buku(id),
    FOREIGN KEY (staf_id) REFERENCES staf(id)
);

-- 8. Pengembalian
CREATE TABLE pengembalian (
    id INT AUTO_INCREMENT PRIMARY KEY,
    peminjaman_id INT,
    tanggal_kembali DATE NOT NULL,
    staf_id INT,
    kondisi ENUM('baik', 'rusak', 'hilang') DEFAULT 'baik',
    catatan TEXT,
    FOREIGN KEY (peminjaman_id) REFERENCES peminjaman(id),
    FOREIGN KEY (staf_id) REFERENCES staf(id)
);

-- 9. Denda
CREATE TABLE denda (
    id INT AUTO_INCREMENT PRIMARY KEY,
    peminjaman_id INT,
    anggota_id INT,
    jumlah DECIMAL(10,2) NOT NULL,
    alasan VARCHAR(255),
    tanggal_bayar DATE NULL,
    status ENUM('belum_bayar', 'lunas') DEFAULT 'belum_bayar',
    FOREIGN KEY (peminjaman_id) REFERENCES peminjaman(id),
    FOREIGN KEY (anggota_id) REFERENCES anggota(id)
);

-- 10. Ulasan Buku
CREATE TABLE ulasan_buku (
    id INT AUTO_INCREMENT PRIMARY KEY,
    buku_id INT,
    anggota_id INT,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    teks_ulasan TEXT,
    tanggal_ulas TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (buku_id) REFERENCES buku(id),
    FOREIGN KEY (anggota_id) REFERENCES anggota(id)
);

-- Sample data untuk kategori
INSERT INTO kategori (nama, deskripsi) VALUES 
('Fiksi', 'Buku-buku fiksi dan novel'),
('Sains', 'Buku ilmu pengetahuan dan sains'),
('Teknologi', 'Buku programming dan teknologi'),
('Sejarah', 'Buku sejarah dan biografi'),
('Pendidikan', 'Buku pelajaran dan pendidikan');

-- Sample data untuk penulis
INSERT INTO penulis (nama, email) VALUES 
('Andrea Hirata', 'andrea@example.com'),
('Tere Liye', 'tereliye@example.com'),
('Raditya Dika', 'radit@example.com'),
('Pramoedya Ananta Toer', 'pram@example.com'),
('Dee Lestari', 'dee@example.com');

-- Sample data untuk penerbit
INSERT INTO penerbit (nama, alamat, telepon) VALUES 
('Penerbit Gramedia', 'Jakarta', '021-1234567'),
('Mizan Publishing', 'Bandung', '022-7654321'),
('Bentang Pustaka', 'Yogyakarta', '0274-112233'),
('Kepustakaan Populer Gramedia', 'Jakarta', '021-445566'),
('Grasindo', 'Jakarta', '021-778899');

-- Sample data untuk buku
INSERT INTO buku (judul, isbn, kategori_id, penulis_id, penerbit_id, tahun_terbit, jumlah, jumlah_tersedia) VALUES
('Laskar Pelangi', '978-979-3062-79-2', 1, 1, 1, 2005, 10, 8),
('Sang Pemimpi', '978-979-3062-89-1', 1, 1, 1, 2006, 8, 6),
('Hafalan Shalat Delisa', '978-979-3062-92-1', 1, 2, 2, 2005, 5, 3),
('Bumi', '978-602-424-694-5', 1, 2, 3, 2014, 7, 5),
('Kambing Jantan', '978-979-780-807-1', 1, 3, 4, 2005, 6, 4),
('Bumi Manusia', '978-979-8659-40-6', 4, 4, 5, 1980, 4, 2);

-- Sample data untuk anggota
INSERT INTO anggota (kode_anggota, nama, email, telepon, alamat, tanggal_bergabung) VALUES
('AGT001', 'Budi Santoso', 'budi@email.com', '081234567890', 'Jl. Merdeka No. 123, Jakarta', '2024-01-15'),
('AGT002', 'Sari Indah', 'sari@email.com', '081298765432', 'Jl. Sudirman No. 45, Bandung', '2024-02-20'),
('AGT003', 'Ahmad Wijaya', 'ahmad@email.com', '081311223344', 'Jl. Thamrin No. 67, Surabaya', '2024-03-10');

-- Sample data untuk staf
INSERT INTO staf (nama, email, password, peran) VALUES
('Admin Utama', 'admin@perpustakaan.com', '$2y$10$exampleHash', 'admin'),
('Pustakawan 1', 'pustakawan1@perpustakaan.com', '$2y$10$exampleHash', 'pustakawan'),
('Pustakawan 2', 'pustakawan2@perpustakaan.com', '$2y$10$exampleHash', 'pustakawan');