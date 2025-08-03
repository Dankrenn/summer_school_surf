import 'package:hive/hive.dart';

part 'place_type.g.dart';

@HiveType(typeId: 5)
enum PlaceType {
  @HiveField(0)
  other,
  @HiveField(1)
  park,
  @HiveField(2)
  monument,
  @HiveField(3)
  theatre,
  @HiveField(4)
  museum,
  @HiveField(5)
  temple,
  @HiveField(6)
  hotel,
  @HiveField(7)
  restaurant,
  @HiveField(8)
  cafe,
  @HiveField(9)
  shopping,
}
