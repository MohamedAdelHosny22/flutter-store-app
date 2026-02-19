import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/update_product_service.dart';
import 'package:store_app/widgets/custom_button.dart';
import 'package:store_app/widgets/custom_text_field.dart';

class UpdateProductScreen extends StatefulWidget {
  const UpdateProductScreen({super.key});

  static String id = "UpdateProductScreen";

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  String? title;

  double? price;

  String? description;

  String? image;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    ProductModel product = ModalRoute.of(context)!.settings.arguments as ProductModel;
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text("Update Product",style: TextStyle(color: Colors.black,),),
          centerTitle:true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 150,),
                CustomTextField(
                  onChanged: (data){
                    title = data;
                  },
                  hintText: "product Name",
                ),
                SizedBox(height: 16,),
                CustomTextField(
                  onChanged: (data){
                    description = data;
                  },
                  hintText: "Description",
                ),
                SizedBox(height: 16,),
                CustomTextField(
                  onChanged: (data){
                    price = double.parse(data);
                  },
                  hintText: "Price",
                  inputType: TextInputType.number,
                ),
                SizedBox(height: 16,),
                CustomTextField(
                  onChanged: (data){
                    image = data;
                  },
                  hintText: "Image",
                ),
                SizedBox(height: 60,),
                CustomButton(
                  text: "Update",
                  onTap: (){
                    isLoading = true;
                    setState(() {
                    });
                    try{
                      updateProduct(product);
                    }
                    catch(e){
                      print(e.toString());
                    }
                    isLoading = false;
                    setState(() {
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Future<void> updateProduct(ProductModel product) async{
    await UpdateProductService().updateProduct(
      title: title == null ? product.title : title!,
      price: price == null ? product.price.toString() : price!.toString(),
      description: description == null ? product.description : description!,
      image: image == null ? product.image : image!, category: product.category, id: product.id,
    );
  }
}


