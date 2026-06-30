import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

enum QrType {
  text,
  url,
  email,
  phone,
  wifi,
}

class QrGeneratorScreen extends StatefulWidget {
  const QrGeneratorScreen({super.key});

  @override
  State<QrGeneratorScreen> createState() =>
      _QrGeneratorScreenState();
}

class _QrGeneratorScreenState
    extends State<QrGeneratorScreen> {
  final TextEditingController _controller =
      TextEditingController();

  QrType _selectedType = QrType.text;

  String _generatedData = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _generateQr() {
    final value =
        _controller.text.trim();

    if (value.isEmpty) return;

    String qrData;

    switch (_selectedType) {
      case QrType.url:
        qrData = value;
        break;

      case QrType.email:
        qrData = 'mailto:$value';
        break;

      case QrType.phone:
        qrData = 'tel:$value';
        break;

      case QrType.wifi:
        qrData = value;
        break;

      case QrType.text:
        qrData = value;
        break;
    }

    setState(() {
      _generatedData = qrData;
    });
  }

  void _saveQr() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'QR Saved Successfully',
        ),
      ),
    );
  }

  void _shareQr() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Share Coming Soon',
        ),
      ),
    );
  }

  void _downloadQr() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Download Coming Soon',
        ),
      ),
    );
  }

  String get _hintText {
    switch (_selectedType) {
      case QrType.url:
        return 'https://example.com';

      case QrType.email:
        return 'example@email.com';

      case QrType.phone:
        return '+8801XXXXXXXXX';

      case QrType.wifi:
        return 'WIFI:T:WPA;S:MyWifi;P:12345678;;';

      case QrType.text:
        return 'Enter any text';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'QR Generator',
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<QrType>(
              value: _selectedType,
              decoration:
                  const InputDecoration(
                labelText:
                    'QR Type',
                border:
                    OutlineInputBorder(),
              ),
              items: QrType.values
                  .map(
                    (type) =>
                        DropdownMenuItem(
                      value: type,
                      child: Text(
                        type.name
                            .toUpperCase(),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  _selectedType =
                      value;
                });
              },
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _controller,
              minLines: 3,
              maxLines: 5,
              decoration:
                  InputDecoration(
                hintText:
                    _hintText,
                border:
                    const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed:
                    _generateQr,
                icon: const Icon(
                  Icons.qr_code,
                ),
                label: const Text(
                  'Generate QR',
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (_generatedData
                .isNotEmpty)
              Card(
                child: Padding(
                  padding:
                      const EdgeInsets.all(
                    16,
                  ),
                  child: Column(
                    children: [
                      QrImageView(
                        data:
                            _generatedData,
                        version:
                            QrVersions.auto,
                        size: 250,
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          ElevatedButton.icon(
                            onPressed:
                                _saveQr,
                            icon: const Icon(
                              Icons.save,
                            ),
                            label:
                                const Text(
                              'Save',
                            ),
                          ),

                          ElevatedButton.icon(
                            onPressed:
                                _shareQr,
                            icon: const Icon(
                              Icons.share,
                            ),
                            label:
                                const Text(
                              'Share',
                            ),
                          ),

                          ElevatedButton.icon(
                            onPressed:
                                _downloadQr,
                            icon: const Icon(
                              Icons.download,
                            ),
                            label:
                                const Text(
                              'Download',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}