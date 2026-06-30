import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  FirebaseService._();

  static final FirebaseService instance =
      FirebaseService._();

  // ==========================
  // Firebase Auth
  // ==========================

  FirebaseAuth get auth =>
      FirebaseAuth.instance;

  // ==========================
  // Firestore
  // ==========================

  FirebaseFirestore get firestore =>
      FirebaseFirestore.instance;

  // ==========================
  // Firebase Storage
  // ==========================

  FirebaseStorage get storage =>
      FirebaseStorage.instance;

  // ==========================
  // Current User
  // ==========================

  User? get currentUser =>
      auth.currentUser;

  String? get currentUserId =>
      auth.currentUser?.uid;

  bool get isLoggedIn =>
      auth.currentUser != null;

  // ==========================
  // Collection References
  // ==========================

  CollectionReference<Map<String, dynamic>>
      get usersCollection =>
          firestore.collection('users');

  CollectionReference<Map<String, dynamic>>
      get qrCollection =>
          firestore.collection('qrs');

  CollectionReference<Map<String, dynamic>>
      get filesCollection =>
          firestore.collection('files');

  CollectionReference<Map<String, dynamic>>
      get subscriptionsCollection =>
          firestore.collection(
            'subscriptions',
          );

  CollectionReference<Map<String, dynamic>>
      get reportsCollection =>
          firestore.collection(
            'reports',
          );

  // ==========================
  // Storage References
  // ==========================

  Reference get userStorageRoot =>
      storage.ref().child('users');

  Reference userFolder(String userId) {
    return storage
        .ref()
        .child('users')
        .child(userId);
  }

  Reference qrFolder(String userId) {
    return storage
        .ref()
        .child('qrs')
        .child(userId);
  }

  Reference fileFolder(String userId) {
    return storage
        .ref()
        .child('files')
        .child(userId);
  }
}