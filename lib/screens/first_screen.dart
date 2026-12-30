import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import '../theme/app_colors.dart';
import '../utils/palindrome.dart';
import 'second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final _nameController = TextEditingController();
  final _sentenceController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _sentenceController.dispose();
    super.dispose();
  }

  void _check() {
    FocusScope.of(context).unfocus();
    final message = isPalindrome(_sentenceController.text)
        ? 'isPalindrome'
        : 'not palindrome';

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _next() {
    FocusScope.of(context).unfocus();
    context.read<UserProvider>().setName(_nameController.text);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SecondScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const inputStyle = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
    );

    // Ikon status bar putih karena latarnya gelap.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      // Background di luar Scaffold supaya tidak mengecil saat keyboard muncul.
      child: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: _AddUserAvatar()),
                    const SizedBox(height: 58),
                    TextField(
                      controller: _nameController,
                      style: inputStyle,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(hintText: 'Name'),
                    ),
                    const SizedBox(height: 22),
                    TextField(
                      controller: _sentenceController,
                      style: inputStyle,
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(hintText: 'Palindrome'),
                    ),
                    const SizedBox(height: 45),
                    FilledButton(onPressed: _check, child: const Text('CHECK')),
                    const SizedBox(height: 15),
                    FilledButton(onPressed: _next, child: const Text('NEXT')),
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

class _AddUserAvatar extends StatelessWidget {
  const _AddUserAvatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 116,
      height: 116,
      decoration: const BoxDecoration(
        color: Color(0x4DFFFFFF), // putih 30%
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.person_add_alt_1, color: Colors.white, size: 32),
    );
  }
}
