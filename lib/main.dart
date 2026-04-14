import 'package:belajar_flutter1/alarm.dart';
import 'package:belajar_flutter1/stopwatch.dart';
import 'package:flutter/material.dart'; //library/package
import 'package:google_fonts/google_fonts.dart';

//pondasi rumah
void main() {
  runApp(const MyApp());
}

// dinding, ada 2 (stateless dan statefull)
// stateless tidak akan berubah
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    //materialApp -> android
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      debugShowCheckedModeBanner: false,
    );
    // CupertinoApp -> IoS
    // return CupertinoApp()
  }
}

// statefull bisa berubah-ubah/dinamis
// komponen/isi yang ada di dalam ruangan
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[200],
        centerTitle: true,
        title: Text("MyAlarm"),
        leading: Icon(Icons.circle_notifications),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.alarm,
              size: 100,
              color: Colors.blue,
            ),
            Padding(
              padding: EdgeInsets.only(top: 5),
              child: Text(
                "10 : 42 WIB",
                style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Antquab' //manual font
                    ),
              ),
            ),
            Text(
              "Google Fonts",
              style: GoogleFonts.abyssinicaSil(fontSize: 20),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(right: 5.0),
                  child: ElevatedButton(
                    onPressed: () {
                      debugPrint("Tombol alarm ditekan!");
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => AlarmPage()));
                    },
                    child: Text("New Alarm"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 5.0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => StopWatchPage()));
                    },
                    child: Text("StopWatch"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
