import 'package:hive/hive.dart';

/// Günlük yapılacaklar listesi için tek bir görev.
/// Tarih (gün), başlık, planlanan süre (dk) ve tamamlanma durumu tutulur.
@HiveType(typeId: 2)
class DailyTask extends HiveObject {
  @HiveField(0)
  late DateTime date;

  @HiveField(1)
  late String title;

  @HiveField(2)
  int durationMinutes = 25;

  @HiveField(3)
  bool completed = false;

  DailyTask();

  DailyTask.create({
    required DateTime date,
    required this.title,
    this.durationMinutes = 25,
    this.completed = false,
  }) {
    this.date = DateTime(date.year, date.month, date.day);
  }
}

/// Hive adapter - code generation olmadan manuel
class DailyTaskAdapter extends TypeAdapter<DailyTask> {
  @override
  final int typeId = 2;

  @override
  DailyTask read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailyTask()
      ..date = fields[0] as DateTime
      ..title = fields[1] as String
      ..durationMinutes = fields[2] as int
      ..completed = fields[3] as bool;
  }

  @override
  void write(BinaryWriter writer, DailyTask obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.durationMinutes)
      ..writeByte(3)
      ..write(obj.completed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailyTaskAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
