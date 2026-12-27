import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/constants/firestore_collections.dart';
import 'package:evently_app/core/errors/exceptions.dart';
import 'package:evently_app/features/auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel?> getCurrentUser();

  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  });

  Future<UserModel> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  });

  Future<UserModel> signInWithGoogle();

  Future<void> sendPasswordResetEmail(String email);

  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuth = firebaseAuth,
        _firestore = firestore,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;
  bool _isGoogleSignInInitialized = false;

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firestore.collection(FirestoreCollections.users);

  Future<void> _ensureGoogleSignInInitialized() async {
    if (!_isGoogleSignInInitialized) {
      await _googleSignIn.initialize();
      _isGoogleSignInInitialized = true;
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) return null;
      return await _fetchOrCreateUserDoc(firebaseUser);
    } on FirebaseException catch (e) {
      throw ServerException(
        e.message ?? 'Failed to load user profile.',
        code: e.code,
      );
    }
  }

  @override
  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthException('Unable to sign in right now.');
      }
      return await _fetchOrCreateUserDoc(user);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapAuthError(e), code: e.code);
    } on FirebaseException catch (e) {
      throw ServerException(
        e.message ?? 'Failed to load user profile.',
        code: e.code,
      );
    }
  }

  @override
  Future<UserModel> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final trimmedName = name.trim();
      final trimmedEmail = email.trim();

      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthException('Unable to create account right now.');
      }

      await user.updateDisplayName(trimmedName);

      final userModel = UserModel(
        uid: user.uid,
        name: trimmedName,
        email: trimmedEmail,
      );
      await _usersRef.doc(user.uid).set(userModel.toCreateFirestore());
      return userModel;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapAuthError(e), code: e.code);
    } on FirebaseException catch (e) {
      throw ServerException(
        e.message ?? 'Failed to save user profile.',
        code: e.code,
      );
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      await _ensureGoogleSignInInitialized();
      final googleAccount = await _googleSignIn.authenticate();
      final idToken = googleAccount.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw const AuthException('Missing Google ID token.');
      }

      final oauthCredential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential =
          await _firebaseAuth.signInWithCredential(oauthCredential);
      final user = userCredential.user;
      if (user == null) {
        throw const AuthException('Unable to sign in with Google.');
      }

      return await _fetchOrCreateUserDoc(
        user,
        fallbackName: googleAccount.displayName,
        fallbackEmail: googleAccount.email,
      );
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const AuthException('Google sign-in was canceled.', code: 'canceled');
      }
      throw AuthException(
        e.description ?? 'Google sign-in failed.',
        code: e.code.name,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapAuthError(e), code: e.code);
    } on FirebaseException catch (e) {
      throw ServerException(
        e.message ?? 'Failed to load user profile.',
        code: e.code,
      );
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapAuthError(e), code: e.code);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _ensureGoogleSignInInitialized();
      await Future.wait([
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
      ]);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapAuthError(e), code: e.code);
    } catch (e) {
      throw AuthException('Failed to sign out: $e');
    }
  }

  Future<UserModel> _fetchOrCreateUserDoc(
    User firebaseUser, {
    String? fallbackName,
    String? fallbackEmail,
  }) async {
    final docRef = _usersRef.doc(firebaseUser.uid);
    final snapshot = await docRef.get();

    if (snapshot.exists) {
      return UserModel.fromFirestore(snapshot);
    }

    final resolvedEmail =
        (firebaseUser.email ?? fallbackEmail ?? '').trim();
    final rawName =
        (firebaseUser.displayName ?? fallbackName ?? resolvedEmail.split('@').first)
            .trim();
    final safeName = rawName.isEmpty ? 'Evently User' : rawName;

    final userModel = UserModel(
      uid: firebaseUser.uid,
      name: safeName.length > 100 ? safeName.substring(0, 100) : safeName,
      email: resolvedEmail,
    );
    await docRef.set(userModel.toCreateFirestore());
    return userModel;
  }

  String _mapAuthError(FirebaseAuthException e) {
    return switch (e.code) {
      'user-not-found' => 'No account found with this email.',
      'wrong-password' || 'invalid-credential' =>
        'Incorrect email or password.',
      'email-already-in-use' => 'An account already exists for this email.',
      'invalid-email' => 'Please enter a valid email address.',
      'weak-password' => 'Password is too weak. Use at least 6 characters.',
      'too-many-requests' => 'Too many attempts. Please try again later.',
      'network-request-failed' => 'Network error. Check your connection.',
      _ => e.message ?? 'Authentication failed. Please try again.',
    };
  }
}
