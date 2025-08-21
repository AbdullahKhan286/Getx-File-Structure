import 'dart:io';

/// Flutter Lib & Assets Directory Structure Generator
///
/// This script creates only the lib and assets directory structure
/// Run this in your Flutter project root directory
///
/// Usage: dart run structure_generator.dart
///
/// This will create lib/ and assets/ directories with complete structure

void main(List<String> args) async {
  print('🚀 Creating Flutter lib & assets directory structure');
  print('=' * 50);

  try {
    await createLibAndAssetsStructure();
    print('\n✅ Directory structure created successfully!');
    print('📊 Total directories created: $_directoryCount');
    print('\n📁 Structure created in: ${Directory.current.path}');
  } catch (e) {
    print('❌ Error creating directory structure: $e');
    exit(1);
  }
}

int _directoryCount = 0;

/// Creates the lib and assets directory structure
Future<void> createLibAndAssetsStructure() async {
  await createLibDirectories();
  await createAssetsDirectories();
}

/// Creates lib directory structure
Future<void> createLibDirectories() async {
  print('\n📂 Creating lib directories...\n');

  final libDirectories = [
    // Config directories
    'lib/config',
    'lib/config/assets',
    'lib/config/constant',
    'lib/config/languages',
    'lib/config/routes',
    'lib/config/theme',
    'lib/config/utils',

    // Controller directories
    'lib/controllers',
    'lib/controllers/add_data_pop_controller',
    'lib/controllers/add_request_controller',
    'lib/controllers/auth_contoller',
    'lib/controllers/choose_van_controller',
    'lib/controllers/end_of_day_controller',
    'lib/controllers/maintenance_controller',
    'lib/controllers/profile_controller',
    'lib/controllers/request_history_controller',
    'lib/controllers/save_fuel_controller',
    'lib/controllers/start_of_day_controller',

    // Model directories
    'lib/model',
    'lib/model/add_request_models',
    'lib/model/request_history_models',

    // Screen directories
    'lib/screens',
    'lib/screens/custom',
    'lib/screens/custom/custom_button',
    'lib/screens/custom/custom_text',
    'lib/screens/custom/v1_custom_text_from_field',
    'lib/screens/custom/v2_custom_text_from_field',

    // Splash service
    'lib/screens/splash_service',

    // View directories
    'lib/screens/view',
    'lib/screens/view/auth',
    'lib/screens/view/auth/forgot_screen',
    'lib/screens/view/auth/login_screen',

    // Main screens
    'lib/screens/view/choose_van_screen',
    'lib/screens/view/drawer_screen',
    'lib/screens/view/home',
    'lib/screens/view/successful_screen',

    // End of day screens
    'lib/screens/view/end_of_day_screens',
    'lib/screens/view/end_of_day_screens/end_of_day_data_screen',
    'lib/screens/view/end_of_day_screens/end_of_day_van_photo_screen',
    'lib/screens/view/end_of_day_screens/logbook_signature_screen',

    // Start of day screens
    'lib/screens/view/start_of_day_screens',
    'lib/screens/view/start_of_day_screens/start_of_day_data_screen',
    'lib/screens/view/start_of_day_screens/start_of_day_van_photo_screen',
    'lib/screens/view/start_of_day_screens/vehicle_assesment_screen',

    // Pop screens
    'lib/screens/view/pop_screens',
    'lib/screens/view/pop_screens/add_data_popup_screen',
    'lib/screens/view/pop_screens/fuel_popup_screen',

    // Sheet type screens
    'lib/screens/view/sheet_type_screens',
    'lib/screens/view/sheet_type_screens/add_request_history_screen',
    'lib/screens/view/sheet_type_screens/add_request_screen',
    'lib/screens/view/sheet_type_screens/add_request_screen/components',
    'lib/screens/view/sheet_type_screens/vehicle_maintenance_history_screen',
    'lib/screens/view/sheet_type_screens/vehicle_maintenance_screen',

    // Service directories
    'lib/services',
  ];

  for (String dir in libDirectories) {
    try {
      await Directory(dir).create(recursive: true);
      print('✓ Created: $dir');
      _directoryCount++;
    } catch (e) {
      print('✗ Failed to create: $dir - $e');
    }
  }
}

/// Creates assets directory structure
Future<void> createAssetsDirectories() async {
  print('\n📂 Creating assets directories...\n');

  final assetDirectories = [
    'assets',
    'assets/fonts',
    'assets/icons',
    'assets/images',
  ];

  for (String dir in assetDirectories) {
    try {
      await Directory(dir).create(recursive: true);
      print('✓ Created: $dir');
      _directoryCount++;
    } catch (e) {
      print('✗ Failed to create: $dir - $e');
    }
  }
}
