import 'package:flutter/material.dart';

// Warna aplikasi
const Color background = Color(0xFFF5F5F5);
const Color panel = Color(0xFFFFFFFF);
const Color border = Color(0xFFE7E7EC);
const Color dark = Color(0xFF1C1C1E);
const Color textPrimary = Color(0xFF1D1B20);

void main() {
  runApp(const MemoryApp());
}

class MemoryApp extends StatelessWidget {
  const MemoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Memori',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: panel,
        colorScheme: ColorScheme.fromSeed(seedColor: dark),
      ),
      home: const MemoryScreen(),
    );
  }
}

class MemoryScreen extends StatefulWidget {
  const MemoryScreen({super.key});

  @override
  State<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends State<MemoryScreen> {
  // Status memori
  bool isMemoryEnabled = true;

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
                          'Memori',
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

                  // Aktifkan memori
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      setState(() {
                        isMemoryEnabled = !isMemoryEnabled;
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: panel,
                        border: Border.all(color: border),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Aktifkan memori',
                              style: TextStyle(
                                color: textPrimary,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          Container(
                            width: 44,
                            height: 24,
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: isMemoryEnabled ? dark : border,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Align(
                              alignment: isMemoryEnabled
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Ringkasan memori
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: panel,
                      border: Border.all(color: border),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Ringkasan Memori',
                            style: TextStyle(
                              color: textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: dark,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Nama panggilan
                  sectionLabel('Nama panggilan Anda'),
                  const SizedBox(height: 8),
                  infoCard('Nama panggilan'),

                  const SizedBox(height: 20),

                  // Pekerjaan
                  sectionLabel('Pekerjaan Anda'),
                  const SizedBox(height: 8),
                  infoCard('Pelajar, dll'),

                  const SizedBox(height: 20),

                  // Informasi lainnya
                  sectionLabel('Info lainnya tentang Anda'),
                  const SizedBox(height: 8),
                  infoCard(
                    'Preferensi, nilai, atau pilihan yang perlu diingat',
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
Widget infoCard(String title) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: panel,
      border: Border.all(color: border),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Text(
      title,
      style: const TextStyle(
        color: textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
