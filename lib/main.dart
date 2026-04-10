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
        backgroundColor: Colors.pink[200],
        title: Text("MyAlarm"),
        leading: Icon(Icons.circle_notifications),
      ),
      body:
          // membuat button
          // ElevatedButton(onPressed: () {}, child: Text("Data")),
          // );
          // widget single
          // Center(
          //  child: ElevatedButton(
          //   onPressed: null,
          //   child: Text("click me!")
          // ),
          // )
          // multiple child, menampung banyak widget
          Column(
            children: [
              Image.network("https://cdn.pixabay.com/photo/2026/03/17/13/03/13-03-34-746_1280.png",
              height: 200,
              width: 200,
              ),
              // Image.asset("assets/foto/bakso.jpg",
              //   height: 90,
              //   width: 90,
              // ),
              Padding(
                padding: EdgeInsetsGeometry.only(left: 30, top: 30),
                child: Text(
                  "10 : 42 WIB",
                  style: TextStyle(
                    color: Colors.blue[800],
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Antquab' //manual font
                  ),
                ),
              ),
              Text("Google Fonts",
                style: GoogleFonts.abyssinicaSil(
                  fontSize: 20
                ),
              ),
              Row (
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(right: 5.0),
                    child: ElevatedButton(
                    onPressed: () {
                      debugPrint("Tombol alarm ditekan!");

                  //pindah halaman ada 2: maju->push, mundur->pop
                  // pindah halaman maju
                    Navigator.push(
                      context, 
                        MaterialPageRoute(
                          builder: (context) => AlarmPage()
                        )
                    );
                  },
                  child: Text("Buat Alarm"),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(left: 5.0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context, 
                        MaterialPageRoute(
                          builder: (context) => StopWatchPage()
                        )
                    );
                  }, 
                  child: Text("StopWatch")
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
