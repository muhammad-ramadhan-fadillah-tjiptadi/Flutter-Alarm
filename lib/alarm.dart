import 'package:belajar_flutter1/list_alarm.dart';
import 'package:flutter/material.dart';

class AlarmPage extends StatefulWidget {
  const AlarmPage({super.key});

  @override
  State<AlarmPage> createState() => _AlarmPageState();
}

class _AlarmPageState extends State<AlarmPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[200],
        title: Text("Set Your Alarm"),
        leading: Icon(Icons.access_alarm_rounded),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: 30),
            child: Center(
              child: Icon(
                Icons.alarm,
                size: 100,
                color: Colors.deepOrange,
              )
            ),
          ),
          Text("07 : 59", 
          style: TextStyle(
              fontSize: 35
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); //kembali satu halaman
            }, 
            child: Text("Set My Alarm")
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        onPressed:() {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ListAlarm(),
            ),
          );
        }, 
        child: Icon(
          Icons.list,
          color: Colors.white,
          size: 50,
        ),
      ),
    );
  }
}
