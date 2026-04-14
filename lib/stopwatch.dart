import 'package:flutter/material.dart';

class StopWatchPage extends StatefulWidget {
  const StopWatchPage({super.key});

  @override
  State<StopWatchPage> createState() => _StopWatchPageState();
}

class _StopWatchPageState extends State<StopWatchPage> {
  int jam = 0;
  int menit = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[200],
        title: Text("StopWatch"),
        actionsPadding: EdgeInsets.only(right: 20),
        actions: [Icon(Icons.more_vert_outlined)],
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(top: 50, bottom: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blueGrey),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("${jam.toString().padLeft(2, '0')}", style: TextStyle(fontSize: 25)),
                      Text(":", style: TextStyle(fontSize: 25)),
                      Text("${menit.toString().padLeft(2, '0')}", style: TextStyle(fontSize: 25)),
                    ],
                  ),
                ),
                SizedBox(height: 50),
                Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            jam = 0;
                            menit = 0;
                          });
                        },
                        child: Icon(Icons.refresh, size: 30, color: Colors.grey),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          setState(() {
                            jam = jam + 1;
                            if (jam == 60) {
                              jam = 0;
                            }
                          });
                        },
                        child: Icon(Icons.play_arrow, size: 50),
                      ),
                      SizedBox(width: 30),
                      InkWell(
                        onTap: () {},
                        child: Icon(Icons.alarm_on, size: 30, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}