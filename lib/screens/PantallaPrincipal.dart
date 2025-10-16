import 'package:alvarovelillac1/screens/PantallaSecundaria.dart';
import 'package:alvarovelillac1/screens/Registros.dart';
import 'package:alvarovelillac1/services/LogicaUsuarios.dart';
import 'package:flutter/material.dart';

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  void _Registros(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Registros())
    );
  }
  String _nombre = "";
  String _contra = "";
  void _PantallaSecundaria(){
    if(LogicaUsuarios.confirmarUsuario(_nombre, _contra) == false){
      const SnackBarValidador = SnackBar(content: Text("No existe el usuario o contraseña"));
      ScaffoldMessenger.of(context).showSnackBar(SnackBarValidador);
    }else{
      Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Pantallasecundaria())
    );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(
              "Pantalla Principal",
              style: TextStyle(
                color: Colors.black
              ),
            )
          ],
        ),
        backgroundColor: Color.fromRGBO(97, 154, 207, 1),
      ),

      body: Center(
        child: Column(
          children: [
            SingleChildScrollView(),
            Expanded(child: Container()),
            Image.asset(
              "images/atl.png",
              height: 150,
              width: 150,
            ),

            Container(
              width: 300,
              child: Column(
                children: [
                  TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Usuario",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingresa un usuario';
                        }
                        return null;
                      },
                      onChanged: (value){
                        _nombre = value;
                      },
                    ),

                  const SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Contraseña",
                        border: OutlineInputBorder(),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty && value == _contra) {
                          return 'Por favor ingresa una contraseña';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        _contra = value;
                      },

                    ),
                  
                  const SizedBox(
                    height: 20,
                  ),

                  ElevatedButton(
                    onPressed: _PantallaSecundaria, 
                    child: Text("Iniciar Sesión"),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  ElevatedButton(
                    onPressed: _Registros, 
                    child: Text(
                      "Registrarse",
                      selectionColor: Color.fromRGBO(58, 100, 143, 1),
                    ),
                  )
                ],
              ),
            ),
            Expanded(child: Container())
          ],
        ),
      ),
    );
  }
}