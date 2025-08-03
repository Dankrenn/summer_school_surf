import 'package:hive_flutter/hive_flutter.dart';
import 'package:summer_school_surf/domain/user/user.dart';
import 'package:uuid/uuid.dart';
import '../domain/place/place.dart';
import '../domain/place/place_type.dart';
import 'storage_service.dart';

class HiveStorageService implements StorageService {
  static const String _themeBox = 'theme_box';
  static const String _themeKey = 'is_dark_mode';
  static const String _activeUserIdKey = 'activeUserId';
  static const String _userBoxName = 'userBox';
  static const String _activeUserBoxName = 'activeUserBox';

  @override
  Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(5)) {
      Hive.registerAdapter(PlaceTypeAdapter());
    }
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(PlaceAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(UserAdapter());
    }
    await Future.wait([
      Hive.openBox<bool>(_themeBox),
      Hive.openBox<User>(_userBoxName),
      Hive.openBox<String>(_activeUserBoxName),
    ]);
  }

  @override
  Future<void> setDarkMode(bool isDarkMode) async {
    await Hive.box<bool>(_themeBox).put(_themeKey, isDarkMode);
  }

  @override
  Future<bool> isDarkMode() async {
    return Hive.box<bool>(_themeBox).get(_themeKey, defaultValue: false) ?? false;
  }

  @override
  User? getActiveUser() {
    final activeUserId = Hive.box<String>(_activeUserBoxName).get(_activeUserIdKey);
    return activeUserId != null ? Hive.box<User>(_userBoxName).get(activeUserId) : null;
  }

  @override
  bool hasActiveUser() {
    final activeUserId = Hive.box<String>(_activeUserBoxName).get(_activeUserIdKey);
    return activeUserId != null && Hive.box<User>(_userBoxName).containsKey(activeUserId);
  }

  @override
  bool hasUsers() {
    return Hive.box<User>(_userBoxName).isNotEmpty;
  }

  @override
  List<User> getAllUsers() {
    return Hive.box<User>(_userBoxName).values.toList();
  }

  @override
  Future<User> registerUser(String name) async {
    final newUser = User(
      id: const Uuid().v4(),
      name: name.trim(),
    );
    await saveUser(newUser);
    await switchActiveUser(newUser.id);
    return newUser;
  }

  @override
  Future<void> saveUser(User user) async {
    await Hive.box<User>(_userBoxName).put(user.id, user);
  }

  @override
  Future<void> switchActiveUser(String userId) async {
    if (Hive.box<User>(_userBoxName).containsKey(userId)) {
      await Hive.box<String>(_activeUserBoxName).put(_activeUserIdKey, userId);
    }
  }
}