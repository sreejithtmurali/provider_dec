import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_dec/controllers/count_provider.dart';

class Counterview3 extends StatelessWidget {
  const Counterview3({super.key});

  @override
  Widget build(BuildContext context) {
    print("build called");
    return Scaffold(
      body: Center(
        child: Consumer<CountProvider>(
          builder: (BuildContext context, CountProvider value, Widget? child) {
            //rebuild happens only here
              return Text("${value.counter}");
          },),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        context.read<CountProvider>().increment();
      },child: Text("Add"),),
    );
  }
}
