import 'package:firebase_database/firebase_database.dart';

class EmployeeService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref().child(
    'Employee_Personel',
  );

  Stream<Map<String, Map<String, String>>> getEmployeePersonel(){
    return _database.onValue.map((event) {
      final Map<String, Map<String, String>> personel = {};
      DataSnapshot snapshot = event.snapshot;
      if(snapshot.value != null){
        Map<dynamic, dynamic> values = snapshot.value as Map<dynamic, dynamic>;
        values.forEach((key, value) {
          personel[key] = {
            'employee_name':value['employee_name'] as String,
            'role_position_employee':value['role_position_employee'] as String,
          };
        });
      }
      return personel;
    });
  }

  void addEmployeePersonel(String employeeName, String rolePositionEmployee){
    _database.push().set({
      'employee_name': employeeName,
      'role_position_employee': rolePositionEmployee
    });
  }
}