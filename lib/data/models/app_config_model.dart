import 'package:equatable/equatable.dart';

/// Represents the complete app configuration loaded from API/JSON
class AppConfigModel extends Equatable {
  final AppInfo appConfig;
  final ThemeConfigModel themeConfig;
  final UIComponentsModel uiComponents;
  final List<DynamicComponentModel> dynamicComponents;
  final FeaturesModel features;

  const AppConfigModel({
    required this.appConfig,
    required this.themeConfig,
    required this.uiComponents,
    required this.dynamicComponents,
    required this.features,
  });

  factory AppConfigModel.fromJson(Map<String, dynamic> json) {
    return AppConfigModel(
      appConfig: AppInfo.fromJson(json['appConfig'] ?? {}),
      themeConfig: ThemeConfigModel.fromJson(json['themeConfig'] ?? {}),
      uiComponents: UIComponentsModel.fromJson(json['uiComponents'] ?? {}),
      dynamicComponents: (json['dynamicComponents'] as List<dynamic>?)
              ?.map((e) => DynamicComponentModel.fromJson(e))
              .toList() ??
          [],
      features: FeaturesModel.fromJson(json['features'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
        'appConfig': appConfig.toJson(),
        'themeConfig': themeConfig.toJson(),
        'uiComponents': uiComponents.toJson(),
        'dynamicComponents': dynamicComponents.map((e) => e.toJson()).toList(),
        'features': features.toJson(),
      };

  @override
  List<Object?> get props =>
      [appConfig, themeConfig, uiComponents, dynamicComponents, features];
}

/// App basic information
class AppInfo extends Equatable {
  final String appName;
  final String applicationId;
  final String version;

  const AppInfo({
    required this.appName,
    required this.applicationId,
    required this.version,
  });

  factory AppInfo.fromJson(Map<String, dynamic> json) {
    return AppInfo(
      appName: json['appName'] ?? 'Todo App',
      applicationId: json['applicationId'] ?? 'com.example.todo',
      version: json['version'] ?? '1.0.0',
    );
  }

  Map<String, dynamic> toJson() => {
        'appName': appName,
        'applicationId': applicationId,
        'version': version,
      };

  @override
  List<Object?> get props => [appName, applicationId, version];
}

/// Theme configuration model
class ThemeConfigModel extends Equatable {
  final String themeMode;
  final ThemeColors lightTheme;
  final ThemeColors darkTheme;

  const ThemeConfigModel({
    required this.themeMode,
    required this.lightTheme,
    required this.darkTheme,
  });

  factory ThemeConfigModel.fromJson(Map<String, dynamic> json) {
    return ThemeConfigModel(
      themeMode: json['themeMode'] ?? 'light',
      lightTheme: ThemeColors.fromJson(json['lightTheme'] ?? {}),
      darkTheme: ThemeColors.fromJson(json['darkTheme'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode,
        'lightTheme': lightTheme.toJson(),
        'darkTheme': darkTheme.toJson(),
      };

  @override
  List<Object?> get props => [themeMode, lightTheme, darkTheme];
}

/// Theme colors configuration
class ThemeColors extends Equatable {
  final String primaryColor;
  final String secondaryColor;
  final String backgroundColor;
  final String surfaceColor;
  final String errorColor;
  final String onPrimaryColor;
  final String onSecondaryColor;
  final String onBackgroundColor;
  final String onSurfaceColor;
  final String successColor;
  final String warningColor;

  const ThemeColors({
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.surfaceColor,
    required this.errorColor,
    required this.onPrimaryColor,
    required this.onSecondaryColor,
    required this.onBackgroundColor,
    required this.onSurfaceColor,
    required this.successColor,
    required this.warningColor,
  });

  factory ThemeColors.fromJson(Map<String, dynamic> json) {
    return ThemeColors(
      primaryColor: json['primaryColor'] ?? '#6366F1',
      secondaryColor: json['secondaryColor'] ?? '#8B5CF6',
      backgroundColor: json['backgroundColor'] ?? '#F8FAFC',
      surfaceColor: json['surfaceColor'] ?? '#FFFFFF',
      errorColor: json['errorColor'] ?? '#EF4444',
      onPrimaryColor: json['onPrimaryColor'] ?? '#FFFFFF',
      onSecondaryColor: json['onSecondaryColor'] ?? '#FFFFFF',
      onBackgroundColor: json['onBackgroundColor'] ?? '#1E293B',
      onSurfaceColor: json['onSurfaceColor'] ?? '#334155',
      successColor: json['successColor'] ?? '#22C55E',
      warningColor: json['warningColor'] ?? '#F59E0B',
    );
  }

  Map<String, dynamic> toJson() => {
        'primaryColor': primaryColor,
        'secondaryColor': secondaryColor,
        'backgroundColor': backgroundColor,
        'surfaceColor': surfaceColor,
        'errorColor': errorColor,
        'onPrimaryColor': onPrimaryColor,
        'onSecondaryColor': onSecondaryColor,
        'onBackgroundColor': onBackgroundColor,
        'onSurfaceColor': onSurfaceColor,
        'successColor': successColor,
        'warningColor': warningColor,
      };

  @override
  List<Object?> get props => [
        primaryColor,
        secondaryColor,
        backgroundColor,
        surfaceColor,
        errorColor,
        onPrimaryColor,
        onSecondaryColor,
        onBackgroundColor,
        onSurfaceColor,
        successColor,
        warningColor,
      ];
}

/// UI Components configuration model
class UIComponentsModel extends Equatable {
  final AppBarConfig appBar;
  final SearchBarConfig searchBar;
  final AddButtonConfig addButton;
  final FilterOptionsConfig filterOptions;
  final SortOptionsConfig sortOptions;
  final TodoItemConfig todoItem;
  final EmptyStateConfig emptyState;

  const UIComponentsModel({
    required this.appBar,
    required this.searchBar,
    required this.addButton,
    required this.filterOptions,
    required this.sortOptions,
    required this.todoItem,
    required this.emptyState,
  });

  factory UIComponentsModel.fromJson(Map<String, dynamic> json) {
    return UIComponentsModel(
      appBar: AppBarConfig.fromJson(json['appBar'] ?? {}),
      searchBar: SearchBarConfig.fromJson(json['searchBar'] ?? {}),
      addButton: AddButtonConfig.fromJson(json['addButton'] ?? {}),
      filterOptions: FilterOptionsConfig.fromJson(json['filterOptions'] ?? {}),
      sortOptions: SortOptionsConfig.fromJson(json['sortOptions'] ?? {}),
      todoItem: TodoItemConfig.fromJson(json['todoItem'] ?? {}),
      emptyState: EmptyStateConfig.fromJson(json['emptyState'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
        'appBar': appBar.toJson(),
        'searchBar': searchBar.toJson(),
        'addButton': addButton.toJson(),
        'filterOptions': filterOptions.toJson(),
        'sortOptions': sortOptions.toJson(),
        'todoItem': todoItem.toJson(),
        'emptyState': emptyState.toJson(),
      };

  @override
  List<Object?> get props => [
        appBar,
        searchBar,
        addButton,
        filterOptions,
        sortOptions,
        todoItem,
        emptyState,
      ];
}

/// AppBar configuration
class AppBarConfig extends Equatable {
  final bool visible;
  final bool showLogo;
  final bool centerTitle;

  const AppBarConfig({
    required this.visible,
    required this.showLogo,
    required this.centerTitle,
  });

  factory AppBarConfig.fromJson(Map<String, dynamic> json) {
    return AppBarConfig(
      visible: json['visible'] ?? true,
      showLogo: json['showLogo'] ?? true,
      centerTitle: json['centerTitle'] ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'visible': visible,
        'showLogo': showLogo,
        'centerTitle': centerTitle,
      };

  @override
  List<Object?> get props => [visible, showLogo, centerTitle];
}

/// SearchBar configuration
class SearchBarConfig extends Equatable {
  final bool visible;
  final String placeholder;
  final bool showFilterIcon;

  const SearchBarConfig({
    required this.visible,
    required this.placeholder,
    required this.showFilterIcon,
  });

  factory SearchBarConfig.fromJson(Map<String, dynamic> json) {
    return SearchBarConfig(
      visible: json['visible'] ?? true,
      placeholder: json['placeholder'] ?? 'Search...',
      showFilterIcon: json['showFilterIcon'] ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'visible': visible,
        'placeholder': placeholder,
        'showFilterIcon': showFilterIcon,
      };

  @override
  List<Object?> get props => [visible, placeholder, showFilterIcon];
}

/// Add Button configuration
class AddButtonConfig extends Equatable {
  final bool visible;
  final String style;
  final String position;
  final String label;

  const AddButtonConfig({
    required this.visible,
    required this.style,
    required this.position,
    required this.label,
  });

  factory AddButtonConfig.fromJson(Map<String, dynamic> json) {
    return AddButtonConfig(
      visible: json['visible'] ?? true,
      style: json['style'] ?? 'fab',
      position: json['position'] ?? 'bottomRight',
      label: json['label'] ?? 'Add',
    );
  }

  Map<String, dynamic> toJson() => {
        'visible': visible,
        'style': style,
        'position': position,
        'label': label,
      };

  @override
  List<Object?> get props => [visible, style, position, label];
}

/// Filter Options configuration
class FilterOptionsConfig extends Equatable {
  final bool visible;
  final List<FilterOption> filters;

  const FilterOptionsConfig({
    required this.visible,
    required this.filters,
  });

  factory FilterOptionsConfig.fromJson(Map<String, dynamic> json) {
    return FilterOptionsConfig(
      visible: json['visible'] ?? true,
      filters: (json['filters'] as List<dynamic>?)
              ?.map((e) => FilterOption.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'visible': visible,
        'filters': filters.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [visible, filters];
}

/// Single filter option
class FilterOption extends Equatable {
  final String id;
  final String label;
  final String icon;

  const FilterOption({
    required this.id,
    required this.label,
    required this.icon,
  });

  factory FilterOption.fromJson(Map<String, dynamic> json) {
    return FilterOption(
      id: json['id'] ?? '',
      label: json['label'] ?? '',
      icon: json['icon'] ?? 'list',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'icon': icon,
      };

  @override
  List<Object?> get props => [id, label, icon];
}

/// Sort Options configuration
class SortOptionsConfig extends Equatable {
  final bool visible;
  final List<SortOption> options;

  const SortOptionsConfig({
    required this.visible,
    required this.options,
  });

  factory SortOptionsConfig.fromJson(Map<String, dynamic> json) {
    return SortOptionsConfig(
      visible: json['visible'] ?? true,
      options: (json['options'] as List<dynamic>?)
              ?.map((e) => SortOption.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'visible': visible,
        'options': options.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [visible, options];
}

/// Single sort option
class SortOption extends Equatable {
  final String id;
  final String label;

  const SortOption({
    required this.id,
    required this.label,
  });

  factory SortOption.fromJson(Map<String, dynamic> json) {
    return SortOption(
      id: json['id'] ?? '',
      label: json['label'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
      };

  @override
  List<Object?> get props => [id, label];
}

/// Todo Item configuration
class TodoItemConfig extends Equatable {
  final bool showPriority;
  final bool showDueDate;
  final bool showCategory;
  final bool enableSwipeActions;
  final SwipeActionsConfig swipeActions;

  const TodoItemConfig({
    required this.showPriority,
    required this.showDueDate,
    required this.showCategory,
    required this.enableSwipeActions,
    required this.swipeActions,
  });

  factory TodoItemConfig.fromJson(Map<String, dynamic> json) {
    return TodoItemConfig(
      showPriority: json['showPriority'] ?? true,
      showDueDate: json['showDueDate'] ?? true,
      showCategory: json['showCategory'] ?? true,
      enableSwipeActions: json['enableSwipeActions'] ?? true,
      swipeActions: SwipeActionsConfig.fromJson(json['swipeActions'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
        'showPriority': showPriority,
        'showDueDate': showDueDate,
        'showCategory': showCategory,
        'enableSwipeActions': enableSwipeActions,
        'swipeActions': swipeActions.toJson(),
      };

  @override
  List<Object?> get props => [
        showPriority,
        showDueDate,
        showCategory,
        enableSwipeActions,
        swipeActions,
      ];
}

/// Swipe actions configuration
class SwipeActionsConfig extends Equatable {
  final String leftToRight;
  final String rightToLeft;

  const SwipeActionsConfig({
    required this.leftToRight,
    required this.rightToLeft,
  });

  factory SwipeActionsConfig.fromJson(Map<String, dynamic> json) {
    return SwipeActionsConfig(
      leftToRight: json['leftToRight'] ?? 'complete',
      rightToLeft: json['rightToLeft'] ?? 'delete',
    );
  }

  Map<String, dynamic> toJson() => {
        'leftToRight': leftToRight,
        'rightToLeft': rightToLeft,
      };

  @override
  List<Object?> get props => [leftToRight, rightToLeft];
}

/// Empty state configuration
class EmptyStateConfig extends Equatable {
  final bool visible;
  final String title;
  final String subtitle;
  final bool showIllustration;

  const EmptyStateConfig({
    required this.visible,
    required this.title,
    required this.subtitle,
    required this.showIllustration,
  });

  factory EmptyStateConfig.fromJson(Map<String, dynamic> json) {
    return EmptyStateConfig(
      visible: json['visible'] ?? true,
      title: json['title'] ?? 'No items',
      subtitle: json['subtitle'] ?? 'Add your first item',
      showIllustration: json['showIllustration'] ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'visible': visible,
        'title': title,
        'subtitle': subtitle,
        'showIllustration': showIllustration,
      };

  @override
  List<Object?> get props => [visible, title, subtitle, showIllustration];
}

/// Dynamic component model for extensible UI
class DynamicComponentModel extends Equatable {
  final String id;
  final String type;
  final bool visible;
  final Map<String, dynamic> config;

  const DynamicComponentModel({
    required this.id,
    required this.type,
    required this.visible,
    required this.config,
  });

  factory DynamicComponentModel.fromJson(Map<String, dynamic> json) {
    return DynamicComponentModel(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      visible: json['visible'] ?? true,
      config: json['config'] ?? {},
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'visible': visible,
        'config': config,
      };

  @override
  List<Object?> get props => [id, type, visible, config];
}

/// Features configuration model
class FeaturesModel extends Equatable {
  final bool enableNotifications;
  final bool enableSync;
  final bool enableOfflineMode;
  final bool enableAnalytics;
  final int maxTasksPerDay;
  final bool allowPriorityLevels;
  final List<PriorityLevel> priorityLevels;

  const FeaturesModel({
    required this.enableNotifications,
    required this.enableSync,
    required this.enableOfflineMode,
    required this.enableAnalytics,
    required this.maxTasksPerDay,
    required this.allowPriorityLevels,
    required this.priorityLevels,
  });

  factory FeaturesModel.fromJson(Map<String, dynamic> json) {
    return FeaturesModel(
      enableNotifications: json['enableNotifications'] ?? false,
      enableSync: json['enableSync'] ?? false,
      enableOfflineMode: json['enableOfflineMode'] ?? true,
      enableAnalytics: json['enableAnalytics'] ?? false,
      maxTasksPerDay: json['maxTasksPerDay'] ?? 50,
      allowPriorityLevels: json['allowPriorityLevels'] ?? true,
      priorityLevels: (json['priorityLevels'] as List<dynamic>?)
              ?.map((e) => PriorityLevel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'enableNotifications': enableNotifications,
        'enableSync': enableSync,
        'enableOfflineMode': enableOfflineMode,
        'enableAnalytics': enableAnalytics,
        'maxTasksPerDay': maxTasksPerDay,
        'allowPriorityLevels': allowPriorityLevels,
        'priorityLevels': priorityLevels.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [
        enableNotifications,
        enableSync,
        enableOfflineMode,
        enableAnalytics,
        maxTasksPerDay,
        allowPriorityLevels,
        priorityLevels,
      ];
}

/// Priority level model
class PriorityLevel extends Equatable {
  final String id;
  final String label;
  final String color;

  const PriorityLevel({
    required this.id,
    required this.label,
    required this.color,
  });

  factory PriorityLevel.fromJson(Map<String, dynamic> json) {
    return PriorityLevel(
      id: json['id'] ?? '',
      label: json['label'] ?? '',
      color: json['color'] ?? '#808080',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'color': color,
      };

  @override
  List<Object?> get props => [id, label, color];
}
