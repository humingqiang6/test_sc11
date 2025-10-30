import 'dart:io';
import 'dart:math';

void main() {
  // Creamos un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 8.5,
    'Lengua': 9.0,
    'Ciencias': 7.5,
    'Historia': 8.0,
    'Arte': 9.5,
  };

  // Generamos un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();

  // Guardamos el Map en un archivo
  File archivo = File(nombreArchivo);
  archivo.writeAsStringSync(calificaciones.toString());

  print('Calificaciones guardadas en: $nombreArchivo');
  print('Contenido del archivo:');
  print(calificaciones);
}

String generarNombreAleatorio() {
  var random = Random();
  String letras = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
  String numeros = '0123456789';
  String caracteres = letras + numeros;
  
  String nombre = 'calificaciones_';
  for (int i = 0; i < 8; i++) {
    nombre += caracteres[random.nextInt(caracteres.length)];
  }
  nombre += '.txt';
  
  return nombre;
}