import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:session_17_10/core/service/hive_constant.dart';
import 'package:session_17_10/features/products/data/cart_item_model.dart';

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

  Future<void> sendPasswordReset(String email) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> SaveOrder({required CartItemModel cartItem}) async {
    final user = auth.currentUser?.uid;

    try {
      await Firestore.collection('users')
          .doc(user)
          .collection('orders')
          .add(cartItem.toJson());
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<List<CartItemModel>> getAllOrders() async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception(" user is not logged in ");
    }

    try {
      final order = await Firestore.collection('users')
          .doc(user.uid)
          .collection('orders')
          .get();
      return order.docs
          .map((doc) => CartItemModel.fromlson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception(" failed to fetch orders: $e ");
    }
  }
}
