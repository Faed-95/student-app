// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_details.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StudentDetailsAdapter extends TypeAdapter<StudentDetails> {
  @override
  final int typeId = 1;

  @override
  StudentDetails read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StudentDetails(
      name: fields[0] as String,
      age: fields[1] as int,
      address: fields[2] as String,
      imagePath: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, StudentDetails obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.age)
      ..writeByte(2)
      ..write(obj.address)
      ..writeByte(3)
      ..write(obj.imagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StudentDetailsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
