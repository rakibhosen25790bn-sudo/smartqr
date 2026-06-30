import 'dart:convert';
import 'dart:typed_data';

import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

class QrGeneratorService {
  QrGeneratorService._();
  static final QrGeneratorService instance = QrGeneratorService._();

  final ScreenshotController _screenshotController = ScreenshotController();

  /// Generate QR data for SmartQr format
  String generateSmartQrData({
    required String qrId,
    required String ownerId,
    required String content,
    required int mode,
    required String type,
  }) {
    final data = {
      'qr_id': qrId,
      'owner_id': ownerId,
      'content': content,
      'mode': mode,
      'type': type,
      'app': 'SmartQr',
      'v': '1.0',
    };
    return base64Encode(utf8.encode(jsonEncode(data)));
  }

  /// Parse SmartQr data from QR code
  Map<String, dynamic>? parseSmartQrData(String qrData) {
    try {
      final decoded = utf8.decode(base64Decode(qrData));
      final data = jsonDecode(decoded) as Map<String, dynamic>;
      
      // Verify it's a SmartQr QR
      if (data['app'] == 'SmartQr') {
        return data;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Check if QR data is SmartQr format
  bool isSmartQrFormat(String qrData) {
    return parseSmartQrData(qrData) != null;
  }

  /// Generate QR widget
  Widget generateQrWidget(
    String data, {
    double size = 200,
    Color? color,
    Color? backgroundColor,
  }) {
    return QrImageView(
      data: data,
      version: QrVersions.auto,
      size: size,
      backgroundColor: backgroundColor ?? Colors.white,
      errorCorrectionLevel: QrErrorCorrectLevel.H,
    );
  }

  /// Capture QR as image
  Future<Uint8List?> captureQrAsImage(
    String data, {
    double size = 200,
    Color? color,
    Color? backgroundColor,
  }) async {
    final widget = Container(
      color: backgroundColor ?? Colors.white,
      child: Center(
        child: generateQrWidget(
          data,
          size: size,
          color: color,
          backgroundColor: backgroundColor,
        ),
      ),
    );

    return await _screenshotController.captureFromWidget(widget);
  }

  /// Generate QR with custom logo (for Mode 3)
  Widget generateQrWithLogo(
    String data, {
    double size = 200,
    Widget? logo,
    Color? color,
    Color? backgroundColor,
  }) {
    return QrImageView(
      data: data,
      version: QrVersions.auto,
      size: size,
      backgroundColor: backgroundColor ?? Colors.white,
      errorCorrectionLevel: QrErrorCorrectLevel.H,
      embeddedImage: logo,
      embeddedImageStyle: QrEmbeddedImageStyle(
        size: Size(size * 0.2, size * 0.2),
      ),
    );
  }
}
