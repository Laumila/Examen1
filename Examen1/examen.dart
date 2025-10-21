import 'dart:io';

void main() {
  List<Map<String, dynamic>> productos = [];
  bool continuar = true;
  int codigoAutomatico = 0;

  while (continuar) {
    print('\n=== MENÚ PRINCIPAL ===');
    print('1. Agregar producto');
    print('2. Listar productos');
    print('3. Actualizar producto');
    print('4. Eliminar producto');
    print('5. Salir');
    stdout.write('Seleccione una opción: ');
    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        agregarProducto(productos, codigoAutomatico);
        codigoAutomatico++;
        break;
      case '2':
        listarProductos(productos);
        break;
      case '3':
        actualizarProducto(productos);
        break;
      case '4':
        eliminarProducto(productos);
        break;
      case '5':
        print('\n Programa finalizado. ¡Hasta pronto!');
        continuar = false;
        break;
      default:
        print(' Opción no válida. Intente nuevamente.');
    }
  }
}

void agregarProducto(List<Map<String, dynamic>> productos, int codigo) {
  stdout.write('\nIngrese el nombre del producto: ');
  String? nombre = stdin.readLineSync();

  stdout.write('Ingrese el precio del producto: ');
  double? precio = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Ingrese la cantidad disponible: ');
  int? cantidad = int.tryParse(stdin.readLineSync() ?? '');

  if (nombre == null || nombre.isEmpty || precio == null || cantidad == null) {
    print(' Datos inválidos. No se agregó el producto.');
    return;
  }

  productos.add({
    'codigo': codigo,
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  });

  print(' Producto "$nombre" agregado con código $codigo.');
}

void listarProductos(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('\n No hay productos registrados.');
    return;
  }

  print('\n=== LISTA DE PRODUCTOS ===');
  print('${'Código'.padRight(8)}${'Nombre'.padRight(20)}${'Precio'.padRight(12)}Cantidad');
  print('------------------------------------------------------');

  for (var p in productos) {
    print(
      '${p['codigo'].toString().padRight(8)}'
      '${p['nombre'].toString().padRight(20)}'
      '\$${p['precio'].toStringAsFixed(2).padRight(11)}'
      '${p['cantidad'].toString().padLeft(3)}',
    );
  }
}

void actualizarProducto(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('\n No hay productos para actualizar.');
    return;
  }

  listarProductos(productos);
  stdout.write('\nIngrese el código del producto a actualizar: ');
  int? codigo = int.tryParse(stdin.readLineSync() ?? '');

  var producto = productos.firstWhere(
    (p) => p['codigo'] == codigo,
    orElse: () => {},
  );

  if (producto.isEmpty) {
    print(' No se encontró un producto con ese código.');
    return;
  }

  stdout.write('Nuevo nombre (${producto['nombre']}): ');
  String? nuevoNombre = stdin.readLineSync();
  stdout.write('Nuevo precio (${producto['precio']}): ');
  double? nuevoPrecio = double.tryParse(stdin.readLineSync() ?? '');
  stdout.write('Nueva cantidad (${producto['cantidad']}): ');
  int? nuevaCantidad = int.tryParse(stdin.readLineSync() ?? '');

  if (nuevoNombre != null && nuevoNombre.isNotEmpty) {
    producto['nombre'] = nuevoNombre;
  }
  if (nuevoPrecio != null) {
    producto['precio'] = nuevoPrecio;
  }
  if (nuevaCantidad != null) {
    producto['cantidad'] = nuevaCantidad;
  }

  print(' Producto actualizado correctamente.');
}

void eliminarProducto(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('\n No hay productos para eliminar.');
    return;
  }

  listarProductos(productos);
  stdout.write('\nIngrese el código del producto a eliminar: ');
  int? codigo = int.tryParse(stdin.readLineSync() ?? '');

  int index = productos.indexWhere((p) => p['codigo'] == codigo);

  if (index == -1) {
    print(' No se encontró un producto con ese código.');
    return;
  }

  var eliminado = productos.removeAt(index);
  print(' Producto "${eliminado['nombre']}" eliminado correctamente.');
}
