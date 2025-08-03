import 'package:hive/hive.dart';
import 'package:summer_school_surf/domain/place/place_type.dart';

part 'place.g.dart';

@HiveType(typeId: 4)
class Place {
  @HiveField(0)
  final String? id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final double lat;

  @HiveField(3)
  final double lng;

  @HiveField(4)
  final String? description;

  @HiveField(5)
  final PlaceType type;

  @HiveField(6)
  final List<String>? imageUrls;

  @HiveField(7)
  final bool isFavorite;

  Place({
    this.id,
    required this.name,
    required this.lat,
    required this.lng,
    this.description,
    required this.type,
    this.imageUrls,
    this.isFavorite = false,
  });

  Place copyWith({
    String? id,
    String? name,
    double? lat,
    double? lng,
    String? description,
    PlaceType? type,
    List<String>? imageUrls,
    bool? isFavorite,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      description: description ?? this.description,
      type: type ?? this.type,
      imageUrls: imageUrls ?? this.imageUrls,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
