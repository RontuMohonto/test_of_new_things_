import 'package:flutter/material.dart';

import 'main_screen.dart';
import 'pop_up.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: pop_up());
  }
}
