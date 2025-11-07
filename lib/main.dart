import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Card App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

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
      backgroundColor: Colors.lightBlue,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.red,
              backgroundImage: AssetImage("assets/images/my_image.jpeg"),
            ),
            Text(
              "Ovidiu Luca",
              style: TextStyle(
                fontSize: 40,
                fontFamily: "MrsSaintDelafield",
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Android, CMP & Flutter Developer",
              style: TextStyle(
                fontSize: 16,
                fontFamily: "SourceCodePro",
                color: Colors.lightBlue.shade100,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 20,
              width: 200,
              child: Divider(color: Colors.lightBlue.shade200),
            ),
            Card(
              color: Colors.white,
              margin: EdgeInsets.symmetric(horizontal: 25),
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.lightBlue.shade900),
                title: Text(
                  "+40 755 432 487",
                  style: TextStyle(
                    color: Colors.lightBlue.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Card(
              color: Colors.white,
              margin: EdgeInsets.symmetric(horizontal: 25),
              child: ListTile(
                leading: Icon(Icons.email, color: Colors.lightBlue.shade900),
                title: Text(
                  "ov.luca@gmail.com",
                  style: TextStyle(
                    color: Colors.lightBlue.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
