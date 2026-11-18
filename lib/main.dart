import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:dio/dio.dart';

import 'package:session_17_10/core/service/hive_constant.dart';

import 'package:session_17_10/features/auth/data/auth_repo.dart';
import 'package:session_17_10/features/auth/presentaion/cubit/auth_cubit.dart';
import 'package:session_17_10/features/auth/presentaion/views/login_view.dart';

import 'package:session_17_10/features/products/data/product_model.dart';
import 'package:session_17_10/features/products/data/product_repo.dart';
import 'package:session_17_10/features/products/presentaion/cubit/product_cubit.dart';
import 'package:session_17_10/features/products/presentaion/views/home_view.dart';
import 'package:session_17_10/features/products/presentaion/views/splash_screen.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapter
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(ProductModelAdapter());
  }

  // Open boxes with their correct types
  final Box<ProductModel> productBox = await Hive.openBox<ProductModel>(
    HiveConstant.productBox,
  );

  final Box<int> favBox = await Hive.openBox<int>(HiveConstant.favoBox);

  // Open your existing authentication boxes if needed
  await Hive.openBox(HiveConstant.sessionBox);
  await Hive.openBox(HiveConstant.userIdBox);

  final bool isLoggedIn = await AuthRepo().isLoggedIn();

  runApp(MyApp(isLoggedIn: isLoggedIn, productBox: productBox, favBox: favBox));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final Box<ProductModel> productBox;
  final Box<int> favBox;

  const MyApp({
    super.key,
    required this.isLoggedIn,
    required this.productBox,
    required this.favBox,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ProductRepo>(
          create: (_) =>
              ProductRepo(dio: Dio(), productBox: productBox, favBox: favBox),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AuthCubit(AuthRepo())),
          BlocProvider(
            create: (context) =>
                ProductCubit(productRepo: context.read<ProductRepo>()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: isLoggedIn ? HomeView() : SplashScreen(),
        ),
      ),
    );
  }
}
