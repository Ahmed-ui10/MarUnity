import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/converter_controller.dart';
import 'core/theme.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const MyApp());
}

/// Stores basic theme configurations safely to intercept rebuild updates.
class AppConfig {
  final bool isArabic;
  final bool isDarkMode;
  AppConfig(this.isArabic, this.isDarkMode);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppConfig &&
          runtimeType == other.runtimeType &&
          isArabic == other.isArabic &&
          isDarkMode == other.isDarkMode;

  @override
  int get hashCode => Object.hash(isArabic, isDarkMode);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ConverterController(),
      child: Selector<ConverterController, AppConfig>(
        selector: (context, provider) =>
            AppConfig(provider.isArabic, provider.isDarkMode),
        builder: (context, config, child) {
          return MaterialApp(
            title: 'MarUnity',
            debugShowCheckedModeBanner: false,
            themeMode: config.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            builder: (context, child) {
              return Directionality(
                // Overrides system behaviors forcing text directions to match customized locale changes.
                textDirection:
                    config.isArabic ? TextDirection.rtl : TextDirection.ltr,
                child: child!,
              );
            },
            home: const WelcomeScreen(),
          );
        },
      ),
    );
  }
}
