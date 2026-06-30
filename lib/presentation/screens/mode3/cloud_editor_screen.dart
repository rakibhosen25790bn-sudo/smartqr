import 'package:flutter/material.dart';

class CloudEditorScreen extends StatefulWidget {
  const CloudEditorScreen({super.key});

  @override
  State<CloudEditorScreen> createState() =>
      _CloudEditorScreenState();
}

class _CloudEditorScreenState
    extends State<CloudEditorScreen> {
  final List<WorkspaceBlock> blocks = [];

  void addBlock(BlockType type) {
    setState(() {
      blocks.add(
        WorkspaceBlock(
          type: type,
          title: type.name,
        ),
      );
    });
  }

  void removeBlock(int index) {
    setState(() {
      blocks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Workspace',
        ),
        actions: [
          Container(
            margin:
                const EdgeInsets.only(
              right: 12,
            ),
            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.purple
                  .withOpacity(.15),
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: const Text(
              '🟣 Mode 3',
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (_) =>
                _buildAddBlockSheet(),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Block'),
      ),

      body: Column(
        children: [

          /// Header
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.all(16),
            color: theme
                .colorScheme
                .surfaceContainerHighest,
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  'Cloud Workspace',
                  style: theme
                      .textTheme
                      .headlineSmall,
                ),

                const SizedBox(height: 6),

                Text(
                  'Create your business page using blocks.',
                  style: theme
                      .textTheme
                      .bodyMedium,
                ),
              ],
            ),
          ),

          Expanded(
            child: blocks.isEmpty
                ? const _EmptyWorkspace()
                : ReorderableListView.builder(
                    padding:
                        const EdgeInsets.all(
                            16),
                    itemCount:
                        blocks.length,
                    onReorder:
                        (oldIndex,
                            newIndex) {
                      setState(() {
                        if (newIndex >
                            oldIndex) {
                          newIndex--;
                        }

                        final item =
                            blocks.removeAt(
                                oldIndex);

                        blocks.insert(
                          newIndex,
                          item,
                        );
                      });
                    },
                    itemBuilder:
                        (context, index) {
                      final block =
                          blocks[index];

                      return Card(
                        key: ValueKey(
                          block.id,
                        ),
                        child: ListTile(
                          leading: Icon(
                            block.icon,
                          ),
                          title:
                              Text(block.title),
                          subtitle: Text(
                            block.type.name,
                          ),
                          trailing:
                              IconButton(
                            icon:
                                const Icon(
                              Icons.delete,
                            ),
                            onPressed: () {
                              removeBlock(
                                index,
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),

          Container(
            padding:
                const EdgeInsets.all(16),
            child: Row(
              children: [

                Expanded(
                  child:
                      OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.save,
                    ),
                    label: const Text(
                      'Save',
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child:
                      ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.qr_code,
                    ),
                    label: const Text(
                      'Generate QR',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddBlockSheet() {
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [

          _blockTile(
            BlockType.text,
            Icons.text_fields,
          ),

          _blockTile(
            BlockType.image,
            Icons.image,
          ),

          _blockTile(
            BlockType.video,
            Icons.video_library,
          ),

          _blockTile(
            BlockType.audio,
            Icons.audiotrack,
          ),

          _blockTile(
            BlockType.pdf,
            Icons.picture_as_pdf,
          ),

          _blockTile(
            BlockType.docx,
            Icons.description,
          ),

          _blockTile(
            BlockType.xlsx,
            Icons.table_chart,
          ),

          _blockTile(
            BlockType.pptx,
            Icons.slideshow,
          ),

          _blockTile(
            BlockType.link,
            Icons.link,
          ),

          _blockTile(
            BlockType.map,
            Icons.location_on,
          ),

          _blockTile(
            BlockType.phone,
            Icons.phone,
          ),

          _blockTile(
            BlockType.email,
            Icons.email,
          ),

          _blockTile(
            BlockType.social,
            Icons.public,
          ),
        ],
      ),
    );
  }

  Widget _blockTile(
    BlockType type,
    IconData icon,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(type.name),
      onTap: () {
        Navigator.pop(context);
        addBlock(type);
      },
    );
  }
}

class _EmptyWorkspace
    extends StatelessWidget {
  const _EmptyWorkspace();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            Icon(
              Icons.dashboard_customize,
              size: 80,
              color: Theme.of(context)
                  .colorScheme
                  .primary,
            ),

            const SizedBox(height: 20),

            Text(
              'Empty Workspace',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall,
            ),

            const SizedBox(height: 10),

            const Text(
              'Add Text, Image, Video, PDF, Links and other blocks to create your Digital Business Page.',
              textAlign:
                  TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

enum BlockType {
  text,
  image,
  video,
  audio,
  pdf,
  docx,
  xlsx,
  pptx,
  link,
  map,
  phone,
  email,
  social,
}

class WorkspaceBlock {
  final String id;
  final BlockType type;
  final String title;

  WorkspaceBlock({
    required this.type,
    required this.title,
  }) : id =
            DateTime.now()
                .microsecondsSinceEpoch
                .toString();

  IconData get icon {
    switch (type) {
      case BlockType.text:
        return Icons.text_fields;

      case BlockType.image:
        return Icons.image;

      case BlockType.video:
        return Icons.video_library;

      case BlockType.audio:
        return Icons.audiotrack;

      case BlockType.pdf:
        return Icons.picture_as_pdf;

      case BlockType.docx:
        return Icons.description;

      case BlockType.xlsx:
        return Icons.table_chart;

      case BlockType.pptx:
        return Icons.slideshow;

      case BlockType.link:
        return Icons.link;

      case BlockType.map:
        return Icons.location_on;

      case BlockType.phone:
        return Icons.phone;

      case BlockType.email:
        return Icons.email;

      case BlockType.social:
        return Icons.public;
    }
  }
}