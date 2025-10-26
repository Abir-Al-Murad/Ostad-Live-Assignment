import 'dart:convert';

class Product_Model{
  final String id;
  final num procuctCode;
  final String productName;
  final String image;
  final int unitPrice;
  final int quantity;
  final int totalPrice;

  Product_Model({required this.id, required this.procuctCode, required this.productName, required this.image, required this.unitPrice,required this.quantity,required this.totalPrice});

  factory Product_Model.fromJson(Map<String,dynamic>jsonData){
    return Product_Model(id: jsonData['_id'], procuctCode: jsonData['ProductCode'], productName: jsonData['ProductName'], image: jsonData['Img'], unitPrice: jsonData['UnitPrice']??0,quantity: jsonData['Qty']??0,totalPrice: jsonData['TotalPrice']??0);
  }

}