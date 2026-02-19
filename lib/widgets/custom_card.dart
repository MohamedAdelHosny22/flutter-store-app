import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/screens/update_product_screen.dart';

class CustomCard extends StatelessWidget {
   CustomCard({super.key,required this.product});

  ProductModel product;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, UpdateProductScreen.id,arguments: product);
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 0,
                    blurRadius: 50,
                    offset:const Offset(10, 10)
                ),
              ],
            ),
            child: Card(
              color: Colors.white,
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.title.substring(0,10),style: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
                    ),),
                    SizedBox(height: 5,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(r"$""${product.price.toString()}",style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),),
                        Icon(FontAwesomeIcons.solidHeart,color: Colors.red,),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
              right: 32,
              top: -70,
              child: Image.network(product.image,height: 120,width: 100,)),
        ],
      ),
    );
  }
}
