import '../datasources/config_datasource.dart';
import '../models/app_config_model.dart';

/// Repository for handling app configuration
class ConfigRepository {
  final ConfigDataSource _dataSource;

  ConfigRepository(this._dataSource);

  /// Load app configuration
  Future<AppConfigModel> loadConfig() async {
    return await _dataSource.loadConfig();
  }
}
