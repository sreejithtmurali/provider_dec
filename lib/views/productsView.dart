import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_dec/controllers/product_controller.dart';
import 'package:badges/badges.dart' as badges;
import 'package:provider_dec/views/productDetailsview.dart';
class Productsview extends StatelessWidget {
  const Productsview({super.key});

  @override
  Widget build(BuildContext context) {
    //create access controller
    final controller=Provider.of<ProductController>(context);
    // shedule fetch after current build frame
    Future.microtask(()=>controller.fetch());
    return  Scaffold(
      backgroundColor: Color(0xff01021e),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        leading: Icon(Icons.menu),
        title: Text("Shop",style: TextStyle(fontWeight: FontWeight.w700,color: Colors.white),),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          badges.Badge(
            badgeContent: Text('3'),
            child: Icon(Icons.shopping_cart_outlined),
          ),
          SizedBox(width: 20,)
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16,vertical: 24),
                height: 120,
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                  color: Color(0xf5000113),
                  borderRadius: BorderRadiusGeometry.circular(10)
                ),
                child: Row(children: [
                  Icon(Icons.shopping_bag,size: 80,color: Colors.purple,),
                  SizedBox(width: 10,),
                  Expanded(
                    child: Container(
                      child: Column(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .start,
                        children: [
                        Text("Discover Amazing\nProduts",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: Colors.white),maxLines: 2,),
                        Text("Shop the best Deals",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Colors.white),maxLines: 1,)
                      ],),
                    ),
                  )
                ],),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                Text("All Products",style: TextStyle(fontWeight: FontWeight.w700,color: Colors.white),),
                OutlinedButton.icon(
                  onPressed: (){},
                  icon: Icon(Icons.sort,color: Colors.white,),
                  label: Text("Filter"),
                  iconAlignment: IconAlignment.end,
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10)
                    )
                  ),
                )
              ],),
            ),
            Consumer<ProductController>(builder: (BuildContext context, ProductController value, Widget? child) {

              if(value.plist==null &&value.plist!.isEmpty){
                return Center(child: Text("No Data"),);
              }
             if(value.plist!=null){
               return ListView.builder(
                 shrinkWrap: true,
                 physics: NeverScrollableScrollPhysics(),
                 itemCount: value.plist!.length,
                 itemBuilder: (BuildContext context, int index) {
                   return InkWell(
                     onTap: (){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => Productdetailsview(products: value.plist![index]),));
                     },
                     child: Padding(
                       padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4),
                       child: Container(
                         height: 130,
                         decoration: BoxDecoration(
                             borderRadius: BorderRadiusGeometry.circular(10),
                             color: const  Color(0xf5000113)
                         ),
                         child: Row(children: [
                           Image.network("${value.plist![index].thumbnail}",height: 120,width: 120,fit: .cover,),
                           Expanded(child: Container(
                             padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                             child: Column(
                               crossAxisAlignment: .start,
                               mainAxisAlignment: .center,
                               children: [
                               Text("${value.plist![index].title}",style: TextStyle(fontSize:16,fontWeight: FontWeight.w600,color: Colors.white),maxLines: 1,),
                               Text("${value.plist![index].brand}",style: TextStyle(fontWeight: FontWeight.w400,color: Colors.white),),
                               SizedBox(height: 10,),
                               Row(
                                 crossAxisAlignment: .end,
                                 children: [
                                   Text("\$${value.plist![index].price}",style: TextStyle(fontWeight: FontWeight.w600,color: Colors.purple),),
                                   Expanded(child: Container()),
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadiusGeometry.circular(4),
                                        color: Colors.deepPurple
                                      ),
                                        child: Center(child: Icon(Icons.add)))

                                 ],
                               ),

                             ],),
                           ))

                         ],),

                       ),
                     ),
                   );
                 },

               );
             }
             else{
               return Center(child: CircularProgressIndicator(),);
             }
            },)
          ],
        ),
      ),
    );
  }
}
