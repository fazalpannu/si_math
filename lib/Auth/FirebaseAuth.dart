// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';

// class FirebaseAuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
//   bool _isGoogleSignInInitialized = false;
//   // 1. Email/Password Authentication

//   // Register new user
//   Future<UserCredential?> createUserWithEmailAndPassword(
//       String name, String email, String password) async {
//     try {
//       UserCredential result = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return result;
//     } catch (e) {
//       print("Error creating user: $e");
//       return null;
//     }
//   }

//   // Sign in existing user
//   Future<UserCredential?> signInWithEmailAndPassword(
//       String email, String password) async {
//     try {
//       UserCredential result = await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return result;
//     } catch (e) {
//       print("Error signing in: $e");
//       return null;
//     }
//   }

//   // Reset password
//   // Future<bool> sendPasswordResetEmail(String email) async {
//   //   try {
//   //     await _auth.sendPasswordResetEmail(email: email);
//   //     return true;
//   //   } catch (e) {
//   //     print("Error sending password reset email: $e");
//   //     return false;
//   //   }
//   // }

//   // // 2. Google Authentication

//   // // Sign in with Google
//   Future<void> _initializeGoogleSignIn() async {
//     if (!_isGoogleSignInInitialized) {
//       try {
//         await _googleSignIn.initialize();
//         _isGoogleSignInInitialized = true;
//       } catch (e) {
//         print('Failed to initialize Google Sign-In: $e');
//       }
//     }
//   }

//   Future<UserCredential?> signInWithGoogle() async {
//     try {
//       // Initialize Google Sign-In first
//       await _initializeGoogleSignIn();

//       // Authenticate with Google (v7+ method)
//       final GoogleSignInAccount googleUser = await _googleSignIn.authenticate(
//         scopeHint: ['email'],
//       );

//       // Get authentication tokens (now synchronous in v7+)
//       final GoogleSignInAuthentication googleAuth = googleUser.authentication;

//       // Get access token for Firebase scopes
//       final authClient = _googleSignIn.authorizationClient;
//       final authorization = await authClient.authorizationForScopes(['email']);

//       // Create Firebase credential
//       final credential = GoogleAuthProvider.credential(
//         accessToken: authorization?.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       // Sign in with credential
//       return await _auth.signInWithCredential(credential);
//     } on GoogleSignInException catch (e) {
//       print("Google Sign-In error: ${e.code.name} - ${e.description}");
//       return null;
//     } catch (e) {
//       print("Error signing in with Google: $e");
//       return null;
//     }
//   }

//   // // 3. Facebook Authentication

//   // Sign in with Facebook
//   // Future<UserCredential?> signInWithFacebook() async {
//   //   try {
//   //     // Get Facebook access token
//   //     final LoginResult result = await FacebookAuth.instance.login();

//   //     if (result.status == LoginStatus.success) {
//   //       // Create Firebase credential
//   //       final OAuthCredential credential = FacebookAuthProvider.credential(
//   //         result.accessToken!.token,
//   //       );

//   //       // Sign in with credential
//   //       return await _auth.signInWithCredential(credential);
//   //     }
//   //     return null;
//   //   } catch (e) {
//   //     print("Error signing in with Facebook: $e");
//   //     return null;
//   //   }
//   // }

//   // // 4. Phone Number Authentication

//   String? _verificationId;

//   // Send SMS verification code
//   Future<void> verifyPhoneNumber(
//     String phoneNumber,
//     Function(String) onCodeSent,
//     Function(String) onError,
//   ) async {
//     try {
//       await _auth.verifyPhoneNumber(
//         phoneNumber: phoneNumber,
//         verificationCompleted: (PhoneAuthCredential credential) async {
//           // Auto-verification completed
//           await _auth.signInWithCredential(credential);
//         },
//         verificationFailed: (FirebaseAuthException e) {
//           onError(e.message ?? "Verification failed");
//         },
//         codeSent: (String verificationId, int? resendToken) {
//           _verificationId = verificationId;
//           onCodeSent("Code sent to $phoneNumber");
//         },
//         codeAutoRetrievalTimeout: (String verificationId) {
//           _verificationId = verificationId;
//         },
//         timeout: Duration(seconds: 60),
//       );
//     } catch (e) {
//       onError("Error verifying phone number: $e");
//     }
//   }

//   // Complete phone authentication with SMS code
//   Future<UserCredential?> signInWithPhoneNumber(String smsCode) async {
//     try {
//       if (_verificationId == null) {
//         print("Verification ID is null");
//         return null;
//       }

//       // Create credential with verification ID and SMS code
//       final PhoneAuthCredential credential = PhoneAuthProvider.credential(
//         verificationId: _verificationId!,
//         smsCode: smsCode,
//       );

//       // Sign in with credential
//       return await _auth.signInWithCredential(credential);
//     } catch (e) {
//       print("Error signing in with phone number: $e");
//       return null;
//     }
//   }

//   // // General Methods

//   // // Sign out
//   // Future<void> signOut() async {
//   //   await _auth.signOut();
//   //   await _googleSignIn.signOut();
//   //   await FacebookAuth.instance.logOut();
//   // }

//   // // Get current user
//   // User? getCurrentUser() {
//   //   return _auth.currentUser;
//   // }

//   // Listen to authentication state changes
//   Stream<User?> get authStateChanges => _auth.authStateChanges();
// }
