import 'package:employee_felix/screens/add_employee_screen.dart';
import 'package:flutter/material.dart';
import 'package:employee_felix/services/employee_service.dart';

class HomeScreen extends StatelessWidget {
  final EmployeeService _EmployeeService = EmployeeService();
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Karyawan')
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEmployeeScreen())
          );
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<Map<String, Map<String, String>>>(
        stream: _EmployeeService.getEmployeePersonel(),
        builder: (context, snapshot){
          if(snapshot.connectionState==ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator());
          }
          if(snapshot.hasError){
            return Center(child: Text('{snapshot.error}'));
          }
          if(!snapshot.hasData || snapshot.data!.isEmpty){
            return const Center(child: Text('Belum ada data karyawan'));
          }
          final data = snapshot.data!;
          final keys = data.keys.toList();
          return ListView.builder(
            itemCount : keys.length,
            itemBuilder : (context, index){
              final key = keys[index];
              final employee = data[key]!;
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(employee['employee_name'] ?? ''),
                  subtitle: Text(employee['role_position_employee'] ?? ''),
                )
              );
            },
          );
        }
      ),
    );
  }
}