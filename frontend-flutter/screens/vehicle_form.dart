import 'package:flutter/material.dart';
import '../services/api_service.dart';

class VehicleFormPage extends StatefulWidget {
  final Map<String, dynamic>? vehicle;
  const VehicleFormPage({super.key, this.vehicle});

  @override
  State<VehicleFormPage> createState() => _VehicleFormPageState();
}

class _VehicleFormPageState extends State<VehicleFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController plateController = TextEditingController();
  final TextEditingController ownerController = TextEditingController();
  final TextEditingController modelController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  String _responseMessage = "";

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final result = await ApiService.addVehicle(
        plate: plateController.text,
        owner: ownerController.text,
        model: modelController.text,
        status: statusController.text,
        notes: notesController.text,
      );
      setState(() {
        _responseMessage = result;
      });

      if (result.contains("✅")) {
        // balik ke halaman sebelumnya dengan refresh
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Kendaraan"),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Form Kendaraan",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // No. Polisi
                  TextFormField(
                    controller: plateController,
                    decoration: const InputDecoration(
                      labelText: "No. Polisi",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.confirmation_number),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? "Wajib diisi" : null,
                  ),
                  const SizedBox(height: 15),

                  // Pemilik
                  TextFormField(
                    controller: ownerController,
                    decoration: const InputDecoration(
                      labelText: "Pemilik",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? "Wajib diisi" : null,
                  ),
                  const SizedBox(height: 15),

                  // Model
                  TextFormField(
                    controller: modelController,
                    decoration: const InputDecoration(
                      labelText: "Model",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.directions_car),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Status
                  TextFormField(
                    controller: statusController,
                    decoration: const InputDecoration(
                      labelText: "Status",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.info_outline),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Catatan
                  TextFormField(
                    controller: notesController,
                    decoration: const InputDecoration(
                      labelText: "Catatan",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.note),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 25),

                  // Tombol Simpan
                  ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.save),
                    label: const Text("Simpan Data"),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  if (_responseMessage.isNotEmpty)
                    Card(
                      color: _responseMessage.contains("✅")
                          ? Colors.green[50]
                          : Colors.red[50],
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Icon(
                              _responseMessage.contains("✅")
                                  ? Icons.check_circle
                                  : Icons.error,
                              color: _responseMessage.contains("✅")
                                  ? Colors.green
                                  : Colors.red,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _responseMessage,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _responseMessage.contains("✅")
                                      ? Colors.green[900]
                                      : Colors.red[900],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
