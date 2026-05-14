import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_dec/controllers/count_provider.dart';

class Counterview extends StatelessWidget {
  const Counterview({super.key});

  @override
  Widget build(BuildContext context) {
    print("build called");
    final provider=Provider.of<CountProvider>(context);
    return Scaffold(
      body: Center(child: Text("${provider.counter}"),),
      floatingActionButton: FloatingActionButton(onPressed: (){
        provider.increment();
      },child: Text("Add"),),
    );
  }
}
