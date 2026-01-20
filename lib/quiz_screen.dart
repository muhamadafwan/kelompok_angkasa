import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // --- DATA SOAL KUIS ---
  final List<Map<String, dynamic>> _questions = [
    {
      "question": "Planet manakah yang paling dekat dengan Matahari?",
      "options": ["Venus", "Bumi", "Merkurius", "Mars"],
      "answer": "Merkurius"
    },
    {
      "question": "Planet apa yang dijuluki sebagai 'Planet Merah'?",
      "options": ["Jupiter", "Mars", "Saturnus", "Matahari"],
      "answer": "Mars"
    },
    {
      "question": "Planet terbesar di Tata Surya kita adalah...",
      "options": ["Bumi", "Jupiter", "Uranus", "Neptunus"],
      "answer": "Jupiter"
    },
    {
      "question": "Planet manakah yang terkenal dengan cincin indahnya?",
      "options": ["Saturnus", "Venus", "Merkurius", "Mars"],
      "answer": "Saturnus"
    },
    {
      "question": "Satu-satunya planet yang diketahui memiliki kehidupan adalah...",
      "options": ["Mars", "Bumi", "Jupiter", "Venus"],
      "answer": "Bumi"
    },
     {
      "question": "Pusat tata surya kita adalah...",
      "options": ["Bumi", "Bulan", "Matahari", "Black Hole"],
      "answer": "Matahari"
    },
  ];

  int _currentIndex = 0;
  int _score = 0;
  bool _isFinished = false;

  void _answerQuestion(String selectedOption) {
    bool isCorrect = _questions[_currentIndex]['answer'] == selectedOption;

    if (isCorrect) {
      setState(() {
        _score += 20; // Poin per soal (bisa disesuaikan)
      });
    }

    // Tampilkan notifikasi benar/salah
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isCorrect ? "Benar! 🎉" : "Salah! Jawaban: ${_questions[_currentIndex]['answer']}",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: isCorrect ? Colors.green : Colors.redAccent,
        duration: const Duration(milliseconds: 600),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
      ),
    );

    // Lanjut ke soal berikutnya atau selesai
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          if (_currentIndex < _questions.length - 1) {
            _currentIndex++;
          } else {
            _isFinished = true;
          }
        });
      }
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _isFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19), // Warna latar belakang gelap
      appBar: AppBar(
        title: const Text("Kuis Antariksa", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0B0F19), Color(0xFF1B263B)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: _isFinished ? _buildResultScreen() : _buildQuizScreen(),
        ),
      ),
    );
  }

  // --- TAMPILAN SOAL ---
  Widget _buildQuizScreen() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          "Pertanyaan ${_currentIndex + 1} / ${_questions.length}",
          style: const TextStyle(color: Colors.white54, fontSize: 16),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),

        // Kartu Pertanyaan
        Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white24),
          ),
          child: Text(
            _questions[_currentIndex]['question'],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 30),

        // Daftar Pilihan Jawaban
        ...(_questions[_currentIndex]['options'] as List<String>).map((option) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: ElevatedButton(
              onPressed: () => _answerQuestion(option),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent.withOpacity(0.2),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  side: const BorderSide(color: Colors.blueAccent),
                ),
                elevation: 0,
              ),
              child: Text(
                option,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
          );
        }),
      ],
    );
  }

  // --- TAMPILAN HASIL ---
  Widget _buildResultScreen() {
    // Hitung persentase skor
    // Misalnya total skor maksimal = jumlah soal * 20
    int maxScore = _questions.length * 20;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.emoji_events_rounded, size: 100, color: Colors.amber),
        const SizedBox(height: 20),
        const Text(
          "Kuis Selesai!",
          style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          "Skor Kamu",
          style: const TextStyle(color: Colors.white70, fontSize: 18),
        ),
        Text(
          "$_score / $maxScore",
          style: TextStyle(
            color: _score > (maxScore / 2) ? Colors.greenAccent : Colors.orangeAccent,
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 50),

        // Tombol Main Lagi
        ElevatedButton.icon(
          onPressed: _resetQuiz,
          icon: const Icon(Icons.refresh),
          label: const Text("Main Lagi"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 20),

        // Tombol Kembali ke Menu
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Kembali ke Menu Utama", style: TextStyle(color: Colors.white54)),
        ),
      ],
    );
  }
}
