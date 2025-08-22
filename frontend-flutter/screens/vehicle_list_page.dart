import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'vehicle_form.dart';

class VehicleListPage extends StatefulWidget {
  @override
  _VehicleListPageState createState() => _VehicleListPageState();
}

class _VehicleListPageState extends State<VehicleListPage> {
  List<dynamic> _vehicles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchVehicles();
  }

  Future<void> _fetchVehicles() async {
    setState(() => _isLoading = true);
    try {
      final data = await ApiService.getVehicles();
      setState(() {
        _vehicles = data;
      });
    } catch (e) {
      print("Error: $e");
    }
    setState(() => _isLoading = false);
  }

  Future<void> _deleteVehicle(int id) async {
    final msg = await ApiService.deleteVehicle(id);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    _fetchVehicles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Kendaraan")),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _vehicles.isEmpty
              ? const Center(child: Text("Belum ada data kendaraan"))
              : ListView.builder(
                  itemCount: _vehicles.length,
                  itemBuilder: (context, index) {
                    final v = _vehicles[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.directions_car),
                        title: Text("${v['plate']} - ${v['owner']}"),
                        subtitle: Text("${v['model']} | ${v['status']} | ${v['notes']}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => VehicleFormPage(vehicle: v),
                                  ),
                                ).then((_) => _fetchVehicles());
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteVehicle(v['id']),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => VehicleFormPage(),
            ),
          ).then((_) => _fetchVehicles());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
