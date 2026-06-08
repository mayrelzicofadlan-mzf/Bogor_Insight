import '../models/destination.dart';

class BogorPhotos {
  // Foto ilustrasi stok. Bukan foto asli lokasi/produk, tapi temanya disesuaikan
  // supaya tampilan aplikasi tetap penuh gambar dan tidak kosong.
  static const String kebunRaya =
      'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80';
  static const String curugNangka =
      'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?auto=format&fit=crop&w=1200&q=80';
  static const String museumZoologi =
      'https://images.unsplash.com/photo-1564399579883-451a5d44ec08?auto=format&fit=crop&w=1200&q=80';
  static const String tamanSafari =
      'https://images.unsplash.com/photo-1546182990-dffeafbe841d?auto=format&fit=crop&w=1200&q=80';
  static const String istanaBogor =
      'https://images.unsplash.com/photo-1548013146-72479768bada?auto=format&fit=crop&w=1200&q=80';
  static const String curugBidadari =
      'https://images.unsplash.com/photo-1508459855340-fb63ac591728?auto=format&fit=crop&w=1200&q=80';
  static const String gunungPancar =
      'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=1200&q=80';
  static const String puraJagatkarta =
      'https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=1200&q=80';
  static const String situGede =
      'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1200&q=80';
  static const String devoyage =
      'https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80';
  static const String jungleWaterpark =
      'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1200&q=80';
  static const String museumPeta =
      'https://images.unsplash.com/photo-1554907984-15263bfd63bd?auto=format&fit=crop&w=1200&q=80';
  static const String kampoengCinangneng =
      'https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=1200&q=80';
  static const String leuwiHejo =
      'https://images.unsplash.com/photo-1520962880247-cfaf541c8724?auto=format&fit=crop&w=1200&q=80';
  static const String bukitAlesano =
      'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=1200&q=80';
  static const String tamanFathan =
      'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=1200&q=80';

  static const String sotoMie =
      'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=1200&q=80';
  static const String asinan =
      'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=1200&q=80';
  static const String nasiGoreng =
      'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=1200&q=80';
  static const String laksa =
      'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=1200&q=80';
  static const String masakanSunda =
      'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=1200&q=80';
  static const String rotiUnyil =
      'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=1200&q=80';
  static const String togeGoreng =
      'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=1200&q=80';
  static const String doclang =
      'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=1200&q=80';
  static const String macaroni =
      'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=1200&q=80';
  static const String bapatong =
      'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=1200&q=80';
  static const String mieGlosor =
      'https://images.unsplash.com/photo-1612929633738-8fe44f7ec841?auto=format&fit=crop&w=1200&q=80';
  static const String lapisBogor =
      'https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?auto=format&fit=crop&w=1200&q=80';
  static const String piaApplePie =
      'https://images.unsplash.com/photo-1621743478914-cc8a86d7e9d8?auto=format&fit=crop&w=1200&q=80';
  static const String kedaiKita =
      'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=1200&q=80';
  static const String sopBuah =
      'https://images.unsplash.com/photo-1490474418585-ba9bad8fd0ea?auto=format&fit=crop&w=1200&q=80';
  static const String lumpiaBasah =
      'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=1200&q=80';
}

class BogorData {
  static const List<Destination> destinations = [
    Destination(
      id: 'd1',
      name: 'Kebun Raya Bogor',
      category: 'Alam',
      description:
          'Ikon hijau Kota Bogor yang paling gampang direkomendasikan untuk siapa pun. Areanya luas, teduh, dan enak buat jalan santai, foto, piknik tipis-tipis, atau sekadar kabur sebentar dari macet kota. Tempat ini juga cocok buat keluarga karena jalurnya nyaman dan banyak sudut menarik untuk dijelajahi.',
      address: 'Jl. Ir. H. Juanda No.13, Paledang, Bogor Tengah',
      latitude: -6.6014,
      longitude: 106.7959,
      rating: 4.7,
      imageUrl: BogorPhotos.kebunRaya,
      tags: ['Alam', 'Edukasi', 'Keluarga', 'Fotografi', 'Ikonik'],
      operationalHours: '07:00 - 17:00 WIB',
      ticketPrice: 'Mulai Rp 15.000 - Rp 25.000',
      contactInfo: '(0251) 8311362',
    ),
    Destination(
      id: 'd2',
      name: 'Curug Nangka',
      category: 'Alam',
      description:
          'Air terjun di kawasan kaki Gunung Salak dengan suasana hutan yang masih terasa segar. Cocok buat yang pengin jalan agak santai tapi tetap dapat vibes petualangan. Datang pagi lebih enak karena udara masih sejuk dan area biasanya belum terlalu ramai.',
      address: 'Sukajadi, Tamansari, Kabupaten Bogor',
      latitude: -6.6397,
      longitude: 106.7244,
      rating: 4.4,
      imageUrl: BogorPhotos.curugNangka,
      tags: ['Air Terjun', 'Trekking', 'Hutan', 'Sejuk'],
      operationalHours: '08:00 - 17:00 WIB',
      ticketPrice: 'Mulai Rp 15.000',
    ),
    Destination(
      id: 'd3',
      name: 'Museum Zoologi Bogor',
      category: 'Museum',
      description:
          'Museum edukatif yang cocok buat belajar tentang satwa dan keanekaragaman hayati Indonesia. Koleksinya menarik, termasuk rangka paus yang jadi salah satu daya tarik utama. Lokasinya dekat Kebun Raya, jadi enak digabung dalam satu rute jalan.',
      address: 'Jl. Ir. H. Juanda No.9, Paledang, Bogor Tengah',
      latitude: -6.5983,
      longitude: 106.7975,
      rating: 4.3,
      imageUrl: BogorPhotos.museumZoologi,
      tags: ['Museum', 'Edukasi', 'Keluarga', 'Sejarah'],
      operationalHours: '08:00 - 16:00 WIB',
      ticketPrice: 'Mulai Rp 7.000',
      contactInfo: '(0251) 8322187',
    ),
    Destination(
      id: 'd4',
      name: 'Taman Safari Indonesia',
      category: 'Alam',
      description:
          'Destinasi keluarga besar di kawasan Cisarua yang menggabungkan wisata satwa, konservasi, dan suasana pegunungan. Pengunjung bisa melihat banyak satwa dari kendaraan, menikmati pertunjukan edukatif, dan lanjut ke area rekreasi di dalam kawasan.',
      address: 'Jl. Kapten Harun Kabir No.724, Cisarua, Kabupaten Bogor',
      latitude: -6.7167,
      longitude: 106.9514,
      rating: 4.6,
      imageUrl: BogorPhotos.tamanSafari,
      tags: ['Satwa', 'Keluarga', 'Konservasi', 'Puncak'],
      operationalHours: '09:00 - 17:00 WIB',
      ticketPrice: 'Mulai Rp 200.000-an',
      contactInfo: '(0251) 8250000',
    ),
    Destination(
      id: 'd5',
      name: 'Istana Bogor',
      category: 'Budaya',
      description:
          'Salah satu landmark paling dikenal di Bogor. Bangunannya bersejarah, halamannya luas, dan suasananya kuat dengan nuansa heritage kota. Walaupun akses masuknya terbatas, area luar dan sekitarnya tetap jadi spot wajib saat main ke pusat Bogor.',
      address: 'Jl. Ir. H. Juanda No.1, Paledang, Bogor Tengah',
      latitude: -6.5976,
      longitude: 106.7986,
      rating: 4.5,
      imageUrl: BogorPhotos.istanaBogor,
      tags: ['Sejarah', 'Heritage', 'Arsitektur', 'Ikonik'],
      operationalHours: 'Kunjungan terbatas / berdasarkan agenda',
      ticketPrice: 'Gratis dengan ketentuan khusus',
    ),
    Destination(
      id: 'd6',
      name: 'Curug Bidadari Sentul',
      category: 'Alam',
      description:
          'Air terjun yang populer di kawasan Sentul dengan akses yang relatif mudah. Cocok buat keluarga atau pengunjung yang ingin main air tanpa trekking terlalu berat. Area ini biasanya ramai saat akhir pekan, jadi datang lebih pagi lebih nyaman.',
      address: 'Bojong Koneng, Babakan Madang, Kabupaten Bogor',
      latitude: -6.5528,
      longitude: 106.8697,
      rating: 4.2,
      imageUrl: BogorPhotos.curugBidadari,
      tags: ['Air Terjun', 'Sentul', 'Keluarga', 'Main Air'],
      operationalHours: '08:00 - 17:00 WIB',
      ticketPrice: 'Mulai Rp 30.000 - Rp 50.000',
    ),
    Destination(
      id: 'd7',
      name: 'Taman Wisata Alam Gunung Pancar',
      category: 'Alam',
      description:
          'Hutan pinus yang jadi salah satu pelarian cepat dari hiruk-pikuk kota. Suasananya teduh, fotogenik, dan cocok buat healing singkat, camping, prewedding, atau sekadar duduk santai sambil menikmati udara Sentul.',
      address: 'Karang Tengah, Babakan Madang, Kabupaten Bogor',
      latitude: -6.5941,
      longitude: 106.8995,
      rating: 4.5,
      imageUrl: BogorPhotos.gunungPancar,
      tags: ['Hutan Pinus', 'Camping', 'Healing', 'Sentul'],
      operationalHours: '07:00 - 17:00 WIB',
      ticketPrice: 'Mulai Rp 10.000 - Rp 25.000',
    ),
    Destination(
      id: 'd8',
      name: 'Pura Parahyangan Agung Jagatkarta',
      category: 'Budaya',
      description:
          'Pura besar di kaki Gunung Salak dengan arsitektur Bali yang megah dan suasana yang tenang. Tempat ini menarik untuk wisata budaya dan fotografi, tetapi pengunjung tetap harus menjaga etika karena kawasan ini merupakan tempat ibadah.',
      address: 'Tamansari, Kabupaten Bogor',
      latitude: -6.6629,
      longitude: 106.7335,
      rating: 4.6,
      imageUrl: BogorPhotos.puraJagatkarta,
      tags: ['Budaya', 'Religi', 'Arsitektur', 'Gunung Salak'],
      operationalHours: '08:00 - 17:00 WIB',
      ticketPrice: 'Donasi sukarela / sesuai ketentuan lokasi',
    ),
    Destination(
      id: 'd9',
      name: 'Situ Gede',
      category: 'Alam',
      description:
          'Danau tenang di sisi barat Bogor yang cocok buat santai sore, naik perahu, atau sekadar menikmati suasana air dan pepohonan. Tempat ini terasa sederhana, tapi punya karakter lokal yang kuat dan enak buat rehat.',
      address: 'Situ Gede, Bogor Barat, Kota Bogor',
      latitude: -6.5539,
      longitude: 106.7503,
      rating: 4.3,
      imageUrl: BogorPhotos.situGede,
      tags: ['Danau', 'Santai', 'Keluarga', 'Sore Hari'],
      operationalHours: '08:00 - 17:00 WIB',
      ticketPrice: 'Mulai Rp 5.000 - Rp 10.000',
    ),
    Destination(
      id: 'd10',
      name: 'Devoyage Bogor',
      category: 'Rekreasi',
      description:
          'Tempat wisata tematik dengan nuansa Eropa mini. Banyak spot foto, area jalan santai, dan wahana ringan yang cocok buat keluarga atau pasangan. Pilihan pas kalau ingin konten visual yang rapi tanpa harus keluar jauh dari Kota Bogor.',
      address: 'Jl. Boulevard CBD, Mulyaharja, Bogor Selatan',
      latitude: -6.6374,
      longitude: 106.8013,
      rating: 4.2,
      imageUrl: BogorPhotos.devoyage,
      tags: ['Foto', 'Keluarga', 'Tematik', 'Rekreasi'],
      operationalHours: '09:00 - 18:00 WIB',
      ticketPrice: 'Mulai Rp 30.000 - Rp 40.000',
    ),
    Destination(
      id: 'd11',
      name: 'The Jungle Waterpark',
      category: 'Rekreasi',
      description:
          'Waterpark populer di Bogor Nirwana Residence. Cocok buat liburan keluarga, terutama kalau membawa anak-anak. Pilihan wahana airnya cukup lengkap dan lokasinya masih mudah dijangkau dari pusat kota.',
      address: 'Bogor Nirwana Residence, Mulyaharja, Bogor Selatan',
      latitude: -6.6445,
      longitude: 106.7939,
      rating: 4.4,
      imageUrl: BogorPhotos.jungleWaterpark,
      tags: ['Waterpark', 'Keluarga', 'Anak', 'Rekreasi'],
      operationalHours: '09:00 - 17:00 WIB',
      ticketPrice: 'Mulai Rp 50.000 - Rp 100.000',
    ),
    Destination(
      id: 'd12',
      name: 'Museum PETA',
      category: 'Museum',
      description:
          'Museum sejarah yang menyimpan cerita perjuangan Pembela Tanah Air. Tempat ini cocok untuk wisata edukasi, terutama buat yang ingin mengenal sisi sejarah Bogor dan pergerakan kemerdekaan Indonesia.',
      address: 'Jl. Jenderal Sudirman No.35, Bogor Tengah',
      latitude: -6.5901,
      longitude: 106.7956,
      rating: 4.4,
      imageUrl: BogorPhotos.museumPeta,
      tags: ['Museum', 'Sejarah', 'Edukasi', 'Perjuangan'],
      operationalHours: '08:00 - 16:00 WIB',
      ticketPrice: 'Mulai Rp 5.000',
    ),
    Destination(
      id: 'd13',
      name: 'Kampoeng Wisata Cinangneng',
      category: 'Budaya',
      description:
          'Wisata berbasis pengalaman desa yang cocok untuk keluarga, sekolah, atau rombongan. Pengunjung bisa mengenal aktivitas tradisional, budaya Sunda, dan suasana pedesaan Bogor yang hangat.',
      address: 'Jl. Babakan Kemang, Cihideung Udik, Ciampea, Kabupaten Bogor',
      latitude: -6.5789,
      longitude: 106.6997,
      rating: 4.4,
      imageUrl: BogorPhotos.kampoengCinangneng,
      tags: ['Budaya', 'Desa Wisata', 'Edukasi', 'Keluarga'],
      operationalHours: '08:00 - 16:00 WIB',
      ticketPrice: 'Paket wisata sesuai program',
    ),
    Destination(
      id: 'd14',
      name: 'Curug Leuwi Hejo',
      category: 'Alam',
      description:
          'Hidden gem air terjun dan kolam alami di kawasan Sentul yang terkenal dengan warna air kehijauan. Jalurnya butuh sedikit usaha, tapi suasananya sepadan untuk yang suka wisata alam dan main air.',
      address: 'Cibadak, Sukamakmur, Kabupaten Bogor',
      latitude: -6.6078,
      longitude: 106.9165,
      rating: 4.5,
      imageUrl: BogorPhotos.leuwiHejo,
      tags: ['Hidden Gem', 'Air Terjun', 'Sentul', 'Main Air'],
      operationalHours: '07:00 - 17:00 WIB',
      ticketPrice: 'Mulai Rp 15.000 - Rp 25.000',
    ),
    Destination(
      id: 'd15',
      name: 'Bukit Alesano',
      category: 'Alam',
      description:
          'Spot bukit dengan view kota dan pegunungan yang sering dicari untuk camping ringan. Paling menarik saat sore menjelang malam atau pagi hari ketika udara masih bersih dan pemandangan lebih terbuka.',
      address: 'Cijeruk, Kabupaten Bogor',
      latitude: -6.6923,
      longitude: 106.7912,
      rating: 4.3,
      imageUrl: BogorPhotos.bukitAlesano,
      tags: ['Camping', 'View', 'Sunrise', 'Hidden Gem'],
      operationalHours: '24 jam / mengikuti pengelola lokal',
      ticketPrice: 'Mulai Rp 10.000 - Rp 25.000',
    ),
    Destination(
      id: 'd16',
      name: 'Taman Fathan Hambalang',
      category: 'Alam',
      description:
          'Tempat nongkrong outdoor dengan pemandangan perbukitan Sentul dan Gunung Salak dari kejauhan. Cocok buat sore hari, ngopi, atau santai bareng teman tanpa harus trekking berat.',
      address: 'Hambalang, Citeureup, Kabupaten Bogor',
      latitude: -6.5555,
      longitude: 106.8812,
      rating: 4.4,
      imageUrl: BogorPhotos.tamanFathan,
      tags: ['View', 'Nongkrong', 'Sore Hari', 'Sentul'],
      operationalHours: '09:00 - 21:00 WIB',
      ticketPrice: 'Mulai Rp 10.000',
    ),
  ];

  static const List<CulinarySpot> culinarySpots = [
    CulinarySpot(
      id: 'c1',
      name: 'Soto Mie Bogor Pak Yusuf',
      type: 'Kuliner Tradisional',
      description:
          'Soto mie khas Bogor dengan kuah gurih, risol, mi, daging, dan rasa yang kuat tapi tetap nyaman dimakan kapan saja. Cocok buat pembuka perjalanan kuliner di Bogor karena rasanya familiar dan porsinya mengenyangkan.',
      address: 'Jl. Siliwangi No.72, Sukasari, Bogor Timur',
      latitude: -6.6135,
      longitude: 106.8106,
      rating: 4.6,
      imageUrl: BogorPhotos.sotoMie,
      menu: ['Soto Mie Sapi', 'Soto Mie Campur', 'Risol', 'Es Teh'],
      priceRange: 'Rp 20.000 - Rp 40.000',
      operationalHours: '07:00 - 21:00 WIB',
    ),
    CulinarySpot(
      id: 'c2',
      name: 'Asinan Gedung Dalam',
      type: 'Kuliner Tradisional',
      description:
          'Asinan legendaris dengan rasa segar, asam, pedas, dan manis yang khas. Cocok buat oleh-oleh atau dimakan langsung saat cuaca Bogor lagi panas. Salah satu kuliner klasik yang masih punya tempat kuat di hati warga Bogor.',
      address: 'Jl. Siliwangi No.27C, Sukasari, Bogor Timur',
      latitude: -6.6126,
      longitude: 106.8122,
      rating: 4.5,
      imageUrl: BogorPhotos.asinan,
      menu: ['Asinan Buah', 'Asinan Sayur', 'Asinan Campur', 'Kerupuk Mie'],
      priceRange: 'Rp 20.000 - Rp 50.000',
      operationalHours: '09:00 - 20:00 WIB',
    ),
    CulinarySpot(
      id: 'c3',
      name: 'Nasi Goreng Bogor Pak Eko',
      type: 'Warung Makan',
      description:
          'Pilihan makan malam yang simpel tapi selalu dicari. Nasi goreng dengan bumbu kuat, aroma wajan, dan topping yang bikin kenyang. Cocok buat user yang butuh rekomendasi kuliner malam tanpa ribet.',
      address: 'Jl. Pajajaran, Bogor Utara',
      latitude: -6.5769,
      longitude: 106.7956,
      rating: 4.4,
      imageUrl: BogorPhotos.nasiGoreng,
      menu: ['Nasi Goreng Spesial', 'Nasi Goreng Seafood', 'Mie Goreng'],
      priceRange: 'Rp 20.000 - Rp 45.000',
      operationalHours: '17:00 - 24:00 WIB',
    ),
    CulinarySpot(
      id: 'c4',
      name: 'Laksa Bogor Pak Salam',
      type: 'Kuliner Tradisional',
      description:
          'Laksa Bogor dengan kuah santan, oncom, bihun, kemangi, dan rasa gurih yang khas. Rasanya beda dari laksa daerah lain, jadi cocok masuk daftar wajib buat yang ingin nyobain kuliner Bogor yang benar-benar lokal.',
      address: 'Jl. Suryakencana, Bogor Tengah',
      latitude: -6.6062,
      longitude: 106.8018,
      rating: 4.7,
      imageUrl: BogorPhotos.laksa,
      menu: ['Laksa Bogor', 'Laksa Spesial', 'Tahu Goreng'],
      priceRange: 'Rp 15.000 - Rp 30.000',
      operationalHours: '07:00 - 14:00 WIB',
    ),
    CulinarySpot(
      id: 'c5',
      name: 'Restoran Puncak Raya',
      type: 'Restoran',
      description:
          'Tempat makan keluarga dengan menu Sunda dan suasana jalur Puncak. Cocok buat berhenti makan sebelum atau sesudah wisata di Cisarua. Pilihan menunya aman untuk rombongan karena variatif dan familiar.',
      address: 'Jl. Raya Puncak, Cisarua, Kabupaten Bogor',
      latitude: -6.7125,
      longitude: 106.9478,
      rating: 4.5,
      imageUrl: BogorPhotos.masakanSunda,
      menu: ['Ikan Bakar', 'Ayam Goreng', 'Sayur Asem', 'Karedok'],
      priceRange: 'Rp 50.000 - Rp 150.000',
      operationalHours: '10:00 - 22:00 WIB',
    ),
    CulinarySpot(
      id: 'c6',
      name: 'Roti Unyil Venus',
      type: 'Oleh-oleh Khas',
      description:
          'Oleh-oleh Bogor yang hampir selalu disebut pertama. Ukurannya kecil, pilihannya banyak, dan cocok dibawa pulang untuk keluarga. Biasanya ramai, jadi siapkan waktu kalau datang saat akhir pekan.',
      address: 'Jl. Pajajaran No.1, Baranangsiang, Bogor Timur',
      latitude: -6.6039,
      longitude: 106.8106,
      rating: 4.8,
      imageUrl: BogorPhotos.rotiUnyil,
      menu: ['Roti Unyil Coklat', 'Roti Unyil Keju', 'Roti Unyil Sosis'],
      priceRange: 'Rp 3.000 - Rp 10.000 per buah',
      operationalHours: '08:00 - 20:00 WIB',
    ),
    CulinarySpot(
      id: 'c7',
      name: 'Toge Goreng Ibu Evon',
      type: 'Kuliner Tradisional',
      description:
          'Toge goreng khas Bogor dengan lontong, mi, tahu, dan bumbu tauco yang gurih-manis. Ini tipe makanan lokal yang sederhana tapi punya karakter kuat. Cocok buat pemburu kuliner klasik di area pusat kota.',
      address: 'Jl. Suryakencana, Bogor Tengah',
      latitude: -6.6065,
      longitude: 106.8021,
      rating: 4.6,
      imageUrl: BogorPhotos.togeGoreng,
      menu: ['Toge Goreng', 'Toge Goreng Spesial', 'Teh Manis'],
      priceRange: 'Rp 15.000 - Rp 30.000',
      operationalHours: '09:00 - 17:00 WIB',
    ),
    CulinarySpot(
      id: 'c8',
      name: 'Doclang 405',
      type: 'Kuliner Tradisional',
      description:
          'Doclang adalah sarapan khas Bogor berisi lontong, tahu, kentang, telur, dan bumbu kacang. Rasanya ringan tapi mengenyangkan. Cocok buat yang ingin mencoba menu pagi yang beda dari bubur atau nasi uduk.',
      address: 'Jl. Mantarena Lebak, Bogor Tengah',
      latitude: -6.5954,
      longitude: 106.7899,
      rating: 4.5,
      imageUrl: BogorPhotos.doclang,
      menu: ['Doclang Biasa', 'Doclang Telur', 'Teh Hangat'],
      priceRange: 'Rp 12.000 - Rp 25.000',
      operationalHours: '06:00 - 11:00 WIB',
    ),
    CulinarySpot(
      id: 'c9',
      name: 'Macaroni Panggang',
      type: 'Kafe & Resto',
      description:
          'Tempat makan sekaligus oleh-oleh yang terkenal dengan macaroni panggangnya. Cocok buat makan santai, bawa keluarga, atau cari camilan berat sebelum lanjut jalan di sekitar pusat kota.',
      address: 'Jl. Salak No.24, Babakan, Bogor Tengah',
      latitude: -6.5911,
      longitude: 106.7985,
      rating: 4.5,
      imageUrl: BogorPhotos.macaroni,
      menu: ['Macaroni Panggang', 'Lasagna', 'Apple Pie', 'Kopi'],
      priceRange: 'Rp 35.000 - Rp 120.000',
      operationalHours: '07:00 - 22:00 WIB',
    ),
    CulinarySpot(
      id: 'c10',
      name: 'Bapatong Bogor',
      type: 'Kuliner Tradisional',
      description:
          'Bakso kupat gentong atau Bapatong punya kuah gurih dan isian yang mengenyangkan. Menu ini cocok buat makan siang atau malam, terutama kalau lagi cari kuliner lokal dengan porsi serius.',
      address: 'Jl. Pangrango No.1, Babakan, Bogor Tengah',
      latitude: -6.5904,
      longitude: 106.7993,
      rating: 4.4,
      imageUrl: BogorPhotos.bapatong,
      menu: ['Bapatong', 'Bakso Kuah', 'Kupat', 'Es Jeruk'],
      priceRange: 'Rp 25.000 - Rp 50.000',
      operationalHours: '10:00 - 21:00 WIB',
    ),
    CulinarySpot(
      id: 'c11',
      name: 'Mie Glosor Bogor',
      type: 'Kuliner Tradisional',
      description:
          'Mie kuning khas Bogor yang terkenal terutama saat Ramadan. Teksturnya licin dengan bumbu kacang dan sambal yang bikin rasanya khas. Cocok untuk pengguna yang mencari kuliner lokal musiman.',
      address: 'Area Pasar Anyar dan pusat kuliner Bogor',
      latitude: -6.5928,
      longitude: 106.7932,
      rating: 4.3,
      imageUrl: BogorPhotos.mieGlosor,
      menu: ['Mie Glosor', 'Mie Glosor Pedas', 'Gorengan'],
      priceRange: 'Rp 10.000 - Rp 25.000',
      operationalHours: 'Sore hari / terutama Ramadan',
    ),
    CulinarySpot(
      id: 'c12',
      name: 'Lapis Bogor Sangkuriang',
      type: 'Oleh-oleh Khas',
      description:
          'Salah satu oleh-oleh modern paling populer dari Bogor. Teksturnya lembut dengan berbagai rasa, cocok untuk dibawa pulang setelah wisata. Banyak cabang, jadi relatif mudah ditemukan.',
      address: 'Jl. Pajajaran, Bogor Utara',
      latitude: -6.5799,
      longitude: 106.8011,
      rating: 4.6,
      imageUrl: BogorPhotos.lapisBogor,
      menu: ['Lapis Original', 'Lapis Talas', 'Lapis Keju', 'Paket Oleh-oleh'],
      priceRange: 'Rp 35.000 - Rp 80.000',
      operationalHours: '07:00 - 21:00 WIB',
    ),
    CulinarySpot(
      id: 'c13',
      name: 'Pia Apple Pie',
      type: 'Oleh-oleh Khas',
      description:
          'Tempat oleh-oleh dan dessert yang terkenal dengan apple pie. Cocok buat yang ingin buah tangan selain roti unyil atau lapis. Suasananya juga nyaman untuk singgah sebentar.',
      address: 'Jl. Pangrango No.10, Babakan, Bogor Tengah',
      latitude: -6.5908,
      longitude: 106.7999,
      rating: 4.5,
      imageUrl: BogorPhotos.piaApplePie,
      menu: ['Apple Pie', 'Pia', 'Brownies', 'Kopi'],
      priceRange: 'Rp 25.000 - Rp 120.000',
      operationalHours: '08:00 - 21:00 WIB',
    ),
    CulinarySpot(
      id: 'c14',
      name: 'Kedai Kita',
      type: 'Kafe & Resto',
      description:
          'Tempat makan populer di Bogor yang terkenal dengan pizza kayu bakar dan menu comfort food. Cocok buat makan rame-rame, keluarga, atau nongkrong santai setelah keliling kota.',
      address: 'Jl. Pangrango No.21, Babakan, Bogor Tengah',
      latitude: -6.5915,
      longitude: 106.8004,
      rating: 4.6,
      imageUrl: BogorPhotos.kedaiKita,
      menu: ['Pizza Kayu Bakar', 'Mie Hotplate', 'Nasi Goreng', 'Minuman'],
      priceRange: 'Rp 35.000 - Rp 100.000',
      operationalHours: '10:00 - 22:00 WIB',
    ),
    CulinarySpot(
      id: 'c15',
      name: 'Sop Buah Pak Ewok',
      type: 'Kafe & Resto',
      description:
          'Pilihan segar di Bogor yang cocok buat istirahat siang atau sore. Sop buahnya dikenal ramai pengunjung, dengan porsi yang pas untuk menyegarkan diri setelah jalan-jalan.',
      address: 'Jl. Bukit Tunggul No.5, Taman Kencana, Bogor Tengah',
      latitude: -6.5868,
      longitude: 106.7988,
      rating: 4.5,
      imageUrl: BogorPhotos.sopBuah,
      menu: ['Sop Buah', 'Jus Buah', 'Siomay', 'Batagor'],
      priceRange: 'Rp 15.000 - Rp 40.000',
      operationalHours: '10:00 - 21:00 WIB',
    ),
    CulinarySpot(
      id: 'c16',
      name: 'Lumpia Basah Suryakencana',
      type: 'Street Food',
      description:
          'Street food sederhana yang jadi salah satu alasan orang mampir ke Suryakencana. Isiannya hangat, gurih, dan cocok buat camilan saat kulineran jalan kaki di kawasan pecinan Bogor.',
      address: 'Jl. Suryakencana, Bogor Tengah',
      latitude: -6.6069,
      longitude: 106.8019,
      rating: 4.4,
      imageUrl: BogorPhotos.lumpiaBasah,
      menu: ['Lumpia Basah', 'Lumpia Pedas', 'Teh Botol'],
      priceRange: 'Rp 10.000 - Rp 25.000',
      operationalHours: '10:00 - 18:00 WIB',
    ),
  ];

  static List<Destination> searchDestinations(String query) {
    final q = query.toLowerCase().trim();

    if (q.isEmpty) return destinations;

    return destinations.where((d) {
      return d.name.toLowerCase().contains(q) ||
          d.category.toLowerCase().contains(q) ||
          d.description.toLowerCase().contains(q) ||
          d.address.toLowerCase().contains(q) ||
          d.operationalHours.toLowerCase().contains(q) ||
          d.ticketPrice.toLowerCase().contains(q) ||
          d.tags.any((tag) => tag.toLowerCase().contains(q));
    }).toList();
  }

  static List<CulinarySpot> searchCulinary(String query) {
    final q = query.toLowerCase().trim();

    if (q.isEmpty) return culinarySpots;

    return culinarySpots.where((c) {
      return c.name.toLowerCase().contains(q) ||
          c.type.toLowerCase().contains(q) ||
          c.description.toLowerCase().contains(q) ||
          c.address.toLowerCase().contains(q) ||
          c.priceRange.toLowerCase().contains(q) ||
          c.operationalHours.toLowerCase().contains(q) ||
          c.menu.any((menu) => menu.toLowerCase().contains(q));
    }).toList();
  }

  static List<Destination> filterByCategory(String category) {
    if (category == 'Semua') return destinations;

    return destinations.where((d) {
      return d.category.toLowerCase() == category.toLowerCase();
    }).toList();
  }

  static List<CulinarySpot> filterCulinaryByType(String type) {
    if (type == 'Semua') return culinarySpots;

    return culinarySpots.where((c) {
      return c.type.toLowerCase() == type.toLowerCase();
    }).toList();
  }

  static List<String> get destinationCategories {
    final categories = destinations.map((d) => d.category).toSet().toList();
    categories.sort();
    return ['Semua', ...categories];
  }

  static List<String> get culinaryTypes {
    final types = culinarySpots.map((c) => c.type).toSet().toList();
    types.sort();
    return ['Semua', ...types];
  }

  static List<Destination> get highlights {
    final items = destinations.where((d) => d.rating >= 4.5).toList();
    items.sort((a, b) => b.rating.compareTo(a.rating));
    return items;
  }

  static List<CulinarySpot> get culinaryHighlights {
    final items = culinarySpots.where((c) => c.rating >= 4.5).toList();
    items.sort((a, b) => b.rating.compareTo(a.rating));
    return items;
  }

  static int get totalPlaces => destinations.length + culinarySpots.length;
}
