import 'package:flutter/material.dart';
import 'package:xx_module_a1_xx/game_page.dart';

class UserNamePage extends StatefulWidget {
  const UserNamePage({super.key});

  @override
  State<UserNamePage> createState() => _UserNamePageState();
}

class _UserNamePageState extends State<UserNamePage> {
  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Player Name"),),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(border: OutlineInputBorder()),),
            SizedBox(height: 30),
            TextButton(onPressed: (){
              if(_controller.text.isEmpty){
                showDialog(context: context, builder: (_){
                  return AlertDialog(
                    title: Text("Введите имя"),
                    actions: [
                      TextButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text("Хорошо"))
                    ],
                  );
                });
              }
              else {
                Navigator.push(context, MaterialPageRoute(builder: (_)=> GamePage(username: _controller.text.trim())));
              }
            }, child: Text("Start"))
          ],
        ),
      ),
    );
  }
}