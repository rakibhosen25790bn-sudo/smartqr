import 'package:flutter/material.dart';

class EditorWidget extends StatelessWidget {
  final TextEditingController controller;

  final String hintText;
  final String? title;

  final bool readOnly;
  final bool enabled;

  final int minLines;
  final int maxLines;

  final ValueChanged<String>? onChanged;

  const EditorWidget({
    super.key,
    required this.controller,
    this.hintText = 'Write here...',
    this.title,
    this.readOnly = false,
    this.enabled = true,
    this.minLines = 8,
    this.maxLines = 20,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style: const TextStyle(
              fontSize: 16,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
        ],

        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade300,
            ),
            borderRadius:
                BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            readOnly: readOnly,
            enabled: enabled,
            onChanged: onChanged,

            minLines: minLines,
            maxLines: maxLines,

            textAlignVertical:
                TextAlignVertical.top,

            decoration:
                InputDecoration(
              hintText: hintText,

              border: InputBorder.none,

              contentPadding:
                  const EdgeInsets.all(
                16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}