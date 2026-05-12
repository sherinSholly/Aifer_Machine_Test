import 'package:aifer_machine_test/Provider/image_provider.dart';
import 'package:aifer_machine_test/View/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ImageProviderClass())
      ],
      child: MaterialApp(
        home: const HomeScreen(),
      ),
    );
  }
}
