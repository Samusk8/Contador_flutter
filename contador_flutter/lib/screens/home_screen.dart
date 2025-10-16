import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //const HomeScreen({super.key});
  int contador = 0;

  _incrementar(){
    setState(() {
      contador++;
      print("$contador");
    });
  }
  _decrementar(){
    setState(() {
      contador--;
      print("$contador");
    });
  }

  _reset(){
    setState(() {
      contador = 0;
      print("$contador");
    });
  }
  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text("Samuel")
        ),
        body: Center(
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Contador"),
              Text("$contador", style: TextStyle(fontSize: 50),),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FloatingActionButton(
                    onPressed:   () => _reset(), 
                    child: Icon(Icons.exposure_zero),
                  ),
                  Row( 
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    FloatingActionButton(
                      onPressed:() => _decrementar(),
                      child: Icon(Icons.remove),
                    ),
                    FloatingActionButton(
                      onPressed: () => _incrementar(),
                      child: Icon(Icons.add),
                    )
                  ],)
                ],
              )
            ],
          ),
      
        ),
      );
    
  }
}