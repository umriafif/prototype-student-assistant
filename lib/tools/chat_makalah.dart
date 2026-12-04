import 'package:flutter/material.dart';

import '../profile.dart';
import '../widgets/sidebar.dart';

class MakalahScreen extends StatefulWidget {
  const MakalahScreen({super.key});

  @override
  State<MakalahScreen> createState() => _MakalahScreenState();
}

class _MakalahScreenState extends State<MakalahScreen> {
  final TextEditingController _judulController = TextEditingController();

  String _subBabDipilih = 'Rumusan Masalah';
  String _hasilMakalah = '';

  @override
  void dispose() {
    _judulController.dispose();
    super.dispose();
  }

  void _generateMakalah() {
    String judul = _judulController.text.trim();

    if (judul.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul makalah tidak boleh kosong!')),
      );
      return;
    }

    setState(() {
      _hasilMakalah =
          'Berikut adalah draf $_subBabDipilih untuk makalah berjudul "$judul".\n\n'
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
          'Praesent id efficitur nunc, blandit laoreet tortor. '
          'Interdum et malesuada fames ac ante ipsum primis in faucibus.';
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
        title: const Text('Asisten Makalah', style: TextStyle(fontSize: 16)),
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
              'Detail Makalah',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1C1C1E),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Masukkan deskripsi makalah yang akan anda buat',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _judulController,
              decoration: InputDecoration(
                labelText: 'Judul',
                hintText: 'Masukkan Judul',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                value: _subBabDipilih,
                isExpanded: true,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(
                    value: 'Latar Belakang',
                    child: Text('Latar Belakang'),
                  ),
                  DropdownMenuItem(
                    value: 'Rumusan Masalah',
                    child: Text('Rumusan Masalah'),
                  ),
                  DropdownMenuItem(
                    value: 'Pembahasan',
                    child: Text('Pembahasan'),
                  ),
                  DropdownMenuItem(
                    value: 'Kesimpulan',
                    child: Text('Kesimpulan'),
                  ),
                ],
                onChanged: (String? nilaiBaru) {
                  if (nilaiBaru != null) {
                    setState(() {
                      _subBabDipilih = nilaiBaru;
                    });
                  }
                },
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              maxLines: 4,
              maxLength: 1000,
              decoration: InputDecoration(
                labelText: 'Keterangan',
                hintText: 'Jelaskan Makalah Anda Sedetail Mungkin',
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _generateMakalah,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1C1C1E),
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.bolt_rounded, size: 18),
              label: const Text('Generate'),
            ),

            if (_hasilMakalah.isNotEmpty) ...[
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
                  _hasilMakalah,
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
