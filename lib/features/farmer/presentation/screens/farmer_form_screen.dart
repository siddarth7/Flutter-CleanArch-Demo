import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/screens/login_screen.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../domain/entities/farmer_entity.dart';
import '../provider/farmer_provider.dart';

class FarmerFormScreen extends StatefulWidget {
  const FarmerFormScreen({super.key});

  @override
  State<FarmerFormScreen> createState() => _FarmerFormScreenState();
}

class _FarmerFormScreenState extends State<FarmerFormScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final villageController = TextEditingController();
  final cattleCountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadFarmerDetails();
  }

  Future<void> _loadFarmerDetails() async {
    final authProvider = context.read<AuthProvider>();
    final farmerProvider = context.read<FarmerProvider>();

    final userId = authProvider.userId;

    if (userId == null) return;

    await farmerProvider.loadFarmer(userId);

    _fillControllersFromFarmer();
  }

  void _fillControllersFromFarmer() {
    final farmer = context.read<FarmerProvider>().farmer;

    if (farmer == null) return;

    nameController.text = farmer.name;
    phoneController.text = farmer.phone;
    villageController.text = farmer.village;
    cattleCountController.text = farmer.cattleCount.toString();
  }

  FarmerEntity _getFarmerFromForm() {
    return FarmerEntity(
      name: nameController.text.trim(),
      phone: phoneController.text.trim(),
      village: villageController.text.trim(),
      cattleCount: int.tryParse(
            cattleCountController.text.trim(),
          ) ??
          0,
    );
  }

  Future<void> _saveOrUpdateFarmer() async {
    final authProvider = context.read<AuthProvider>();
    final farmerProvider = context.read<FarmerProvider>();

    final userId = authProvider.userId;

    if (userId == null) return;

    final farmerData = _getFarmerFromForm();

    if (farmerProvider.hasFarmerDetails) {
      await farmerProvider.updateFarmer(
        userId: userId,
        farmerData: farmerData,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Farmer details updated'),
          ),
        );
      }
    } else {
      await farmerProvider.saveFarmer(
        userId: userId,
        farmerData: farmerData,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Farmer details saved'),
          ),
        );
      }
    }
  }

  void _cancelEditing() {
    final farmerProvider = context.read<FarmerProvider>();

    _fillControllersFromFarmer();
    farmerProvider.disableEditMode();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    final farmerProvider = context.watch<FarmerProvider>();

    final isEditable = farmerProvider.isEditMode;
    final hasDetails = farmerProvider.hasFarmerDetails;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmer Details'),
        actions: [
          if (hasDetails && !isEditable)
            IconButton(
              tooltip: 'Edit farmer details',
              icon: const Icon(Icons.edit),
              onPressed: farmerProvider.enableEditMode,
            ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProvider.logout();

              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: farmerProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  Text(
                    hasDetails
                        ? isEditable
                            ? 'Edit Farmer Details'
                            : 'Saved Farmer Details'
                        : 'Onboard Farmer',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),

                  Text(
                    hasDetails && !isEditable
                        ? 'Tap the edit icon to update the farmer profile.'
                        : 'Fill the farmer details below.',
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),

                  if (farmerProvider.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        farmerProvider.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),

                  TextField(
                    controller: nameController,
                    enabled: isEditable,
                    decoration: const InputDecoration(
                      labelText: 'Farmer Name',
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: phoneController,
                    enabled: isEditable,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: villageController,
                    enabled: isEditable,
                    decoration: const InputDecoration(
                      labelText: 'Village',
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: cattleCountController,
                    enabled: isEditable,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Number of Cattle',
                    ),
                  ),

                  const SizedBox(height: 20),

                  if (isEditable)
                    ElevatedButton(
                      onPressed: _saveOrUpdateFarmer,
                      child: Text(
                        hasDetails
                            ? 'Update Farmer Details'
                            : 'Save Farmer Details',
                      ),
                    ),

                  if (isEditable && hasDetails)
                    TextButton(
                      onPressed: _cancelEditing,
                      child: const Text('Cancel'),
                    ),

                  const SizedBox(height: 30),

                  if (farmerProvider.farmer != null)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          'Current Saved Data\n\n'
                          'Name: ${farmerProvider.farmer!.name}\n'
                          'Phone: ${farmerProvider.farmer!.phone}\n'
                          'Village: ${farmerProvider.farmer!.village}\n'
                          'Cattle Count: ${farmerProvider.farmer!.cattleCount}',
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    villageController.dispose();
    cattleCountController.dispose();
    super.dispose();
  }
}
