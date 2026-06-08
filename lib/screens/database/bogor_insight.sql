CREATE DATABASE IF NOT EXISTS bogor_insight;
USE bogor_insight;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    type ENUM('wisata', 'kuliner') NOT NULL
);

CREATE TABLE destinations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    address TEXT NOT NULL,
    latitude DECIMAL(10, 7) NOT NULL,
    longitude DECIMAL(10, 7) NOT NULL,
    rating DECIMAL(2, 1) NOT NULL,
    image_url TEXT,
    operational_hours VARCHAR(100),
    ticket_price VARCHAR(100),
    contact_info VARCHAR(100),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE culinaries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    address TEXT NOT NULL,
    latitude DECIMAL(10, 7) NOT NULL,
    longitude DECIMAL(10, 7) NOT NULL,
    rating DECIMAL(2, 1) NOT NULL,
    image_url TEXT,
    menu TEXT,
    price_range VARCHAR(100),
    operational_hours VARCHAR(100),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

INSERT INTO categories (name, type) VALUES
('Alam', 'wisata'),
('Budaya', 'wisata'),
('Museum', 'wisata'),
('Kuliner Tradisional', 'kuliner'),
('Warung Makan', 'kuliner'),
('Restoran', 'kuliner'),
('Oleh-oleh', 'kuliner');

INSERT INTO destinations (
    category_id, name, description, address, latitude, longitude, rating,
    image_url, operational_hours, ticket_price, contact_info
) VALUES
(1, 'Kebun Raya Bogor',
'Kebun Raya Bogor adalah ikon wisata Kota Bogor yang terkenal dengan area hijau luas, koleksi tanaman tropis, dan suasana yang sejuk.',
'Jl. Ir. H. Juanda No.13, Paledang, Bogor Tengah',
-6.5976, 106.7996, 4.7,
'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e0/Kebun_Raya_Bogor.jpg/1200px-Kebun_Raya_Bogor.jpg',
'08:00 - 16:00 WIB',
'Rp 16.500 - Rp 26.500',
'(0251) 8311362'),

(1, 'Curug Nangka',
'Curug Nangka adalah wisata air terjun di kaki Gunung Salak dengan suasana alam yang sejuk dan cocok untuk trekking ringan.',
'Jl. Curug Nangka, Sukajadi, Tamansari, Bogor Barat',
-6.6397, 106.7244, 4.4,
'https://upload.wikimedia.org/wikipedia/commons/4/4a/Curug_Nangka_Bogor.jpg',
'08:00 - 17:00 WIB',
'Rp 15.000 per orang',
''),

(3, 'Museum Zoologi Bogor',
'Museum Zoologi Bogor menyimpan berbagai koleksi spesimen hewan dan menjadi salah satu tempat edukasi populer di kawasan Kebun Raya Bogor.',
'Jl. Ir. H. Juanda No.9, Bogor Tengah',
-6.5983, 106.7975, 4.3,
'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/Museum_Zoologi_Bogor.jpg/1200px-Museum_Zoologi_Bogor.jpg',
'08:00 - 16:00 WIB',
'Rp 7.000 umum / Rp 2.000 pelajar',
'(0251) 8340226'),

(1, 'Taman Safari Indonesia',
'Taman Safari Indonesia adalah kawasan wisata konservasi satwa yang memungkinkan pengunjung melihat berbagai satwa dari dekat.',
'Jl. Raya Puncak No.601, Cisarua, Bogor',
-6.7003, 106.9347, 4.6,
'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Taman_Safari_Indonesia.jpg/1200px-Taman_Safari_Indonesia.jpg',
'09:00 - 17:00 WIB',
'Rp 290.000 - Rp 340.000',
'(0251) 8253124'),

(2, 'Istana Bogor',
'Istana Bogor merupakan salah satu Istana Kepresidenan Republik Indonesia yang dikenal dengan halaman hijau dan rusa-rusa jinak.',
'Jl. Ir. H. Juanda No.1, Bogor Tengah',
-6.5976, 106.7986, 4.5,
'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Istana_Bogor.jpg/1200px-Istana_Bogor.jpg',
'08:00 - 15:00 WIB',
'Gratis dengan izin khusus',
'(0251) 8321001'),

(1, 'Curug Bidadari',
'Curug Bidadari adalah wisata air terjun di kawasan Sentul yang cocok untuk rekreasi keluarga.',
'Jl. Trans Yogi, Sentul, Kabupaten Bogor',
-6.5528, 106.8697, 4.2,
'https://upload.wikimedia.org/wikipedia/commons/4/4a/Curug_Bidadari_Sentul.jpg',
'08:00 - 17:00 WIB',
'Rp 45.000 per orang',
'');

INSERT INTO culinaries (
    category_id, name, description, address, latitude, longitude, rating,
    image_url, menu, price_range, operational_hours
) VALUES
(4, 'Soto Mie Bogor Pak Yusuf',
'Soto Mie Bogor adalah kuliner khas Bogor dengan kuah gurih, mi kuning, daging, risol, dan tomat.',
'Jl. Siliwangi No.72, Tanah Sareal, Bogor',
-6.5881, 106.7834, 4.6,
'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Soto_Mie_Bogor.jpg/1200px-Soto_Mie_Bogor.jpg',
'Soto Mie Sapi, Soto Mie Ayam, Es Cendol, Kerupuk',
'Rp 15.000 - Rp 35.000',
'07:00 - 21:00 WIB'),

(4, 'Asinan Gedung Dalam',
'Asinan Bogor adalah makanan khas berbahan buah atau sayuran dengan kuah cuka segar.',
'Jl. Jend. Sudirman No.50, Bogor Tengah',
-6.5933, 106.7892, 4.5,
'https://upload.wikimedia.org/wikipedia/commons/thumb/4/48/Asinan_Bogor.jpg/1200px-Asinan_Bogor.jpg',
'Asinan Buah, Asinan Sayur, Asinan Campur, Kerupuk Mie',
'Rp 20.000 - Rp 45.000',
'09:00 - 20:00 WIB'),

(5, 'Nasi Goreng Pak Eko',
'Nasi goreng khas Bogor dengan bumbu rempah dan porsi mengenyangkan.',
'Jl. Pajajaran No.25, Bogor Utara',
-6.5769, 106.7956, 4.4,
'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2b/Nasi_Goreng.jpg/1200px-Nasi_Goreng.jpg',
'Nasi Goreng Spesial, Nasi Goreng Seafood, Mie Goreng, Es Jeruk',
'Rp 20.000 - Rp 40.000',
'17:00 - 24:00 WIB'),

(4, 'Laksa Bogor Pak Salam',
'Laksa Bogor memiliki kuah santan gurih dengan oncom, mi putih, dan daun kemangi.',
'Jl. Dewi Sartika No.12, Bogor Tengah',
-6.5947, 106.8023, 4.7,
'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Laksa_Bogor.jpg/1200px-Laksa_Bogor.jpg',
'Laksa Bogor, Laksa Spesial, Tahu Goreng, Es Cincau',
'Rp 18.000 - Rp 30.000',
'07:00 - 14:00 WIB'),

(6, 'Saung Puncak Bogor',
'Restoran bernuansa alam yang menyajikan masakan Sunda dan menu keluarga.',
'Jl. Raya Puncak KM 70, Cisarua, Bogor',
-6.7125, 106.9478, 4.5,
'https://upload.wikimedia.org/wikipedia/commons/thumb/3/35/Masakan_Sunda.jpg/1200px-Masakan_Sunda.jpg',
'Ikan Bakar, Ayam Goreng, Sayur Asem, Karedok, Es Kelapa Muda',
'Rp 50.000 - Rp 150.000',
'10:00 - 22:00 WIB'),

(7, 'Roti Unyil Venus',
'Roti Unyil adalah oleh-oleh khas Bogor berukuran kecil dengan berbagai pilihan rasa.',
'Jl. Pajajaran No.10, Bogor Utara',
-6.5814, 106.7923, 4.8,
'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2e/Roti_Unyil_Bogor.jpg/1200px-Roti_Unyil_Bogor.jpg',
'Roti Unyil Coklat, Roti Unyil Keju, Roti Unyil Oncom, Paket Mix',
'Rp 3.000 - Rp 8.000 per buah',
'08:00 - 20:00 WIB');