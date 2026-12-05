import 'package:flutter/material.dart';

// Warna aplikasi
const Color background = Color(0xFFF5F5F5);
const Color panel = Color(0xFFFFFFFF);
const Color border = Color(0xFFE7E7EC);
const Color dark = Color(0xFF1C1C1E);
const Color textPrimary = Color(0xFF1D1B20);
const Color textSecondary = Color(0xCC1D1B20);

void main() {
  runApp(const PersonalizationApp());
}

class PersonalizationApp extends StatelessWidget {
  const PersonalizationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personalisasi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: panel,
        colorScheme: ColorScheme.fromSeed(seedColor: dark),
      ),
      home: const PersonalizationScreen(),
    );
  }
}

class PersonalizationScreen extends StatelessWidget {
  const PersonalizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: panel,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: 412,
            color: panel,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            border: Border.all(color: border),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 18,
                            color: dark,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Expanded(
                        child: Text(
                          'Personalisasi',
                          style: TextStyle(
                            color: textPrimary,
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          border: Border.all(color: border),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Icon(Icons.check, size: 18, color: dark),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Gaya dan nada dasar
                  sectionLabel('Gaya dan nada dasar'),
                  const SizedBox(height: 8),
                  infoCard('Gaya dan nada dasar', subtitle: 'Default'),

                  const SizedBox(height: 20),

                  // Karakteristik
                  sectionLabel('Karakteristik'),
                  const SizedBox(height: 8),
                  infoCard('Tambah Karakteristik'),

                  const SizedBox(height: 20),

                  // Instruksi khusus
                  sectionLabel('Intruksi Khusus'),
                  const SizedBox(height: 8),
                  infoCard(
                    'Bagikan hal lain yang perlu dipertimbangkan AI dalam responsnya.',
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

// Membuat label bagian
Widget sectionLabel(String text) {
  return Text(
    text,
    style: const TextStyle(
      color: textPrimary,
      fontSize: 12,
      fontWeight: FontWeight.w300,
    ),
  );
}

// Membuat kartu informasi
Widget infoCard(String title, {String? subtitle}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: panel,
      border: Border.all(color: border),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),

        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: textSecondary,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    ),
  );
}
