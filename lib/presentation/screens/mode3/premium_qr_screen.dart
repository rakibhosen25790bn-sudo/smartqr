import 'package:flutter/material.dart';

class PremiumQrScreen extends StatefulWidget {
  const PremiumQrScreen({super.key});

  @override
  State<PremiumQrScreen> createState() =>
      _PremiumQrScreenState();
}

class _PremiumQrScreenState
    extends State<PremiumQrScreen> {
  bool passwordProtected = false;
  bool privateQr = false;
  bool hiddenQr = false;

  String qrStatus = "Active";
  String expiry = "30 Days";

  final passwordController =
      TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Premium QR',
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(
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
                      "Restaurant Business QR",
                      style: theme
                          .textTheme
                          .titleLarge,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Status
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
                      "QR Status",
                      style: theme
                          .textTheme
                          .titleMedium,
                    ),

                    const SizedBox(
                        height: 15),

                    DropdownButtonFormField<
                        String>(
                      value: qrStatus,
                      decoration:
                          const InputDecoration(
                        border:
                            OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: "Active",
                          child:
                              Text("Active"),
                        ),
                        DropdownMenuItem(
                          value: "Pause",
                          child:
                              Text("Pause"),
                        ),
                        DropdownMenuItem(
                          value: "Expired",
                          child:
                              Text("Expired"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          qrStatus =
                              value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Expiry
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
                      "Expiry System",
                      style: theme
                          .textTheme
                          .titleMedium,
                    ),

                    const SizedBox(
                        height: 15),

                    DropdownButtonFormField<
                        String>(
                      value: expiry,
                      decoration:
                          const InputDecoration(
                        border:
                            OutlineInputBorder(),
                      ),
                      items: const [

                        DropdownMenuItem(
                          value: "1 Day",
                          child:
                              Text("1 Day"),
                        ),

                        DropdownMenuItem(
                          value: "7 Days",
                          child:
                              Text("7 Days"),
                        ),

                        DropdownMenuItem(
                          value: "30 Days",
                          child:
                              Text("30 Days"),
                        ),

                        DropdownMenuItem(
                          value:
                              "Custom Date",
                          child: Text(
                              "Custom Date"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          expiry =
                              value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Security
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        16),
                child: Column(
                  children: [

                    SwitchListTile(
                      value:
                          passwordProtected,
                      title: const Text(
                        "Password Protected",
                      ),
                      onChanged: (v) {
                        setState(() {
                          passwordProtected =
                              v;
                        });
                      },
                    ),

                    if (passwordProtected)
                      Padding(
                        padding:
                            const EdgeInsets
                                .only(
                          bottom: 10,
                        ),
                        child:
                            TextFormField(
                          controller:
                              passwordController,
                          obscureText: true,
                          decoration:
                              const InputDecoration(
                            labelText:
                                "Password",
                            border:
                                OutlineInputBorder(),
                          ),
                        ),
                      ),

                    SwitchListTile(
                      value: privateQr,
                      title: const Text(
                        "Private QR",
                      ),
                      onChanged: (v) {
                        setState(() {
                          privateQr = v;
                        });
                      },
                    ),

                    SwitchListTile(
                      value: hiddenQr,
                      title: const Text(
                        "Hidden QR",
                      ),
                      onChanged: (v) {
                        setState(() {
                          hiddenQr = v;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Branding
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
                      "Branding",
                      style: theme
                          .textTheme
                          .titleMedium,
                    ),

                    const SizedBox(
                        height: 16),

                    ListTile(
                      leading: const Icon(
                        Icons.image,
                      ),
                      title:
                          const Text(
                        "Upload Logo",
                      ),
                      trailing:
                          const Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                      ),
                      onTap: () {},
                    ),

                    const Divider(),

                    ListTile(
                      leading: const Icon(
                        Icons.palette,
                      ),
                      title:
                          const Text(
                        "Brand Color",
                      ),
                      trailing:
                          const Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                      ),
                      onTap: () {},
                    ),

                    const Divider(),

                    ListTile(
                      leading: const Icon(
                        Icons.style,
                      ),
                      title:
                          const Text(
                        "Frame Design",
                      ),
                      trailing:
                          const Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                      ),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Analytics Summary
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        16),
                child: Column(
                  children: [

                    _analyticsRow(
                      "Total Scans",
                      "15,845",
                    ),

                    _analyticsRow(
                      "Today",
                      "245",
                    ),

                    _analyticsRow(
                      "Last 7 Days",
                      "1,120",
                    ),

                    _analyticsRow(
                      "Last Scan",
                      "10 mins ago",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,
              child:
                  ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.save,
                ),
                label: const Text(
                  "Save Premium QR",
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 52,
              child:
                  OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.qr_code,
                ),
                label: const Text(
                  "Generate Dynamic QR",
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _analyticsRow(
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
}