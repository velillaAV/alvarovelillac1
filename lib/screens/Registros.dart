import 'package:alvarovelillac1/models/User.dart';
import 'package:alvarovelillac1/screens/PantallaPrincipal.dart';
import 'package:alvarovelillac1/services/LogicaUsuarios.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Registros extends StatefulWidget {
  const Registros({super.key});

  @override
  State<Registros> createState() => _RegistrosState();
}
const List<String> _listLugares = <String>[
    'Madrid',
    'Barcelona',
    'Valencia',
    'Sevilla',
    'Bilbao',
    'Málaga',

];

String? _lugar;
class _RegistrosState extends State<Registros> {
void _crearUsuario(){
  User usuarioNuevo = new User(tratamiento: tratamiento, nombre: _nombre, contra: _contra, edad: _edad, lugarNacimiento: _lugarNacimiento);
  LogicaUsuarios.anadirUsuarios(usuarioNuevo);
  Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PantallaPrincipal())
    );
}
  String _nombre = "";
  String _contra = "";
  String _edad = "";
  String _lugarNacimiento = _listLugares.first;
  String tratamiento = "Sr.";
  bool _aceptaCondiciones = false; // Estado del checkbox
  bool _mostrarError = false; // Control del mensaje de error

  final _formKey = GlobalKey<FormState>();

  void _enviarFormulario() {
    setState(() {
      _mostrarError = !_aceptaCondiciones;
    });

    if (_formKey.currentState!.validate() && _aceptaCondiciones) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Formulario enviado correctamente')),
      );
    }
  }


   
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Text(
              "Registros",
              style: TextStyle(color: Colors.black),
            ),
          ],
        ),
        backgroundColor: const Color.fromRGBO(97, 154, 207, 1),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Tratamiento: "),
                    Row(children: [
                      Radio<String>(
                        value: "Sr.",
                        groupValue: tratamiento,
                        onChanged: (value) {
                          setState(() {
                            tratamiento = value!;
                          });
                        },
                      ),
                      const Text("Sr.")
                    ]),
                    Row(children: [
                      Radio<String>(
                        value: "Sra.",
                        groupValue: tratamiento,
                        onChanged: (value) {
                          setState(() {
                            tratamiento = value!;
                          });
                        },
                      ),
                      const Text("Sra.")
                    ]),
                  ],
                ),
                Container(
                  width: 300,
                  child: Column(children: [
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
                    const SizedBox(height: 20),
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
                    const SizedBox(height: 20),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Repite la contraseña",
                        border: OutlineInputBorder(),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Repite la contraseña';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                  ]),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text("Agregar imagen"),
                  ],
                ),
                Container(
                  width: 300,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Edad",
                          border: OutlineInputBorder(),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor ingresa tu edad';
                          }
                          return null;
                        },

                        onChanged: (value) {
                          _edad = value;
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  width: 300,
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Lugar de nacimiento',
                      border: OutlineInputBorder(),
                    ),
                    value: _lugarNacimiento,
                    items: _listLugares.map((String lugar) {
                      return DropdownMenuItem<String>(
                        value: lugar,
                        child: Text(lugar),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _lugar = value;
                      });
                    },
                    validator: (value) =>
                        value == null ? 'Por favor selecciona un lugar de nacimiento' : null,
                  ),
                ),


                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: _aceptaCondiciones,
                      onChanged: (value) {
                        setState(() {
                          _aceptaCondiciones = value ?? false;
                        });
                      },
                    ),
                    
                    const Expanded(
                      child: Text(
                        "Acepto los términos y condiciones",
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                if (_mostrarError)
                  const Text(
                    "Este campo es obligatorio",
                    style: TextStyle(color: Colors.red, fontSize: 13),
                  ),

                const SizedBox(height: 30),
                Container(
                  width: 300,
                  child: ElevatedButton(
                    onPressed: _crearUsuario,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(97, 154, 207, 1),
                    ),
                    child: const Text("Aceptar"),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
