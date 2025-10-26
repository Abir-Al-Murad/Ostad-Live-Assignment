import 'package:http/http.dart';
class NetworkCaller{
  Future<void> getRequest(String url)async{
    Uri uri = Uri.parse(url);
    Response response = await get(uri);
    if(response.statusCode == 200){

    }
  }
}