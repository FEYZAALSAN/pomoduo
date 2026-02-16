// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_record_status.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DailyRecordStatusAdapter extends TypeAdapter<DailyRecordStatus> {
  @override
  final int typeId = 1;

  @override
  DailyRecordStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return DailyRecordStatus.empty;
      case 1:
        return DailyRecordStatus.partial;
      case 2:
        return DailyRecordStatus.completed;
      case 3:
        return DailyRecordStatus.broken;
      default:
        return DailyRecordStatus.empty;
    }
  }

  @override
  void write(BinaryWriter writer, DailyRecordStatus obj) {
    switch (obj) {
      case DailyRecordStatus.empty:
        writer.writeByte(0);
        break;
      case DailyRecordStatus.partial:
        writer.writeByte(1);
        break;
      case DailyRecordStatus.completed:
        writer.writeByte(2);
        break;
      case DailyRecordStatus.broken:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailyRecordStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
