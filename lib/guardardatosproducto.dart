import 'diccionarioproducto.dart';
import 'claseproducto.dart';

class GuardarDatosProducto {
  static void guardar(Producto producto) {
    // Si el id es nulo, asignamos uno autonumérico
    if (producto.id == null) {
      if (datosproducto.isEmpty) {
        producto.id = 1;
      } else {
        int maxId = datosproducto.keys.reduce((curr, next) => curr > next ? curr : next);
        producto.id = maxId + 1;
      }
    }
    
    // Guardamos el producto en el diccionario utilizando el id como clave
    datosproducto[producto.id!] = producto;
  }
}
