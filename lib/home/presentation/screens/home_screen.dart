import 'package:flutter/material.dart';
import 'package:ostadliveassignment/core/network_caller.dart';
import 'package:ostadliveassignment/core/network_response.dart';
import 'package:ostadliveassignment/core/urls.dart';
import 'package:ostadliveassignment/home/model/product_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  List<Product_Model> list = [];
  String? errorMessage;
  bool isLoading = false;
  
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      getProduct();
    });
    super.initState();
  }
  
  Future<void> getProduct()async{
    isLoading = true;
    setState(() {
    });
    print("Hi");
    NetworkResponse response = await NetworkCaller.getRequest(Urls.readProductUrl);
    print(response.statusCode);
    if(response.statusCode == 200){
      errorMessage = null;
      list.clear();
      for(Map<String,dynamic>jsonData in response.body['data']){
        list.add(Product_Model.fromJson(jsonData));
      }
    }else{
      errorMessage = "Failed to fetch Data";
    }
    isLoading = false;
    setState(() {
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product List"),
      ),
      body:errorMessage !=null?Center(child: Text(errorMessage!),): Visibility(
        visible: isLoading == false,
        replacement: Center(
          child: CircularProgressIndicator(),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context,index){
            final Product_Model product = list[index];
            print(product.image);

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: Colors.black12)
                ),
                contentPadding: EdgeInsets.all(8),
                tileColor: Colors.white,
                leading: Container(
                  width: 100,
                  child: Image.network(product.image,errorBuilder: (_,__,___){
                    return Icon(Icons.error_outline_outlined);
                  },),
                ),
                title: Text(product.productName),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.id),
                    Text("Unit Price: ${product.unitPrice.toString()}"),
                  ],
                ),
                trailing: Column(
                  children: [
                    Text("Quantity : ${product.quantity}"),
                    Text("Total Price: ${product.totalPrice.toString()}"),
                  ],
                ),

              ),
            );
          }),
        ),
      ),
    );
  }
}
