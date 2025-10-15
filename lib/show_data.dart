import 'package:flutter/material.dart';
import 'package:new_api_calling/api_provider.dart';
import 'package:provider/provider.dart';

class ShowData extends StatefulWidget {
  const ShowData({super.key});

  @override
  State<ShowData> createState() => _ShowDataState();
}

class _ShowDataState extends State<ShowData> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ApiProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("ShowData",style: TextStyle(color: Colors.white),),backgroundColor: Colors.greenAccent,),
      body: Card(
        child: Container(
          height: 100,color: Colors.greenAccent,
          child: Consumer<ApiProvider>(builder: (context, value, child) {
            return ListView.builder(
              itemCount: provider.add.length,
              itemBuilder: (context, index) {
              var indexBase=value.add[index];
              return ListTile(
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("${indexBase.userName}"),
                    Text("${indexBase.email}"),
                    Text("${indexBase.password}"),

                  ],
                ),
              );
            },);
          },),
        ),
      ),
    );
  }
}
