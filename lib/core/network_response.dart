class NetworkResponse{
  final Map<String,dynamic>body;
  final String? errorMessage;
  final int statusCode;

  NetworkResponse({required this.body,required this.statusCode,this.errorMessage});
}