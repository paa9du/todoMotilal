import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection_container.dart';
import 'presentation/bloc/config/config_cubit.dart';
import 'presentation/bloc/config/config_state.dart';
import 'presentation/bloc/theme/theme_cubit.dart';
import 'presentation/bloc/theme/theme_state.dart';
import 'presentation/bloc/todo/todo_bloc.dart';
import 'presentation/bloc/todo/todo_event.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependencies
  await initDependencies();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Config Cubit - manages app configuration
        BlocProvider<ConfigCubit>(
          create: (_) => sl<ConfigCubit>()..loadConfig(),
        ),
        // Theme Cubit - manages theme state
        BlocProvider<ThemeCubit>(
          create: (_) => sl<ThemeCubit>(),
        ),
        // Todo Bloc - manages todo items with event-state pattern
        BlocProvider<TodoBloc>(
          create: (_) => sl<TodoBloc>()..add(const LoadTodos()),
        ),
      ],
      child: BlocListener<ConfigCubit, ConfigState>(
        listener: (context, state) {
          // Initialize theme when config is loaded
          if (state is ConfigLoaded) {
            context.read<ThemeCubit>().initializeTheme(state.config.themeConfig);
          }
        },
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return MaterialApp(
              title: 'White-Label Todo',
              debugShowCheckedModeBanner: false,
              theme: themeState.lightTheme ?? ThemeData.light(useMaterial3: true),
              darkTheme: themeState.darkTheme ?? ThemeData.dark(useMaterial3: true),
              themeMode: themeState.themeMode,
              home: const HomeScreen(),
            );
          },
        ),
      ),
    );
  }
}
