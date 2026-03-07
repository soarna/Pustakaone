

CREATE DATABASE IF NOT EXISTS pustakaone_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pustakaone_db;

-- (g) Tabel users
CREATE TABLE IF NOT EXISTS users (
  id          VARCHAR(64)              PRIMARY KEY,
  name        VARCHAR(128)             NOT NULL,
  email       VARCHAR(128)             NOT NULL UNIQUE,
  password    VARCHAR(255)             NOT NULL,
  role        ENUM('user','librarian') NOT NULL DEFAULT 'user',
  staff_id    VARCHAR(64)              NULL,
  created_at  DATETIME                 NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME                 NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- (g) Tabel books
CREATE TABLE IF NOT EXISTS books (
  id              VARCHAR(64)  PRIMARY KEY,
  title           VARCHAR(255) NOT NULL,
  author          VARCHAR(128) NOT NULL,
  publisher       VARCHAR(128) NULL,
  year            SMALLINT     NULL,
  genre           VARCHAR(64)  NOT NULL DEFAULT 'Lainnya',
  isbn            VARCHAR(32)  NULL,
  description     TEXT         NULL,
  cover_url       TEXT         NULL,
  file_url        TEXT         NULL,
  download_count  INT          NOT NULL DEFAULT 0,
  added_by        VARCHAR(64)  NULL,
  created_at      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (added_by) REFERENCES users(id) ON DELETE SET NULL
);

-- (g) Tabel wishlist
CREATE TABLE IF NOT EXISTS wishlist (
  id        INT         AUTO_INCREMENT PRIMARY KEY,
  user_id   VARCHAR(64) NOT NULL,
  book_id   VARCHAR(64) NOT NULL,
  added_at  DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_user_book (user_id, book_id),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE
);

-- (g) Tabel log aktivitas
CREATE TABLE IF NOT EXISTS activity_logs (
  id          INT         AUTO_INCREMENT PRIMARY KEY,
  user_id     VARCHAR(64) NULL,
  action      VARCHAR(64) NOT NULL,
  table_name  VARCHAR(64) NOT NULL,
  record_id   VARCHAR(64) NULL,
  created_at  DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- (g) Seed: Data buku
INSERT IGNORE INTO books (id,title,author,publisher,year,genre,isbn,description,cover_url,file_url,added_by) VALUES
  ('book_001','Laskar Pelangi','Andrea Hirata','Bentang Pustaka',2005,'Sastra','978-979-1261-57-7',
   'Novel persahabatan anak Belitung penuh semangat.',
   'https://upload.wikimedia.org/wikipedia/en/5/5f/Laskar_Pelangi.jpg','','usr_admin_001'),
  ('book_002','Bumi Manusia','Pramoedya Ananta Toer','Hasta Mitra',1980,'Sastra','978-979-407-090-4',
   'Kisah Minke di era penjajahan Belanda.',
   'https://upload.wikimedia.org/wikipedia/en/0/0c/Bumi_manusia.jpg','','usr_admin_001'),
  ('book_003','Filosofi Teras','Henry Manampiring','Kompas',2018,'Non-Fiksi','978-602-412-405-3',
   'Panduan hidup Stoic untuk dunia yang tidak sempurna.',
   'https://images.gr-assets.com/books/1561254481l/46190686.jpg','','usr_admin_001'),
  ('book_004','Sapiens','Yuval Noah Harari','Alvabet',2014,'Sejarah','978-602-0875-13-6',
   'Riwayat singkat umat manusia dari zaman purba hingga kini.',
   'https://upload.wikimedia.org/wikipedia/en/0/06/%E2%80%99Sapiens_A_Brief_History_of_Humankind%E2%80%99.jpg','','usr_admin_001'),
  ('book_005','Clean Code','Robert C. Martin','Prentice Hall',2008,'Teknologi','978-0-13-235088-4',
   'Panduan menulis kode yang bersih dan terstruktur.',
   'https://m.media-amazon.com/images/I/51E2055ZGUL._SY342_.jpg',
   'https://ia904508.us.archive.org/35/items/clean-code-robert-c.-martin-book_202204/Clean%20Code%20-%20Robert%20C.%20Martin%20Book.pdf','usr_admin_001'),
  ('book_006','Atomic Habits','James Clear','Random House',2018,'Non-Fiksi','978-0-7352-1129-2',
   'Cara kecil membangun perubahan luar biasa.',
   'https://m.media-amazon.com/images/I/81wgcld4wxL._SY425_.jpg','','usr_admin_001'),
  ('book_007','Harry Potter dan Batu Bertuah','J.K. Rowling','Gramedia',1997,'Fiksi','978-979-22-3687-1',
   'Bocah yatim piatu yang ternyata penyihir terkenal.',
   'https://upload.wikimedia.org/wikipedia/en/6/6b/Harry_Potter_and_the_Philosopher%27s_Stone_Book_Cover.jpg','','usr_admin_001'),
  ('book_008','Introduction to Algorithms','Thomas H. Cormen','MIT Press',2009,'Teknologi','978-0-262-03384-8',
   'Referensi komprehensif algoritma dan struktur data.',
   'https://m.media-amazon.com/images/I/61Pgdn8Ys-L._SY425_.jpg','','usr_admin_001'),
  ('book_009','Negeri 5 Menara','Ahmad Fuadi','Gramedia',2009,'Sastra','978-979-22-4940-6',
   'Kisah santri yang bermimpi menggapai dunia.',
   'https://images-na.ssl-images-amazon.com/images/I/51MFdNT3pXL.jpg','','usr_admin_001'),
  ('book_010','The Psychology of Money','Morgan Housel','Harriman House',2020,'Non-Fiksi','978-0-857-19776-9',
   'Pelajaran tentang cara berpikir tentang uang.',
   'https://m.media-amazon.com/images/I/71g2ednj0JL._SY425_.jpg','','usr_admin_001'),
  ('book_011','Dilan 1990','Pidi Baiq','Pastel Books',2014,'Fiksi','978-602-8-87225-9',
   'Kisah cinta remaja di Bandung tahun 1990.',
   'https://images-na.ssl-images-amazon.com/images/I/81bsRFPorGL.jpg','','usr_admin_001'),
  ('book_012','Sejarah Peradaban Islam','Badri Yatim','Rajawali Pers',2014,'Sejarah','978-979-769-390-3',
   'Kajian perkembangan peradaban Islam dari masa Nabi.',
   'https://images-na.ssl-images-amazon.com/images/I/41Z7TNF6oWL.jpg','','usr_admin_001');

-- =============================================================
-- (e) STORED FUNCTIONS
-- =============================================================
DELIMITER $$

CREATE FUNCTION IF NOT EXISTS fn_format_role(p_role VARCHAR(20))
RETURNS VARCHAR(30) DETERMINISTIC
BEGIN
  IF p_role = 'librarian' THEN RETURN 'Pustakawan';
  ELSEIF p_role = 'user'  THEN RETURN 'Pengguna';
  ELSE RETURN 'Tidak Diketahui'; END IF;
END$$

-- (e) fn_book_status
CREATE FUNCTION IF NOT EXISTS fn_book_status(p_file_url TEXT)
RETURNS VARCHAR(20) DETERMINISTIC
BEGIN
  IF p_file_url IS NOT NULL AND p_file_url != '' THEN RETURN 'Tersedia';
  ELSE RETURN 'Tidak Ada'; END IF;
END$$

-- (e) fn_count_wishlist_user
CREATE FUNCTION IF NOT EXISTS fn_count_wishlist_user(p_user_id VARCHAR(64))
RETURNS INT READS SQL DATA
BEGIN
  DECLARE total INT DEFAULT 0;
  SELECT COUNT(*) INTO total FROM wishlist WHERE user_id = p_user_id;
  RETURN total;
END$$

-- (e) fn_total_downloads_genre
CREATE FUNCTION IF NOT EXISTS fn_total_downloads_genre(p_genre VARCHAR(64))
RETURNS INT READS SQL DATA
BEGIN
  DECLARE total INT DEFAULT 0;
  SELECT COALESCE(SUM(download_count), 0) INTO total FROM books WHERE genre = p_genre;
  RETURN total;
END$$

-- =============================================================
-- (e) STORED PROCEDURES
-- =============================================================

-- (e) sp_get_books_by_genre
CREATE PROCEDURE IF NOT EXISTS sp_get_books_by_genre(IN p_genre VARCHAR(64))
BEGIN
  SELECT id, title, author, year, genre,
    download_count, fn_book_status(file_url) AS file_status
  FROM books WHERE genre = p_genre ORDER BY created_at DESC;
END$$

-- (e) sp_get_user_summary
CREATE PROCEDURE IF NOT EXISTS sp_get_user_summary(IN p_user_id VARCHAR(64))
BEGIN
  SELECT u.id, u.name, u.email,
    fn_format_role(u.role)       AS role_label,
    fn_count_wishlist_user(u.id) AS total_wishlist,
    u.created_at
  FROM users u WHERE u.id = p_user_id;
END$$

-- (e) sp_register_user
CREATE PROCEDURE IF NOT EXISTS sp_register_user(
  IN  p_id       VARCHAR(64),  IN p_name     VARCHAR(128),
  IN  p_email    VARCHAR(128), IN p_password VARCHAR(255),
  IN  p_role     VARCHAR(20),  OUT p_message VARCHAR(255))
BEGIN
  DECLARE email_exists INT DEFAULT 0;
  SELECT COUNT(*) INTO email_exists FROM users WHERE email = p_email;
  IF email_exists > 0 THEN
    SET p_message = 'GAGAL: Email sudah terdaftar.';
  ELSE
    INSERT INTO users(id,name,email,password,role) VALUES(p_id,p_name,p_email,p_password,p_role);
    SET p_message = 'BERHASIL: Akun berhasil dibuat.';
  END IF;
END$$

-- (e) sp_toggle_wishlist
CREATE PROCEDURE IF NOT EXISTS sp_toggle_wishlist(
  IN p_user_id VARCHAR(64), IN p_book_id VARCHAR(64), OUT p_action VARCHAR(20))
BEGIN
  DECLARE wl_exists INT DEFAULT 0;
  SELECT COUNT(*) INTO wl_exists
    FROM wishlist WHERE user_id = p_user_id AND book_id = p_book_id;
  IF wl_exists > 0 THEN
    DELETE FROM wishlist WHERE user_id = p_user_id AND book_id = p_book_id;
    SET p_action = 'DIHAPUS';
  ELSE
    INSERT INTO wishlist(user_id, book_id) VALUES(p_user_id, p_book_id);
    SET p_action = 'DITAMBAHKAN';
  END IF;
END$$

-- (e) sp_delete_book
CREATE PROCEDURE IF NOT EXISTS sp_delete_book(
  IN p_book_id VARCHAR(64), IN p_actor_id VARCHAR(64))
BEGIN
  DELETE FROM wishlist WHERE book_id = p_book_id;
  INSERT INTO activity_logs(user_id, action, table_name, record_id)
    VALUES(p_actor_id, 'DELETE', 'books', p_book_id);
  DELETE FROM books WHERE id = p_book_id;
END$$

-- (e) sp_library_report
CREATE PROCEDURE IF NOT EXISTS sp_library_report()
BEGIN
  SELECT genre, COUNT(*) AS total_buku,
    COALESCE(SUM(download_count), 0) AS total_unduhan,
    SUM(CASE WHEN file_url != '' AND file_url IS NOT NULL THEN 1 ELSE 0 END) AS buku_ada_file
  FROM books GROUP BY genre ORDER BY total_buku DESC;
END$$

DELIMITER ;
