-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: 15 Jun 2026 pada 12.33
-- Versi Server: 10.1.19-MariaDB
-- PHP Version: 5.6.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cf_fc`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_admin`
--

CREATE TABLE `tb_admin` (
  `kode_user` varchar(6) NOT NULL,
  `nama_user` varchar(50) NOT NULL,
  `user` varchar(16) NOT NULL,
  `pass` varchar(16) DEFAULT NULL,
  `level` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tb_admin`
--

INSERT INTO `tb_admin` (`kode_user`, `nama_user`, `user`, `pass`, `level`) VALUES
('U001', 'Asmaun', 'admin', 'admin', 'admin'),
('U004', 'fandi', 'andi', 'andi', 'user'),
('U003', 'alfandi', 'fandi', 'fandi', 'user'),
('U002', 'Asmaun', 'user', 'user', 'user');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_diagnosa`
--

CREATE TABLE `tb_diagnosa` (
  `kode_diagnosa` varchar(16) NOT NULL,
  `nama_diagnosa` varchar(255) DEFAULT NULL,
  `keterangan` text,
  `referensi` varchar(10000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tb_diagnosa`
--

INSERT INTO `tb_diagnosa` (`kode_diagnosa`, `nama_diagnosa`, `keterangan`, `referensi`) VALUES
('P001', 'White Spot Disease', 'Bermasalah pada bagian tubuh hingga menyebabkan nafsu makan turun', 'udang vaname terdiagnosis mengalami penyakit White Spot Disease (WSD), langkah penanganan yang perlu dilakukan adalah segera mengisolasi tambak yang terinfeksi dan mengurangi faktor-faktor yang dapat menyebabkan stres pada udang. Kualitas air harus dijaga tetap optimal dengan mempertahankan pH, suhu, salinitas, dan kadar oksigen terlarut pada kondisi yang stabil. Udang yang mati harus segera diangkat dan dimusnahkan untuk mencegah penyebaran virus ke udang lainnya. Pemberian pakan berkualitas yang diperkaya vitamin C, mineral, serta probiotik dapat membantu meningkatkan daya tahan tubuh udang yang masih sehat. Selain itu, seluruh peralatan budidaya perlu didesinfeksi secara rutin dan akses keluar-masuk tambak harus dibatasi sebagai bagian dari penerapan biosekuriti. Jika tingkat kematian udang terus meningkat secara signifikan, petambak disarankan melakukan panen darurat untuk meminimalkan kerugian yang lebih besar.'),
('P002', 'Acute Hepatopancreatic Necrosis Disease AHPND', 'Udang tersebut terlihat lemat dan pucat', 'udang vaname terdiagnosis mengalami Acute Hepatopancreatic Necrosis Disease (AHPND), maka tindakan yang perlu dilakukan adalah meningkatkan kualitas lingkungan budidaya dengan mengurangi penumpukan bahan organik di dasar tambak melalui penyifonan secara rutin serta menjaga kestabilan parameter kualitas air seperti pH, alkalinitas, suhu, dan kadar oksigen terlarut. Pemberian pakan harus disesuaikan dengan kebutuhan udang untuk menghindari sisa pakan yang dapat memicu pertumbuhan bakteri patogen. Selain itu, penggunaan probiotik yang tepat dapat membantu menekan populasi bakteri Vibrio parahaemolyticus penyebab AHPND dan menjaga keseimbangan mikroorganisme di tambak. Udang yang menunjukkan gejala parah sebaiknya segera dipisahkan untuk mengurangi risiko penyebaran penyakit. Penerapan biosekuriti yang ketat, seperti desinfeksi peralatan, pembatasan akses ke area tambak, dan penggunaan benur yang sehat serta bebas penyakit, juga sangat penting untuk mengendalikan infeksi dan mencegah terjadinya wabah yang lebih luas.'),
('P003', 'White Faces Disease WFD', 'Nafsu makan pada udang menurun dan terlihat pucat', 'Udang vaname terdiagnosis mengalami White Feces Disease (WFD), langkah penanganan yang dapat dilakukan adalah dengan memperbaiki kualitas air tambak dan mengurangi penumpukan bahan organik di dasar tambak melalui penyifonan secara rutin. Pemberian pakan harus disesuaikan dengan kebutuhan udang dan dihindari pemberian pakan berlebihan yang dapat memperburuk kondisi lingkungan budidaya. Penggunaan probiotik secara berkala dapat membantu menekan pertumbuhan bakteri patogen serta menjaga keseimbangan mikroorganisme dalam tambak. Selain itu, parameter kualitas air seperti pH, suhu, salinitas, amonia, dan nitrit perlu dipantau secara teratur agar tetap berada pada kisaran optimal. Untuk meningkatkan kondisi kesehatan udang, dapat diberikan suplemen berupa vitamin dan imunostimulan sesuai dosis yang dianjurkan. Penerapan biosekuriti yang baik serta pemantauan kondisi udang secara berkala juga penting dilakukan guna mencegah penyebaran penyakit dan meningkatkan keberhasilan budidaya.'),
('P004', 'Infenctious Myonecrosis Virus IMNV', 'Udang terlihat lemas hingga perubahan pada warna tubuh', 'Udang vaname terdiagnosis mengalami Infectious Myonecrosis Virus (IMNV), petambak perlu segera menjaga kestabilan kondisi lingkungan tambak untuk mengurangi tingkat stres pada udang yang dapat memperparah infeksi. Kualitas air harus dipantau secara rutin dengan memastikan parameter seperti suhu, pH, salinitas, dan kadar oksigen terlarut berada pada kisaran optimal. Pemberian pakan berkualitas tinggi yang diperkaya vitamin, mineral, dan imunostimulan perlu dilakukan untuk membantu meningkatkan daya tahan tubuh udang. Kepadatan tebar yang terlalu tinggi sebaiknya dikurangi guna menekan penyebaran penyakit dan meningkatkan kondisi pemeliharaan. Selain itu, penerapan biosekuriti yang ketat, seperti desinfeksi peralatan budidaya, pembatasan akses ke area tambak, serta pembuangan udang yang menunjukkan gejala berat, sangat penting untuk mencegah penyebaran virus lebih lanjut. Monitoring kesehatan udang secara berkala juga perlu dilakukan agar tindakan penanganan dapat segera diberikan apabila terjadi peningkatan kasus infeksi.'),
('P005', 'Taura Syndrome Virus TSV', 'Tubuh pada udang kemerahan dan juga tingkat kematian pada udang cepat', 'Udang vaname terdiagnosis mengalami Taura Syndrome Virus (TSV), penanganan yang dapat dilakukan adalah dengan menjaga kestabilan kualitas air tambak agar tidak terjadi perubahan lingkungan yang drastis yang dapat meningkatkan stres pada udang. Kepadatan tebar perlu dikontrol sesuai kapasitas tambak, serta pemberian pakan berkualitas tinggi yang diperkaya vitamin dan imunostimulan harus dilakukan untuk membantu meningkatkan daya tahan tubuh udang. Udang yang menunjukkan gejala sakit atau mati sebaiknya segera diangkat dan dibuang untuk mengurangi risiko penyebaran penyakit. Selain itu, penerapan biosekuriti yang ketat, seperti desinfeksi peralatan, pembatasan akses ke area tambak, dan penggunaan benur bebas penyakit (SPF), sangat penting untuk mencegah penularan lebih lanjut. Monitoring kondisi udang dan kualitas air secara rutin juga perlu dilakukan agar tindakan penanganan dapat segera diberikan apabila terjadi peningkatan tingkat infeksi atau kematian.'),
('P006', 'Yello Head Disease YHD', 'Kematian pada udang cepat dan udang terlihat pucat', 'Udang vaname terdiagnosis mengalami Yellow Head Disease (YHD), tindakan penanganan yang perlu dilakukan adalah segera mengisolasi tambak yang terinfeksi dan memperketat biosekuriti untuk mencegah penyebaran virus ke area budidaya lainnya. Kualitas air harus dijaga tetap stabil dengan memperhatikan parameter seperti suhu, pH, salinitas, dan kadar oksigen terlarut agar tidak menimbulkan stres tambahan pada udang. Udang yang menunjukkan gejala sakit atau mati harus segera diangkat dan dimusnahkan dengan cara yang aman. Pemberian pakan berkualitas yang diperkaya vitamin dan imunostimulan dapat membantu meningkatkan ketahanan udang yang masih sehat. Selain itu, peralatan budidaya harus dibersihkan dan didesinfeksi secara rutin, serta aktivitas keluar-masuk orang maupun peralatan ke area tambak perlu dibatasi. Mengingat YHD dapat menyebabkan kematian massal dalam waktu singkat, petambak disarankan melakukan panen darurat apabila tingkat mortalitas terus meningkat untuk mengurangi kerugian ekonomi yang lebih besar.'),
('P007', 'Bintik Putih (Infeksi bakteri/jamur oportunistik)', 'Kematian pada udang begitu meningkat dan udang terlihat bercak putih', 'Udang vaname terdiagnosis mengalami penyakit bintik putih yang disebabkan oleh infeksi bakteri atau jamur oportunistik**, maka langkah penanganan yang perlu dilakukan adalah memperbaiki kualitas air tambak dengan menjaga kestabilan pH, suhu, salinitas, serta kadar oksigen terlarut agar tidak menimbulkan stres pada udang. Dasar tambak perlu dibersihkan secara rutin dari sisa pakan dan bahan organik yang dapat menjadi media pertumbuhan mikroorganisme patogen. Penggunaan probiotik sesuai dosis yang dianjurkan dapat membantu menekan populasi bakteri dan jamur penyebab penyakit serta menjaga keseimbangan mikroorganisme di lingkungan budidaya. Udang yang menunjukkan gejala parah atau mati harus segera dipisahkan untuk mencegah penyebaran infeksi. Selain itu, pemberian pakan berkualitas yang diperkaya vitamin dan mineral diperlukan untuk meningkatkan sistem imun udang sehingga lebih mampu melawan infeksi. Penerapan biosekuriti dan sanitasi peralatan budidaya secara konsisten juga sangat penting untuk mengurangi risiko infeksi berulang pada siklus budidaya berikutnya.'),
('P008', 'Infectious Hypodermal and Hematopoietic Necrosis Virus IHHNV', 'Udang terlihat lemah dan pertumbuhannya lambat dan pola renangnya abnormal', 'Udang vaname terdiagnosis terinfeksi Infectious Hypodermal and Hematopoietic Necrosis Virus (IHHNV), petambak perlu menjaga kondisi lingkungan budidaya agar tetap stabil dan mendukung pertumbuhan udang. Kualitas air harus dipantau secara rutin dengan menjaga pH, suhu, salinitas, dan kadar oksigen terlarut pada kisaran optimal untuk mengurangi stres pada udang. Penggunaan benur yang berasal dari hatchery bersertifikat dan bebas penyakit sangat dianjurkan untuk mencegah penyebaran infeksi. Selain itu, pemberian pakan berkualitas tinggi yang diperkaya vitamin, mineral, dan probiotik dapat membantu meningkatkan daya tahan tubuh udang. Udang yang menunjukkan pertumbuhan tidak normal atau gejala infeksi sebaiknya dipantau secara khusus, sementara penerapan biosekuriti seperti desinfeksi peralatan, pembatasan akses ke area tambak, dan pengelolaan limbah budidaya harus dilakukan secara konsisten untuk mengurangi risiko penyebaran virus ke populasi udang lainnya.'),
('P009', 'Enterocytozoon Hepatopenaei EHP', 'Ukuran pada udang terlihat tidak seragam dan pertumbuhan pada udang lambat', 'Udang vaname terdiagnosis mengalami Enterocytozoon hepatopenaei (EHP), penanganan yang perlu dilakukan adalah dengan memperbaiki manajemen budidaya dan menjaga kualitas lingkungan tambak agar tetap optimal. Dasar tambak harus dibersihkan secara rutin dari sisa pakan dan bahan organik yang dapat menjadi sumber penyebaran patogen. Kepadatan tebar sebaiknya disesuaikan untuk mengurangi stres dan persaingan antarudang. Pemberian pakan berkualitas tinggi yang mudah dicerna serta ditambahkan probiotik dapat membantu meningkatkan kesehatan saluran pencernaan dan memperbaiki pertumbuhan udang yang terhambat akibat infeksi EHP. Selain itu, petambak perlu menerapkan biosekuriti yang ketat, melakukan desinfeksi peralatan budidaya, serta menggunakan benur yang telah dipastikan bebas EHP. Monitoring pertumbuhan udang secara berkala juga perlu dilakukan agar gejala pertumbuhan tidak merata (growth retardation) dapat segera terdeteksi dan ditangani sehingga produktivitas tambak tetap terjaga.'),
('P010', 'Vibriosis', 'Udang tersebut terlihat lemas dan ada bermasalah pada hepatopancreas', 'Udang vaname terdiagnosis mengalami Vibriosis, penanganan yang perlu dilakukan adalah dengan memperbaiki kualitas lingkungan budidaya melalui pengurangan bahan organik yang menumpuk di dasar tambak, melakukan sifon secara rutin, serta menjaga kadar oksigen terlarut agar tetap optimal. Pemberian pakan harus disesuaikan dengan kebutuhan udang untuk menghindari sisa pakan yang dapat memicu pertumbuhan bakteri Vibrio spp. Selain itu, penggunaan probiotik secara berkala dapat membantu menekan populasi bakteri patogen dan menjaga keseimbangan mikroorganisme dalam perairan. Petambak juga perlu melakukan pemantauan kualitas air secara berkala, terutama terhadap parameter pH, amonia, nitrit, dan suhu, karena kondisi lingkungan yang buruk dapat memperparah infeksi. Jika gejala penyakit terus berkembang dan menyebabkan peningkatan kematian, disarankan untuk melakukan pemeriksaan laboratorium guna memastikan tingkat infeksi dan menentukan tindakan pengendalian yang tepat sesuai rekomendasi tenaga ');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_gejala`
--

CREATE TABLE `tb_gejala` (
  `kode_gejala` varchar(16) NOT NULL,
  `nama_gejala` varchar(255) DEFAULT NULL,
  `keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tb_gejala`
--

INSERT INTO `tb_gejala` (`kode_gejala`, `nama_gejala`, `keterangan`) VALUES
('G001', 'Bintik putih pada karapas/cangkang', ''),
('G002', 'Hepatopankreas membesar', ''),
('G003', 'Nafsu makan menurun', ''),
('G004', 'Tingkat kematian cepat', ''),
('G005', 'Udang lemas', ''),
('G006', 'Hepatopankreas pucat', ''),
('G007', 'Mengecil/Nekrosis', ''),
('G008', 'Tingkat kematian cepat', ''),
('G009', 'Kotoran putih mengapung ', ''),
('G010', 'Insang gelap', ''),
('G011', 'Kulit pucat/keriput', ''),
('G012', 'Nafsu makan menurun', ''),
('G013', 'Warna tubuh memerah(ruas ke-3 hingga ekor)', ''),
('G014', 'Udang lemas', ''),
('G015', 'Tingkat kematian cepat', ''),
('G016', 'Tubuh kemerahan ', ''),
('G017', 'Bercak hitam', ''),
('G018', 'Kulit lunak', ''),
('G019', 'Tingkat kematian cepat', ''),
('G020', 'Kepala kuning', ''),
('G021', 'Insang pucat', ''),
('G022', 'Tingkat kematian cepat', ''),
('G023', 'Bercak putih kecil ditubuh', ''),
('G024', 'Nafsu makan menurun', ''),
('G025', 'Tingkat kematian cepat', ''),
('G026', 'Bintik putih pada kulit ', ''),
('G027', 'Pertumbuhan lambat ', ''),
('G028', 'Pola renang abnornal (naik-turun)', ''),
('G029', 'Pertumbuhan lambat ', ''),
('G030', 'Ukuran tidak seragam', ''),
('G031', 'Nafsu makan menurun', ''),
('G032', 'Tubuh kemerahan ', ''),
('G033', 'Udang lemas', ''),
('G034', 'Nafsu makan menurun', ''),
('G035', 'Bintik hitam di hepatopancreas(organ pencernaan)', ''),
('G036', 'Kulit lunak', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_konsultasi`
--

CREATE TABLE `tb_konsultasi` (
  `ID` int(11) NOT NULL,
  `kode_gejala` varchar(16) DEFAULT NULL,
  `jawaban` varchar(6) DEFAULT 'Tidak'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tb_konsultasi`
--

INSERT INTO `tb_konsultasi` (`ID`, `kode_gejala`, `jawaban`) VALUES
(1, 'G001', 'Ya'),
(2, 'G002', 'Ya'),
(3, 'G003', 'Ya'),
(4, 'G004', 'Ya'),
(5, 'G005', 'Ya'),
(6, 'G006', 'Ya'),
(7, 'G007', 'Ya'),
(8, 'G008', 'Ya'),
(9, 'G009', 'Ya'),
(10, 'G010', 'Ya'),
(11, 'G011', 'Ya'),
(12, 'G012', 'Ya');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_relasi`
--

CREATE TABLE `tb_relasi` (
  `ID` int(11) NOT NULL,
  `kode_diagnosa` varchar(16) DEFAULT NULL,
  `kode_gejala` varchar(16) DEFAULT NULL,
  `cf` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tb_relasi`
--

INSERT INTO `tb_relasi` (`ID`, `kode_diagnosa`, `kode_gejala`, `cf`) VALUES
(143, 'P001', 'G001', 0.95),
(144, 'P001', 'G002', 0.7),
(145, 'P001', 'G003', 0.75),
(146, 'P001', 'G004', 0.9),
(148, 'P002', 'G005', 0.8),
(149, 'P002', 'G006', 0.9),
(150, 'P002', 'G007', 0.9),
(151, 'P002', 'G008', 0.85),
(152, 'P003', 'G009', 0.9),
(153, 'P003', 'G010', 0.8),
(154, 'P003', 'G011', 0.85),
(155, 'P003', 'G012', 0.9),
(156, 'P004', 'G013', 0.9),
(157, 'P004', 'G014', 0.85),
(158, 'P004', 'G015', 0.8),
(160, 'P005', 'G016', 0.85),
(161, 'P005', 'G017', 0.8),
(162, 'P005', 'G018', 0.9),
(163, 'P005', 'G019', 0.9),
(164, 'P006', 'G020', 0.8),
(165, 'P006', 'G021', 0.8),
(166, 'P006', 'G022', 0.85),
(167, 'P007', 'G023', 0.85),
(168, 'P007', 'G024', 0.85),
(169, 'P007', 'G025', 0.9),
(170, 'P008', 'G026', 0.85),
(171, 'P008', 'G027', 0.8),
(172, 'P008', 'G028', 0.9),
(173, 'P009', 'G029', 0.8),
(174, 'P009', 'G030', 0.85),
(175, 'P009', 'G031', 0.8),
(176, 'P010', 'G032', 0.95),
(177, 'P010', 'G033', 0.9),
(178, 'P010', 'G034', 0.8),
(179, 'P010', 'G035', 0.85),
(180, 'P010', 'G036', 0.8);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`user`);

--
-- Indexes for table `tb_diagnosa`
--
ALTER TABLE `tb_diagnosa`
  ADD PRIMARY KEY (`kode_diagnosa`);

--
-- Indexes for table `tb_gejala`
--
ALTER TABLE `tb_gejala`
  ADD PRIMARY KEY (`kode_gejala`);

--
-- Indexes for table `tb_konsultasi`
--
ALTER TABLE `tb_konsultasi`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tb_relasi`
--
ALTER TABLE `tb_relasi`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_konsultasi`
--
ALTER TABLE `tb_konsultasi`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
--
-- AUTO_INCREMENT for table `tb_relasi`
--
ALTER TABLE `tb_relasi`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=181;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
