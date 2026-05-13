import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:xx_module_a1_xx/game_over_page.dart';
import 'package:xx_module_a1_xx/home_page.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key, required this.username});
  final String username;

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with SingleTickerProviderStateMixin{
  Map<int, int> itemCount = {
    0:0,
    1:0,
    2:0,
    3:0,
    4:0,
  };
  Map<int, int> itemScore = {
    0:0,
    1:0,
    2:0,
    3:0,
    4:0,
  };
  List<Map<String, dynamic>> items = [];
  var playerX = 150.0;
  int score = 0;
  int hp = 3;
  int time = 30;
  int finishTime = 0;

  final random = Random();
  Timer? _spawnTimer;
  Timer? _timer;
  late Ticker _tikcer;

  bool isgameover = false;

  void gameOver(){
    if(isgameover) return;

    isgameover = true;
    _timer?.cancel();
    _spawnTimer?.cancel();
    _tikcer.dispose();

    Navigator.push(context, MaterialPageRoute(builder: (_)=> GameOverPage(
      username: widget.username,
      score: score,
      time: finishTime,
      itemCount: itemCount,
      itemScore: itemScore,

    )));

  }

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(Duration(seconds: 1),(_){
      setState(() {
        time--;
        finishTime++;
      });
    });

    _spawnTimer = Timer.periodic(Duration(seconds: 1), (_){
      setState(() {
        final type = random.nextInt(5);
        items.add({
          "x": random.nextDouble() * MediaQuery.of(context).size.width,
          "y": 0.0,
          "type": type
        });
      });
    });

    _tikcer = createTicker((_){
      setState(() {
        final speed = 1 + (score ~/ 100) * 0.5;
        for(int i = 0; i < items.length; i++){
          final screen = MediaQuery.of(context).size.height;
          items[i]["y"] += 2 * speed;

          final charX = playerX;
          final charY = screen - 200;

          final itemX = items[i]["x"];
          final itemY = items[i]["y"];

          final itemSize = 50.0;
          final charWidght = 150.0;
          final charHeight = 150.0;

          final padding = 20.0;

          final centerX = itemX + itemSize / 2;
          final centerY = itemY + itemSize / 2;
          final prevScore = score;
          if(
            centerX > charX - padding &&
            centerX < charX + charWidght + padding &&
            centerY > charY - padding &&
            centerY < charY + charHeight
          ){
            final type = items[i]["type"];
            itemCount[type] = itemCount[type]! + 1;
            if(type == 0){
              score += 10;
              itemScore[type] = itemScore[type]! + 10;
            }
            if(type == 1){
              score += 20;
              itemScore[type] = itemScore[type]! + 20;
            }
            if(type == 2){
              score += 30;
              time += 30;
              itemScore[type] = itemScore[type]! + 30;
            }
            if(type == 3){
              score -= 20;
              hp -= 1;
              itemScore[type] = itemScore[type]! - 20;
            }
            if(type == 4){
              score -= 10;
              itemScore[type] = itemScore[type]! - 10;
            }

            int revM = prevScore ~/ 50;
            int newM = score ~/ 50;
            if(newM > revM){
              hp += (newM - revM);
            }
            items.removeAt(i);
            i--;
            continue;
          }

          if(itemY > screen){
            hp -= 1;
            items.removeAt(i);
            continue;
          }

          if(hp == 0 || time == 0){
            gameOver();
          }
        }    
      });
    });
    _tikcer.start();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _spawnTimer?.cancel();
    _tikcer.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: 
      GestureDetector(
        onPanUpdate: (details) {
          setState(() {
          playerX += details.delta.dx;
          });
        },
        child: Stack(
          children: [
            Positioned(
              right: 0,
              top: 0,
              child: 
            GestureDetector(
              onTap: () {
                showDialog(context: context, builder: (_){
                  _timer?.cancel();
                  _spawnTimer?.cancel();
                  _tikcer.stop();
                  return Container(
                    color: Colors.black12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Game pause", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30)),
                        GestureDetector(
                          onTap: () {
                            _tikcer.start();
                                _timer = Timer.periodic(Duration(seconds: 1),(_){
      setState(() {
        time--;
        finishTime++;
      });
    });

    _spawnTimer = Timer.periodic(Duration(seconds: 2), (_){
      setState(() {
        final type = random.nextInt(5);
        items.add({
          "x": random.nextDouble() * MediaQuery.of(context).size.width,
          "y": 0.0,
          "type": type
        });
      });
    });
    Navigator.pop(context);
    setState(() {
      
    });
                          },
                          child: Image.asset("assets/media-files/images/play.png", width: 50, height: 50,)),
                        GestureDetector(
                          onTap: () {
                            showDialog(context: context, builder: (_){
                              return AlertDialog(
                                title: Text("Хотите ли вы сбросить проггресс игры?"),
                                actions: [
                                  TextButton(onPressed: (){
                                    Navigator.pop(context);
                                  }, child: Text('Нет')),
                                  TextButton(onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (_)=> GamePage(username: widget.username)));
                                  }, child: Text('Да')),
                                ],
                              );
                            });
                          },
                          child: Image.asset("assets/media-files/images/restart.png", width: 50, height: 50,)),
                        GestureDetector(
                          onTap: () {
                            showDialog(context: context, builder: (_){
                              return AlertDialog(
                                title: Text("Хотите ли вы выйти с игры?"),
                                actions: [
                                  TextButton(onPressed: (){
                                    Navigator.pop(context);
                                  }, child: Text('Нет')),
                                  TextButton(onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (_)=> HomePage()));
                                  }, child: Text('Да')),
                                ],
                              );
                            });
                          },
                          child: GestureDetector(
                          onTap: () {
                            showDialog(context: context, builder: (_){
                              return AlertDialog(
                                title: Text("Хотите ли вы выйти с игры?"),
                                actions: [
                                  TextButton(onPressed: (){
                                    Navigator.pop(context);
                                  }, child: Text('Нет')),
                                  TextButton(onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (_)=> HomePage()));
                                  }, child: Text('Да')),
                                ],
                              );
                            });
                          },
                            child: Image.asset("assets/media-files/images/out.png", width: 50, height: 50,))),
                      ],
                    ),
                  );
                });
              },
              child: Image.asset("assets/media-files/images/stop.png", width: 50, height: 50,))
            ),
            Positioned(
              top: 0,
              child: 
            Text("Score: $score", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),)
            ),
            Positioned(
              top: 40,
              child: 
            Text("Hp: $hp", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),)
            ),
            Positioned(
              top: 80,
              child: 
            Text("Time: $time", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),)
            ),
            Positioned(
              left: playerX,
              bottom: 0,
              child: 
            Image.asset("assets/media-files/images/player.png", width: 150, height: 150,)
            ),
            ...items.map((e)=>Positioned(
              left: e["x"],
              top: e["y"],
              child: 
            e["type"] == 0 ? Image.asset("assets/media-files/images/Baguette.png", width: 50, height: 50,) :
            e["type"] == 1 ? Image.asset("assets/media-files/images/macaron.png", width: 50, height: 50,) :
            e["type"] == 2 ? Image.asset("assets/media-files/images/puff.png", width: 50, height: 50,) :
            e["type"] == 3 ? Image.asset("assets/media-files/images/fishbone.png", width: 50, height: 50,) :
            Image.asset("assets/media-files/images/bone.png", width: 50, height: 50,)
            ))
          ],
        ),
      )
      ),
    );
  }
}