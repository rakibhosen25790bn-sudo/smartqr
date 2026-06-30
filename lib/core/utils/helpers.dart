import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Helpers {
  Helpers._();

  /// Show Snackbar
  static void showSnackBar(
    BuildContext context,
    String message,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  /// Hide Keyboard
  static void hideKeyboard(
    BuildContext context,
  ) {
    FocusScope.of(context).unfocus();
  }

  /// Format Date
  static String formatDate(
    DateTime date,
  ) {
    return DateFormat(
      'dd MMM yyyy',
    ).format(date);
  }

  /// Format Date Time
  static String formatDateTime(
    DateTime date,
  ) {
    return DateFormat(
      'dd MMM yyyy, hh:mm a',
    ).format(date);
  }

  /// Generate Random ID
  static String generateId({
    int length = 16,
  }) {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';

    final random = Random();

    return List.generate(
      length,
      (_) => chars[
          random.nextInt(chars.length)],
    ).join();
  }

  /// Format File Size
  static String formatFileSize(
    int bytes,
  ) {
    if (bytes < 1024) {
      return '$bytes B';
    }

    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    }

    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }

    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  /// Truncate Long Text
  static String truncate(
    String text, {
    int maxLength = 50,
  }) {
    if (text.length <= maxLength) {
      return text;
    }

    return '${text.substring(0, maxLength)}...';
  }

  /// Check Empty
  static bool isNullOrEmpty(
    String? value,
  ) {
    return value == null ||
        value.trim().isEmpty;
  }
}