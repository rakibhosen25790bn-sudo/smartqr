import 'package:flutter/material.dart';

class LocalFilesScreen extends StatefulWidget {
  const LocalFilesScreen({super.key});

  @override
  State<LocalFilesScreen> createState() =>
      _LocalFilesScreenState();
}

class _LocalFilesScreenState
    extends State<LocalFilesScreen> {
  final List<Map<String, dynamic>> files = [
    {
      'name': 'Document.pdf',
      'type': 'PDF',
      'size': '2.4 MB',
      'icon': Icons.picture_as_pdf,
    },
    {
      'name': 'Photo.jpg',
      'type': 'Image',
      'size': '1.8 MB',
      'icon': Icons.image,
    },
    {
      'name': 'Video.mp4',
      'type': 'Video',
      'size': '15.2 MB',
      'icon': Icons.video_file,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Local Files',
        ),
        centerTitle: true,
      ),

      body: files.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              itemCount: files.length,
              itemBuilder: (context, index) {
                final file = files[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Icon(
                        file['icon'],
                      ),
                    ),

                    title: Text(
                      file['name'],
                    ),

                    subtitle: Text(
                      '${file['type']} • ${file['size']}',
                    ),

                    trailing: PopupMenuButton(
                      itemBuilder: (_) => [
                        const PopupMenuItem(
                          value: 'open',
                          child: Text('Open'),
                        ),
                        const PopupMenuItem(
                          value: 'share',
                          child: Text('Share'),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],

                      onSelected: (value) {
                        switch (value) {
                          case 'open':
                            _openFile(file);
                            break;

                          case 'share':
                            _shareFile(file);
                            break;

                          case 'delete':
                            _deleteFile(index);
                            break;
                        }
                      },
                    ),
                  ),
                );
              },
            ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: _pickFile,
        icon: const Icon(Icons.add),
        label: const Text(
          'Add File',
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [
          Icon(
            Icons.folder_open,
            size: 80,
          ),
          SizedBox(height: 16),
          Text(
            'No Files Found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _pickFile() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'File Picker Coming Soon',
        ),
      ),
    );
  }

  void _openFile(
    Map<String, dynamic> file,
  ) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          'Opening ${file['name']}',
        ),
      ),
    );
  }

  void _shareFile(
    Map<String, dynamic> file,
  ) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          'Sharing ${file['name']}',
        ),
      ),
    );
  }

  void _deleteFile(int index) {
    setState(() {
      files.removeAt(index);
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'File Deleted',
        ),
      ),
    );
  }
}