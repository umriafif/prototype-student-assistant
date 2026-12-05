import 'package:flutter/material.dart';

const Color background = Color(0xFFF5F5F5);
const Color panel = Color(0xFFFFFFFF);
const Color border = Color(0xFFE7E7EC);
const Color dark = Color(0xFF1C1C1E);
const Color textPrimary = Color(0xFF1D1B20);
const Color textSecondary = Color(0xCC1D1B20);

void main() {
  runApp(const NotificationApp());
}

class NotificationApp extends StatelessWidget {
  const NotificationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notifikasi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(seedColor: dark),
      ),
      home: const NotificationScreen(),
    );
  }
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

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
              child: Padding(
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
                        const Text(
                          'Notifikasi',
                          style: TextStyle(
                            color: textPrimary,
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Daftar Notifikasi
                    notificationCard('CodeX'),
                    const SizedBox(height: 6),
                    notificationCard('Makalah'),
                    const SizedBox(height: 6),
                    notificationCard('Paraphrase'),
                    const SizedBox(height: 6),
                    notificationCard('Grammar'),
                    const SizedBox(height: 6),
                    notificationCard('Math'),
                    const SizedBox(height: 6),
                    notificationCard('Journal'),
                    const SizedBox(height: 6),
                    notificationCard('Summarize'),
                    const SizedBox(height: 6),
                    notificationCard('Cite'),
                    const SizedBox(height: 6),
                    notificationCard('Translate'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Fungsi Kartu Notifikasi
  Widget notificationCard(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panel,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Text(
            'Aktif',
            style: TextStyle(
              color: textSecondary,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
