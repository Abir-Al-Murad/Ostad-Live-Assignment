import 'dart:convert';

import 'package:http/http.dart';
import 'package:ostadliveassignment/core/network_response.dart';
class NetworkCaller{
  static Future<NetworkResponse> getRequest(String url)async{
    Uri uri = Uri.parse(url);
    Response response = await get(uri);
    Map<String,dynamic> body = jsonDecode(response.body);
    if(response.statusCode == 200){
      return NetworkResponse(body: body, statusCode: response.statusCode);
    }else{
      return NetworkResponse(body: body, statusCode: response.statusCode,errorMessage: "Something went wrong");
    }
  }
}