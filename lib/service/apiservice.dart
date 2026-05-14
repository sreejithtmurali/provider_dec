
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';
import 'package:provider_dec/models/ProductsAll.dart';
import 'package:provider_dec/models/RecipeAll.dart';

class Apiservice {
  final baseurl=dotenv.get("BASE_URL");
  Dio _dio=Dio();
  final logger=Logger();

  Apiservice(){
    _dio.options.baseUrl=baseurl;
    _dio.options.headers.addAll({
      "Accept":"application/json",
      "Content-Type":"application/json"

    });
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options,handler){
        logger.i("url:${options.uri},Path:${options.path}");
        logger.i("Method:${options.method}");
        logger.i("Data:${options.data}");
        logger.i("Headers:${options.headers}");
        handler.next(options);
      },
      onResponse: (response,handler){
        logger.d("StatusCode:${response.statusCode}");
        logger.d("Data:${response.data}");
        handler.next(response);
      },
      onError: (error,handler){
        logger.e("Error:${error.message}");
        handler.next(error);
      }
    ));
  }


  Future<List<Products>?> getproducts() async {
    final url="$baseurl/products";
    try{
        final response=await _dio.get(url);
        if(response.statusCode==200){
          var productsall=ProductsAll.fromJson(response.data);
          return productsall.products;
        }
    }
    on DioException catch(e){
      logger.e(e.stackTrace);
    }
  }

  Future<List<Recipes>?> getrecipe()
  async {
    final url="$baseurl/recipes";
    try{
      final response= await _dio.get(url);
      if(response.statusCode==200){
        var recipeall=RecipeAll.fromJson(response.data);
        return recipeall.recipes;
      }
    }
    on DioException catch(e){
      logger.e(e.stackTrace);
    }
  }

}