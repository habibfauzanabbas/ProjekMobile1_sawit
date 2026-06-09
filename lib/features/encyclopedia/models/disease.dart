enum DiseaseCategory { leaf, stem, pest }

class Disease {
  final String name;
  final String symptoms;
  final String cause;
  final String treatment;
  final DiseaseCategory category;
  final String? imageUrl;
  final String severity; // e.g., 'Tinggi', 'Sedang', 'Rendah'

  const Disease({
    required this.name,
    required this.symptoms,
    required this.cause,
    required this.treatment,
    required this.category,
    this.imageUrl,
    required this.severity,
  });
}

const List<Disease> diseaseData = [
  Disease(
    name: 'Bercak Daun Cercospora',
    symptoms: 'Muncul bercak kecil coklat berbentuk oval (2-5 mm) pada daun muda. Bercak memiliki pusat berwarna abu-abu dengan lingkaran kuning (halo) di tepinya. Pada serangan berat, bercak menyatu menyebabkan daun menguning, mengering (nekrosis), dan gugur sebelum waktunya.',
    cause: 'Infeksi jamur Cercospora elaeidis. Spora jamur menyebar melalui percikan air hujan atau tiupan angin. Kelembaban udara yang tinggi (>85%) dan jarak tanam bibit yang terlalu rapat sangat memicu ledakan penyakit ini.',
    treatment: '1. Agrikultur: Atur jarak antar bibit agar sirkulasi udara lancar. Kurangi penyiraman pada sore hari.\n2. Kimiawi: Semprotkan fungisida kontak berbahan aktif Mankozeb atau fungisida sistemik berbahan aktif Benzimidazol setiap 10-14 hari.\n3. Sanitasi: Potong dan bakar pelepah yang terinfeksi berat agar spora tidak menyebar.',
    category: DiseaseCategory.leaf,
    severity: 'Sedang',
    imageUrl: 'assets/cercospora.png',
  ),
  Disease(
    name: 'Antraknosa (Anthracnose)',
    symptoms: 'Ujung daun bibit berubah warna menjadi coklat tua kehitaman dan membusuk. Batas antara bagian sehat dan sakit terlihat sangat tegas dengan warna kuning atau coklat kemerahan. Daun seringkali tergulung ke arah dalam.',
    cause: 'Disebabkan oleh kompleks jamur (Melanconium, Glomerella, dan Botryodiplodia). Jamur ini bersifat oportunistik, menyerang bibit yang sedang stres karena kekurangan air atau pemindahan bibit (transplanting shock).',
    treatment: '1. Pencegahan: Hindari kerusakan fisik pada bibit. Pastikan nutrisi Magnesium dan Boron tercukupi.\n2. Kimiawi: Aplikasi fungisida tembaga (Copper Oxychloride) dengan dosis 2 gr/liter air.\n3. Lingkungan: Pastikan naungan (paranet) tidak terlalu rapat agar bibit mendapatkan cahaya cukup untuk penguatan jaringan.',
    category: DiseaseCategory.leaf,
    severity: 'Sedang',
    imageUrl: 'assets/antranoksa.jpeg',
  ),
  Disease(
    name: 'Ganoderma (Busuk Pangkal Batang)',
    symptoms: 'Daun bagian bawah layu, menguning, dan terkulai (patah) menggantung di batang. Muncul "busur janur" di pucuk karena janur baru tidak mau membuka. Pada batang ditemukan tubuh buah jamur (Basidiokarp) berwarna putih-coklat yang keras menyerupai kipas.',
    cause: 'Patogen tular tanah Ganoderma boninense. Jamur ini bertahan lama pada tunggul kayu di dalam tanah dan menginfeksi akar sehat melalui kontak akar. Jamur menghancurkan jaringan lignin batang sehingga transportasi air dan nutrisi terputus total.',
    treatment: '1. Sanitasi: Bongkar tunggul dan akar tanaman sakit sampai bersih untuk menghilangkan sumber inokulum.\n2. Biologi: Aplikasi agen hayati Trichoderma sp. pada lubang tanam dan piringan secara rutin.\n3. Teknik Budidaya: Pembuatan parit isolasi di sekeliling pohon sakit untuk mencegah kontak akar ke pohon sehat.\n4. Pengendalian Kimia: Injeksi batang dengan fungisida berbahan aktif Hexaconazole (hanya untuk memperpanjang masa produksi).',
    category: DiseaseCategory.stem,
    severity: 'Tinggi',
    imageUrl: 'assets/ganoderma.png',
  ),
  Disease(
    name: 'Busuk Batang Atas (Upper Stem Rot)',
    symptoms: 'Pelepah di bagian tengah atau atas tajuk patah secara mendadak meskipun daun masih hijau. Batang di titik patahan terlihat membusuk, lunak, dan berongga. Pohon seringkali patah di bagian tengah batang saat tertiup angin kencang.',
    cause: 'Infeksi jamur Phellinus noxius atau Ganoderma yang masuk melalui luka pelepah setelah kegiatan pruning (tunas). Berbeda dengan Ganoderma pangkal batang, infeksi ini menyebar dari atas ke bawah.',
    treatment: '1. Sanitasi: Potong bagian batang yang membusuk sampai ditemukan jaringan sehat, lalu tutup dengan ter/penutup luka.\n2. Pruning: Gunakan alat yang bersih saat tunas pelepah. Jangan melukai batang.\n3. Eradikasi: Jika kerusakan batang >50%, pohon harus segera ditumbangkan dan dimusnahkan agar tidak menulari pohon tetangga.',
    category: DiseaseCategory.stem,
    severity: 'Tinggi',
    imageUrl: 'assets/busukbatangatas(UpperStemRot).jpg',
  ),
  Disease(
    name: 'Kumbang Tanduk (Oryctes)',
    symptoms: 'Daun muda yang baru terbuka (janur) terlihat terpotong membentuk huruf "V" terbalik yang sangat khas. Terdapat lubang gerekan pada pangkal pelepah yang seringkali mengeluarkan serat kayu kasar.',
    cause: 'Serangga dewasa Oryctes rhinoceros. Kumbang ini masuk ke titik tumbuh (meristem) untuk makan. Jika titik tumbuh hancur, tanaman akan mati (terutama pada TBM).',
    treatment: '1. Pherotrap: Pasang jebakan feromon (Ethyl 4-methyloctanoate) untuk menangkap kumbang dewasa (1 trap per 2 hektar).\n2. Biologi: Pemanfaatan jamur entomopatogen Metarhizium anisopliae pada tumpukan kayu lapuk (sarang larva).\n3. Kimiawi: Taburkan insektisida butiran (Gastro/Karbfofuran) pada pucuk tanaman muda setiap 2-4 minggu.',
    category: DiseaseCategory.pest,
    severity: 'Tinggi',
    imageUrl: 'assets/kumbang_tanduk.jpg',
  ),
  Disease(
    name: 'Ulat Api (Setothosea asigna)',
    symptoms: 'Helai daun habis dimakan ulat, menyisakan lidi saja (gejala lidi). Serangan dimulai dari pelepah bagian bawah dan merambat ke atas dengan sangat cepat.',
    cause: 'Larva (ulat) dari ngengat Setothosea asigna. Ulat ini memiliki duri-duri beracun yang dapat menyebabkan gatal luar biasa pada pekerja kebun.',
    treatment: '1. Monitoring: Lakukan sensus rutin. Jika ditemukan >5 ulat per pelepah, lakukan pengendalian segera.\n2. Biologi: Semprotkan agen hayati Bacillus thuringiensis (Bt) atau virus Casphalia extranea.\n3. Kimiawi: Fogging (pengasapan) atau penyemprotan dengan insektisida berbahan aktif Deltametrin.',
    category: DiseaseCategory.pest,
    severity: 'Tinggi',
    imageUrl: 'assets/ulat_api.jpg',
  ),
  Disease(
    name: 'Ulat Kantong (Metisa plana)',
    symptoms: 'Daun terlihat berlubang-lubang kecil dan mengering. Di permukaan bawah daun terdapat kantong-kantong kecil (10-12 mm) yang terbuat dari potongan daun dan serat kayu yang bergelantungan.',
    cause: 'Larva dari ngengat Metisa plana. Hama ini sangat berbahaya karena jika tidak dikendalikan, dalam waktu singkat pohon bisa kehilangan 50-70% daunnya, yang berdampak pada penurunan produksi TBS hingga 40%.',
    treatment: '1. Monitoring: Amati populasi ulat. Ambang batas ekonomi adalah 5 ulat per pelepah.\n2. Biologi: Penanaman bunga bermanfaat (Beneficial Plants) seperti Cassia cobanensis untuk mengundang predator alami.\n3. Kimiawi: Injeksi batang menggunakan insektisida sistemik berbahan aktif Asefat atau penyemprotan dengan insektisida berbahan aktif Bacillus thuringiensis.',
    category: DiseaseCategory.pest,
    severity: 'Tinggi',
    imageUrl: 'assets/ulat_kantong.jpg',
  ),
  Disease(
    name: 'Tikus Pohon (Rattus tiomanicus)',
    symptoms: 'Buah kelapa sawit yang sedang matang terlihat terkerat (dimakan sebagian). Bunga jantan dan bunga betina sering rusak atau habis dimakan. Pada tanaman muda (TBM), tikus sering menggigit pangkal pelepah.',
    cause: 'Serangan tikus pohon yang berkembang biak dengan cepat di area perkebunan yang semak atau banyak tumpukan kayu lapuk (kurang sanitasi).',
    treatment: '1. Hayati: Pemanfaatan burung hantu (Tyto alba) dengan menyediakan rumah burung hantu (rubuha) 1 buah per 20 hektar.\n2. Kimiawi: Pemasangan umpan beracun (Rodentisida) berbahan aktif kumatetralil yang diletakkan di piringan pohon.\n3. Sanitasi: Bersihkan piringan pohon dari gulma dan sampah agar tikus tidak nyaman bersarang.',
    category: DiseaseCategory.pest,
    severity: 'Tinggi',
    imageUrl: 'assets/tikus_pohon.jpeg',
  ),
  Disease(
    name: 'Rayap (Coptotermes curvignathus)',
    symptoms: 'Ditemukan lorong-lorong tanah pada permukaan batang. Daun perlahan menguning dan pohon bisa tumbang secara tiba-tiba karena bagian dalam batang sudah habis dimakan rayap.',
    cause: 'Koloni rayap tanah yang menyerang batang dan akar, terutama pada lahan perkebunan gambut atau lahan yang banyak sisa kayu hutan.',
    treatment: '1. Mekanis: Penghancuran sarang rayap dan pembersihan sisa-sisa kayu lapuk di lahan.\n2. Kimiawi: Penyiraman (drenching) di sekitar pangkal batang menggunakan termitisida berbahan aktif Fipronil atau Imidakloprid.\n3. Pencegahan: Pastikan drainase berjalan baik, karena rayap menyukai area yang lembab tapi tidak tergenang.',
    category: DiseaseCategory.pest,
    severity: 'Tinggi',
    imageUrl: 'assets/rayap_coptopermes.jpg',
  ),
  Disease(
    name: 'Tungau Merah (Oligonychus)',
    symptoms: 'Permukaan atas daun terlihat kusam, berubah warna menjadi coklat kemerahan atau seperti perunggu. Jika dilihat dengan kaca pembesar, terdapat butiran-butiran merah kecil dan jaring halus di permukaan daun.',
    cause: 'Serangan tungau (Acarina) yang menghisap cairan daun. Hama ini berkembang sangat cepat saat musim kemarau panjang atau kondisi udara yang sangat kering.',
    treatment: '1. Budidaya: Penyiraman bibit secara rutin untuk menjaga kelembaban udara.\n2. Kimiawi: Penyemprotan dengan akarisida berbahan aktif Amitraz atau Propargit dengan interval 1 minggu sampai serangan mereda.\n3. Alami: Pemanfaatan musuh alami seperti kumbang kecil (Stethorus sp.).',
    category: DiseaseCategory.pest,
    severity: 'Sedang',
    imageUrl: 'assets/tungau_merah.jpeg',
  ),
  Disease(
    name: 'Penyakit Tajuk (Crown Disease)',
    symptoms: 'Pelepah daun membengkok secara tidak normal ke arah bawah atau patah di bagian tengah. Helai daun pada bagian yang bengkok seringkali pendek, keriting, atau tidak ada sama sekali.',
    cause: 'Faktor genetik yang diturunkan dari induk, namun diperparah oleh defisiensi nutrisi Boron dan Mangan pada fase pertumbuhan cepat bibit muda (umur 1-3 tahun).',
    treatment: '1. Nutrisi: Aplikasi pupuk mikro Borate (Boron) dosis 50-100 gram per pohon.\n2. Pemulihan: Lakukan pemupukan seimbang (NPK + Mg) untuk membantu tanaman pulih. Biasanya pohon akan sembuh sendiri setelah melewati fase kritis umur 3 tahun.',
    category: DiseaseCategory.leaf,
    severity: 'Sedang',
    imageUrl: 'assets/crown_disease.png',
  ),
];
