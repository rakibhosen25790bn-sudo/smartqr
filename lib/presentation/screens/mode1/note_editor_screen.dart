import 'package:flutter/material.dart';

class NoteEditorScreen extends StatefulWidget {
  final String? initialTitle;
  final String? initialContent;

  const NoteEditorScreen({
    super.key,
    this.initialTitle,
    this.initialContent,
  });

  @override
  State<NoteEditorScreen> createState() =>
      _NoteEditorScreenState();
}

class _NoteEditorScreenState
    extends State<NoteEditorScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(
      text: widget.initialTitle ?? '',
    );

    _contentController =
        TextEditingController(
      text: widget.initialContent ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _saveNote() {
    final title = _titleController.text.trim();
    final content =
        _contentController.text.trim();

    if (title.isEmpty &&
        content.isEmpty) {
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Note Saved Successfully',
        ),
      ),
    );

    Navigator.pop(context);
  }

  void _generateQr() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Generate QR Coming Soon',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Note Editor',
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite
                  ? Icons.star
                  : Icons.star_border,
            ),
            onPressed: () {
              setState(() {
                _isFavorite =
                    !_isFavorite;
              });
            },
          ),

          IconButton(
            icon: const Icon(
              Icons.qr_code,
            ),
            onPressed: _generateQr,
          ),

          IconButton(
            icon: const Icon(
              Icons.save,
            ),
            onPressed: _saveNote,
          ),
        ],
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller:
                  _titleController,
              decoration:
                  const InputDecoration(
                hintText:
                    'Note Title',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            Expanded(
              child: TextField(
                controller:
                    _contentController,
                maxLines: null,
                expands: true,
                textAlignVertical:
                    TextAlignVertical.top,
                decoration:
                    const InputDecoration(
                  hintText:
                      'Write your note here...',
                  border:
                      OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: _saveNote,
        icon: const Icon(
          Icons.save,
        ),
        label: const Text(
          'Save',
        ),
      ),
    );
  }
}