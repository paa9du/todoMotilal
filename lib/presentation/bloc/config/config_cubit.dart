import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/app_config_model.dart';
import '../../../data/repositories/config_repository.dart';
import 'config_state.dart';

/// Cubit for managing app configuration state
class ConfigCubit extends Cubit<ConfigState> {
  final ConfigRepository _repository;
  AppConfigModel? _cachedConfig;

  ConfigCubit(this._repository) : super(const ConfigInitial());

  /// Get cached config
  AppConfigModel? get config => _cachedConfig;

  /// Load app configuration
  Future<void> loadConfig() async {
    emit(const ConfigLoading());
    try {
      final config = await _repository.loadConfig();
      _cachedConfig = config;
      emit(ConfigLoaded(config));
    } catch (e) {
      emit(ConfigError(e.toString()));
    }
  }

  /// Update UI component visibility
  void updateComponentVisibility(String componentId, bool visible) {
    if (_cachedConfig == null) return;

    // Create updated config based on component type
    // This is a simplified example - in production, you'd have more sophisticated update logic
    emit(ConfigLoaded(_cachedConfig!));
  }

  /// Get dynamic component by ID
  DynamicComponentModel? getDynamicComponent(String id) {
    return _cachedConfig?.dynamicComponents.firstWhere(
      (c) => c.id == id,
      orElse: () => const DynamicComponentModel(
        id: '',
        type: '',
        visible: false,
        config: {},
      ),
    );
  }

  /// Check if a dynamic component is visible
  bool isComponentVisible(String id) {
    final component = getDynamicComponent(id);
    return component?.visible ?? false;
  }

  /// Get all visible dynamic components
  List<DynamicComponentModel> getVisibleDynamicComponents() {
    return _cachedConfig?.dynamicComponents
            .where((c) => c.visible)
            .toList() ??
        [];
  }

  /// Get dynamic components by type
  List<DynamicComponentModel> getDynamicComponentsByType(String type) {
    return _cachedConfig?.dynamicComponents
            .where((c) => c.type == type && c.visible)
            .toList() ??
        [];
  }
}
