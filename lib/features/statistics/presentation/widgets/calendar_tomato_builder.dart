import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../pomodoro/data/models/daily_record.dart';
import '../../../pomodoro/domain/models/daily_record_status.dart';
import '../../../../core/config/app_theme.dart';

class CalendarTomatoBuilder extends StatelessWidget {
  final DateTime day;
  final DateTime focusedDay;
  final DailyRecord? record;
  final bool isSelected;
  final bool isToday;
  final bool isCompact;

  const CalendarTomatoBuilder({
    super.key,
    required this.day,
    required this.focusedDay,
    this.record,
    this.isSelected = false,
    this.isToday = false,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = day.isBefore(DateTime.now().subtract(const Duration(days: 1)));
    final isFuture = day.isAfter(DateTime.now());

    // Domates rengini belirle
    Color tomatoColor;
    IconData tomatoIcon;

    if (record == null) {
      // Kayıt yok
      if (isPast) {
        // Geçmiş tarih: Çürük/Gri Domates
        tomatoColor = Colors.grey[400]!;
        tomatoIcon = Icons.circle;
      } else if (isFuture) {
        // Gelecek tarih: Boş
        tomatoColor = Colors.transparent;
        tomatoIcon = Icons.circle_outlined;
      } else {
        // Bugün: Boş
        tomatoColor = Colors.transparent;
        tomatoIcon = Icons.circle_outlined;
      }
    } else {
      switch (record!.status) {
        case DailyRecordStatus.completed:
          // Hedef tamamlandı: Parlak Kırmızı Domates
          tomatoColor = AppTheme.primaryRed;
          tomatoIcon = Icons.circle;
          break;
        case DailyRecordStatus.partial:
          // Yarım kaldı: Yeşil (Ham) Domates
          tomatoColor = Colors.green[600]!;
          tomatoIcon = Icons.circle;
          break;
        case DailyRecordStatus.empty:
          if (isPast) {
            // Geçmiş tarih: Çürük/Gri Domates
            tomatoColor = Colors.grey[400]!;
            tomatoIcon = Icons.circle;
          } else {
            // Bugün veya gelecek: Boş
            tomatoColor = Colors.transparent;
            tomatoIcon = Icons.circle_outlined;
          }
          break;
        case DailyRecordStatus.broken:
          // Zincir kırıldı: Çürük/Gri Domates
          tomatoColor = Colors.grey[400]!;
          tomatoIcon = Icons.circle;
          break;
      }
    }

    return Container(
      margin: EdgeInsets.all(isCompact ? 1 : 4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Tarih numarası
          Text(
            '${day.day}',
            style: TextStyle(
              fontSize: isCompact ? 9 : 12,
              fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
              color: isToday ? AppTheme.primaryRed : Colors.grey[700],
            ),
          ),
          SizedBox(height: isCompact ? 0 : 2),
          // Domates ikonu
          Icon(
            tomatoIcon,
            size: isCompact ? 14 : 20,
            color: tomatoColor,
          ),
        ],
      ),
    );
  }
}








