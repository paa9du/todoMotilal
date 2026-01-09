import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/app_config_model.dart';

/// Abstract class for config data source
abstract class ConfigDataSource {
  Future<AppConfigModel> loadConfig();
}

/// Local implementation that loads config from assets
class LocalConfigDataSource implements ConfigDataSource {
  final String configPath;

  LocalConfigDataSource({this.configPath = 'assets/config/app_config.json'});

  @override
  Future<AppConfigModel> loadConfig() async {
    try {
      final jsonString = await rootBundle.loadString(configPath);
      final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
      return AppConfigModel.fromJson(jsonMap);
    } catch (e) {
      throw ConfigLoadException('Failed to load config: $e');
    }
  }
}

/// Mock API implementation for testing different configurations
class MockApiConfigDataSource implements ConfigDataSource {
  final Map<String, dynamic>? customConfig;

  MockApiConfigDataSource({this.customConfig});

  @override
  Future<AppConfigModel> loadConfig() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Use custom config if provided, otherwise use default mock
    final config = customConfig ?? _getDefaultMockConfig();
    return AppConfigModel.fromJson(config);
  }

  /// Default mock configuration
  Map<String, dynamic> _getDefaultMockConfig() {
    return {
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
          "surfaceColor": "#FFFFFF",
          "errorColor": "#EF4444",
          "onPrimaryColor": "#FFFFFF",
          "onSecondaryColor": "#FFFFFF",
          "onBackgroundColor": "#1E293B",
          "onSurfaceColor": "#334155",
          "successColor": "#22C55E",
          "warningColor": "#F59E0B"
        },
        "darkTheme": {
          "primaryColor": "#818CF8",
          "secondaryColor": "#A78BFA",
          "backgroundColor": "#0F172A",
          "surfaceColor": "#1E293B",
          "errorColor": "#F87171",
          "onPrimaryColor": "#FFFFFF",
          "onSecondaryColor": "#FFFFFF",
          "onBackgroundColor": "#F1F5F9",
          "onSurfaceColor": "#E2E8F0",
          "successColor": "#4ADE80",
          "warningColor": "#FBBF24"
        }
      },
      "uiComponents": {
        "appBar": {"visible": true, "showLogo": true, "centerTitle": true},
        "searchBar": {
          "visible": true,
          "placeholder": "Search tasks...",
          "showFilterIcon": true
        },
        "addButton": {
          "visible": true,
          "style": "fab",
          "position": "bottomRight",
          "label": "Add Task"
        },
        "filterOptions": {
          "visible": true,
          "filters": [
            {"id": "all", "label": "All", "icon": "list"},
            {"id": "pending", "label": "Pending", "icon": "pending"},
            {"id": "completed", "label": "Completed", "icon": "check_circle"}
          ]
        },
        "sortOptions": {
          "visible": true,
          "options": [
            {"id": "date_asc", "label": "Date (Oldest)"},
            {"id": "date_desc", "label": "Date (Newest)"},
            {"id": "priority", "label": "Priority"},
            {"id": "alphabetical", "label": "Alphabetical"}
          ]
        },
        "todoItem": {
          "showPriority": true,
          "showDueDate": true,
          "showCategory": true,
          "enableSwipeActions": true,
          "swipeActions": {"leftToRight": "complete", "rightToLeft": "delete"}
        },
        "emptyState": {
          "visible": true,
          "title": "No tasks yet!",
          "subtitle": "Tap the + button to add your first task",
          "showIllustration": true
        }
      },
      "dynamicComponents": [
        {
          "id": "quick_add",
          "type": "action_button",
          "visible": true,
          "config": {
            "label": "Quick Add",
            "icon": "flash_on",
            "action": "quick_add_task",
            "position": "appBar"
          }
        },
        {
          "id": "stats_banner",
          "type": "info_banner",
          "visible": true,
          "config": {
            "showCompletedCount": true,
            "showPendingCount": true,
            "showProgressBar": true
          }
        },
        {
          "id": "category_chips",
          "type": "chip_group",
          "visible": true,
          "config": {
            "categories": [
              {"id": "work", "label": "Work", "color": "#3B82F6"},
              {"id": "personal", "label": "Personal", "color": "#22C55E"},
              {"id": "shopping", "label": "Shopping", "color": "#F59E0B"},
              {"id": "health", "label": "Health", "color": "#EF4444"}
            ]
          }
        }
      ],
      "features": {
        "enableNotifications": true,
        "enableSync": false,
        "enableOfflineMode": true,
        "enableAnalytics": false,
        "maxTasksPerDay": 50,
        "allowPriorityLevels": true,
        "priorityLevels": [
          {"id": "low", "label": "Low", "color": "#22C55E"},
          {"id": "medium", "label": "Medium", "color": "#F59E0B"},
          {"id": "high", "label": "High", "color": "#EF4444"}
        ]
      }
    };
  }
}

/// Custom exception for config loading errors
class ConfigLoadException implements Exception {
  final String message;

  ConfigLoadException(this.message);

  @override
  String toString() => 'ConfigLoadException: $message';
}
