import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_dec/controllers/count_provider.dart';

class Counterview2 extends StatelessWidget {
  const Counterview2({super.key});

  @override
  Widget build(BuildContext context) {
    print("build called");
    return Scaffold(
      body: Center(child: Text("${context.watch<CountProvider>().counter}")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<CountProvider>().increment();
        },
        child: Text("Add"),
      ),
    );
  }
}

// to read data from provider class
// context.watch<Controller_class_name>().variable_name
//ex:context.watch<CountProvider>().counter
// to call functions of provider class
//context.read<CountProvider>().increment();
