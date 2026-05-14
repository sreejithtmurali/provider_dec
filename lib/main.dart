
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:provider_dec/controllers/count_provider.dart';
import 'package:provider_dec/controllers/product_controller.dart';

import 'package:provider_dec/views/CounterView.dart';
import 'package:provider_dec/views/CounterView2.dart';
import 'package:provider_dec/views/CounterView3.dart';
import 'package:provider_dec/views/productsView.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  WidgetsFlutterBinding.ensureInitialized();
runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<CountProvider>(create: (_) => CountProvider()),
        ChangeNotifierProvider<ProductController>(create: (_) => ProductController()),

      ],
      child: MyApp(),
    )
);
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Productsview(),
    );
  }
}

