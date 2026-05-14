import 'package:flutter/cupertino.dart';
import 'package:provider_dec/service/apiservice.dart';

import '../models/ProductsAll.dart';

class ProductController extends ChangeNotifier{
  List<Products>? plist=[];
  bool isloading=false;
  Apiservice apiservice=Apiservice();
  void toggleloading(){
    isloading=!isloading;
    notifyListeners();
  }


  Future<void> fetch() async {
    toggleloading();
    plist=await apiservice.getproducts();
    toggleloading();
  }
}