// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'camping_type.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CampingTypeAdapter extends TypeAdapter<CampingType> {
  @override
  final int typeId = 1;

  @override
  CampingType read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CampingType(
      id: fields[0] as String,
      name: fields[1] as String,
      description: fields[2] as String,
      imageUrl: fields[3] as String,
      price: fields[4] as double,
      rating: fields[5] as double,
      reviews: (fields[8] as List).cast<Review>(),
    );
  }

  @override
  void write(BinaryWriter writer, CampingType obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.imageUrl)
      ..writeByte(4)
      ..write(obj.price)
      ..writeByte(5)
      ..write(obj.rating)
      ..writeByte(6)
      ..write(obj.reviews);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CampingTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
