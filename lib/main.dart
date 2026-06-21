
//Examen de Programación Multidimencinales Enry Josue Palma Castellanos 0713200200059 -  
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registro de Vehículos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: PantallaVehiculos(),
    );
  }
}

class PantallaVehiculos extends StatefulWidget {
  @override
  _PantallaVehiculosState createState() => _PantallaVehiculosState();
}

class _PantallaVehiculosState extends State<PantallaVehiculos> {
  TextEditingController placaController = TextEditingController();
  TextEditingController marcaController = TextEditingController();
  TextEditingController modeloController = TextEditingController();
  TextEditingController anioController = TextEditingController();

  List<Map<String, String>> listaVehiculos = [];

  void registrarVehiculo() {
    String placa = placaController.text.trim();
    String marca = marcaController.text.trim();
    String modelo = modeloController.text.trim();
    String anio = anioController.text.trim();

    if (placa.isEmpty || marca.isEmpty || modelo.isEmpty || anio.isEmpty) {
      mostrarMensaje('Por favor, complete todos los campos.');
      return;
    }

    if (int.tryParse(anio) == null) {
      mostrarMensaje('El año debe contener solo números.');
      return;
    }

    for (var vehiculo in listaVehiculos) {
      if (vehiculo['placa'] == placa) {
        mostrarMensaje('Ya existe un vehículo con esa placa.');
        return;
      }
    }

    setState(() {
      listaVehiculos.add({
        'placa': placa,
        'marca': marca,
        'modelo': modelo,
        'anio': anio,
      });
    });

    placaController.clear();
    marcaController.clear();
    modeloController.clear();
    anioController.clear();

    mostrarMensaje('Vehículo registrado correctamente.');
  }

  void mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registro de Vehículos'),
        centerTitle: true,
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // COLUMNA IZQUIERDA - Formulario
          Container(
            width: 320,
            height: double.infinity,
            color: Colors.grey.shade100,
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nuevo Vehículo',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: placaController,
                  decoration: InputDecoration(
                    labelText: 'Placa',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: marcaController,
                  decoration: InputDecoration(
                    labelText: 'Marca',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: modeloController,
                  decoration: InputDecoration(
                    labelText: 'Modelo',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: anioController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Año',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: registrarVehiculo,
                    child: Text('Registrar Vehículo'),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // LÍNEA DIVISORA
          VerticalDivider(width: 1, color: Colors.grey.shade300),

          // COLUMNA DERECHA - Tabla
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Vehículos Registrados (${listaVehiculos.length})',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  listaVehiculos.isEmpty
                      ? Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: 60),
                            child: Text(
                              'No hay vehículos registrados aún.',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        )
                      : Expanded(
                          child: SingleChildScrollView(
                            child: DataTable(
                              columns: [
                                DataColumn(label: Text('Placa')),
                                DataColumn(label: Text('Marca')),
                                DataColumn(label: Text('Modelo')),
                                DataColumn(label: Text('Año')),
                              ],
                              rows: listaVehiculos.map((vehiculo) {
                                return DataRow(cells: [
                                  DataCell(Text(vehiculo['placa']!)),
                                  DataCell(Text(vehiculo['marca']!)),
                                  DataCell(Text(vehiculo['modelo']!)),
                                  DataCell(Text(vehiculo['anio']!)),
                                ]);
                              }).toList(),
                            ),
                          ),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}