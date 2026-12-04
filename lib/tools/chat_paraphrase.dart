import 'package:flutter/material.dart';

import '../profile.dart';
import '../widgets/sidebar.dart';

class ParaphraseScreen extends StatefulWidget {
  const ParaphraseScreen({super.key});

  @override
  State<ParaphraseScreen> createState() => _ParaphraseScreenState();
}

class _ParaphraseScreenState extends State<ParaphraseScreen> {
  final TextEditingController _teksController = TextEditingController();

  String _hasilParaphrase = '';

  @override
  void dispose() {
    _teksController.dispose();
    super.dispose();
  }

  void _clearTeks() {
    setState(() {
      _teksController.clear();
      _hasilParaphrase = '';
    });
  }

  void _mulaiParaphrase() {
    String input = _teksController.text.trim();

    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan teks terlebih dahulu!')),
      );
      return;
    }

    setState(() {
      _hasilParaphrase =
          'Our online paraphrasing tool uses advanced AI technology to rephrase text accurately and quickly. With this tool, you can rewrite sentences and articles while keeping their original meaning unchanged.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      drawer: const SidebarDrawer(),

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1C1C1E),
        elevation: 0.5,
        centerTitle: true,
        title: const Text('Paraphrase', style: TextStyle(fontSize: 16)),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, size: 28),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI Paraphraser',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1C1C1E),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Masukkan Teks Yang Akan Diparaphrase',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 18),

            TextField(
              controller: _teksController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Enter or paste your text...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              '86/400 Kata',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                TextButton(
                  onPressed: _clearTeks,
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF1C1C1E),
                  ),
                  child: const Text('Clear'),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: _mulaiParaphrase,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1C1C1E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.bolt, size: 18),
                  label: const Text('Paraphrase'),
                ),
              ],
            ),

            if (_hasilParaphrase.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Hasil',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C1C1E),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F8FA),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E5EA)),
                ),
                child: Text(
                  _hasilParaphrase,
                  style: const TextStyle(fontSize: 14, height: 1.5),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
