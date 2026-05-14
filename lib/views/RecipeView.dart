import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:provider/provider.dart';
import 'package:provider_dec/controllers/recipeController.dart';

class Recipeview extends StatelessWidget {
  const Recipeview({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = Provider.of<Recipecontroller>(context);
    // Future.microtask(() => controller.fetchrecipe());
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(MediaQuery.widthOf(context), 200),
        child: Container(
          color: Colors.transparent,
          height: 200,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 175,
                  width: MediaQuery.widthOf(context),
                  color: Colors.deepOrange,
                ),
              ),
              Positioned(
                bottom: 0,
                left: 24,
                right: 24,
                child: Card(
                  child: TextFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "search",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 50,
                left: 16,
                right: 16,
                child: ListTile(
                  leading: Icon(Icons.menu, color: Colors.white),
                  title: Text(
                    "Delivery To",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w100,
                      fontSize: 12,
                    ),
                  ),
                  subtitle: Text(
                    "MG Road,Bangalore ",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: badges.Badge(
                    badgeStyle: badges.BadgeStyle(badgeColor: Colors.white),
                    badgeContent: Text('3', style: TextStyle(fontSize: 10)),
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Consumer<Recipecontroller>(
        builder: (BuildContext context, Recipecontroller value, Widget? child) {
          if (value.recipelist == null || value.recipelist!.isEmpty) {
            return Center(child: Text("No data"));
          }
          if (value.recipelist!.isNotEmpty) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: value.recipelist!.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                    height: 120,

                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(8),
                          child: Image.network(
                            "${value.recipelist![index].image}",
                            height: 110,
                            width: 110,
                            fit: .cover,
                          ),
                        ),
                        SizedBox(width: 16,),
                        Expanded(
                            child: Container(
                              color: Colors.white,
                              child: Column(
                                mainAxisAlignment: .spaceAround,
                                crossAxisAlignment: .start,
                                children: [
                                Text("${value.recipelist![index].name}",style: TextStyle(fontWeight: FontWeight.w700),),
                                Text("${value.recipelist![index].ingredients}",style: TextStyle(fontWeight: FontWeight.w400),maxLines: 2,),
                                Row(
                                  mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text("${value.recipelist![index].rating}",style: TextStyle(fontWeight: FontWeight.w700,color: Colors.orange),),

                                    Container(
                                      height: 30,
                                      width: 100,
                                      padding: EdgeInsets.symmetric(horizontal: 2,vertical: 2),
                                      decoration: BoxDecoration(
                                        borderRadius: .circular(4),
                                        color: Colors.deepOrange
                                      ),
                                      child: Row(
                                        mainAxisAlignment: .center,
                                        crossAxisAlignment: .center,
                                        children: [
                                          Text("Add To Cart",style: TextStyle(color: Colors.white,fontSize: 10),),
                                          SizedBox(width: 4,),
                                          Container(
                                            child: Center(child: Icon(Icons.add,size: 20,color: Colors.deepOrange,),),
                                            width: 20,
                                          height: 20,
                                          decoration: BoxDecoration(borderRadius: BorderRadiusGeometry.circular(2),color: Colors.white),)
                                        ],
                                      ),
                                    )
                                  ],
                                )
                              ],),
                        ))
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
