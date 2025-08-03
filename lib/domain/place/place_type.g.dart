// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_type.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlaceTypeAdapter extends TypeAdapter<PlaceType> {
  @override
  final int typeId = 5;

  @override
  PlaceType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PlaceType.other;
      case 1:
        return PlaceType.park;
      case 2:
        return PlaceType.monument;
      case 3:
        return PlaceType.theatre;
      case 4:
        return PlaceType.museum;
      case 5:
        return PlaceType.temple;
      case 6:
        return PlaceType.hotel;
      case 7:
        return PlaceType.restaurant;
      case 8:
        return PlaceType.cafe;
      case 9:
        return PlaceType.shopping;
      default:
        return PlaceType.other;
    }
  }

  @override
  void write(BinaryWriter writer, PlaceType obj) {
    switch (obj) {
      case PlaceType.other:
        writer.writeByte(0);
        break;
      case PlaceType.park:
        writer.writeByte(1);
        break;
      case PlaceType.monument:
        writer.writeByte(2);
        break;
      case PlaceType.theatre:
        writer.writeByte(3);
        break;
      case PlaceType.museum:
        writer.writeByte(4);
        break;
      case PlaceType.temple:
        writer.writeByte(5);
        break;
      case PlaceType.hotel:
        writer.writeByte(6);
        break;
      case PlaceType.restaurant:
        writer.writeByte(7);
        break;
      case PlaceType.cafe:
        writer.writeByte(8);
        break;
      case PlaceType.shopping:
        writer.writeByte(9);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaceTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
