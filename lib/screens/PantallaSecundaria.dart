import 'package:alvarovelillac1/screens/PantallaPrincipal.dart';
import 'package:alvarovelillac1/widgets/Drawer.dart';
import 'package:flutter/material.dart';

class Pantallasecundaria extends StatefulWidget {
  const Pantallasecundaria({super.key});

  @override
  State<Pantallasecundaria> createState() => _PantallasecundariaState();
}

class _PantallasecundariaState extends State<Pantallasecundaria> {
  void _PantallaPrincipal(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PantallaPrincipal())
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),

      appBar: AppBar(
        title: Row(
          children: [
            Text("Pantalla Secundaria"),
            
          ],
        ),
        backgroundColor: Colors.lightBlue,
      ),

      body: Center(
        child: Column(
          children: [
            ElevatedButton(onPressed: _PantallaPrincipal, child: Text("Pantalla principal"))
          ],
        ),
      ),
    );
  }
}