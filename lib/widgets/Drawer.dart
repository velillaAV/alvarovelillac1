import 'package:alvarovelillac1/screens/PantallaPrincipal.dart';
import 'package:flutter/material.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 60,
            color: Colors.blueAccent,
            child: DrawerHeader(
              child: Row(
                children: [
                  Text("Menú"),
                ],
              )
            ),
          ),

          
            
              Icon(Icons.home),

              ListTile(
                title: Text("Pantalla Principal"),
                onTap: (){
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => PantallaPrincipal())
                  );
                },
              ),
            
          

        
            
              Icon(Icons.person),
              ListTile(
                title: Text("Mi Perfil"),
                onTap: (){
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => PantallaPrincipal())
                  );
                },
              ),
           
          

          
            
              Icon(Icons.exit_to_app),

              ListTile(
                title: Text("Salir"),
              )
            
          
        ],
      )
    );
  }
}