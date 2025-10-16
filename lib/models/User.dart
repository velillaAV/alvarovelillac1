class User {
  final String tratamiento;
  final String nombre;
  final String contra;
  final String edad;
  final String lugarNacimiento;
  
  User({
    required this.tratamiento,
    required this.nombre,
    required this.contra,
    required this.edad,
    required this.lugarNacimiento
  });

  String getTratamiento(){
    return tratamiento;
  }

  String getNombre(){
    return nombre;
  }

  String getContra(){
    return contra;
  }

  String getEdad(){
    return edad;
  }

  String getLugarNacimiento(){
    return lugarNacimiento;
  }
}