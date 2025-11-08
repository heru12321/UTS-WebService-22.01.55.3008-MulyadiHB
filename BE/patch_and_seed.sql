-- SQL Patch: add username and password to anggota, plus sample seeds
ALTER TABLE anggota
ADD COLUMN IF NOT EXISTS username VARCHAR(50) UNIQUE,
ADD COLUMN IF NOT EXISTS password VARCHAR(255);

-- Default password rules (for initial seeding):
-- staf default password: before-@ part of email (e.g. admin@mul.id -> admin)
-- anggota default password: 'mul' + kode_anggota  (e.g. kode_anggota=AGT0023 -> mulAGT0023)

-- Sample staf
INSERT INTO staf (nama, email, password, peran) VALUES
('Admin Utama', 'admin@mul.id', 'admin', 'admin'),
('Pustakawan Satu', 'pustakawan@mul.id', 'pustakawan', 'pustakawan');

-- Sample kategori, penulis, penerbit, buku, anggota
INSERT INTO kategori (nama, deskripsi) VALUES ('Fiksi', 'Novel & cerita'), ('Teknologi', 'Buku IT');
INSERT INTO penulis (nama, email, biografi) VALUES ('Pramudya', 'p@mul.id', 'Penulis terkenal.');
INSERT INTO penerbit (nama, alamat, telepon) VALUES ('Penerbit Mul', 'Jl. Contoh 1', '021-123456');
INSERT INTO buku (judul, isbn, kategori_id, penulis_id, penerbit_id, tahun_terbit, jumlah, jumlah_tersedia) VALUES
('Belajar PHP', '978-1', 2, 1, 1, 2020, 3, 3),
('Cerita Nusantara', '978-2', 1, 1, 1, 2015, 2, 2);

-- Sample anggota with default username/password (password in plain text for now)
INSERT INTO anggota (kode_anggota, nama, email, telepon, alamat, tanggal_bergabung, status, username, password)
VALUES ('AGT0023','Budi','budi@mul.id','08123456789','Jl. Anggota 1','2025-11-08','aktif','AGT0023','mulAGT0023'),
       ('AGT0025','Siti','siti@mul.id','08129876543','Jl. Anggota 2','2025-11-08','aktif','AGT0025','mulAGT0025');
