import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
   AppScaffold({super.key, required this.body});
  Widget body;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: body,
    );
  }
}