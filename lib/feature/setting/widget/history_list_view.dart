// --- Reusable Widgets ---

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HistoryListView<T> extends StatelessWidget {
  final List<T> items;
  final Widget Function(BuildContext, T) itemBuilder;

  const HistoryListView({super.key, required this.items, required this.itemBuilder});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const EmptyHistoryView();
    }
    // Reverse the list to show newest items first
    final reversedItems = items.reversed.toList();
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
      itemCount: reversedItems.length,
      itemBuilder: (context, index) => itemBuilder(context, reversedItems[index]),
    );
  }
}

class EmptyHistoryView extends StatelessWidget {
  const EmptyHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_toggle_off, size: 80.w, color: Colors.grey.shade300),
          SizedBox(height: 16.h),
          Text('السجل فارغ حالياً', style: TextStyle(fontSize: 16.sp, color: Colors.grey.shade500)),
        ],
      ),
    );
  }
}


