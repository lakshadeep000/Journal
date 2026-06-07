import 'package:flutter/material.dart';
import 'services/db_service.dart';
import 'services/ai_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final dbService = DbService();
  await dbService.init();

  final aiService = AiService();
  await aiService.init();

  runApp(JournalApp(dbService: dbService, aiService: aiService));
}

class JournalApp extends StatelessWidget {
  final DbService dbService;
  final AiService aiService;

  const JournalApp({super.key, required this.dbService, required this.aiService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi-Modal Journal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto', // Modern typography
      ),
      home: HomeScreen(dbService: dbService, aiService: aiService),
      debugShowCheckedModeBanner: false,
    );
  }
}
