import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class EncryptionService {
  EncryptionService._();
  static final EncryptionService instance = EncryptionService._();

  static const _keyStorageKey = 'aes_encryption_key';
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  encrypt.Encrypter? _encrypter;
  encrypt.IV? _iv;

  Future<void> initialize() async {
    String? keyString = await _secureStorage.read(key: _keyStorageKey);
    if (keyString == null) {
      final key = encrypt.Key.fromSecureRandom(32);
      keyString = base64Encode(key.bytes);
      await _secureStorage.write(key: _keyStorageKey, value: keyString);
    }
    final key = encrypt.Key(base64Decode(keyString));
    _encrypter = encrypt.Encrypter(encrypt.AES(key));
    _iv = encrypt.IV.fromLength(16);
  }

  Future<void> encryptFile(File input, File output) async {
    await initialize();
    final bytes = await input.readAsBytes();
    final encrypted = _encrypter!.encryptBytes(bytes, iv: _iv!);
    await output.writeAsBytes(encrypted.bytes);
  }

  Future<Uint8List> decryptBytes(Uint8List encryptedBytes) async {
    await initialize();
    final encrypted = encrypt.Encrypted(encryptedBytes);
    return Uint8List.fromList(_encrypter!.decryptBytes(encrypted, iv: _iv!));
  }

  String encryptString(String plainText) {
    if (_encrypter == null) {
      throw StateError('EncryptionService not initialized');
    }
    return _encrypter!.encrypt(plainText, iv: _iv!).base64;
  }

  String decryptString(String encryptedText) {
    if (_encrypter == null) {
      throw StateError('EncryptionService not initialized');
    }
    return _encrypter!.decrypt64(encryptedText, iv: _iv!);
  }
}
