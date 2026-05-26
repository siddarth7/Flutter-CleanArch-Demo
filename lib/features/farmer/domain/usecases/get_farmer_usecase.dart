import '../entities/farmer_entity.dart';
import '../repositories/farmer_repository.dart';

class GetFarmerUseCase {
  final FarmerRepository repository;

  GetFarmerUseCase(this.repository);

  Future<FarmerEntity?> call({
    required String userId,
  }) {
    return repository.getFarmer(userId: userId);
  }
}
