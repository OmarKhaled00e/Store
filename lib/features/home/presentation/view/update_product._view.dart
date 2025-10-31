import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store/core/model/product_model.dart';
import 'package:store/core/services/update_product_services.dart';
import 'package:store/features/home/presentation/view/widgets/custom_button.dart';
import 'package:store/features/home/presentation/view/widgets/custom_text_field.dart';

class UpdateProductView extends StatefulWidget {
  const UpdateProductView({super.key});
  static const String routeName = '/updateProduct';

  @override
  State<UpdateProductView> createState() => _UpdateProductViewState();
}

class _UpdateProductViewState extends State<UpdateProductView> {
  String? productName, desc, image;

  String? price;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    ProductModel product =
        ModalRoute.of(context)!.settings.arguments as ProductModel;
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: Text('Update Product', style: TextStyle(color: Colors.black)),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 100),
                CustomTextField(
                  onChanged: (value) {
                    productName = value;
                  },
                  hintText: 'Product Name',
                  obscureText: false,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  onChanged: (value) {
                    desc = value;
                  },
                  hintText: 'description',
                  obscureText: false,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  textInputType: TextInputType.number,
                  onChanged: (value) {
                    price = value;
                  },
                  hintText: 'price',
                  obscureText: false,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  onChanged: (value) {
                    image = value;
                  },
                  hintText: 'image',
                  obscureText: false,
                ),
                SizedBox(height: 50),
                CustomButton(
                  text: 'Update Product',
                  onTap: () async{
                    isLoading = true;
                    setState(() {});
                    try {
                      await UpdateProductServices().updateProduct(
                        id: product.id,
                        title: productName == null ? product.title: productName!,
                        price: price == null ? product.price.toString() : price!,
                        desc: desc == null ? product.description: desc!,
                        image: image == null ? product.image: image!,
                        category: product.category,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Product updated successfully'),
                        ),
                      );
                    } catch (e) {
                      print(e.toString());
                    }
                    isLoading = false;
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
