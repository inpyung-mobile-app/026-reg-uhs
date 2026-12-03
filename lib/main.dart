import 'package:flutter/material.dart';
import 'package:module_a/Screen/ModuleA/Module_A.dart';
import 'globals.dart';
import 'package:module_a/Screen/ModuleB/util_b.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadMoon();
  runApp(const maindisplay());
}

class maindisplay extends StatefulWidget {
  const maindisplay({super.key});

  @override
  State<maindisplay> createState() => _maindisplayState();
}

class _maindisplayState extends State<maindisplay> {
  @override
  Widget build(BuildContext context) {
    print('현재 PageNumber: $PageNumber');
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Stack(
          children: [
            ModuleA(),
          ],
        ),
      ),
    );
  }
}