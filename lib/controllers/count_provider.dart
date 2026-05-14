import 'package:flutter/cupertino.dart';

class CountProvider extends ChangeNotifier{
  // step 1  create a class that extends ChangeNotifier
  // step 2 create state object with initial value
  int _counter=0;
  //step 3 create getter
  int get counter => _counter;

  void increment(){
    _counter++;
    notifyListeners();
  }
  void Decrement(){
   _counter--;
   notifyListeners();
  }


}