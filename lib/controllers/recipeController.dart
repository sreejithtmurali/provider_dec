import 'package:flutter/cupertino.dart';
import 'package:provider_dec/models/RecipeAll.dart';
import 'package:provider_dec/service/apiservice.dart';

class Recipecontroller extends ChangeNotifier{
  List<Recipes>?recipelist=[];
  bool isloading=false;
  Apiservice apiservice=Apiservice();

  void toggleloading(){
    isloading=!isloading;
    notifyListeners();
  }


  Future<void> fetchrecipe() async {
    toggleloading();
    recipelist=await apiservice.getrecipe();
    toggleloading();
  }

}