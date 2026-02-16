import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text("ViaCep Project"),
            backgroundColor: Colors.blueAccent,
            centerTitle: true,
          ),
          body: Container(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Center(
              child: Column(
                children: [
                  SizedBox(height: 30,),
                  Text("CADASTRE SEU CEP"),
                  SizedBox(height: 30,),
                ],
              ),
            ),
          ),
        )
    );
  }
}
