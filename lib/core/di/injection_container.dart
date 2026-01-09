import 'package:get_it/get_it.dart';
import '../../data/datasources/config_datasource.dart';
import '../../data/datasources/todo_datasource.dart';
import '../../data/repositories/config_repository.dart';
import '../../data/repositories/todo_repository.dart';
import '../../presentation/bloc/config/config_cubit.dart';
import '../../presentation/bloc/theme/theme_cubit.dart';
import '../../presentation/bloc/todo/todo_bloc.dart';
import '../database/database_helper.dart';

/// Global service locator instance
final GetIt sl = GetIt.instance;

/// Initialize all dependencies
Future<void> initDependencies() async {
  // Database
  sl.registerLazySingleton<DatabaseHelper>(() => DatabaseHelper());

  // Data Sources
  sl.registerLazySingleton<ConfigDataSource>(
    () => LocalConfigDataSource(),
  );
  
  // Using Local Database instead of Mock
  sl.registerLazySingleton<TodoDataSource>(
    () => LocalTodoDataSource(sl<DatabaseHelper>()),
  );

  // Repositories
  sl.registerLazySingleton<ConfigRepository>(
    () => ConfigRepository(sl<ConfigDataSource>()),
  );
  
  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepository(sl<TodoDataSource>()),
  );

  // BLoC / Cubit
  sl.registerFactory<ConfigCubit>(
    () => ConfigCubit(sl<ConfigRepository>()),
  );
  
  sl.registerFactory<ThemeCubit>(
    () => ThemeCubit(),
  );
  
  sl.registerFactory<TodoBloc>(
    () => TodoBloc(sl<TodoRepository>()),
  );
}

/// Reset dependencies (for testing)
Future<void> resetDependencies() async {
  await sl.reset();
}
