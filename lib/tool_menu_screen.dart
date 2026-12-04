import 'package:flutter/material.dart';

import 'profile.dart';
import 'tools/chat_citation.dart';
import 'tools/chat_grammar.dart';
import 'tools/chat_jurnal.dart';
import 'tools/chat_makalah.dart';
import 'tools/chat_math.dart';
import 'tools/chat_paraphrase.dart';
import 'tools/chat_summarize.dart';
import 'tools/chat_translate.dart';
import 'tools/codex_chat_screen.dart';

class ToolMenuScreen extends StatelessWidget {
  const ToolMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> daftarUnggulan = [
      {
        'judul': 'CodeX',
        'deskripsi': 'Tool untuk membantu tugas coding anda',
        'ikon': 'assets/icons/codex-icon.png',
        'halaman': const CodexChatScreen(),
      },
      {
        'judul': 'Makalah',
        'deskripsi': 'Buat makalah dengan mudah dengan bantuan AI',
        'ikon': 'assets/icons/makalah-icon.png',
        'halaman': const MakalahScreen(),
      },
      {
        'judul': 'Paraphrase',
        'deskripsi': 'Paraphrase teks anda hanya dengan sekali klik',
        'ikon': 'assets/icons/paraphrase-icon.png',
        'halaman': const ParaphraseScreen(),
      },
    ];

    final List<Map<String, dynamic>> daftarTools = [
      {
        'judul': 'Makalah',
        'ikon': 'assets/icons/makalah-icon.png',
        'halaman': const MakalahScreen(),
      },
      {
        'judul': 'Paraphrase',
        'ikon': 'assets/icons/paraphrase-icon.png',
        'halaman': const ParaphraseScreen(),
      },
      {
        'judul': 'CodeX',
        'ikon': 'assets/icons/codex-icon.png',
        'halaman': const CodexChatScreen(),
      },
      {
        'judul': 'Grammar',
        'ikon': 'assets/icons/grammar-icon.png',
        'halaman': const GrammarScreen(),
      },
      {
        'judul': 'Math',
        'ikon': 'assets/icons/math-icon.png',
        'halaman': const MathChatScreen(),
      },
      {
        'judul': 'Journal Search',
        'ikon': 'assets/icons/journal-search-icon.png',
        'halaman': const JournalSearchScreen(),
      },
      {
        'judul': 'Summarize',
        'ikon': 'assets/icons/summarize-icon.png',
        'halaman': const SummarizeScreen(),
      },
      {
        'judul': 'Citation',
        'ikon': 'assets/icons/citation-icon.png',
        'halaman': const CitationScreen(),
      },
      {
        'judul': 'Translate',
        'ikon': 'assets/icons/translate-icon.png',
        'halaman': const TranslateScreen(),
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1C1C1E),
        elevation: 0,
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

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Unggulan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C1C1E),
            ),
          ),
          const SizedBox(height: 8),

          for (var item in daftarUnggulan)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Image.asset(item['ikon'], width: 48, height: 48),
              title: Text(
                item['judul'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C1C1E),
                ),
              ),
              subtitle: Text(
                item['deskripsi'],
                style: const TextStyle(color: Color(0xFF8E8E93)),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => item['halaman']),
                );
              },
            ),

          const SizedBox(height: 24),

          const Text(
            'Tools',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C1C1E),
            ),
          ),
          const SizedBox(height: 16),

          // Menu 3 kolom
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 10,
            childAspectRatio: 0.8,
            children: [
              for (var tool in daftarTools)
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => tool['halaman']),
                    );
                  },
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          color: Color(0xFFEFEFF1),
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset(tool['ikon']),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        tool['judul'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF1C1C1E),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
