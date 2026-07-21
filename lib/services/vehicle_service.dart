import 'package:sqflite/sqflite.dart';
import '../models/vehicle.dart';
import 'db_helper.dart';

class VehicleService {
  Future<int> insertVehicle(Vehicle vehicle) async {
    final db = await DBHelper.database;
    return await db.insert('vehicles', vehicle.toMap());
  }

  Future<List<Vehicle>> getVehicles() async {
    final db = await DBHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('vehicles');
    return maps.map((map) => Vehicle.fromMap(map)).toList();
  }

  Future<int> updateVehicle(Vehicle vehicle) async {
    final db = await DBHelper.database;
    return await db.update(
      'vehicles',
      vehicle.toMap(),
      where: 'id = ?',
      whereArgs: [vehicle.id],
    );
  }

  Future<int> deleteVehicle(int id) async {
    final db = await DBHelper.database;
    return await db.delete(
      'vehicles',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> seedVehicles() async {
    final db = await DBHelper.database;
    final countSq = await db.rawQuery('SELECT COUNT(*) FROM vehicles');
    final count = Sqflite.firstIntValue(countSq) ?? 0;

    if (count == 0) {
      final initialVehicles = [
        Vehicle(brand: 'Toyota', model: 'Corolla', year: 2022, price: 21500, mileage: 15000),
        Vehicle(brand: 'Honda', model: 'Civic', year: 2023, price: 24000, mileage: 5000),
        Vehicle(brand: 'Ford', model: 'Mustang', year: 2021, price: 35000, mileage: 22000),
        Vehicle(brand: 'Chevrolet', model: 'Camaro', year: 2020, price: 33000, mileage: 30000),
        Vehicle(brand: 'Nissan', model: 'Sentra', year: 2023, price: 21000, mileage: 8000),
        Vehicle(brand: 'BMW', model: 'Serie 3', year: 2021, price: 42000, mileage: 25000),
        Vehicle(brand: 'Audi', model: 'A4', year: 2022, price: 44000, mileage: 18000),
        Vehicle(brand: 'Mercedes-Benz', model: 'Clase C', year: 2023, price: 48000, mileage: 10000),
        Vehicle(brand: 'Volkswagen', model: 'Jetta', year: 2020, price: 18500, mileage: 45000),
        Vehicle(brand: 'Hyundai', model: 'Elantra', year: 2024, price: 22000, mileage: 100),
      ];
      for (var vehicle in initialVehicles) {
        await insertVehicle(vehicle);
      }
    }
  }
}
