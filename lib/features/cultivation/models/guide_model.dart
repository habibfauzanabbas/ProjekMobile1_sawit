import 'package:flutter/material.dart';

class GuideItem {
  final String title;
  final String shortDesc;
  final String fullContent;
  final IconData icon;
  final String tip;

  GuideItem({
    required this.title,
    required this.shortDesc,
    required this.fullContent,
    required this.icon,
    required this.tip,
  });
}

final List<GuideItem> cultivationGuides = [
  GuideItem(
    title: '1. Persiapan Lahan & Land Clearing',
    shortDesc: 'Teknik pembukaan lahan tanpa bakar (Zero Burning) dan pengaturan jarak tanam.',
    fullContent: '''
A. Persiapan Awal
Lahan harus dibersihkan dari semak belukar. Sangat dilarang melakukan pembakaran lahan karena merusak unsur hara tanah dan melanggar hukum.

B. Pemancangan (Titik Tanam)
Gunakan sistem segitiga sama sisi (9m x 9m x 9m). Ini memberikan ruang optimal bagi tajuk pelepah untuk menangkap sinar matahari.
- Populasi per hektar: ±143 pohon.
- Arah barisan: Utara-Selatan agar penyinaran merata.

C. Pembuatan Lubang Tanam
Lubang harus dibuat minimal 2-4 minggu sebelum tanam.
- Ukuran: 60 x 60 x 60 cm.
- Pisahkan tanah lapisan atas (Top Soil) dan lapisan bawah (Sub Soil).
- Taburkan 500g Rock Phosphate (RP) di dasar lubang untuk merangsang akar bibit baru.
''',
    icon: Icons.landscape,
    tip: 'Tip: Pastikan lubang tanam tidak tergenang air untuk mencegah busuk akar pada bibit muda.',
  ),
  GuideItem(
    title: '2. Pemilihan & Penanaman Bibit',
    shortDesc: 'Cara memilih bibit DxP unggul dan teknik penanaman yang benar.',
    fullContent: '''
A. Kriteria Bibit Unggul
Gunakan bibit bersertifikat (contoh: Marihat, Lonsum, atau Socfindo). Ciri bibit sehat:
- Umur 10-12 bulan.
- Tinggi 70-100 cm.
- Batang bawah (bonggol) besar dan tidak cacat.
- Daun hijau segar, tidak ada gejala serangan penyakit.

B. Proses Penanaman
1. Siram bibit di polybag sampai jenuh sebelum dibawa ke lapangan.
2. Sayat plastik polybag dengan hati-hati, pastikan bola tanah tidak pecah.
3. Masukkan bibit ke lubang, pastikan posisi tegak lurus.
4. Masukkan Top Soil terlebih dahulu, lalu Sub Soil.
5. Padatkan tanah dengan kaki secara perlahan di sekeliling bibit.
''',
    icon: Icons.eco,
    tip: 'Tip: Tanamlah pada pagi hari atau sore hari untuk mengurangi stres penguapan pada tanaman.',
  ),
  GuideItem(
    title: '3. Manajemen Pemupukan 4T',
    shortDesc: 'Strategi pemupukan tepat jenis, dosis, waktu, dan cara.',
    fullContent: '''
Pemupukan adalah investasi terbesar di kebun sawit. Ikuti prinsip 4T:

1. Tepat Jenis:
- Urea/ZA (Nitrogen) untuk pertumbuhan daun & batang.
- RP/TSP (Fosfor) untuk kekuatan akar.
- MOP/KCL (Kalium) untuk pembentukan buah dan ketahanan penyakit.
- Dolomit (Magnesium) untuk hijau daun dan menetralkan pH tanah.

2. Tepat Dosis:
Disesuaikan dengan umur tanaman dan hasil analisis tanah/daun. Contoh TBM 1 biasanya membutuhkan 0.5kg Urea per pohon per tahun.

3. Tepat Waktu:
Lakukan saat tanah lembab (awal dan akhir musim hujan). Hindari memupuk saat kemarau panjang atau hujan terlalu deras (risiko hanyut).

4. Tepat Cara:
Taburkan di sekeliling piringan (jarak 0.5m - 2m dari batang sesuai umur). Pastikan piringan bersih dari gulma.
''',
    icon: Icons.science,
    tip: 'Tip: Jangan mencampur pupuk Urea dengan Dolomit secara bersamaan karena akan menyebabkan kehilangan Nitrogen.',
  ),
  GuideItem(
    title: '4. Pemeliharaan Piringan & Gulma',
    shortDesc: 'Menjaga kebersihan area akar dan pengendalian gulma kompetitor.',
    fullContent: '''
A. Piringan (Circle)
Piringan pohon harus bebas dari rumput dan gulma karena area ini adalah tempat aplikasi pupuk.
- Jari-jari piringan: 1.5 - 2 meter.

B. Pengendalian Gulma
1. Gulma Lunak: Rumput kecil boleh dibiarkan di luar piringan untuk menjaga kelembaban.
2. Gulma Berkayu: Harus dicabut atau disemprot karena menyerap banyak air dan nutrisi.
3. LCC (Legume Cover Crop): Sangat disarankan menanam kacangan penutup tanah (Mucuna bracteata) untuk menekan gulma jahat dan menambah unsur Nitrogen alami ke tanah.
''',
    icon: Icons.grass,
    tip: 'Tip: Gunakan herbisida secara bijak, jangan sampai terkena bagian hijau pelepah sawit muda.',
  ),
];
