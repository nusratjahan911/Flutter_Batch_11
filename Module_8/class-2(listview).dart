import 'package:flutter/material.dart';
class Listviewp extends StatelessWidget {
  final name;
  const Listviewp({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListView"),
      ),
      
      body: ListView.builder(
        itemCount: 20,
          itemBuilder: (context, index){
          return Card(
             child: ListTile(
            leading: Icon(Icons.phone),
            trailing: Icon(Icons.delete,color: Colors.red),
            title: Text("Nusrat"),
            subtitle: Text(name),
          ),
            );
          }
      ),
    );
  }
}
