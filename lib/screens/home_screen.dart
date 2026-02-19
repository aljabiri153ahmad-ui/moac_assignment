import 'package:flutter/material.dart';
import 'package:moac/screens/quiz_screen.dart';
import 'package:moac/screens/rating_screen.dart';
import 'package:moac/screens/video_screen.dart';
import 'job_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IT Careers Guide'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const Text(
            'An educational app that introduces students to the most important IT careers such as Programmer, Data Analyst, Cybersecurity Specialist, Mobile App Developer, and Network Specialist.',
            style: TextStyle(fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 16),
          // Action buttons
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const VideoScreen()),
              );
            },

            child: const Text('Intro Video'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              );
            },

            child: const Text('Quiz (10 MCQ)'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RatingScreen()),
              );
            },

            child: const Text('Rate the App'),
          ),
           const Text(
            'Careers',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          // Job cards
          _jobCard(
            title: 'Programmer',
            description:
                'Writes code using languages like C++, Java, and Python.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const JobDetailsScreen(
                    title: 'Programmer',
                    imagePath: 'assets/images/programmer.png',
                    overview:
                        'A Programmer writes code to build software, fix bugs, and implement features using languages like C++, Java, or Python.',
                    tasks: [
                      'Write and maintain code',
                      'Fix bugs and improve performance',
                      'Test features and ensure quality',
                      'Use Git for version control',
                    ],
                    skills: [
                      'Problem-solving',
                      'Logical thinking',
                      'Algorithm basics',
                      'Clean code practices',
                    ],
                    tools: [
                      'VS Code',
                      'Git',
                      'C++ / Java / Python',
                      'Debugging tools',
                    ],
                  ),
                ),
              );
            },
          ),

          _jobCard(
            title: 'Data Analyst',
            description:
                'Analyzes data and creates reports to support decisions.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const JobDetailsScreen(
                    title: 'Data Analyst',
                    imagePath: 'assets/images/data_analyst.png',
                    overview:
                        'A Data Analyst collects, cleans, and analyzes data to produce insights and reports that help organizations make better decisions.',
                    tasks: [
                      'Clean and prepare data',
                      'Analyze trends and patterns',
                      'Build reports and dashboards',
                      'Explain insights clearly',
                    ],
                    skills: [
                      'Analytical thinking',
                      'Basic statistics',
                      'Attention to detail',
                      'Communication',
                    ],
                    tools: [
                      'Excel',
                      'SQL',
                      'Power BI / Tableau',
                      'Python (optional)',
                    ],
                  ),
                ),
              );
            },
          ),

          _jobCard(
            title: 'Cybersecurity Specialist',
            description: 'Protects systems and networks from cyber attacks.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const JobDetailsScreen(
                    title: 'Cybersecurity Specialist',
                    imagePath: "assets/images/cybersecurity.png",
                    overview:
                        'A Cybersecurity Specialist protects systems and networks by monitoring threats, scanning vulnerabilities, and responding to incidents.',
                    tasks: [
                      'Monitor security events',
                      'Scan for vulnerabilities',
                      'Apply security policies',
                      'Handle security incidents',
                    ],
                    skills: [
                      'Security mindset',
                      'Networking basics',
                      'Critical thinking',
                      'Linux basics',
                    ],
                    tools: [
                      'Firewalls',
                      'SIEM tools',
                      'Vulnerability scanners',
                      'Linux security tools',
                    ],
                  ),
                ),
              );
            },
          ),

          _jobCard(
            title: 'Mobile App Developer',
            description: 'Builds mobile applications using Flutter.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const JobDetailsScreen(
                    title: 'Mobile App Developer',
                    imagePath: 'assets/images/mobile_dev.png',
                    overview:
                        'A Mobile App Developer builds mobile apps, designs UI screens, integrates APIs, and tests apps across devices. Flutter is a popular tool for this.',
                    tasks: [
                      'Design UI screens',
                      'Integrate REST APIs',
                      'Test on multiple devices',
                      'Prepare app for release',
                    ],
                    skills: [
                      'UI/UX basics',
                      'State management basics',
                      'Debugging',
                      'Clean architecture basics',
                    ],
                    tools: [
                      'Flutter',
                      'Dart',
                      'Firebase (optional)',
                      'REST APIs',
                    ],
                  ),
                ),
              );
            },
          ),

          _jobCard(
            title: 'Network Specialist',
            description: 'Manages and maintains computer networks.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const JobDetailsScreen(
                    title: 'Network Specialist',
                    imagePath: 'assets/images/network.png',
                    overview:
                        'A Network Specialist configures routers and switches, troubleshoots connectivity issues, monitors network performance, and improves network security.',
                    tasks: [
                      'Configure Router and Switch devices',
                      'Troubleshoot network issues',
                      'Monitor performance and availability',
                      'Improve network security',
                    ],
                    skills: [
                      'Networking fundamentals',
                      'Troubleshooting',
                      'Subnetting basics',
                      'Documentation',
                    ],
                    tools: [
                      'Cisco devices',
                      'Wireshark',
                      'IP/Subnetting',
                      'Network monitoring tools',
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget _jobCard({
  required String title,
  required String description,
  required VoidCallback onTap,
}) {
  return Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(description),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    ),
  );
}
