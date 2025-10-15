import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:new_api_calling/api_helper.dart';
import 'package:new_api_calling/api_model.dart';
import 'package:new_api_calling/show_data.dart';

class ApiProvider with ChangeNotifier {
  ApiProvider(){
getApi();
  }
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  List<ApiModel> add = [];
  getApi() async {
    var getApi = await ApiHelper.getApi();
    if (getApi != null) {
      add.clear();
      add.addAll(getApi);
      notifyListeners();
    }
  }

  postApi(BuildContext context) async {
    var data = {
      "userName": userNameController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
    };
    var postData = await ApiHelper.postApi(data);
    if (postData != null) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ShowData(),));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("postData successfully")));
    }return  null;
  }
}
