import 'package:belajar_flutter1/edit_alarm.dart';
import 'package:flutter/material.dart';

class ListAlarm extends StatefulWidget {
  const ListAlarm({super.key});

  @override
  State<ListAlarm> createState() => _ListAlarmState();
}

class _ListAlarmState extends State<ListAlarm> {
  bool isOn = false;
  bool isOn2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Alarm List"),
        backgroundColor: Colors.teal[400],
      ),
      body: 
      ListView.builder(
        itemCount: 200,
        itemBuilder: (context, index) {
       return Padding(
              padding: EdgeInsetsGeometry.all(10),
          child: Column(
          children: [
            Card(
              elevation: 3.0,
              child: InkWell(
                onTap: () {
          Navigator.push(
            context,  
            MaterialPageRoute(
              builder: (context) => EditAlarm(),
            ),
          );
                },                
              child: ListTile(
                leading: Icon(
                  Icons.alarm_sharp
                ),
                title: Text("02:50"),
                subtitle: Text("Everyday"),
                trailing: 
                // Icon(
                //   Icons.toggle_off
                // ),
                Switch(
                  activeColor: Colors.green,
                  value: isOn, 
                  onChanged: (value) {
                    setState(() {
                      isOn = value;
                    });
                  })
              ),
            ),
            )
          ],
        ),
      );
      }
      )
    );
  }
}