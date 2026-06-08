import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/bogor_data.dart';
import '../models/app_provider.dart';
import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<_QuizQuestion> _questions;

  int _currentIndex = 0;
  int? _selectedIndex;
  int _score = 0;
  bool _isAnswered = false;
  bool _showResult = false;

  @override
  void initState() {
    super.initState();
    _questions = _buildQuestions()..shuffle(Random());
  }

  void _chooseAnswer(int index) {
    if (_isAnswered) return;

    setState(() {
      _selectedIndex = index;
    });
  }

  void _submitAnswer() {
    if (_selectedIndex == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih jawaban dulu, boy.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final question = _questions[_currentIndex];

    setState(() {
      _isAnswered = true;
      if (_selectedIndex == question.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex == _questions.length - 1) {
      setState(() {
        _showResult = true;
      });
      return;
    }

    setState(() {
      _currentIndex++;
      _selectedIndex = null;
      _isAnswered = false;
    });
  }

  void _restartQuiz() {
    setState(() {
      _questions = _buildQuestions()..shuffle(Random());
      _currentIndex = 0;
      _selectedIndex = null;
      _score = 0;
      _isAnswered = false;
      _showResult = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text(
          'Kuis Bogor',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _showResult
          ? _buildResultScreen()
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(progress),
                  const SizedBox(height: 16),
                  _buildQuestionImage(question),
                  const SizedBox(height: 18),
                  Text(
                    'Pertanyaan ${_currentIndex + 1} dari ${_questions.length}',
                    style: const TextStyle(
                      color: AppTheme.primaryGreen,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    question.question,
                    style: const TextStyle(
                      color: AppTheme.textDark,
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(question.options.length, (index) {
                    return _buildOptionCard(
                      question: question,
                      index: index,
                    );
                  }),
                  if (_isAnswered) ...[
                    const SizedBox(height: 16),
                    _buildExplanationCard(question),
                  ],
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _isAnswered ? _nextQuestion : _submitAnswer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryGreen,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: Text(
                        _isAnswered
                            ? (_currentIndex == _questions.length - 1
                                ? 'Lihat Skor'
                                : 'Lanjut')
                            : 'Cek Jawaban',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildHeader(double progress) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primaryGreen,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryGreen.withOpacity(0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.14),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.quiz_rounded,
              color: Colors.white,
              size: 29,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Uji Pengetahuanmu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Wisata, kuliner, dan hidden gem Bogor.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.76),
                    fontSize: 12.5,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: Colors.white.withOpacity(0.18),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionImage(_QuizQuestion question) {
    return Container(
      height: 205,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            question.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _buildImageFallback(question.type),
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return _buildImageFallback(question.type, isLoading: true);
            },
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.02),
                  Colors.black.withOpacity(0.52),
                ],
              ),
            ),
          ),
          Positioned(
            left: 14,
            bottom: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    question.type == _QuizType.wisata
                        ? Icons.terrain_rounded
                        : Icons.restaurant_rounded,
                    color: question.type == _QuizType.wisata
                        ? AppTheme.primaryGreen
                        : const Color(0xFFC1121F),
                    size: 15,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    question.type == _QuizType.wisata ? 'Wisata' : 'Kuliner',
                    style: TextStyle(
                      color: question.type == _QuizType.wisata
                          ? AppTheme.primaryGreen
                          : const Color(0xFFC1121F),
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required _QuizQuestion question,
    required int index,
  }) {
    final isSelected = _selectedIndex == index;
    final isCorrect = question.correctIndex == index;
    final isWrongSelected = _isAnswered && isSelected && !isCorrect;

    Color borderColor = Colors.black.withOpacity(0.045);
    Color backgroundColor = Colors.white;
    Color iconColor = AppTheme.textLight;
    IconData icon = Icons.circle_outlined;

    if (isSelected && !_isAnswered) {
      borderColor = AppTheme.primaryGreen;
      backgroundColor = AppTheme.primaryGreen.withOpacity(0.08);
      iconColor = AppTheme.primaryGreen;
      icon = Icons.radio_button_checked_rounded;
    }

    if (_isAnswered && isCorrect) {
      borderColor = AppTheme.primaryGreen;
      backgroundColor = AppTheme.primaryGreen.withOpacity(0.10);
      iconColor = AppTheme.primaryGreen;
      icon = Icons.check_circle_rounded;
    }

    if (isWrongSelected) {
      borderColor = const Color(0xFFE63946);
      backgroundColor = const Color(0xFFE63946).withOpacity(0.08);
      iconColor = const Color(0xFFE63946);
      icon = Icons.cancel_rounded;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => _chooseAnswer(index),
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderColor, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.035),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 23),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  question.options[index],
                  style: const TextStyle(
                    color: AppTheme.textDark,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExplanationCard(_QuizQuestion question) {
    final isCorrect = _selectedIndex == question.correctIndex;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isCorrect
            ? AppTheme.primaryGreen.withOpacity(0.10)
            : const Color(0xFFE63946).withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCorrect
              ? AppTheme.primaryGreen.withOpacity(0.18)
              : const Color(0xFFE63946).withOpacity(0.16),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isCorrect ? Icons.emoji_events_rounded : Icons.lightbulb_rounded,
            color: isCorrect ? AppTheme.primaryGreen : const Color(0xFFE63946),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              isCorrect
                  ? 'Benar! ${question.explanation}'
                  : 'Belum tepat. ${question.explanation}',
              style: TextStyle(
                color:
                    isCorrect ? AppTheme.primaryGreen : const Color(0xFFE63946),
                fontSize: 12.5,
                height: 1.45,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultScreen() {
    final percentage = (_score / _questions.length) * 100;

    String title;
    String message;
    IconData icon;

    if (percentage >= 85) {
      title = 'Jago Banget!';
      message =
          'Kamu kelihatan sudah cukup kenal Bogor. Cocok jadi guide dadakan nih.';
      icon = Icons.emoji_events_rounded;
    } else if (percentage >= 60) {
      title = 'Lumayan Mantap!';
      message =
          'Pengetahuanmu sudah oke. Tinggal tambah beberapa spot dan kuliner khas lagi.';
      icon = Icons.thumb_up_alt_rounded;
    } else {
      title = 'Masih Bisa Naik Lagi';
      message =
          'Belum apa-apa, ini justru alasan bagus buat eksplor Bogor lebih jauh.';
      icon = Icons.explore_rounded;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 38, 22, 120),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryGreen.withOpacity(0.20),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 86,
                  height: 86,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 46,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.78),
                    fontSize: 13,
                    height: 1.45,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Skor $_score / ${_questions.length}',
                    style: const TextStyle(
                      color: AppTheme.primaryGreen,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _buildResultInfoTile(
            icon: Icons.quiz_rounded,
            title: 'Total Pertanyaan',
            value: '${_questions.length} soal',
          ),
          const SizedBox(height: 10),
          _buildResultInfoTile(
            icon: Icons.check_circle_rounded,
            title: 'Jawaban Benar',
            value: '$_score soal',
          ),
          const SizedBox(height: 10),
          _buildResultInfoTile(
            icon: Icons.percent_rounded,
            title: 'Nilai',
            value: '${percentage.toStringAsFixed(0)}%',
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _restartQuiz,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Ulangi Kuis'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () {
                context.read<AppProvider>().setNavIndex(0);
              },
              icon: const Icon(Icons.home_rounded),
              label: const Text('Kembali ke Beranda'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.primaryGreen,
                side: BorderSide(
                  color: AppTheme.primaryGreen.withOpacity(0.35),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultInfoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: AppTheme.primaryGreen,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppTheme.textDark,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.primaryGreen,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageFallback(
    _QuizType type, {
    bool isLoading = false,
  }) {
    final isWisata = type == _QuizType.wisata;
    final color = isWisata ? AppTheme.primaryGreen : const Color(0xFFC1121F);
    final light = isWisata ? const Color(0xFFD8F3DC) : const Color(0xFFFFE8D6);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            light,
            Colors.white,
          ],
        ),
      ),
      child: Center(
        child: isLoading
            ? CircularProgressIndicator(color: color)
            : Icon(
                isWisata ? Icons.landscape_rounded : Icons.restaurant_rounded,
                color: color,
                size: 56,
              ),
      ),
    );
  }

  List<_QuizQuestion> _buildQuestions() {
    return [
      _QuizQuestion(
        question:
            'Tempat mana yang dikenal sebagai ikon hijau Kota Bogor dan cocok untuk jalan santai?',
        options: [
          'Kebun Raya Bogor',
          'The Jungle Waterpark',
          'Museum PETA',
          'Bukit Alesano',
        ],
        correctIndex: 0,
        explanation:
            'Kebun Raya Bogor adalah ikon hijau kota dengan area luas, teduh, dan cocok untuk wisata keluarga.',
        imageUrl: BogorPhotos.kebunRaya,
        type: _QuizType.wisata,
      ),
      _QuizQuestion(
        question:
            'Curug Leuwi Hejo dikenal sebagai hidden gem air terjun di kawasan mana?',
        options: [
          'Cisarua',
          'Sentul / Sukamakmur',
          'Bogor Barat',
          'Pusat Kota Bogor',
        ],
        correctIndex: 1,
        explanation:
            'Curug Leuwi Hejo berada di kawasan Sentul-Sukamakmur dan dikenal dengan kolam alami kehijauan.',
        imageUrl: BogorPhotos.leuwiHejo,
        type: _QuizType.wisata,
      ),
      _QuizQuestion(
        question:
            'Tempat wisata yang cocok untuk melihat satwa dan punya konsep konservasi adalah...',
        options: [
          'Situ Gede',
          'Devoyage Bogor',
          'Taman Safari Indonesia',
          'Museum Zoologi Bogor',
        ],
        correctIndex: 2,
        explanation:
            'Taman Safari Indonesia menggabungkan wisata satwa, konservasi, dan rekreasi keluarga.',
        imageUrl: BogorPhotos.tamanSafari,
        type: _QuizType.wisata,
      ),
      _QuizQuestion(
        question:
            'Museum di Bogor yang cocok untuk belajar tentang satwa dan keanekaragaman hayati adalah...',
        options: [
          'Museum Zoologi Bogor',
          'Museum PETA',
          'Istana Bogor',
          'Kampoeng Wisata Cinangneng',
        ],
        correctIndex: 0,
        explanation:
            'Museum Zoologi Bogor menyimpan koleksi satwa dan cocok untuk wisata edukasi.',
        imageUrl: BogorPhotos.museumZoologi,
        type: _QuizType.wisata,
      ),
      _QuizQuestion(
        question:
            'Pura Parahyangan Agung Jagatkarta lebih cocok masuk kategori wisata apa?',
        options: [
          'Waterpark',
          'Budaya dan religi',
          'Kuliner malam',
          'Street food',
        ],
        correctIndex: 1,
        explanation:
            'Pura Jagatkarta adalah tempat ibadah dengan nilai budaya, religi, dan arsitektur yang kuat.',
        imageUrl: BogorPhotos.puraJagatkarta,
        type: _QuizType.wisata,
      ),
      _QuizQuestion(
        question: 'Taman Wisata Alam Gunung Pancar terkenal dengan suasana...',
        options: [
          'Hutan pinus dan camping',
          'Museum sejarah',
          'Danau di tengah kota',
          'Kawasan pecinan',
        ],
        correctIndex: 0,
        explanation:
            'Gunung Pancar dikenal dengan hutan pinus, camping, dan suasana healing di Sentul.',
        imageUrl: BogorPhotos.gunungPancar,
        type: _QuizType.wisata,
      ),
      _QuizQuestion(
        question:
            'Kuliner khas Bogor yang berisi mi, risol, daging, dan kuah gurih adalah...',
        options: [
          'Doclang',
          'Soto Mie Bogor',
          'Mie Glosor',
          'Lumpia Basah',
        ],
        correctIndex: 1,
        explanation:
            'Soto Mie Bogor biasanya berisi mi, risol, daging, dan kuah gurih khas Bogor.',
        imageUrl: BogorPhotos.sotoMie,
        type: _QuizType.kuliner,
      ),
      _QuizQuestion(
        question: 'Roti Unyil Venus paling cocok dikategorikan sebagai...',
        options: [
          'Oleh-oleh khas',
          'Wisata alam',
          'Museum kuliner',
          'Kuliner pedas',
        ],
        correctIndex: 0,
        explanation:
            'Roti Unyil Venus adalah salah satu oleh-oleh paling populer dari Bogor.',
        imageUrl: BogorPhotos.rotiUnyil,
        type: _QuizType.kuliner,
      ),
      _QuizQuestion(
        question:
            'Laksa Bogor punya ciri khas rasa dari campuran santan, kemangi, dan...',
        options: [
          'Keju',
          'Oncom',
          'Cokelat',
          'Kopi',
        ],
        correctIndex: 1,
        explanation:
            'Laksa Bogor khas dengan kuah santan, oncom, bihun, dan kemangi.',
        imageUrl: BogorPhotos.laksa,
        type: _QuizType.kuliner,
      ),
      _QuizQuestion(
        question: 'Toge Goreng Bogor biasanya punya rasa khas dari bumbu...',
        options: [
          'Tauco',
          'Mayones',
          'Karamel',
          'Keju',
        ],
        correctIndex: 0,
        explanation:
            'Toge Goreng Bogor dikenal dengan bumbu tauco yang gurih-manis.',
        imageUrl: BogorPhotos.togeGoreng,
        type: _QuizType.kuliner,
      ),
      _QuizQuestion(
        question: 'Doclang paling cocok dimakan saat...',
        options: [
          'Sarapan pagi',
          'Tengah malam',
          'Setelah berenang',
          'Saat naik perahu',
        ],
        correctIndex: 0,
        explanation:
            'Doclang adalah kuliner sarapan khas Bogor yang berisi lontong, tahu, kentang, telur, dan bumbu kacang.',
        imageUrl: BogorPhotos.doclang,
        type: _QuizType.kuliner,
      ),
      _QuizQuestion(
        question: 'Lumpia Basah Suryakencana termasuk jenis kuliner...',
        options: [
          'Street food',
          'Waterpark food',
          'Museum food',
          'Fine dining',
        ],
        correctIndex: 0,
        explanation:
            'Lumpia Basah Suryakencana adalah jajanan street food yang populer di kawasan Suryakencana.',
        imageUrl: BogorPhotos.lumpiaBasah,
        type: _QuizType.kuliner,
      ),
    ];
  }
}

enum _QuizType {
  wisata,
  kuliner,
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String imageUrl;
  final _QuizType type;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.imageUrl,
    required this.type,
  });
}
