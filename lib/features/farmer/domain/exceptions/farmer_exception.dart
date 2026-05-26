import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/errors/app_exception.dart';

class FarmerException extends AppException {
  const FarmerException(super.message);

  factory FarmerException.fromFirebase(
    FirebaseException exception,
  ) {
    switch (exception.code) {
      case 'permission-denied':
        return const FarmerException(
          'You do not have permission to access farmer data.',
        );

      case 'unavailable':
        return const FarmerException(
          'Database currently unavailable.',
        );

      case 'deadline-exceeded':
        return const FarmerException(
          'Request timed out.',
        );

      default:
        return FarmerException(
          exception.message ??
              'Farmer operation failed.',
        );
    }
  }
}
