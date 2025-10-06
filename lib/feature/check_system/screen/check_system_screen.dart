import 'package:flutter/material.dart';
import 'package:test_offline_ml/feature/check_system/screen/check_list.dart';
import 'package:test_offline_ml/feature/check_system/screen/setup_setting.dart';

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