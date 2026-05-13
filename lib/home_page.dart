import 'package:flutter/material.dart';
import 'package:xx_module_a1_xx/user_name_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("French dessert collector"),),
      body: Center(child: TextButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (_)=> UserNamePage()));
      }, child: Text("Game Start")),),
    );
  }
}