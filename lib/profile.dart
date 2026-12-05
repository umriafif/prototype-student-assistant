import 'package:flutter/material.dart';

import 'about.dart';
import 'general.dart';
import 'memory.dart';
import 'notification.dart';
import 'personalization.dart';
import 'signout_popup.dart';
import 'upgrade_plan.dart';

const Color background = Color(0xFFF5F5F5);
const Color panel = Color(0xFFFFFFFF);
const Color border = Color(0xFFE7E7EC);
const Color dark = Color(0xFF1C1C1E);
const Color textPrimary = Color(0xFF1D1B20);
const Color textSecondary = Color(0xCC1D1B20);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: panel,
      body: Container(
        color: panel,
        child: SafeArea(
          child: Center(
            child: Container(
              width: 412,
              color: panel,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header profil
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: dark,
                          ),
                        ),
                        Column(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                border: Border.all(color: border),
                                borderRadius: BorderRadius.circular(32),
                              ),
                              child: const Icon(
                                Icons.person_outline,
                                size: 28,
                                color: dark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'User',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Bagian StudentAsistent saya
                    sectionTitle('StudentAsistent saya'),

                    profileTile(
                      title: 'Personalisasi',
                      icon: Icons.sentiment_satisfied_alt_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PersonalizationScreen(),
                          ),
                        );
                      },
                    ),

                    profileTile(
                      title: 'Memori',
                      icon: Icons.import_contacts_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MemoryScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 8),

                    // Bagian Akun
                    sectionTitle('Akun'),

                    profileTile(
                      title: 'Upgrade paket',
                      icon: Icons.auto_awesome_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const UpgradePlanScreen(),
                          ),
                        );
                      },
                    ),

                    profileTile(
                      title: 'Email',
                      icon: Icons.email_outlined,
                      email: 'user@gmail.com',
                    ),

                    // Bagian Umum
                    sectionTitle('Umum'),

                    profileTile(
                      title: 'Umum',
                      icon: Icons.settings_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const GeneralScreen(),
                          ),
                        );
                      },
                    ),

                    profileTile(
                      title: 'Notifikasi',
                      icon: Icons.notifications_none_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NotificationScreen(),
                          ),
                        );
                      },
                    ),

                    profileTile(
                      title: 'Tentang',
                      icon: Icons.info_outline,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AboutScreen(),
                          ),
                        );
                      },
                    ),

                    profileTile(
                      title: 'Keluar',
                      icon: Icons.logout_outlined,
                      onTap: () {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) => const SignOutPopup(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Membuat judul bagian
Widget sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 12),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
    ),
  );
}

// Membuat tombol menu profil
Widget profileTile({
  required String title,
  required IconData icon,
  VoidCallback? onTap,
  String? email,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: panel,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: dark),
            const SizedBox(width: 12),
            Expanded(
              child: email != null
                  ? Row(
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: textPrimary,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          email,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: textPrimary,
                      ),
                    ),
            ),
          ],
        ),
      ),
    ),
  );
}
