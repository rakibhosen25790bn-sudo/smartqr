import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'scan_history_screen.dart';
import 'scan_preview_screen.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() =>
      _ScannerScreenState();
}

class _ScannerScreenState
    extends State<ScannerScreen>
    with SingleTickerProviderStateMixin {
  final MobileScannerController _controller =
      MobileScannerController();

  bool _flashOn = false;
  bool _isProcessing = false;

  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(
      vsync: this,
      duration:
          const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _handleQr(
    BarcodeCapture capture,
  ) async {
    if (_isProcessing) return;

    final barcode =
        capture.barcodes.first;

    final value = barcode.rawValue;

    if (value == null ||
        value.isEmpty) {
      return;
    }

    _isProcessing = true;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ScanPreviewScreen(
          qrData: value,
        ),
      ),
    );

    await Future.delayed(
      const Duration(milliseconds: 800),
    );

    _isProcessing = false;
  }

  Future<void> _toggleFlash() async {
    await _controller.toggleTorch();

    setState(() {
      _flashOn = !_flashOn;
    });
  }

  void _openHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const ScanHistoryScreen(),
      ),
    );
  }

  void _pickFromGallery() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Gallery Scan Coming Soon',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _handleQr,
          ),

          SafeArea(
            child: Column(
              children: [
                _buildTopBar(),

                const Spacer(),

                _buildScannerFrame(),

                const Spacer(),

                _buildBottomActions(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _toggleFlash,
            icon: Icon(
              _flashOn
                  ? Icons.flash_on
                  : Icons.flash_off,
              color: Colors.white,
            ),
          ),

          const Text(
            'QR Scanner',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          Row(
            children: [
              IconButton(
                onPressed:
                    _pickFromGallery,
                icon: const Icon(
                  Icons.photo,
                  color: Colors.white,
                ),
              ),

              IconButton(
                onPressed:
                    _openHistory,
                icon: const Icon(
                  Icons.history,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScannerFrame() {
    return SizedBox(
      width: 280,
      height: 280,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white,
                width: 3,
              ),
              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),
          ),

          AnimatedBuilder(
            animation:
                _animationController,
            builder: (_, __) {
              return Positioned(
                top: _animationController
                        .value *
                    240,
                left: 15,
                right: 15,
                child: Container(
                  height: 3,
                  color: Colors.green,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding:
          const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.black87,
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton.icon(
            onPressed: null,
            icon: const Icon(
              Icons.open_in_new,
            ),
            label: const Text(
              'Open',
            ),
          ),

          ElevatedButton.icon(
            onPressed: null,
            icon: const Icon(
              Icons.copy,
            ),
            label: const Text(
              'Copy',
            ),
          ),

          ElevatedButton.icon(
            onPressed: null,
            icon: const Icon(
              Icons.save,
            ),
            label: const Text(
              'Save',
            ),
          ),

          ElevatedButton.icon(
            onPressed: null,
            icon: const Icon(
              Icons.share,
            ),
            label: const Text(
              'Share',
            ),
          ),
        ],
      ),
    );
  }
}