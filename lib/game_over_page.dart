import 'package:flutter/material.dart';
import 'package:xx_module_a1_xx/rankings_page.dart';
import 'package:xx_module_a1_xx/rankings_store.dart';

class GameOverPage extends StatefulWidget {
  const GameOverPage({
    super.key,
    required this.username,
    required this.score,
    required this.time,
    required this.itemCount,
    required this.itemScore
    });

  final String username;
  final int score;
  final int time;
  final Map<int, int> itemCount;
  final Map<int, int> itemScore;

  @override
  State<GameOverPage> createState() => _GameOverPageState();
}

class _GameOverPageState extends State<GameOverPage> {

  @override
  void initState() {
    super.initState();

    RankingsStore.add(
      RankingsModel(username: widget.username, score: widget.score, time: widget.time)
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Game Over"),),
      body: Column(
        children: [
          ...widget.itemCount.entries.map((e){

            final index = e.key;
            final item = e.value;
            final score = widget.itemScore[index];

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(children:[ 
                  index == 0 ? Image.asset("assets/media-files/images/baguette_box.png", width: 50,height: 50,) :
                  index == 1 ? Image.asset("assets/media-files/images/macaron_box.png", width: 50,height: 50,) :
                  index == 2 ? Image.asset("assets/media-files/images/puff_box.png", width: 50,height: 50,) :
                  index == 3 ? Image.asset("assets/media-files/images/fishbone_box.png", width: 50,height: 50,) :
                  Image.asset("assets/media-files/images/bone_box.png", width: 50,height: 50,),
                  
                  Text("$item")]),
                Text("$score"),
              ],
            );
          }),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("Time"),
              Text("${widget.time}")
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("Score"),
              Text("${widget.score}")
            ],
          ),

          TextButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (_)=> RankingsPage()));
          }, child: Text("Next ->"))
        ],
      ),
    );
  }
}