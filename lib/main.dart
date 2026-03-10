import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
      ),
      home: const MyHomePage(title: 'Exercício 1'),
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
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          spacing: 12.5,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            CircleAvatar(backgroundColor: Colors.blueAccent, radius: 70, child: Icon(Icons.person, size: 80)),
            Text('Vitor E. Santos', style: TextStyle(fontSize: 20)),
            Text('Joinville - Santa Catarina', style: TextStyle(fontSize: 17.5)),
            Text('16 Anos', style: TextStyle(fontSize: 17.5)),
            ElevatedButton(onPressed: () {}, child: Text('Seguir'), style: ElevatedButton.styleFrom(fixedSize: const Size(150, 40)))
          ]
        ),
      ),
    );
  }
}
