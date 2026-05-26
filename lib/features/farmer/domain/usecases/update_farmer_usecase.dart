import '../entities/farmer_entity.dart';
import '../repositories/farmer_repository.dart';

class UpdateFarmerUseCase {
  final FarmerRepository repository;

  UpdateFarmerUseCase(this.repository);

  Future<void> call({
    required String userId,
    required FarmerEntity farmer,
  }) {
    return repository.updateFarmer(
      userId: userId,
      farmer: farmer,
    );
  }
}
