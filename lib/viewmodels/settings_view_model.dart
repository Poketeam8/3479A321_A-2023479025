import 'package:flutter/material.dart';
import '../core/services/storage_service.dart';

class SettingsViewModel extends ChangeNotifier {

  String _username = '';
  String _difficulty = 'Fácil';

  String get username => _username;
  String get difficulty => _difficulty;

  int get gridSize {

    switch (_difficulty) {

      case 'Medio':
        return 12;

      case 'Difícil':
        return 16;

      default:
        return 8;
    }
  }

  SettingsViewModel() {
    _loadSettings();
  }

  void _loadSettings() {

    _username = StorageService.getUsername();

    _difficulty = StorageService.getDifficulty();
  }

  void refreshSettings() {

    _loadSettings();

    notifyListeners();
  }
}