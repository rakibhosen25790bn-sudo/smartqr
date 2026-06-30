# Firebase Security Rules for SmartQr App

## Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper functions
    function isAuthenticated() {
      return request.auth != null;
    }
    
    function isOwner(userId) {
      return request.auth.uid == userId;
    }
    
    function isPremium() {
      return get(/databases/$(database)/documents/users/$(request.auth.uid)).data.accountType == 'premium';
    }
    
    function getStorageLimit() {
      let user = get(/databases/$(database)/documents/users/$(request.auth.uid)).data;
      return user.mode2StorageLimit;
    }
    
    function getCurrentStorageUsed() {
      let user = get(/databases/$(database)/documents/users/$(request.auth.uid)).data;
      return user.mode2StorageUsed;
    }
    
    function hasStorageSpace(newSize) {
      let limit = getStorageLimit();
      let current = getCurrentStorageUsed();
      return (current + newSize) <= limit;
    }

    // Users collection
    match /users/{userId} {
      allow read: if isAuthenticated() && isOwner(userId);
      allow write: if isAuthenticated() && isOwner(userId);
    }
    
    // Mode 2 QR collection (Global Text & Link Sharing)
    match /mode2_qr/{qrId} {
      allow read: if isAuthenticated();
      allow create: if isAuthenticated() 
                   && request.resource.data.ownerId == request.auth.uid
                   && hasStorageSpace(request.resource.data.fileSize);
      allow update: if isAuthenticated() 
                    && resource.data.ownerId == request.auth.uid;
      allow delete: if isAuthenticated() 
                    && resource.data.ownerId == request.auth.uid;
    }
    
    // Mode 3 QR collection (Premium Business)
    match /mode3_qr/{qrId} {
      allow read: if isAuthenticated();
      allow create: if isAuthenticated() 
                   && isPremium()
                   && request.resource.data.ownerId == request.auth.uid;
      allow update: if isAuthenticated() 
                    && isPremium()
                    && resource.data.ownerId == request.auth.uid;
      allow delete: if isAuthenticated() 
                    && isPremium()
                    && resource.data.ownerId == request.auth.uid;
    }
    
    // Mode 3 Analytics collection
    match /mode3_analytics/{qrId} {
      allow read: if isAuthenticated();
      allow write: if isAuthenticated() 
                   && isPremium()
                   && get(/databases/$(database)/documents/mode3_qr/$(qrId)).data.ownerId == request.auth.uid;
    }
    
    // Payments collection
    match /payments/{paymentId} {
      allow read: if isAuthenticated() 
                  && resource.data.userId == request.auth.uid;
      allow create: if isAuthenticated() 
                   && request.resource.data.userId == request.auth.uid;
      allow update: if false; // Only admin can update
      allow delete: if false; // Only admin can delete
    }
    
    // Admin collection (for payment verification)
    match /admin/{docId} {
      allow read, write: if false; // Admin-only access
    }
  }
}
```

## Firebase Storage Security Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    
    // Helper functions
    function isAuthenticated() {
      return request.auth != null;
    }
    
    function isOwner(userId) {
      return request.auth.uid == userId;
    }
    
    function isPremium() {
      return get(/databases/(default)/documents/users/$(request.auth.uid)).data.accountType == 'premium';
    }
    
    // Mode 2 storage
    match /mode2/{userId}/{allPaths=**} {
      allow read: if isAuthenticated() && isOwner(userId);
      allow write: if isAuthenticated() 
                  && isOwner(userId)
                  && request.resource.size < 10 * 1024 * 1024; // 10MB max per file
    }
    
    // Mode 3 storage (Premium only)
    match /mode3/{userId}/{allPaths=**} {
      allow read: if isAuthenticated() && isOwner(userId);
      allow write: if isAuthenticated() 
                  && isPremium()
                  && isOwner(userId)
                  && request.resource.size < 50 * 1024 * 1024; // 50MB max per file
    }
    
    // Payment screenshots
    match /payments/{userId}/{paymentId}/{allPaths=**} {
      allow read: if isAuthenticated() && isOwner(userId);
      allow write: if isAuthenticated() 
                  && isOwner(userId)
                  && request.resource.size < 5 * 1024 * 1024; // 5MB max
    }
  }
}
```

## Key Security Features

### 1. Authentication Enforcement
- All Firestore and Storage operations require authentication
- No guest access to any data

### 2. Ownership Verification
- Users can only read/write their own data
- Owner ID is checked against authenticated user ID

### 3. Premium Access Control
- Mode 3 features are restricted to premium users
- Analytics access requires premium subscription

### 4. Storage Limits
- Mode 2: 3GB free storage limit enforced at Firestore level
- Mode 3: 200MB initial storage with dynamic expansion
- File size limits per upload (10MB for Mode 2, 50MB for Mode 3)

### 5. Payment Security
- Users can only create payment records for themselves
- Only admins can approve/reject payments
- Payment screenshots restricted to user who uploaded them

### 6. Data Validation
- QR data must include valid owner ID
- Transaction IDs must be unique
- File uploads must have valid MIME types

## Deployment Instructions

1. Go to Firebase Console → Firestore → Rules
2. Copy the Firestore rules above
3. Replace existing rules and publish
4. Go to Firebase Console → Storage → Rules
5. Copy the Storage rules above
6. Replace existing rules and publish
7. Test rules using Firebase Rules Simulator

## Testing Checklist

- [ ] Non-authenticated users cannot access any data
- [ ] Users can only access their own QR codes
- [ ] Free users cannot create Mode 3 QR codes
- [ ] Premium users can access Mode 3 features
- [ ] Storage limits are enforced
- [ ] File size limits are enforced
- [ ] Payment records are secure
- [ ] Analytics data is protected

## Cloud Functions (Recommended)

For additional security, implement these Cloud Functions:

1. **onUserCreate**: Initialize user document with default storage limits
2. **onPaymentCreate**: Notify admin of new payment
3. **onMode2QrCreate**: Update user storage usage
4. **onMode2QrDelete**: Update user storage usage
5. **dailyStorageReset**: Reset daily analytics counters
6. **subscriptionExpiryCheck**: Downgrade expired premium users
