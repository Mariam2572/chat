
import 'dart:developer';

import 'package:chat/core/Error/error_handler.dart';
import 'package:chat/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
class FirebaseUtils{
    final FirebaseAuth _firebaseAuth;
  FirebaseUtils(this._firebaseAuth);
  static CollectionReference<Message> getMessagesCollection(){
  return FirebaseFirestore.instance.collection(Message.collectionName).withConverter<Message>(
  fromFirestore: (snapshot, options) => Message.fromFirestore(snapshot.data()),
   toFirestore: (message, options) => message.toFirestore());
  }
  static Future<void> addMessage(Message message){
   return getMessagesCollection().doc().set(message);
  }
Future<String> signInWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final userId = credential.user?.uid;
      if (userId == null) {
        throw Exception('User sign-in failed: no UID returned');
      }

      log('User signed in successfully with ID: $userId');
      return userId;
    } on FirebaseAuthException catch (e) {
      log('FirebaseAuthException during signIn: ${e.code} - ${e.message}');
      throw FirebaseFailure.fromFirebaseException(code: e.code);
    }
  }

}