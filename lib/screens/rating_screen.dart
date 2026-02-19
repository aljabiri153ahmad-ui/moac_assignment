import 'package:flutter/material.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int rating = 0;
  final TextEditingController commentController = TextEditingController();

  void setRating(int value) {
    setState(() => rating = value);
  }

  void submit() {
    if (rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a rating (1–5).')),
      );
      return;
    }

    
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Thank you!'),
        content: Text(
          'Your rating: $rating/5\n'
          '${commentController.text.trim().isEmpty ? '' : '\nComment:\n${commentController.text.trim()}'}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); 
              Navigator.pop(context); 
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget star(int index) {
    final isFilled = index <= rating;
    return IconButton(
      onPressed: () => setRating(index),
      icon: Icon(
        isFilled ? Icons.star : Icons.star_border,
        size: 36,
      ),
      tooltip: '$index star',
    );
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rate the App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'How would you rate this app?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                star(1),
                star(2),
                star(3),
                star(4),
                star(5),
              ],
            ),

            const SizedBox(height: 6),
            Text(
              rating == 0 ? 'No rating selected' : 'Selected: $rating/5',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 18),
            const Text(
              'Optional comment:',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: commentController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Write a short feedback (optional)',
                border: OutlineInputBorder(),
              ),
            ),

            const Spacer(),

            ElevatedButton.icon(
              onPressed: submit,
              icon: const Icon(Icons.send),
              label: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
