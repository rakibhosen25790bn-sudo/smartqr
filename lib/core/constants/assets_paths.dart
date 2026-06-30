class AssetsPaths {
  // মেইন বেস পাথ
  static const String _basePath = "assets";
  static const String _imagePath = "$_basePath/images";
  static const String _iconPath = "$_basePath/icons";
  static const String _lottiePath = "$_basePath/lottie";

  // ইমেজসমূহ
  static const String logo = "$_imagePath/logo.png";
  static const String appBanner = "$_imagePath/app_banner.png";
  static const String placeholder = "$_imagePath/placeholder.png";

  // আইকনসমূহ
  static const String appIcon = "$_iconPath/app_icon.png";
  static const String qrScannerIcon = "$_iconPath/qr_scanner.svg"; // .svg ব্যবহার করলে
  static const String securityIcon = "$_iconPath/security.png";

  // লটি অ্যানিমেশন (যদি থাকে)
  static const String successAnimation = "$_lottiePath/success.json";
  static const String loadingAnimation = "$_lottiePath/loading.json";
}