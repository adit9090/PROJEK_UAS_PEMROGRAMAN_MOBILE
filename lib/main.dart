import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const FlashLearnApp());
}

const Color primary = Color(0xFF5846E8);
const Color dark = Color(0xFF20234B);
const Color background = Color(0xFFF5F6FF);
const Color green = Color(0xFF20B879);
const Color orange = Color(0xFFFFA43A);

class FlashLearnApp extends StatelessWidget {
  const FlashLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcard App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        fontFamily: 'Arial',
      ),
      home: const HomePage(),
    );
  }
}

class Flashcard {
  final String indonesia;
  final String english;
  final String meaning;
  final String emojiCode;

  const Flashcard({
    required this.indonesia,
    required this.english,
    required this.meaning,
    required this.emojiCode,
  });

  String get imageUrl =>
      'https://fonts.gstatic.com/s/e/noto3demoji/latest/$emojiCode/512.png';
}

class Deck {
  final String title;
  final String subtitle;
  final String icon;
  final Color color;
  final List<Flashcard> cards;

  const Deck({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.cards,
  });
}

final List<Deck> decks = [
  Deck(
    title: 'Buah-buahan',
    subtitle: 'Kenali berbagai macam buah',
    icon: '🍎',
    color: const Color(0xFF22B86D),
    cards: [
      const Flashcard(
        indonesia: 'Apel',
        english: 'Apple',
        meaning: 'Buah bulat yang biasanya berwarna merah atau hijau.',
        emojiCode: '1f34e',
      ),
      const Flashcard(
        indonesia: 'Pisang',
        english: 'Banana',
        meaning: 'Buah berwarna kuning dengan bentuk memanjang.',
        emojiCode: '1f34c',
      ),
      const Flashcard(
        indonesia: 'Jeruk',
        english: 'Orange',
        meaning: 'Buah berwarna oranye dengan rasa manis atau asam.',
        emojiCode: '1f34a',
      ),
      const Flashcard(
        indonesia: 'Anggur',
        english: 'Grapes',
        meaning: 'Buah kecil yang tumbuh bergerombol.',
        emojiCode: '1f347',
      ),
      const Flashcard(
        indonesia: 'Semangka',
        english: 'Watermelon',
        meaning: 'Buah besar dengan kulit hijau dan daging merah.',
        emojiCode: '1f349',
      ),
      const Flashcard(
        indonesia: 'Stroberi',
        english: 'Strawberry',
        meaning: 'Buah kecil berwarna merah dengan biji di bagian luar.',
        emojiCode: '1f353',
      ),
      const Flashcard(
        indonesia: 'Nanas',
        english: 'Pineapple',
        meaning: 'Buah tropis dengan kulit kasar dan daun di atasnya.',
        emojiCode: '1f34d',
      ),
      const Flashcard(
        indonesia: 'Mangga',
        english: 'Mango',
        meaning: 'Buah tropis dengan daging kuning dan rasa manis.',
        emojiCode: '1f96d',
      ),
      const Flashcard(
        indonesia: 'Lemon',
        english: 'Lemon',
        meaning: 'Buah berwarna kuning dengan rasa asam.',
        emojiCode: '1f34b',
      ),
      const Flashcard(
        indonesia: 'Pir',
        english: 'Pear',
        meaning: 'Buah yang bagian bawahnya lebih besar dan rasanya manis.',
        emojiCode: '1f350',
      ),
    ],
  ),
  Deck(
    title: 'Hewan',
    subtitle: 'Belajar nama hewan di sekitar kita',
    icon: '🦁',
    color: const Color(0xFFFFA43A),
    cards: [
      const Flashcard(
        indonesia: 'Singa',
        english: 'Lion',
        meaning: 'Hewan buas besar yang dikenal sebagai raja hutan.',
        emojiCode: '1f981',
      ),
      const Flashcard(
        indonesia: 'Gajah',
        english: 'Elephant',
        meaning: 'Hewan besar yang memiliki belalai panjang.',
        emojiCode: '1f418',
      ),
      const Flashcard(
        indonesia: 'Jerapah',
        english: 'Giraffe',
        meaning: 'Hewan tinggi dengan leher yang sangat panjang.',
        emojiCode: '1f992',
      ),
      const Flashcard(
        indonesia: 'Harimau',
        english: 'Tiger',
        meaning: 'Kucing besar dengan bulu oranye dan belang hitam.',
        emojiCode: '1f405',
      ),
      const Flashcard(
        indonesia: 'Monyet',
        english: 'Monkey',
        meaning: 'Hewan primata yang pandai memanjat pohon.',
        emojiCode: '1f412',
      ),
      const Flashcard(
        indonesia: 'Kucing',
        english: 'Cat',
        meaning: 'Hewan peliharaan yang memiliki suara mengeong.',
        emojiCode: '1f431',
      ),
      const Flashcard(
        indonesia: 'Anjing',
        english: 'Dog',
        meaning: 'Hewan peliharaan yang dikenal setia kepada manusia.',
        emojiCode: '1f436',
      ),
      const Flashcard(
        indonesia: 'Kelinci',
        english: 'Rabbit',
        meaning: 'Hewan kecil bertelinga panjang yang suka melompat.',
        emojiCode: '1f430',
      ),
      const Flashcard(
        indonesia: 'Beruang',
        english: 'Bear',
        meaning: 'Hewan mamalia besar dengan tubuh berbulu tebal.',
        emojiCode: '1f43b',
      ),
      const Flashcard(
        indonesia: 'Zebra',
        english: 'Zebra',
        meaning: 'Hewan mirip kuda dengan belang hitam dan putih.',
        emojiCode: '1f993',
      ),
    ],
  ),
];

// ==================================================
// HOME PAGE
// ==================================================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> addDeck() async {
    final titleController = TextEditingController();
    final subtitleController = TextEditingController();
    final iconController = TextEditingController(text: '📚');

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Tambah Kategori'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Nama kategori'),
              ),
              TextField(
                controller: subtitleController,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi kategori',
                ),
              ),
              TextField(
                controller: iconController,
                decoration: const InputDecoration(labelText: 'Emoji kategori'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (result == true && titleController.text.trim().isNotEmpty) {
      setState(() {
        decks.add(
          Deck(
            title: titleController.text.trim(),
            subtitle: subtitleController.text.trim().isEmpty
                ? 'Kategori kosakata baru'
                : subtitleController.text.trim(),
            icon: iconController.text.trim().isEmpty
                ? '📚'
                : iconController.text.trim(),
            color: const Color(0xFF5846E8),
            cards: [],
          ),
        );
      });
    }

    titleController.dispose();
    subtitleController.dispose();
    iconController.dispose();
  }

  Future<void> addCard(Deck deck) async {
    final indonesiaController = TextEditingController();
    final englishController = TextEditingController();
    final meaningController = TextEditingController();
    final emojiController = TextEditingController(text: '1f34e');

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Tambah Kartu - ${deck.title}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: indonesiaController,
                decoration: const InputDecoration(
                  labelText: 'Kata Bahasa Indonesia',
                ),
              ),
              TextField(
                controller: englishController,
                decoration: const InputDecoration(
                  labelText: 'Jawaban Bahasa Inggris',
                ),
              ),
              TextField(
                controller: meaningController,
                decoration: const InputDecoration(
                  labelText: 'Arti / keterangan',
                ),
              ),
              TextField(
                controller: emojiController,
                decoration: const InputDecoration(
                  labelText: 'Kode emoji gambar (contoh: 1f34e)',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Simpan Kartu'),
          ),
        ],
      ),
    );

    if (result == true &&
        indonesiaController.text.trim().isNotEmpty &&
        englishController.text.trim().isNotEmpty) {
      setState(() {
        deck.cards.add(
          Flashcard(
            indonesia: indonesiaController.text.trim(),
            english: englishController.text.trim(),
            meaning: meaningController.text.trim().isEmpty
                ? 'Kosakata ${indonesiaController.text.trim()}.'
                : meaningController.text.trim(),
            emojiCode: emojiController.text.trim().isEmpty
                ? '1f4da'
                : emojiController.text.trim(),
          ),
        );
      });
    }

    indonesiaController.dispose();
    englishController.dispose();
    meaningController.dispose();
    emojiController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: primary,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.auto_stories_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Flashcard App',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: dark,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.star_rounded, color: orange),
                            SizedBox(width: 5),
                            Text(
                              'Belajar Yuk!',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: dark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(27),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4936D8), Color(0xFF8171F8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: const Text(
                                      'ENGLISH VOCABULARY',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  const Text(
                                    'Belajar Bahasa Inggris\nJadi Lebih Seru!',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 27,
                                      height: 1.2,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Tebak gambar, jawab pertanyaan,\ndan kumpulkan skor terbaikmu.',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.85),
                                      height: 1.5,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 17),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.check_circle,
                                        color: Colors.white,
                                        size: 17,
                                      ),
                                      const SizedBox(width: 7),
                                      Text(
                                        '${decks.fold<int>(0, (total, deck) => total + deck.cards.length)} kartu tersedia',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (constraints.maxWidth > 420)
                              const Expanded(
                                flex: 2,
                                child: Column(
                                  children: [
                                    Text('📚', style: TextStyle(fontSize: 70)),
                                    SizedBox(height: 5),
                                    Text(
                                      '🍎  🦁  🍌',
                                      style: TextStyle(fontSize: 30),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Learn • Play • Grow',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Pilih Kategori',
                    style: TextStyle(
                      fontSize: 24,
                      color: dark,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Pilih topik yang ingin kamu pelajari.',
                    style: TextStyle(color: Colors.blueGrey, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: OutlinedButton.icon(
                      onPressed: addDeck,
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Tambah Kategori'),
                      style: OutlinedButton.styleFrom(foregroundColor: primary),
                    ),
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth > 650;

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: decks.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: wide ? 2 : 1,
                          crossAxisSpacing: 18,
                          mainAxisSpacing: 18,
                          mainAxisExtent: 210,
                        ),
                        itemBuilder: (context, index) {
                          final deck = decks[index];

                          return DeckCard(
                            deck: deck,
                            onAddCard: () => addCard(deck),
                            onTap: () {
                              if (deck.cards.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Tambahkan kartu terlebih dahulu.',
                                    ),
                                  ),
                                );
                                return;
                              }

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => QuizPage(deck: deck),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 30),
                  Center(
                    child: Text(
                      'FLASHCARD APP • BELAJAR SEDIKIT DEMI SEDIKIT',
                      style: TextStyle(
                        color: Colors.blueGrey.shade400,
                        fontSize: 10,
                        letterSpacing: 1,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==================================================
// DECK CARD
// ==================================================

class DeckCard extends StatelessWidget {
  final Deck deck;
  final VoidCallback onTap;
  final VoidCallback onAddCard;

  const DeckCard({
    super.key,
    required this.deck,
    required this.onTap,
    required this.onAddCard,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(25),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(25),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: deck.color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        deck.icon,
                        style: const TextStyle(fontSize: 27),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      deck.title,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      deck.subtitle,
                      style: const TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        Text(
                          '${deck.cards.length} kartu',
                          style: TextStyle(
                            color: deck.color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: deck.color,
                          size: 18,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Galeri mini menampilkan seluruh gambar dalam kategori.
                  // URL gambar menggunakan koleksi Noto 3D Emoji.
                  SizedBox(
                    width: 142,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 3,
                      runSpacing: 3,
                      children: deck.cards.map((card) {
                        return SizedBox(
                          width: 24,
                          height: 24,
                          child: Image.network(
                            card.imageUrl,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.image_not_supported_outlined,
                                size: 17,
                                color: Colors.blueGrey,
                              );
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 7),
                  IconButton(
                    tooltip: 'Tambah kartu',
                    onPressed: onAddCard,
                    icon: const Icon(
                      Icons.add_circle_rounded,
                      color: primary,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================
// QUIZ PAGE
// ==================================================

class QuizPage extends StatefulWidget {
  final Deck deck;

  const QuizPage({super.key, required this.deck});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final TextEditingController answerController = TextEditingController();

  late List<Flashcard> questions;

  int currentIndex = 0;
  int score = 0;

  bool showWrong = false;
  bool isCorrect = false;
  bool isMoving = false;
  bool showAnswer = false;
  bool isFlipped = false;

  Flashcard get currentCard => questions[currentIndex];

  @override
  void initState() {
    super.initState();
    questions = List.from(widget.deck.cards);
  }

  @override
  void dispose() {
    answerController.dispose();
    super.dispose();
  }

  void checkAnswer() {
    if (isCorrect || isMoving || showAnswer) return;

    final answer = answerController.text.trim().toLowerCase();

    if (answer.isEmpty) {
      setState(() {
        showWrong = true;
      });
      return;
    }

    if (answer == currentCard.english.toLowerCase()) {
      setState(() {
        isCorrect = true;
        showWrong = false;
        score++;
        isMoving = true;
      });

      Future.delayed(const Duration(milliseconds: 1700), () {
        if (!mounted) return;

        if (currentIndex < questions.length - 1) {
          nextQuestion();
        } else {
          showResult();
        }
      });
    } else {
      setState(() {
        showWrong = true;
      });
    }
  }

  void flipCard() {
    if (isCorrect || isMoving) return;

    FocusScope.of(context).unfocus();

    setState(() {
      isFlipped = !isFlipped;
      showAnswer = isFlipped;

      if (isFlipped) {
        showWrong = false;
      }
    });
  }

  void handleSwipe(DragEndDetails details) {
    if (isCorrect || isMoving || showAnswer) return;

    final velocity = details.primaryVelocity ?? 0;

    if (velocity < -150) {
      skipQuestion();
    } else if (velocity > 150) {
      previousQuestion();
    }
  }

  void revealAnswer() {
    if (isCorrect || isMoving || showAnswer) return;

    FocusScope.of(context).unfocus();

    setState(() {
      showAnswer = true;
      isFlipped = true;
      showWrong = false;
    });
  }

  void continueAfterReveal() {
    if (!showAnswer) return;

    if (currentIndex < questions.length - 1) {
      nextQuestion();
    } else {
      showResult();
    }
  }

  void nextQuestion() {
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        answerController.clear();
        isCorrect = false;
        showWrong = false;
        isMoving = false;
        showAnswer = false;
        isFlipped = false;
      });
    } else {
      showResult();
    }
  }

  void previousQuestion() {
    if (currentIndex <= 0 || isCorrect || isMoving || showAnswer) {
      return;
    }

    setState(() {
      currentIndex--;
      answerController.clear();
      showWrong = false;
    });
  }

  void skipQuestion() {
    if (isCorrect || isMoving || showAnswer) return;

    if (currentIndex < questions.length - 1) {
      nextQuestion();
    } else {
      showResult();
    }
  }

  void shuffleQuestions() {
    setState(() {
      questions.shuffle(Random());
      currentIndex = 0;
      score = 0;
      answerController.clear();
      isCorrect = false;
      showWrong = false;
      isMoving = false;
      showAnswer = false;
      isFlipped = false;
    });
  }

  void restartQuiz() {
    setState(() {
      questions = List.from(widget.deck.cards);
      currentIndex = 0;
      score = 0;
      answerController.clear();
      isCorrect = false;
      showWrong = false;
      isMoving = false;
      showAnswer = false;
      isFlipped = false;
    });
  }

  void showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final percentage = (score / questions.length * 100).round();

        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🏆', style: TextStyle(fontSize: 65)),
              const SizedBox(height: 10),
              const Text(
                'Kuis Selesai!',
                style: TextStyle(
                  color: dark,
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Skor kamu: $score dari ${questions.length}',
                style: const TextStyle(color: Colors.blueGrey),
              ),
              const SizedBox(height: 8),
              Text(
                '$percentage%',
                style: const TextStyle(
                  color: primary,
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    restartQuiz();
                  },
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Ulangi Kuis'),
                  style: FilledButton.styleFrom(
                    backgroundColor: primary,
                    minimumSize: const Size(0, 48),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  Navigator.pop(context);
                },
                child: const Text('Kembali ke Beranda'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = (currentIndex + 1) / questions.length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded, color: dark),
        ),
        title: Text(
          widget.deck.title,
          style: const TextStyle(color: dark, fontWeight: FontWeight.w900),
        ),
        actions: [
          IconButton(
            tooltip: 'Acak soal',
            onPressed: shuffleQuestions,
            icon: const Icon(Icons.shuffle_rounded, color: primary),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'SOAL ${currentIndex + 1} DARI ${questions.length}',
                        style: const TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          '⭐ Skor: $score',
                          style: const TextStyle(
                            color: dark,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 13),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 9,
                      backgroundColor: const Color(0xFFE4E5F2),
                      color: primary,
                    ),
                  ),
                  const SizedBox(height: 23),

                  GestureDetector(
                    onHorizontalDragEnd: handleSwipe,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(27),
                        boxShadow: [
                          BoxShadow(
                            color: primary.withOpacity(0.06),
                            blurRadius: 25,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 260,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F0FF),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 14,
                                  left: 15,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Text(
                                      widget.deck.title,
                                      style: const TextStyle(
                                        color: primary,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                Center(
                                  child: GestureDetector(
                                    onTap: flipCard,
                                    child: AnimatedSwitcher(
                                      duration: const Duration(
                                        milliseconds: 450,
                                      ),
                                      transitionBuilder: (child, animation) {
                                        return RotationTransition(
                                          turns: Tween<double>(
                                            begin: 0.5,
                                            end: 1,
                                          ).animate(animation),
                                          child: child,
                                        );
                                      },
                                      child: isFlipped
                                          ? Container(
                                              key: const ValueKey(
                                                'answer-side',
                                              ),
                                              padding: const EdgeInsets.all(20),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const Icon(
                                                    Icons.check_circle_rounded,
                                                    color: green,
                                                    size: 42,
                                                  ),
                                                  const SizedBox(height: 10),
                                                  Text(
                                                    currentCard.english,
                                                    textAlign: TextAlign.center,
                                                    style: const TextStyle(
                                                      color: dark,
                                                      fontSize: 30,
                                                      fontWeight:
                                                          FontWeight.w900,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 6),
                                                  const Text(
                                                    'Jawaban Bahasa Inggris',
                                                    style: TextStyle(
                                                      color: Colors.blueGrey,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          : Padding(
                                              key: ValueKey(
                                                currentCard.emojiCode,
                                              ),
                                              padding: const EdgeInsets.all(35),
                                              child: Image.network(
                                                currentCard.imageUrl,
                                                fit: BoxFit.contain,
                                                loadingBuilder:
                                                    (context, child, progress) {
                                                      if (progress == null) {
                                                        return child;
                                                      }

                                                      return const Center(
                                                        child:
                                                            CircularProgressIndicator(
                                                              color: primary,
                                                            ),
                                                      );
                                                    },
                                                errorBuilder:
                                                    (
                                                      context,
                                                      error,
                                                      stackTrace,
                                                    ) {
                                                      return const Center(
                                                        child: Icon(
                                                          Icons
                                                              .image_not_supported,
                                                          size: 60,
                                                          color:
                                                              Colors.blueGrey,
                                                        ),
                                                      );
                                                    },
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: primary.withOpacity(0.09),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Text(
                              'TEBAK KOSAKATA',
                              style: TextStyle(
                                color: primary,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Apa bahasa Inggrisnya\n"${currentCard.indonesia}"?',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: dark,
                              fontSize: 25,
                              height: 1.3,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 9),
                          const Text(
                            'Perhatikan gambar dan masukkan jawabanmu.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 21),
                          TextField(
                            controller: answerController,
                            enabled: !isCorrect && !showAnswer,
                            textAlign: TextAlign.center,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => checkAnswer(),
                            decoration: InputDecoration(
                              hintText: 'Ketik jawaban di sini...',
                              prefixIcon: const Icon(Icons.edit_rounded),
                              filled: true,
                              fillColor: const Color(0xFFF5F6FC),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: primary,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 13),
                          if (showWrong && !isCorrect)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(13),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFEEEE),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.cancel_rounded, color: Colors.red),
                                  SizedBox(width: 9),
                                  Expanded(
                                    child: Text(
                                      'Belum tepat! Coba lagi sampai benar.',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (isCorrect || showAnswer)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE9F9F0),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        isCorrect
                                            ? Icons.check_circle_rounded
                                            : Icons.lightbulb_rounded,
                                        color: isCorrect ? green : orange,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        isCorrect
                                            ? 'Benar! Hebat sekali!'
                                            : 'Jawaban yang benar:',
                                        style: TextStyle(
                                          color: isCorrect
                                              ? const Color(0xFF15803D)
                                              : const Color(0xFFB76A00),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 13),
                                  Text(
                                    currentCard.english,
                                    style: const TextStyle(
                                      color: dark,
                                      fontSize: 28,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    'Artinya: ${currentCard.meaning}',
                                    style: const TextStyle(
                                      color: Color(0xFF166534),
                                      height: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    isCorrect ? 'Menuju soal berikutnya...' : 'Pelajari jawaban ini, lalu tekan Lanjutkan.',
                                    style: TextStyle(
                                      color: isCorrect
                                          ? const Color(0xFF15803D)
                                          : const Color(0xFFB76A00),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 15),
                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              onPressed: isCorrect || showAnswer
                                  ? null
                                  : () {
                                      FocusScope.of(context).unfocus();
                                      checkAnswer();
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primary,
                                foregroundColor: Colors.white,
                                disabledBackgroundColor: primary,
                                elevation: 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isCorrect
                                        ? Icons.check_circle
                                        : Icons.send_rounded,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 9),
                                  Text(
                                    isCorrect
                                        ? 'Jawaban Benar'
                                        : 'Periksa Jawaban',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (!isCorrect && !showAnswer) ...[
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: OutlinedButton.icon(
                                onPressed: revealAnswer,
                                icon: const Icon(
                                  Icons.lightbulb_outline_rounded,
                                ),
                                label: const Text('Lihat Jawaban'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: orange,
                                  side: const BorderSide(color: orange),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                            ),
                          ],
                          if (showAnswer && !isCorrect) ...[
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton.icon(
                                onPressed: continueAfterReveal,
                                icon: const Icon(Icons.arrow_forward_rounded),
                                label: const Text('Lanjutkan'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primary,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed:
                              currentIndex == 0 ||
                                  isCorrect ||
                                  isMoving ||
                                  showAnswer
                              ? null
                              : previousQuestion,
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: const Text('Sebelumnya'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 50),
                            foregroundColor: primary,
                            side: const BorderSide(color: primary),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: isCorrect || isMoving || showAnswer
                              ? null
                              : skipQuestion,
                          icon: const Icon(Icons.skip_next_rounded),
                          label: const Text('Lewati Soal'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 50),
                            foregroundColor: primary,
                            side: const BorderSide(color: primary),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
