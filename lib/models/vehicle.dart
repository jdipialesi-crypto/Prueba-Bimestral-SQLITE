class Vehicle {
  final int? id;
  final String brand;
  final String model;
  final int year;
  final double price;
  final int mileage;

  Vehicle({
    this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    required this.mileage,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'year': year,
      'price': price,
      'mileage': mileage,
    };
  }

  factory Vehicle.fromMap(Map<String, dynamic> map) {
    return Vehicle(
      id: map['id'],
      brand: map['brand'],
      model: map['model'],
      year: map['year'],
      price: map['price'],
      mileage: map['mileage'],
    );
  }
}
