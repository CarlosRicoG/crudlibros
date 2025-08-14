import 'dart:io';

void main() {
  List Listarlibros = [];
  do {
    print('seleccione una opcion:\n' +
        '1. Agregar libro \n' +
        '2. Listar libros\n' +
        '3. Actualizar libro\n' +
        '4. Eliminar libro\n' +
        '5. Salir\n');
    int? opcion = int.tryParse(stdin.readLineSync()!);

    switch (opcion) {
      case 1:
        print('Agregar libro');
        print('Ingrese el nombre del libro');
        String? nombre = stdin.readLineSync();
        print('Ingrese el autor del libro');
        String? autor = stdin.readLineSync();
        print('Ingrese el año de publicacion del libro');
        int? anio = int.tryParse(stdin.readLineSync()!);

        if (nombre != null && autor != null && anio != null) {
          Listarlibros.add({
            'nombre': nombre,
            'autor': autor,
            'anio': anio,
          });
          print('Libro agregado correctamente');
        } else {
          print('Error al agregar libro');
        }
        break;

      case 2:
        print('Listar libros');
        print('\n--- Lista de Libros ---');
        if (Listarlibros.isEmpty) {
          print('No hay libros registrados.\n');
        } else {
          for (int i = 0; i < Listarlibros.length; i++) {
            var libro = Listarlibros[i];
            print('$i: ${libro['nombre']} - ${libro['autor']} (${libro['anio']})');
          }
          print('');
        }
        break;

      case 3:
        print('\n--- Actualizar Libro ---');
        if (Listarlibros.isEmpty) {
          print('No hay libros para actualizar.\n');
          break;
        }
        // Mostrar libros
        for (int i = 0; i < Listarlibros.length; i++) {
          var libro = Listarlibros[i];
          print('$i: ${libro['nombre']} - ${libro['autor']} (${libro['anio']})');
        }
        stdout.write('Ingrese el índice del libro a actualizar: ');
        int? indice = int.tryParse(stdin.readLineSync()!);

        if (indice == null || indice < 0 || indice >= Listarlibros.length) {
          print('Índice inválido.\n');
          break;
        }
        // Pide los nuevos datos y reemplaza todo el mapa
        stdout.write('Nuevo título: ');
        String? titulo = stdin.readLineSync();
        stdout.write('Nuevo autor: ');
        String? autorNuevo = stdin.readLineSync();
        stdout.write('Nuevo anio: ');
        int? ano = int.tryParse(stdin.readLineSync()!);

        if (titulo != null && autorNuevo != null && ano != null) {
          Listarlibros[indice] = {
            'nombre': titulo,
            'autor': autorNuevo,
            'anio': ano,
          };
          print('Libro actualizado con éxito.\n');
        } else {
          print('Datos inválidos.\n');
        }
        break;

      case 4:
        print('\n--- Eliminar Libro ---');
        if (Listarlibros.isEmpty) {
          print('No hay libros para eliminar.\n');
          break;
        }
        // Mostrar lista
        for (int i = 0; i < Listarlibros.length; i++) {
          var libro = Listarlibros[i];
          print('$i: ${libro['nombre']} - ${libro['autor']} (${libro['anio']})');
        }
        stdout.write('Ingrese el índice del libro a eliminar: ');
        int? indiceEliminar = int.tryParse(stdin.readLineSync()!);

        if (indiceEliminar != null &&
            indiceEliminar >= 0 &&
            indiceEliminar < Listarlibros.length) {
          var eliminado = Listarlibros.removeAt(indiceEliminar);
          print('Libro "${eliminado['nombre']}" eliminado con éxito.\n');
        } else {
          print('Índice inválido.\n');
        }
        break;

      case 5:
        print('¡Hasta pronto!');
        print('');
        return;
  

    }
  } while (true);
}