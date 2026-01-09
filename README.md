# White-Label Configurable To-Do App

A Flutter-based To-Do application with API-driven UI configuration and dynamic components, demonstrating core white-label capabilities such as theming and component control.

## 📋 Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Configuration](#configuration)
- [State Management](#state-management)
- [Extending the App](#extending-the-app)
- [API Reference](#api-reference)

## ✨ Features

### Core To-Do Features
- ✅ Display list of to-do items
- ✅ Add, edit, and remove to-do items
- ✅ Mark items as completed/uncompleted
- ✅ Filter by status (All, Pending, Completed)
- ✅ Sort by date, priority, or alphabetically
- ✅ Search functionality
- ✅ Category-based filtering
- ✅ Swipe-to-complete and swipe-to-delete actions
- ✅ **Local SQLite database for persistent storage**
- ✅ **Undo delete functionality**

### White-Labeling & Theming
- ✅ Dynamic color scheme from JSON config
- ✅ Light/Dark theme mode switching
- ✅ Configurable app name and branding
- ✅ All colors and styles driven by configuration

### Dynamic UI Components
- ✅ Configurable AppBar visibility and options
- ✅ Toggleable search bar with customizable placeholder
- ✅ Configurable add button (FAB/extended)
- ✅ Dynamic filter chips
- ✅ Configurable empty state
- ✅ Dynamic components (stats banner, category chips, action buttons)

## 🏗️ Architecture

The app follows **Clean Architecture** principles with clear separation of concerns:

```
┌─────────────────────────────────────────────────────────┐
│                    Presentation Layer                     │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐                  │
│  │ Screens │  │ Widgets │  │  BLoC   │                  │
│  └─────────┘  └─────────┘  └─────────┘                  │
├─────────────────────────────────────────────────────────┤
│                      Domain Layer                        │
│  ┌─────────────┐  ┌─────────────────┐                   │
│  │ Repositories│  │     Models      │                   │
│  └─────────────┘  └─────────────────┘                   │
├─────────────────────────────────────────────────────────┤
│                       Data Layer                         │
│  ┌─────────────────┐  ┌─────────────────┐               │
│  │  Data Sources   │  │  Repositories   │               │
│  │  (Mock/Remote)  │  │ (Implementation)│               │
│  └─────────────────┘  └─────────────────┘               │
└─────────────────────────────────────────────────────────┘
```

## 📁 Project Structure

```
lib/
├── core/
│   ├── config/           # App-wide configurations
│   ├── database/         # SQLite database helper
│   │   └── database_helper.dart
│   ├── di/               # Dependency injection setup
│   │   └── injection_container.dart
│   ├── theme/            # Theme building utilities
│   │   └── dynamic_theme_builder.dart
│   └── utils/            # Utility classes and helpers
│       └── helpers.dart
├── data/
│   ├── datasources/      # Data source implementations
│   │   ├── config_datasource.dart
│   │   └── todo_datasource.dart
│   ├── models/           # Data models
│   │   ├── app_config_model.dart
│   │   └── todo_model.dart
│   └── repositories/     # Repository implementations
│       ├── config_repository.dart
│       └── todo_repository.dart
├── presentation/
│   ├── bloc/             # BLoC/Cubit state management
│   │   ├── config/       # Configuration state (Cubit)
│   │   │   ├── config_cubit.dart
│   │   │   └── config_state.dart
│   │   ├── theme/        # Theme state (Cubit)
│   │   │   ├── theme_cubit.dart
│   │   │   └── theme_state.dart
│   │   └── todo/         # Todo state (BLoC with events)
│   │       ├── todo_bloc.dart
│   │       ├── todo_event.dart
│   │       └── todo_state.dart
│   ├── screens/          # App screens
│   │   └── home_screen.dart
│   └── widgets/          # Reusable widgets
│       ├── dynamic/      # Dynamic component widgets
│       │   ├── action_button_widget.dart
│       │   ├── category_chips_widget.dart
│       │   ├── dynamic_component_factory.dart
│       │   └── stats_banner_widget.dart
│       ├── configurable_empty_state.dart
│       ├── configurable_filter_chips.dart
│       ├── configurable_search_bar.dart
│       ├── configurable_todo_item.dart
│       └── todo_form_dialog.dart
└── main.dart

assets/
└── config/
    └── app_config.json   # Mock API configuration
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.1 or higher)
- Dart SDK
- IDE (VS Code, Android Studio, or IntelliJ)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd todomotilal
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## ⚙️ Configuration

### JSON Config Structure

The app is configured via `assets/config/app_config.json`:

```json
{
  "appConfig": {
    "appName": "TaskMaster Pro",
    "applicationId": "com.whitelabel.taskmaster",
    "version": "1.0.0"
  },
  "themeConfig": {
    "themeMode": "light",
    "lightTheme": {
      "primaryColor": "#6366F1",
      "secondaryColor": "#8B5CF6",
      "backgroundColor": "#F8FAFC",
      ...
    },
    "darkTheme": { ... }
  },
  "uiComponents": {
    "appBar": { "visible": true, "showLogo": true, "centerTitle": true },
    "searchBar": { "visible": true, "placeholder": "Search tasks..." },
    "addButton": { "visible": true, "style": "fab", "label": "Add Task" },
    "filterOptions": { "visible": true, "filters": [...] },
    "todoItem": { "showPriority": true, "enableSwipeActions": true, ... },
    "emptyState": { "visible": true, "title": "No tasks yet!", ... }
  },
  "dynamicComponents": [
    { "id": "stats_banner", "type": "info_banner", "visible": true, ... },
    { "id": "category_chips", "type": "chip_group", "visible": true, ... }
  ],
  "features": {
    "allowPriorityLevels": true,
    "priorityLevels": [...]
  }
}
```

### Configuration Options

#### App Config
| Field | Type | Description |
|-------|------|-------------|
| `appName` | String | Display name of the app |
| `applicationId` | String | Unique application identifier |
| `version` | String | App version |

#### Theme Config
| Field | Type | Description |
|-------|------|-------------|
| `themeMode` | String | Initial theme mode ("light" or "dark") |
| `lightTheme` | Object | Light theme color configuration |
| `darkTheme` | Object | Dark theme color configuration |

#### UI Components
| Component | Configurable Options |
|-----------|---------------------|
| AppBar | visible, showLogo, centerTitle |
| SearchBar | visible, placeholder, showFilterIcon |
| AddButton | visible, style (fab/extended), position, label |
| FilterOptions | visible, filters array |
| SortOptions | visible, options array |
| TodoItem | showPriority, showDueDate, showCategory, enableSwipeActions |
| EmptyState | visible, title, subtitle, showIllustration |

## 🔄 State Management

The app uses **Flutter BLoC** for state management:

### Cubit (Simple UI States)
- **ConfigCubit**: Manages app configuration loading and caching
- **ThemeCubit**: Manages theme mode switching and dynamic theme updates

### BLoC (Complex Event-State Patterns)
- **TodoBloc**: Manages CRUD operations on todo items

```dart
// Example: TodoBloc usage
context.read<TodoBloc>().add(AddTodo(todo));
context.read<TodoBloc>().add(ToggleTodoStatus(id));
context.read<TodoBloc>().add(FilterTodos(TodoFilter.pending));
```

### State Flow

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Event     │ --> │    BLoC     │ --> │    State    │
│  (AddTodo)  │     │ (TodoBloc)  │     │ (TodoLoaded)│
└─────────────┘     └─────────────┘     └─────────────┘
                           │
                           v
                    ┌─────────────┐
                    │ Repository  │
                    │ (TodoRepo)  │
                    └─────────────┘
                           │
                           v
                    ┌─────────────┐
                    │ DataSource  │
                    │   (Mock)    │
                    └─────────────┘
```

## 🔧 Extending the App

### Adding a New Dynamic Component

1. **Create the widget** in `lib/presentation/widgets/dynamic/`:

```dart
class NewDynamicWidget extends StatelessWidget {
  final Map<String, dynamic> config;
  
  const NewDynamicWidget({super.key, required this.config});
  
  @override
  Widget build(BuildContext context) {
    // Build widget based on config
  }
}
```

2. **Register in DynamicComponentFactory**:

```dart
case 'new_component_type':
  return NewDynamicWidget(config: component.config);
```

3. **Add to JSON config**:

```json
{
  "id": "new_component",
  "type": "new_component_type",
  "visible": true,
  "config": { ... }
}
```

### Adding a New Theme Property

1. **Update ThemeColors model** in `app_config_model.dart`
2. **Update DynamicThemeBuilder** to use the new property
3. **Add to JSON config**

### Switching to Remote API

Replace `LocalConfigDataSource` with a remote implementation:

```dart
class RemoteConfigDataSource implements ConfigDataSource {
  final http.Client client;
  
  @override
  Future<AppConfigModel> loadConfig() async {
    final response = await client.get(Uri.parse('API_URL/config'));
    final json = jsonDecode(response.body);
    return AppConfigModel.fromJson(json);
  }
}
```

Update dependency injection:

```dart
sl.registerLazySingleton<ConfigDataSource>(
  () => RemoteConfigDataSource(client: sl()),
);
```

## 📚 API Reference

### ConfigCubit

| Method | Description |
|--------|-------------|
| `loadConfig()` | Loads app configuration from data source |
| `getDynamicComponent(id)` | Gets a specific dynamic component by ID |
| `isComponentVisible(id)` | Checks if a component is visible |
| `getVisibleDynamicComponents()` | Gets all visible dynamic components |

### ThemeCubit

| Method | Description |
|--------|-------------|
| `initializeTheme(config)` | Initializes theme from config |
| `toggleTheme()` | Toggles between light and dark mode |
| `setThemeMode(mode)` | Sets specific theme mode |

### TodoBloc Events

| Event | Description |
|-------|-------------|
| `LoadTodos` | Loads all todos |
| `AddTodo(todo)` | Adds a new todo |
| `UpdateTodo(todo)` | Updates existing todo |
| `DeleteTodo(id)` | Deletes a todo |
| `ToggleTodoStatus(id)` | Toggles completion status |
| `FilterTodos(filter)` | Applies filter |
| `SortTodos(sort)` | Applies sorting |
| `SearchTodos(query)` | Searches todos |
| `FilterByCategory(category)` | Filters by category |
| `ClearCompleted` | Clears all completed todos |

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request
