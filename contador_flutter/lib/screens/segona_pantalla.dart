import 'package:contador_flutter/screens/home_screen.dart';
import 'package:contador_flutter/screens/primera_pantalla.dart';
import 'package:flutter/material.dart';


class SegonaPantalla extends StatefulWidget {
  final String texto;
  const SegonaPantalla({super.key, required this.texto});

  @override
  State<SegonaPantalla> createState() => _SegonaPantallaState();
}

class _SegonaPantallaState extends State<SegonaPantalla> {
  late TextEditingController _controller;

  @override
  void initState() {
    // TODO: implement initState
    _controller = TextEditingController(text: widget.texto);
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Segona Pantalla'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: _controller,),
            ElevatedButton(
              onPressed: (){
                Navigator.of(context).pop(_controller.text);
              },
               child: Text('Go home')
            ),
          ],
        ),
      )
    );
  }
}