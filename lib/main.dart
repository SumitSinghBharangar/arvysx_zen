import 'package:arvysx_zen/features/ambience/ambience_provider.dart';
import 'package:arvysx_zen/features/ambience/screens/ambience_screen.dart';
import 'package:arvysx_zen/features/journal/journal_provider.dart';
import 'package:arvysx_zen/features/player/player_provider.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AmbienceProvider()..loadAmbiences(),
        ),
        ChangeNotifierProvider(create: (_) => PlayerProvider()),
        ChangeNotifierProvider(create: (_) => JournalProvider()..init()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: const AmbienceScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
