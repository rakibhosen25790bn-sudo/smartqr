import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkHelper {
  NetworkHelper._();

  /// Internet connection available কিনা
  static Future<bool> hasInternet() async {
    try {
      final connectivityResult =
          await Connectivity().checkConnectivity();

      if (connectivityResult.contains(ConnectivityResult.none)) {
        return false;
      }

      final result = await InternetAddress.lookup(
        'google.com',
      );

      return result.isNotEmpty &&
          result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Exception throw করবে যদি internet না থাকে
  static Future<void> ensureConnection() async {
    final connected = await hasInternet();

    if (!connected) {
      throw const SocketException(
        'No Internet Connection',
      );
    }
  }
}