import 'package:flutter/material.dart';
import 'package:gatos_personales/models/gastoModels.dart';

class crearGasto extends StatefulWidget {
  const crearGasto({super.key});

  @override
  State<crearGasto> createState() => _crearGastoState();
}

class _crearGastoState extends State<crearGasto> {
  final _formKey = GlobalKey<FormState>();
  final montoCtrl = TextEditingController();
  String categoriaSeleccionada = 'Comida';
  final descCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar Gasto')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: montoCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Monto'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Ingrese un monto' : null,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: categoriaSeleccionada,
                decoration: const InputDecoration(labelText: 'Categoría'),
                items: ['Comida', 'Transporte', 'Entretenimiento', 'Otros']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => categoriaSeleccionada = v ?? 'Otros',
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: descCtrl,
                decoration:
                    const InputDecoration(labelText: 'Descripción breve'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final gasto = gastoModels(
                        monto: double.tryParse(montoCtrl.text) ?? 0.0,
                        categoria: categoriaSeleccionada,
                        descripcion: descCtrl.text.trim());
                    await gasto.insertarGasto(gasto.toMap());
                    Navigator.pop(context, true);
                  }
                },
                child: const Text('Guardar'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
