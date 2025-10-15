import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:new_api_calling/api_model.dart';

class ApiHelper {
  static Future<List<ApiModel>?> getApi() async {
    var response = await http.get(Uri.parse("https://fakestoreapi.com/users"));
    if (response.statusCode==200) {
      var resBody = response.body;
      List<dynamic> json = jsonDecode(resBody);
      var convertToModel = json.map((e) => ApiModel.getToModel(e)).toList();
      return convertToModel;
    }
    return null;
  }
  static Future<ApiModel?>postApi(Map<String,dynamic>data)async{
    var response=await http.post(Uri.parse("https://fakestoreapi.com/users"),body:data);
    if(response.statusCode==201){
      var resBody=response.body;
      dynamic json=jsonDecode(resBody);
      var convertToModel=await ApiModel.getToModel(json);
      return convertToModel;
    }
    return null;
  }
  // static Future<List<Map<String,dynamic>>?>putApi()async{
  //   var response=await http.put(Uri.parse("https://fakestoreapi.com/users/$data{id}"));
  // }

}
