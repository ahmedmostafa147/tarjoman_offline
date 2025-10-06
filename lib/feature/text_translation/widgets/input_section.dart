import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_constants.dart';

class InputSection extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) onTranslate;

  const InputSection({
    super.key,
    required this.controller,
    required this.onTranslate,
  });

  @override
  State<InputSection> createState() => _InputSectionState();
}

class _InputSectionState extends State<InputSection> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      setState(() {}); // Rebuild to show/hide clear button
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'النص المراد ترجمته',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: widget.controller,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'اكتب النص هنا...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius.r),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                filled: true,
              ),
              style: TextStyle(fontSize: 16.sp),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                if (widget.controller.text.isNotEmpty)
                  TextButton.icon(
                    onPressed: () {
                      widget.controller.clear();
                    },
                    icon: Icon(Icons.clear, size: 18.w),
                    label: const Text('مسح'),
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).textTheme.bodySmall?.color,
                    ),
                  ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: widget.controller.text.trim().isNotEmpty
                      ? () {
                          FocusScope.of(context).unfocus(); // Hide keyboard
                          widget.onTranslate(widget.controller.text.trim());
                        }
                      : null,
                  icon: Icon(Icons.translate, size: 20.w),
                  label: const Text('ترجم'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
