class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

const List<QuizQuestion> quizQuestions = [
  QuizQuestion(
    question: 'Which role focuses on protecting systems and networks from attacks?',
    options: ['Programmer', 'Data Analyst', 'Cybersecurity Specialist', 'Mobile App Developer'],
    correctIndex: 2,
  ),
  QuizQuestion(
    question: 'Which tool is commonly used for data analysis and reporting?',
    options: ['Excel', 'Photoshop', 'Blender', 'Unity'],
    correctIndex: 0,
  ),
  QuizQuestion(
    question: 'Git is mainly used for:',
    options: ['Version control', 'Video editing', 'Drawing', 'Music production'],
    correctIndex: 0,
  ),
  QuizQuestion(
    question: 'A Network Specialist commonly works with:',
    options: ['Routers and Switches', 'Cameras only', 'Printers only', 'Monitors only'],
    correctIndex: 0,
  ),
  QuizQuestion(
    question: 'Flutter is used to build:',
    options: ['Mobile apps', 'Only databases', 'Only spreadsheets', 'Only emails'],
    correctIndex: 0,
  ),
  QuizQuestion(
    question: 'SQL is mainly used for:',
    options: ['Database queries', 'Image editing', 'Video streaming', 'Audio mixing'],
    correctIndex: 0,
  ),
  QuizQuestion(
    question: 'Which role often uses Power BI or Tableau?',
    options: ['Programmer', 'Data Analyst', 'Network Specialist', 'Mobile App Developer'],
    correctIndex: 1,
  ),
  QuizQuestion(
    question: 'A Programmer often needs to:',
    options: ['Fix bugs', 'Install Wi-Fi cables', 'Repair printers', 'Design posters'],
    correctIndex: 0,
  ),
  QuizQuestion(
    question: 'Cybersecurity work often includes:',
    options: ['Vulnerability scanning', 'Photo filters', '3D printing', 'Keyboard cleaning'],
    correctIndex: 0,
  ),
  QuizQuestion(
    question: 'UI in app development refers to:',
    options: ['User Interface', 'Universal Internet', 'Unique Input', 'User Index'],
    correctIndex: 0,
  ),
];
