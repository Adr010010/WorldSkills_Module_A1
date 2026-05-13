import 'package:flutter/material.dart';
import 'package:xx_module_a1_xx/rankings_store.dart';
import 'package:xx_module_a1_xx/user_name_page.dart';

class RankingsPage extends StatefulWidget {
  const RankingsPage({super.key});

  @override
  State<RankingsPage> createState() => _RankingsPageState();
}

class _RankingsPageState extends State<RankingsPage> {
  final ranks = RankingsStore.getAll();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(title: Text("Rankings"),),
    body: Column(
      children: [
        
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("Rank"),
            Text("Name"),
            Text("Time"),
            Text("Score"),
          ],
        ),

        ...ranks.asMap().entries.map((e){
          final index = e.key;
          final item = e.value;
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
            Text("${index + 1}"),
            Text(item.username),
            Text("${item.time}"),
            Text("${item.score}"),
            ],
          );
        }),
        TextButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (_)=> UserNamePage()));
        }, child: Text('- Tap To Retry - '))
      ],
    ),
    );
  }
}