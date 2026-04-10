import 'package:flutter/material.dart';

class StopWatchPage extends StatefulWidget {
  const StopWatchPage({super.key});

  @override
  State<StopWatchPage> createState() => _StopWatchPageState();
}

class _StopWatchPageState extends State<StopWatchPage> {
  int jam = 15;
  int menit = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[200],
        title: Text("StopWatch"),
        actionsPadding: EdgeInsets.only(right: 20),
        actions: [Icon(Icons.more_vert_outlined)],
      ),

      body: 
      // ListView(
      //   children: [
      //     Text("Data 1")
      //   ],
      // )
      // ListView.builder(
      //   itemCount: 90,
      //   itemBuilder: (context, index) {
      //     return Text("Data 1");
      //   },
      // ), 
      Center(
        // padding: EdgeInsets.only(top: 80, left: 80),
        child: Padding(
          padding: EdgeInsets.only(top: 50, bottom: 200),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueGrey),
                  // color: Colors.amberAccent,
                  shape: BoxShape.circle,
                  // image: DecorationImage(image:
                  // AssetImage("assets/gambar/stopWatch.jpeg"),
                  // fit: BoxFit.cover
                  // )
                ),
                alignment: Alignment.center,
                child: Row( // diperbaiki dari children jadi Row
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("$jam", style: TextStyle(fontSize: 25)),
                    Text(":", style: TextStyle(fontSize: 25)),
                    Text("$menit", style: TextStyle(fontSize: 25)),
                  ],
                ),
                // child: Image.asset("assets/gambar/stopWatch.jpeg"),
              ),

              SizedBox(height: 50),
              Padding(
                padding: EdgeInsets.only(top:100),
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
                  SizedBox(width: 30),
                  InkWell(
                    onTap: () {
                      setState(() {
                        menit = menit + 1;
                        jam = jam + 1;
                        // if(menit == 60) {
                        //   menit = 0;
                        //   jam = jam + 1;
                        // }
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
    );
  }
}