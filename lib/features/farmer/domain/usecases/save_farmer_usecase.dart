import '../entities/farmer_entity.dart';
import '../repositories/farmer_repository.dart';

class SaveFarmerUseCase {
  final FarmerRepository repository;

  SaveFarmerUseCase(this.repository);

  Future<void> call({
    required String userId,
    required FarmerEntity farmer,
  }) {
    return repository.saveFarmer(
      userId: userId,
      farmer: farmer,
    );
  }
}
