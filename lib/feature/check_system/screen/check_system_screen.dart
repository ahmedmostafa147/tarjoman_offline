import 'package:flutter/material.dart';
import 'check_list.dart';
import 'setup_setting.dart';

class CheckSystemScreen extends StatelessWidget {
  const CheckSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Check System'),
      ),
      body: Column(
        children: [
          const Center(
            child: Text('Check System Screen Content'),
          ),

          const SizedBox(height: 20),
          CheckList(),
          SizedBox(),
          ActionSection()
        ],
      ),
    );
  }
}