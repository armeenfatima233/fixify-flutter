import 'package:flutter/material.dart';

import 'core/theme/app_colors.dart';
import 'features/chatbot/screens/ai_chat_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fixify',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: AppColors.primary, useMaterial3: true),
      home: const AiChatScreen(),
    );
  }
}
