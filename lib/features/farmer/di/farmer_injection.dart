import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/farmer_repository_impl.dart';
import '../domain/repositories/farmer_repository.dart';
import '../domain/usecases/get_farmer_usecase.dart';
import '../domain/usecases/save_farmer_usecase.dart';
import '../domain/usecases/update_farmer_usecase.dart';
import '../presentation/provider/farmer_provider.dart';

class FarmerInjection {
  static List<SingleChildWidget> get providers {
    return [
      Provider<FarmerRepository>(
        create: (_) => FarmerRepositoryImpl(),
      ),

      Provider<GetFarmerUseCase>(
        create: (context) => GetFarmerUseCase(
          context.read<FarmerRepository>(),
        ),
      ),

      Provider<SaveFarmerUseCase>(
        create: (context) => SaveFarmerUseCase(
          context.read<FarmerRepository>(),
        ),
      ),

      Provider<UpdateFarmerUseCase>(
        create: (context) => UpdateFarmerUseCase(
          context.read<FarmerRepository>(),
        ),
      ),

      ChangeNotifierProvider<FarmerProvider>(
        create: (context) => FarmerProvider(
          getFarmerUseCase: context.read<GetFarmerUseCase>(),
          saveFarmerUseCase: context.read<SaveFarmerUseCase>(),
          updateFarmerUseCase: context.read<UpdateFarmerUseCase>(),
        ),
      ),
    ];
  }
}
