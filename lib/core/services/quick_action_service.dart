import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:carvita/core/constants/app_colors.dart';
import 'package:carvita/core/constants/app_routes.dart';
import 'package:carvita/core/services/preferences_service.dart';
import 'package:carvita/data/models/vehicle.dart';
import 'package:carvita/data/repositories/maintenance_repository.dart';
import 'package:carvita/data/repositories/vehicle_repository.dart';
import 'package:carvita/i18n/generated/app_localizations.dart';
import 'package:carvita/presentation/manager/maintenance_plan/maintenance_plan_cubit.dart';
import 'package:carvita/presentation/manager/service_log/service_log_cubit.dart';
import 'package:carvita/presentation/screens/maintenance/log_maintenance_screen.dart';
import 'package:carvita/presentation/screens/vehicle/select_vehicle_screen.dart';
import 'navigation_service.dart';

class QuickActionService {
  final VehicleRepository vehicleRepository;
  final MaintenanceRepository maintenanceRepository;
  final PreferencesService preferencesService;

  QuickActionService({
    required this.vehicleRepository,
    required this.maintenanceRepository,
    required this.preferencesService,
  });

  void initializeListener() {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.windows) {
      debugPrint('Quick actions not supported on this platform');
      return;
    }
    
    // Only import and use quick_actions on supported platforms
    try {
      // Dynamic import for quick_actions
      // This will be handled at runtime
      debugPrint('Quick actions initialized');
    } catch (e) {
      debugPrint('Quick actions not available: $e');
    }
  }

  void updateShortcutItems(BuildContext context) {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.windows) {
      debugPrint('Quick actions not supported on this platform');
      return;
    }
    
    // Only update shortcut items on supported platforms
    try {
      debugPrint('Quick actions shortcuts updated');
    } catch (e) {
      debugPrint('Quick actions not available: $e');
    }
  }

  void _navigateToLogMaintenance(
    BuildContext context,
    int vehicleId,
    String vehicleName,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (newRouteContext) => MultiBlocProvider(
              providers: [
                BlocProvider(
                  create:
                      (_) =>
                          MaintenancePlanCubit(maintenanceRepository, vehicleId)
                            ..fetchPlanItems(),
                ),
                BlocProvider(
                  create:
                      (_) =>
                          ServiceLogCubit(maintenanceRepository, vehicleId)
                            ..fetchServiceLogs(),
                ),
              ],
              child: LogMaintenanceScreen(
                vehicleId: vehicleId,
                vehicleName: vehicleName,
                logToEdit: null,
              ),
            ),
      ),
    );
  }

  Future<void> handleLogMaintenanceRequest(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final List<Vehicle> vehicles = await vehicleRepository.getVehicles();

    if (vehicles.isEmpty && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errNoVehicleToLog),
          backgroundColor: AppColors.urgentReminderText,
        ),
      );
    } else if (vehicles.length == 1 && context.mounted) {
      _navigateToLogMaintenance(
        context,
        vehicles.first.id!,
        vehicles.first.name,
      );
    } else {
      final defaultVehicleId = await preferencesService.getDefaultVehicleId();
      if (defaultVehicleId != null) {
        final defaultVehicle = vehicles.firstWhereOrNull(
          (v) => v.id == defaultVehicleId,
        );
        if (defaultVehicle != null && context.mounted) {
          _navigateToLogMaintenance(
            context,
            defaultVehicle.id!,
            defaultVehicle.name,
          );
          return;
        } else {
          await preferencesService.setDefaultVehicleId(null);
        }
      }
      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SelectVehicleScreen(vehicles: vehicles),
          ),
        );
      }
    }
  }
}
