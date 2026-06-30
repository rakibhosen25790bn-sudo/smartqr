import 'package:flutter/material.dart';

class TextLinkEditorScreen extends StatefulWidget {
  const TextLinkEditorScreen({super.key});

  @override
  State<TextLinkEditorScreen> createState() =>
      _TextLinkEditorScreenState();
}

class _TextLinkEditorScreenState
    extends State<TextLinkEditorScreen> {
  final _titleController =
      TextEditingController();

  final _contentController =
      TextEditingController();

  final List<LinkItem> links = [];

  void addLink(
    String type,
    IconData icon,
  ) {
    final controller =
        TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add $type"),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: "$type URL",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context),
              child: const Text(
                "Cancel",
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text
                    .trim()
                    .isNotEmpty) {
                  setState(() {
                    links.add(
                      LinkItem(
                        type: type,
                        url:
                            controller.text,
                        icon: icon,
                      ),
                    );
                  });
                }

                Navigator.pop(context);
              },
              child: const Text(
                "Add",
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Text & Link Editor",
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
              color: Colors.blue
                  .withOpacity(.15),
              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),
            child: const Text(
              "🔵 Mode 2",
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            /// Title
            TextFormField(
              controller:
                  _titleController,
              decoration:
                  const InputDecoration(
                labelText: "Title",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            /// Editor
            TextFormField(
              controller:
                  _contentController,
              maxLines: 12,
              decoration:
                  const InputDecoration(
                labelText:
                    "Write Text...",
                alignLabelWithHint:
                    true,
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Add Links",
              style: theme
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [

                _linkButton(
                  "Website",
                  Icons.language,
                ),

                _linkButton(
                  "Facebook",
                  Icons.facebook,
                ),

                _linkButton(
                  "YouTube",
                  Icons.play_circle,
                ),

                _linkButton(
                  "WhatsApp",
                  Icons.message,
                ),

                _linkButton(
                  "Telegram",
                  Icons.send,
                ),

                _linkButton(
                  "Instagram",
                  Icons.camera_alt,
                ),

                _linkButton(
                  "TikTok",
                  Icons.music_note,
                ),

                _linkButton(
                  "LinkedIn",
                  Icons.work,
                ),

                _linkButton(
                  "Google Map",
                  Icons.location_on,
                ),

                _linkButton(
                  "Custom URL",
                  Icons.link,
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              "Added Links",
              style: theme
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(height: 10),

            if (links.isEmpty)
              const Card(
                child: Padding(
                  padding:
                      EdgeInsets.all(
                    16,
                  ),
                  child: Text(
                    "No Links Added",
                  ),
                ),
              ),

            ...links.asMap().entries.map(
              (entry) {
                final index =
                    entry.key;

                final item =
                    entry.value;

                return Card(
                  child: ListTile(
                    leading:
                        Icon(item.icon),
                    title:
                        Text(item.type),
                    subtitle:
                        Text(item.url),
                    trailing:
                        IconButton(
                      icon:
                          const Icon(
                        Icons.delete,
                      ),
                      onPressed: () {
                        setState(() {
                          links.removeAt(
                            index,
                          );
                        });
                      },
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            /// Preview
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        16),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [

                    Text(
                      "Preview",
                      style: theme
                          .textTheme
                          .titleMedium,
                    ),

                    const Divider(),

                    Text(
                      _titleController
                              .text
                              .isEmpty
                          ? "Title"
                          : _titleController
                              .text,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    Text(
                      _contentController
                              .text
                              .isEmpty
                          ? "Content Preview"
                          : _contentController
                              .text,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width:
                  double.infinity,
              height: 50,
              child:
                  ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.save,
                ),
                label: const Text(
                  "Save",
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width:
                  double.infinity,
              height: 50,
              child:
                  OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.qr_code,
                ),
                label: const Text(
                  "Generate QR",
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _linkButton(
    String title,
    IconData icon,
  ) {
    return ActionChip(
      avatar: Icon(
        icon,
        size: 18,
      ),
      label: Text(title),
      onPressed: () {
        addLink(title, icon);
      },
    );
  }
}

class LinkItem {
  final String type;
  final String url;
  final IconData icon;

  LinkItem({
    required this.type,
    required this.url,
    required this.icon,
  });
}