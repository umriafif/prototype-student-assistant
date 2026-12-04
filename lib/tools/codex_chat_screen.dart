import 'package:flutter/material.dart';

import '../profile.dart';
import '../widgets/sidebar.dart';

class CodexChatScreen extends StatefulWidget {
  const CodexChatScreen({super.key});

  @override
  State<CodexChatScreen> createState() => _CodexChatScreenState();
}

class _CodexChatScreenState extends State<CodexChatScreen> {
  final TextEditingController _pesanController = TextEditingController();

  String _pesanUser = '';

  @override
  void dispose() {
    _pesanController.dispose();
    super.dispose();
  }

  void _kirimPesan() {
    String input = _pesanController.text.trim();

    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pertanyaan tidak boleh kosong!')),
      );
      return;
    }

    setState(() {
      _pesanUser = input;
    });

    _pesanController.clear();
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
        title: const Text('CodeX', style: TextStyle(fontSize: 16)),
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

      body: Column(
        children: [
          Expanded(
            child: _pesanUser.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '{ ✦ }',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1C1C1E),
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Lets Build',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1C1C1E),
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'CodeX',
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFE6E6E8)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _pesanUser,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                      const SizedBox(height: 12),

                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Image.asset(
                          'assets/logos/logo-app.png',
                          width: 24,
                          height: 24,
                        ),
                        title: const Text(
                          'Sure! I can help you with that. Let me know if you would like any more details or examples.',
                          style: TextStyle(fontSize: 14, height: 1.5),
                        ),
                      ),
                    ],
                  ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE8E8EA)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _pesanController,
                    decoration: const InputDecoration(
                      hintText: 'What would you like to know?',
                      hintStyle: TextStyle(
                        color: Color(0xFFC2C2C6),
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.image_outlined,
                          size: 20,
                          color: Color(0xFFC2C2C6),
                        ),
                      ),

                      const SizedBox(width: 12),

                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.code,
                          size: 20,
                          color: Color(0xFFC2C2C6),
                        ),
                      ),

                      const Spacer(),

                      GestureDetector(
                        onTap: _kirimPesan,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE6E6E9),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_upward,
                            size: 18,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
