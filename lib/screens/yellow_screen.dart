import 'package:flutter/material.dart';

class YellowScreen extends StatefulWidget {
  const YellowScreen({super.key});

  @override
  State<YellowScreen> createState() => _YellowScreenState();
}

class _YellowScreenState extends State<YellowScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.yellow,
    );
  }
}
