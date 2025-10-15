import 'package:flutter/material.dart';
import 'package:new_api_calling/api_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ApiProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("HomeScreen",style: TextStyle(color: Colors.white),),backgroundColor: Colors.greenAccent,),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller:provider.userNameController,decoration: InputDecoration(labelText:"Enter userName" ,border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: provider.emailController,decoration: InputDecoration(labelText:"Enter email" ,border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: provider.passwordController,decoration: InputDecoration(labelText:"Enter password" ,border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ),
          ElevatedButton(onPressed: () {
            provider.postApi(context);

          }, child: Text("Add Now")),
        ],
      ),
    );
  }
}
