import 'package:flutter/material.dart';

class DynamicQrScreen extends StatefulWidget {
  const DynamicQrScreen({super.key});

  @override
  State<DynamicQrScreen> createState() =>
      _DynamicQrScreenState();
}

class _DynamicQrScreenState
    extends State<DynamicQrScreen> {
  bool isActive = true;

  String qrTitle =
      "My Dynamic QR";

  String qrContent =
      "https://smartqr.app";

  int totalScans = 1245;

  String lastScan =
      "10 Minutes Ago";

  String createdDate =
      "24 Jun 2026";

  String updatedDate =
      "25 Jun 2026";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Dynamic QR"),
        actions: [
          Container(
            margin:
                const EdgeInsets.only(
                    right: 12),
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
                      20),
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
          children: [

            /// QR Preview
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        20),
                child: Column(
                  children: [

                    const Icon(
                      Icons.qr_code_2,
                      size: 180,
                    ),

                    const SizedBox(
                        height: 10),

                    Text(
                      qrTitle,
                      style: theme
                          .textTheme
                          .titleLarge,
                    ),

                    const SizedBox(
                        height: 5),

                    Text(
                      qrContent,
                      textAlign:
                          TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Status Card
            Card(
              child: SwitchListTile(
                value: isActive,
                title: Text(
                  isActive
                      ? "QR Active"
                      : "QR Paused",
                ),
                subtitle: Text(
                  isActive
                      ? "Anyone can access this QR"
                      : "QR access temporarily disabled",
                ),
                onChanged: (value) {
                  setState(() {
                    isActive = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 16),

            /// Information
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        16),
                child: Column(
                  children: [

                    _infoRow(
                      "Created",
                      createdDate,
                    ),

                    _infoRow(
                      "Last Updated",
                      updatedDate,
                    ),

                    _infoRow(
                      "QR Type",
                      "Dynamic QR",
                    ),

                    _infoRow(
                      "Content Type",
                      "Text / Link",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Analytics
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
                      "Basic Analytics",
                      style: theme
                          .textTheme
                          .titleMedium,
                    ),

                    const Divider(),

                    _analyticsTile(
                      Icons.qr_code_scanner,
                      "Total Scans",
                      totalScans
                          .toString(),
                    ),

                    _analyticsTile(
                      Icons.access_time,
                      "Last Scan",
                      lastScan,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Dynamic Update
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
                      "Update QR Content",
                      style: theme
                          .textTheme
                          .titleMedium,
                    ),

                    const SizedBox(
                        height: 15),

                    TextFormField(
                      initialValue:
                          qrContent,
                      decoration:
                          const InputDecoration(
                        labelText:
                            "New URL / Text",
                        border:
                            OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(
                        height: 12),

                    SizedBox(
                      width:
                          double.infinity,
                      child:
                          ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.sync,
                        ),
                        label: const Text(
                          "Update Dynamic QR",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Download Section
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
                      "Download",
                      style: theme
                          .textTheme
                          .titleMedium,
                    ),

                    const SizedBox(
                        height: 15),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [

                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.image,
                          ),
                          label:
                              const Text(
                            "PNG",
                          ),
                        ),

                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.picture_as_pdf,
                          ),
                          label:
                              const Text(
                            "PDF",
                          ),
                        ),

                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.high_quality,
                          ),
                          label:
                              const Text(
                            "HD",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Share
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        16),
                child: Column(
                  children: [

                    SizedBox(
                      width:
                          double.infinity,
                      child:
                          ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.share,
                        ),
                        label: const Text(
                          "Share QR",
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    SizedBox(
                      width:
                          double.infinity,
                      child:
                          OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.copy,
                        ),
                        label: const Text(
                          "Copy QR Link",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Danger Zone
            Card(
              color: Colors.red
                  .withOpacity(.05),
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        16),
                child: Column(
                  children: [

                    const Icon(
                      Icons.delete_forever,
                      size: 50,
                      color: Colors.red,
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      "Delete Dynamic QR",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    SizedBox(
                      width:
                          double.infinity,
                      child:
                          ElevatedButton(
                        onPressed: () {},
                        style:
                            ElevatedButton
                                .styleFrom(
                          backgroundColor:
                              Colors.red,
                        ),
                        child:
                            const Text(
                          "Delete QR",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(
    String title,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(title),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _analyticsTile(
    IconData icon,
    String title,
    String value,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: Text(
        value,
        style: const TextStyle(
          fontWeight:
              FontWeight.bold,
        ),
      ),
    );
  }
}