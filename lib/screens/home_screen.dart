import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/get_all_products_service.dart';
import 'package:store_app/widgets/custom_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static String id = "HomeScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("New Trend",style: TextStyle(color: Colors.black,),),
        actions: [
          IconButton(onPressed: (){},icon: Icon(FontAwesomeIcons.cartShopping,color: Colors.black,),),

        ],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16,right: 16,top: 75),
        child: FutureBuilder<List<ProductModel>>(
            future: GetAllProducts().getAllProducts(),
            builder: (context,snapshot){
              if(snapshot.hasData){
                List<ProductModel> products = snapshot.data!;
                return GridView.builder(
                  clipBehavior: Clip.none,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 80,
                  ),
                  itemBuilder: (context, index) => CustomCard(product: products[index],),
                  itemCount: products.length,
                );
              }else{
                return Center(child: const CircularProgressIndicator(),);
              }

            }
        ),
      ),
    );
  }
}

