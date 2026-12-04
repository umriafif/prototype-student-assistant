import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../profile.dart';
import '../widgets/sidebar.dart';

class GrammarScreen extends StatefulWidget {
  const GrammarScreen({super.key});

  @override
  State<GrammarScreen> createState() => _GrammarScreenState();
}

class _GrammarScreenState extends State<GrammarScreen> {
  final TextEditingController _teksController = TextEditingController();

  List<String> _daftarHasil = [];

  @override
  void dispose() {
    _teksController.dispose();
    super.dispose();
  }

  void _cekGrammar() {
    String input = _teksController.text.trim();

    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan teks terlebih dahulu!')),
      );
      return;
    }

    setState(() {
      _daftarHasil = [
        "The revenue growth was substantial, but it didn't match my expectations.",
        "Their sales earnings have increased dramatically, which was quite unexpected.",
        "I did not foresee such a significant rise in their sales revenues.",
      ];
    });
  }

  void _salinTeks(String teks) {
    Clipboard.setData(ClipboardData(text: teks));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Teks berhasil disalin ke clipboard!')),
    );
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
        title: const Text('Grammar', style: TextStyle(fontSize: 16)),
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
              'AI Grammar Checker',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1C1C1E),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Masukkan Teks Yang Akan Dicek',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 18),

            TextField(
              controller: _teksController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Enter text to check...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _cekGrammar,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1C1C1E),
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.check_circle_outline_rounded, size: 20),
              label: const Text('Check'),
            ),

            if (_daftarHasil.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Result',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7C4DFF),
                ),
              ),
              const SizedBox(height: 10),

              for (var saran in _daftarHasil)
                Card(
                  color: const Color(0xFFF8F8FA),
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Color(0xFFE5E5EA)),
                  ),
                  child: ListTile(
                    title: Text(
                      saran,
                      style: const TextStyle(fontSize: 14, height: 1.45),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      onPressed: () => _salinTeks(saran),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
