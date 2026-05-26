import '../entities/farmer_entity.dart';

abstract class FarmerRepository {
  Future<void> saveFarmer({
    required String userId,
    required FarmerEntity farmer,
  });

  Future<void> updateFarmer({
    required String userId,
    required FarmerEntity farmer,
  });

  Future<FarmerEntity?> getFarmer({
    required String userId,
  });
}
