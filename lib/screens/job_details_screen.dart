import 'package:flutter/material.dart';

class JobDetailsScreen extends StatelessWidget {
  final String title;
  final String overview;
  final List<String> tasks;
  final List<String> skills;
  final List<String> tools;
  final String imagePath;


  const JobDetailsScreen({
  super.key,
  required this.title,
  required this.imagePath,
  required this.overview,
  required this.tasks,
  required this.skills,
  required this.tools,
});


  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _bulletList(List<String> items) {
    return Column(
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  ', style: TextStyle(fontSize: 16)),
                  Expanded(child: Text(item, style: const TextStyle(fontSize: 14, height: 1.35))),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
                    ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              imagePath,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 180,
                alignment: Alignment.center,
                color: Colors.black12,
                child: const Icon(Icons.image_not_supported_outlined, size: 50),
              ),
            ),
          ),

          _sectionTitle('Overview'),
          Text(overview, style: const TextStyle(fontSize: 14, height: 1.4)),

          _sectionTitle('Tasks'),
          _bulletList(tasks),

          _sectionTitle('Skills'),
          _bulletList(skills),

          _sectionTitle('Tools/Tech'),
          _bulletList(tools),
        ],
      ),
    );
  }
}
