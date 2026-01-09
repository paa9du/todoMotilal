import 'package:equatable/equatable.dart';
import '../../../data/models/app_config_model.dart';

/// States for ConfigCubit
abstract class ConfigState extends Equatable {
  const ConfigState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class ConfigInitial extends ConfigState {
  const ConfigInitial();
}

/// Loading config
class ConfigLoading extends ConfigState {
  const ConfigLoading();
}

/// Config loaded successfully
class ConfigLoaded extends ConfigState {
  final AppConfigModel config;

  const ConfigLoaded(this.config);

  @override
  List<Object?> get props => [config];
}

/// Config loading failed
class ConfigError extends ConfigState {
  final String message;

  const ConfigError(this.message);

  @override
  List<Object?> get props => [message];
}
