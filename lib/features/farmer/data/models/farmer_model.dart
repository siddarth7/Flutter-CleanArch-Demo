import '../../domain/entities/farmer_entity.dart';

class FarmerModel extends FarmerEntity {
  const FarmerModel({
    required super.name,
    required super.phone,
    required super.village,
    required super.cattleCount,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'village': village,
      'cattleCount': cattleCount,
    };
  }

  factory FarmerModel.fromMap(Map<String, dynamic> map) {
    return FarmerModel(
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      village: map['village'] ?? '',
      cattleCount: map['cattleCount'] ?? 0,
    );
  }

  factory FarmerModel.fromEntity(FarmerEntity entity) {
    return FarmerModel(
      name: entity.name,
      phone: entity.phone,
      village: entity.village,
      cattleCount: entity.cattleCount,
    );
  }
}
