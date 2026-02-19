import 'package:flutter/material.dart';
import '../data/quiz_data.dart';
import 'result_screen.dart';
import 'package:audioplayers/audioplayers.dart';


class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  int currentIndex = 0;
  int score = 0;
  int? selectedIndex;
  bool answered = false;

  void selectAnswer(int index) {
  if (answered) return;

  setState(() {
    selectedIndex = index;
    answered = true;

    final correct = quizQuestions[currentIndex].correctIndex;
    if (index == correct) {
      score++;
      _audioPlayer.play(AssetSource('sounds/correct.mp3'));
    }
    else{
       _audioPlayer.play(AssetSource('sounds/wrong.mp3'));
    }
  });
}

@override
void dispose() {
  _audioPlayer.dispose();
  super.dispose();
}


  void nextQuestion() {
    if (!answered) return;

    if (currentIndex < quizQuestions.length - 1) {
      setState(() {
        currentIndex++;
        selectedIndex = null;
        answered = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(score: score, total: quizQuestions.length),
        ),
      );
    }
  }

  Color? optionColor(int index) {
    if (!answered) return null;

    final correct = quizQuestions[currentIndex].correctIndex;
    if (index == correct) return Colors.green.withOpacity(0.15);
    if (selectedIndex == index && index != correct) return Colors.red.withOpacity(0.15);
    return null;
  }

  IconData? optionIcon(int index) {
    if (!answered) return null;

    final correct = quizQuestions[currentIndex].correctIndex;
    if (index == correct) return Icons.check_circle;
    if (selectedIndex == index && index != correct) return Icons.cancel;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final q = quizQuestions[currentIndex];
    final isLast = currentIndex == quizQuestions.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${currentIndex + 1} / ${quizQuestions.length}',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              q.question,
              style: const TextStyle(fontSize: 16, height: 1.3),
            ),
            const SizedBox(height: 14),

            ...List.generate(q.options.length, (i) {
              return Card(
                color: optionColor(i),
                child: ListTile(
                  title: Text(q.options[i]),
                  leading: optionIcon(i) != null ? Icon(optionIcon(i)) : null,
                  onTap: () => selectAnswer(i),
                ),
              );
            }),

            const Spacer(),

            ElevatedButton(
              onPressed: answered ? nextQuestion : null,
              child: Text(isLast ? 'Finish' : 'Next'),
            ),
          ],
        ),
      ),
    );
  }
}
