

import 'package:alvarovelillac1/models/User.dart';

class LogicaUsuarios{

static final List<User> _listaUsuarios = [

    User(
        nombre:"admin",
        contra: "admin",
        edad: "21",
        tratamiento: "Sr.",
        lugarNacimiento: "Zaragoza"
    )
];

    //método para añadir usuarios
    static void anadirUsuarios(User usuarios){
       _listaUsuarios.add(usuarios); 
    }

    //metodo para obtener la lista de usuarios
    static List<User> getListaUsuarios(){
        return _listaUsuarios;
    }

    static bool confirmarUsuario(String nombre, String contra){
      bool validator = false;
      for(int i=0;i<_listaUsuarios.length;i++){
        User user = _listaUsuarios[i];
          if(user.getNombre() == nombre && user.getContra() == contra){
            validator = true;
          }
      }
      return validator;
    }
}