import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notesapp/onboardingscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translation',
      child: const Myapp(),
    ),
  );
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      //لتجهبز ترجمة كل النصوص
      localizationsDelegates: context.localizationDelegates,

      home: SplashScreen(),
    );
  }
}
