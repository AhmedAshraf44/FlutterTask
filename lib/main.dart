import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/services/database_helper.dart';
import 'feature/home/presentation/manger/product_cubit.dart';
import 'feature/home/presentation/view/product_screen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dbHelper = DatabaseHelper.instance;

  runApp(
    BlocProvider(
      create: (_) => ProductCubit(dbHelper),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xffFFFFFF),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xffF3F8FC),
          iconTheme: IconThemeData(color: Color(0xff19353F)),
        ),
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(
        create: (_) => ProductCubit(DatabaseHelper.instance),
        child: const ProductScreen(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
