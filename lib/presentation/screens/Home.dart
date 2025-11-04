import 'package:flutter/material.dart';
import 'package:gatos_personales/Handler/createDatabaseHandler.dart';
import 'package:gatos_personales/models/gastoModels.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  databaseHandler dbHandler = databaseHandler();
  List<gastoModels> lista = [];

  @override
  void initState() {
    super.initState();
    inicializar();
  }

  Future<void> inicializar() async {
    await dbHandler.getDatabase();
    await cargarGastos();
  }

  Future<void> cargarGastos() async {
    gastoModels gasto = gastoModels(monto: 0, categoria: '', descripcion: '');
    final data = await gasto.getAllGastos();
    setState(() {
      lista = data
          .map((e) => gastoModels(
                id: e['id'],
                monto: e['monto'],
                categoria: e['categoria'],
                descripcion: e['descripcion'],
              ))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gastos Personales')),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Expanded(
            child: lista.isEmpty
                ? const Center(child: Text('No hay gastos registrados'))
                : ListView.builder(
                    itemCount: lista.length,
                    itemBuilder: (context, index) {
                      final gasto = lista[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: ListTile(
                          leading: const Icon(Icons.monetization_on),
                          title: Text('\$${gasto.monto.toStringAsFixed(2)}'),
                          subtitle: Text('${gasto.categoria} • ${gasto.descripcion}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () async {
                                  final montoCtrl =
                                      TextEditingController(text: gasto.monto.toString());
                                  String categoriaSeleccionada = gasto.categoria;
                                  final descCtrl =
                                      TextEditingController(text: gasto.descripcion);
                                  final confirmar = await showDialog<bool>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Editar gasto'),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          TextField(
                                            controller: montoCtrl,
                                            keyboardType: TextInputType.number,
                                            decoration: const InputDecoration(labelText: 'Monto'),
                                          ),
                                          const SizedBox(height: 10),
                                          DropdownButtonFormField<String>(
                                            value: categoriaSeleccionada,
                                            decoration: const InputDecoration(labelText: 'Categoría'),
                                            items: [
                                              'Comida',
                                              'Transporte',
                                              'Entretenimiento',
                                              'Otros'
                                            ]
                                                .map((e) => DropdownMenuItem(
                                                      value: e,
                                                      child: Text(e),
                                                    ))
                                                .toList(),
                                            onChanged: (value) =>
                                                categoriaSeleccionada = value ?? 'Otros',
                                          ),
                                          const SizedBox(height: 10),
                                          TextField(
                                            controller: descCtrl,
                                            decoration: const InputDecoration(
                                                labelText: 'Descripción'),
                                          ),
                                        ],
                                      ),
                                      actions: [
                                        TextButton(
                                            onPressed: () => Navigator.pop(context, false),
                                            child: const Text('Cancelar')),
                                        TextButton(
                                            onPressed: () => Navigator.pop(context, true),
                                            child: const Text('Guardar')),
                                      ],
                                    ),
                                  );
                                  if (confirmar == true) {
                                    await gasto.actualizarGasto(gasto.id!, {
                                      'monto': double.tryParse(montoCtrl.text) ?? 0.0,
                                      'categoria': categoriaSeleccionada,
                                      'descripcion': descCtrl.text
                                    });
                                    await cargarGastos();
                                  }
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () async {
                                  final confirmar = await showDialog<bool>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Eliminar gasto'),
                                      content: Text(
                                          '¿Desea eliminar este gasto de ${gasto.categoria}?'),
                                      actions: [
                                        TextButton(
                                            onPressed: () => Navigator.pop(context, false),
                                            child: const Text('No')),
                                        TextButton(
                                            onPressed: () => Navigator.pop(context, true),
                                            child: const Text('Sí')),
                                      ],
                                    ),
                                  );
                                  if (confirmar == true) {
                                    await gasto.eliminarGasto(gasto.id!);
                                    await cargarGastos();
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var respuesta = await Navigator.pushNamed(context, '/crearGasto');
          if (respuesta != null && respuesta == true) cargarGastos();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
