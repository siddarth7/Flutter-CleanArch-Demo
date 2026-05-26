import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/farmer_entity.dart';
import '../../domain/exceptions/farmer_exception.dart';
import '../../domain/repositories/farmer_repository.dart';
import '../models/farmer_model.dart';

class FarmerRepositoryImpl implements FarmerRepository {
  final FirebaseFirestore firestore;

  FarmerRepositoryImpl({
    FirebaseFirestore? firestore,
  }) : firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<void> saveFarmer({
    required String userId,
    required FarmerEntity farmer,
  }) async {
    try {
      final farmerModel = FarmerModel.fromEntity(farmer);

      await firestore
          .collection('farmers')
          .doc(userId)
          .set(farmerModel.toMap());
    } on FirebaseException catch (e) {
      throw FarmerException.fromFirebase(e);
    } on FarmerException {
      rethrow;
    } catch (e) {
      throw FarmerException(e.toString());
    }
  }

  @override
  Future<void> updateFarmer({
    required String userId,
    required FarmerEntity farmer,
  }) async {
    try {
      final farmerModel = FarmerModel.fromEntity(farmer);

      await firestore
          .collection('farmers')
          .doc(userId)
          .update(farmerModel.toMap());
    } on FirebaseException catch (e) {
      throw FarmerException.fromFirebase(e);
    } on FarmerException {
      rethrow;
    } catch (e) {
      throw FarmerException(e.toString());
    }
  }

  @override
  Future<FarmerEntity?> getFarmer({
    required String userId,
  }) async {
    try {
      final document = await firestore
          .collection('farmers')
          .doc(userId)
          .get();

      if (!document.exists || document.data() == null) {
        return null;
      }

      return FarmerModel.fromMap(document.data()!);
    } on FirebaseException catch (e) {
      throw FarmerException.fromFirebase(e);
    } on FarmerException {
      rethrow;
    } catch (e) {
      throw FarmerException(e.toString());
    }
  }
}
