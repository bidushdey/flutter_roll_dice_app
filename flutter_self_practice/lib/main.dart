import 'package:flutter/material.dart';

import 'package:flutter_self_practice/gradient_container.dart';

void main() {
  runApp(
      MaterialApp(
      home: Scaffold(
        body: GradientContainer(Colors.purple,Colors.red),
      ),
    ),
  );
}


