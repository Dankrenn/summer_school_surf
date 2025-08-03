import 'package:hive/hive.dart';
import '../place/place.dart';

part 'user.g.dart';

@HiveType(typeId: 2)
class User {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  bool hasCompletedTutorial;

  @HiveField(3)
  final List<Place> favoritePlaces;

  @HiveField(4)
  final List<String> searchHistory;

  User({
    required this.id,
    required this.name,
    this.hasCompletedTutorial = false,
    List<Place>? favoritePlaces,
    List<String>? searchHistory,
  }) : favoritePlaces = favoritePlaces ?? [],
        searchHistory = searchHistory ?? [];
}