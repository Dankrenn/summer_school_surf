import '../domain/user/user.dart';

abstract class StorageService {
  // Theme methods
  Future<void> setDarkMode(bool isDarkMode);
  Future<bool> isDarkMode();

  // User methods
  Future<void> saveUser(User user);
  Future<User> registerUser(String name);
  Future<void> switchActiveUser(String userId);
  User? getActiveUser();
  bool hasActiveUser();
  bool hasUsers();
  List<User> getAllUsers();

  // Initialization
  Future<void> init();
}