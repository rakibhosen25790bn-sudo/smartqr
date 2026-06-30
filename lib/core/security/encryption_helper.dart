import 'dart:convert';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as encrypt;

class EncryptionHelper {
  EncryptionHelper._();

  // 32-byte AES Key
  static final encrypt.Key _key = encrypt.Key.fromUtf8(
    'SmartQrSecureEncryptionKey12345',
  );

  // 16-byte IV
  static final encrypt.IV _iv = encrypt.IV.fromLength(16);

  static final encrypt.Encrypter _encrypter =
      encrypt.Encrypter(
    encrypt.AES(
      _key,
      mode: encrypt.AESMode.cbc,
    ),
  );

  /// Encrypt String
  static String encryptText(String plainText) {
    final encrypted =
        _encrypter.encrypt(plainText, iv: _iv);

    return encrypted.base64;
  }

  /// Decrypt String
  static String decryptText(String encryptedText) {
    final encrypted =
        encrypt.Encrypted.fromBase64(
      encryptedText,
    );

    return _encrypter.decrypt(
      encrypted,
      iv: _iv,
    );
  }

  /// Encrypt JSON Map
  static String encryptJson(
    Map<String, dynamic> json,
  ) {
    return encryptText(
      jsonEncode(json),
    );
  }

  /// Decrypt JSON Map
  static Map<String, dynamic> decryptJson(
    String encryptedJson,
  ) {
    return jsonDecode(
      decryptText(encryptedJson),
    );
  }

  /// Encrypt Bytes
  static Uint8List encryptBytes(
    Uint8List bytes,
  ) {
    final encrypted =
        _encrypter.encryptBytes(
      bytes,
      iv: _iv,
    );

    return encrypted.bytes;
  }

  /// Decrypt Bytes
  static Uint8List decryptBytes(
    Uint8List encryptedBytes,
  ) {
    final encrypted =
        encrypt.Encrypted(
      encryptedBytes,
    );

    return Uint8List.fromList(
      _encrypter.decryptBytes(
        encrypted,
        iv: _iv,
      ),
    );
  }
}