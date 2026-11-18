import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:session_17_10/core/service/hive_constant.dart';

class AuthRepo {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore Firestore = FirebaseFirestore.instance;

  final Box sesssionBox = Hive.box(HiveConstant.sessionBox);

  register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
    required String address,
  }) async {
    final UserCredential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final Uid = UserCredential.user!.uid;

    await Firestore.collection('users').doc(Uid).set({
      'firstname': firstName,
      'lastname': lastName,
      'phone': phone,
      'password': password,
      'uid': Uid,
    });
    sesssionBox.put(HiveConstant.userIdBox, Uid);
  }

  login({required String email, required String password}) async {
    final UserCredential = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    sesssionBox.put(HiveConstant.userIdBox, UserCredential.user!.uid);
  }

  logout() async {
    await auth.signOut();
    sesssionBox.clear();
  }

  Future<bool> isLoggedIn() async =>
      sesssionBox.containsKey(HiveConstant.userIdBox);
}
