import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  var cepController = TextEditingController();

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
                  TextFormField(
                    controller: cepController,
                    decoration: InputDecoration(
                      labelText: "CEP",
                      hintText: "88095152",
                      prefixIcon: Icon(Icons.location_on_sharp, color: Colors.blueAccent),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: Colors.grey[50],
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Digite o CEP';
                      }
                      if (value.trim().length != 8) {
                        return 'CEP incorreto, tem que ter 8 dígitos sem hífen';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 40,),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: (){},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add),
                          SizedBox(width: 10),
                          Text(
                            "CADASTRAR CEP",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        )
    );
  }
}
