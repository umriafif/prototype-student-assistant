import 'package:flutter/material.dart';

import 'signin_screen.dart';

const Color popupBackground = Color(0xFF4A4459);
const Color popupText = Colors.white;

class SignOutPopup extends StatelessWidget {
  const SignOutPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: popupBackground,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: SizedBox(
        width: 312,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Continue to sign out',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: popupText,
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Apakah anda yakin ingin keluar?',
                textAlign: TextAlign.center,
                style: TextStyle(color: popupText, fontSize: 14),
              ),

              const SizedBox(height: 24),

              // Tombol
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: TextButton.styleFrom(foregroundColor: popupText),
                    child: const Text('Cancel'),
                  ),

                  const SizedBox(width: 8),

                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignInScreen(),
                        ),
                        (route) => false,
                      );
                    },
                    style: TextButton.styleFrom(foregroundColor: popupText),
                    child: const Text('Next'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
