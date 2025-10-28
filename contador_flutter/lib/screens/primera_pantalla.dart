import 'package:contador_flutter/screens/home_screen.dart';
import 'package:contador_flutter/screens/segona_pantalla.dart';
import 'package:flutter/material.dart';

class PrimeraPantalla extends StatefulWidget {
  const PrimeraPantalla({super.key});

  @override
  State<PrimeraPantalla> createState() => _PrimeraPantallaState();
}

class _PrimeraPantallaState extends State<PrimeraPantalla> {
  String _texto = 'Hola Primera Pantalla';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Primera Pantalla'),
        

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_texto),
            ElevatedButton(
              onPressed: (){
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_)=>SegonaPantalla(texto: _texto))).then((valor){
                      setState(() {
                        _texto = valor;
                      });
                    }
                );
                //Navigator.of(context).pushNamed('/segona-');
              },
               child: Text('Ir a segona pantalla')
            ),
          ],
        ),
      ),
    );
  }
}