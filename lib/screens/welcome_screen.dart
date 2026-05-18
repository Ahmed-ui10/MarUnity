import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/converter_controller.dart';
import 'categories_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Read state parameters without blocking or triggering infinite screen updates
    final provider = context.watch<ConverterController>();
    final isArabic = provider.isArabic;

    return Scaffold(
      // Extends the view background fully up behind the top translucent App Bar layer
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        title: const Text('MarUnity',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        actions: [
          // Localization switch option link embedded inside the presentation screen
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () =>
                context.read<ConverterController>().toggleLanguage(),
          )
        ],
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        // Applies a decorative linear color transition layout across the full screen view
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.deepPurple, Colors.purpleAccent],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.transform, size: 80, color: Colors.white),
                    const SizedBox(height: 20),
                    const Text(
                      'MarUnity',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Localized secondary description header subtitle string element
                    Text(
                      isArabic
                          ? 'تحويل كل الوحدات بكل سهولة'
                          : 'Convert all units easily',
                      style:
                          const TextStyle(fontSize: 18, color: Colors.white70),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    // Localized primary greetings text message implementation block
                    Text(
                      isArabic
                          ? '  مرحباً بك في رفيقك المثالي لتحويل القياسات  '
                          : '  Welcome to your perfect measurement companion  ',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 60),
                    // Navigation routing driver element button shifting focus into Main Grid Screen
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const CategoriesScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        elevation: 5,
                      ),
                      child: Text(
                        isArabic ? 'ابدأ الرحلة 🚀' : 'Start Journey 🚀',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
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
