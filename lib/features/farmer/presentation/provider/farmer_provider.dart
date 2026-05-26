import 'package:flutter/material.dart';

import '../../domain/entities/farmer_entity.dart';
import '../../domain/usecases/get_farmer_usecase.dart';
import '../../domain/usecases/save_farmer_usecase.dart';
import '../../domain/usecases/update_farmer_usecase.dart';

class FarmerProvider extends ChangeNotifier {
  final GetFarmerUseCase getFarmerUseCase;
  final SaveFarmerUseCase saveFarmerUseCase;
  final UpdateFarmerUseCase updateFarmerUseCase;

  FarmerProvider({
    required this.getFarmerUseCase,
    required this.saveFarmerUseCase,
    required this.updateFarmerUseCase,
  });

  FarmerEntity? farmer;
  bool isLoading = false;
  bool isEditMode = false;
  String? errorMessage;

  bool get hasFarmerDetails => farmer != null;

  void enableEditMode() {
    isEditMode = true;
    notifyListeners();
  }

  void disableEditMode() {
    isEditMode = false;
    notifyListeners();
  }

  Future<void> loadFarmer(String userId) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      farmer = await getFarmerUseCase(userId: userId);

      // If farmer data does not exist, keep the form editable for onboarding.
      isEditMode = farmer == null;

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> saveFarmer({
    required String userId,
    required FarmerEntity farmerData,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await saveFarmerUseCase(
        userId: userId,
        farmer: farmerData,
      );

      farmer = farmerData;
      isEditMode = false;

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> updateFarmer({
    required String userId,
    required FarmerEntity farmerData,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await updateFarmerUseCase(
        userId: userId,
        farmer: farmerData,
      );

      farmer = farmerData;
      isEditMode = false;

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}
