import 'package:flutter/material.dart';

class EditAlarm extends StatefulWidget {
  const EditAlarm({super.key});

  @override
  State<EditAlarm> createState() => _EditAlarmState();
}

class _EditAlarmState extends State<EditAlarm> {
  bool isOn = false;
  bool isOn2 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Alarm"),
        actionsPadding: EdgeInsets.only(right: 20),
        actions: [Icon(Icons.check)],
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: 100),
              Text("02 : 50", style: TextStyle(fontSize: 70)),
              SizedBox(height: 100),
              ListTile(
                title: Text("Ulangi"),
                trailing: Text(
                  "Setiap Hari >",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              ListTile(
                title: Text(
                  "Lewati Hari Libur Nasional",
                  style: TextStyle(fontSize: 15),
                ),
                trailing: Switch(
                  activeThumbColor: Colors.blue[700],
                  value: isOn,
                  onChanged: (value) {
                    setState(() {
                      isOn = value;
                    });
                  },
                ),
              ),
              ListTile(
                title: Text("Suara Alarm"),
                trailing: Text(
                  "After The Rain >",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              ListTile(
                title: Text("Label"),
                trailing: Text(">", style: TextStyle(color: Colors.grey)),
              ),
              ListTile(
                title: Text("Tunda"),
                trailing: Text(
                  "10 menit >",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              ListTile(
                title: Text(
                  "Bergetar Ketika Berdering",
                  style: TextStyle(fontSize: 15),
                ),
                trailing: Switch(
                  activeThumbColor: Colors.blue[700],
                  value: isOn2,
                  onChanged: (value) {
                    setState(() {
                      isOn2 = value;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
