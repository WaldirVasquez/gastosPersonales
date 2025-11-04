import 'package:gatos_personales/Handler/createDatabaseHandler.dart';

class gastoModels {
  databaseHandler dbHandler = databaseHandler();
  int? id;
  double monto;
  String categoria;
  String descripcion;

  gastoModels(
      {this.id,
      required this.monto,
      required this.categoria,
      required this.descripcion});

  Map<String, dynamic> toMap() {
    return {'id': id, 'monto': monto, 'categoria': categoria, 'descripcion': descripcion};
  }

  Future<void> insertarGasto(Map<String, dynamic> gasto) async {
    var db = await dbHandler.getDatabase();
    await db.insert('gasto', gasto);
  }

  Future<void> eliminarGasto(int id) async {
    var db = await dbHandler.getDatabase();
    await db.delete('gasto', where: 'id=?', whereArgs: [id]);
  }

  Future<void> actualizarGasto(int id, Map<String, dynamic> gasto) async {
    var db = await dbHandler.getDatabase();
    await db.update('gasto', gasto, where: 'id=?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getAllGastos() async {
    var db = await dbHandler.getDatabase();
    return await db.query('gasto');
  }
}
