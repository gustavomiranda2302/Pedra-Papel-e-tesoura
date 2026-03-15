import 'package:aula_tres/SegundaTela.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PPT',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(title: "Pedra Papel Tesoura"),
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
  List<String> imagens = [
    'assets/images/pedra.png',
    'assets/images/papel.png',
    'assets/images/tesoura.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: Text(
                "Pedra, Papel, Tesoura",
                style: TextStyle(fontSize: 30),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 80),
              child: ClipOval(
                child: Image.asset(
                  "assets/images/pedraPapelTesoura.jpg",
                  width: 500,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Text(
              "Escolha sua jogada:",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Segundatela(escolha: 0),
                      ),
                    );
                  },
                  child: Image.asset(imagens[0], width: 80, height: 80),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Segundatela(escolha: 1),
                      ),
                    );
                  },
                  child: Image.asset(imagens[1], width: 80, height: 80),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Segundatela(escolha: 2),
                      ),
                    );
                  },
                  child: Image.asset(imagens[2], width: 80, height: 80),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}