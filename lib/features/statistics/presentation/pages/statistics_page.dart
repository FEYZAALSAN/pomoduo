import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/monthly_records_provider.dart';
import '../../../pomodoro/data/models/daily_record.dart';
import '../../../../core/config/app_theme.dart';
import '../widgets/calendar_tomato_builder.dart';

class StatisticsPage extends ConsumerStatefulWidget {
  const StatisticsPage({super.key});

  @override
  ConsumerState<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends ConsumerState<StatisticsPage> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  late DateTime _currentMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _focusedDay = now;
    _selectedDay = now;
    _currentMonth = DateTime(now.year, now.month, 1);
  }

  Future<String> _getFormattedMonth(DateTime month) async {
    try {
      return DateFormat('MMMM yyyy', 'tr_TR').format(month);
    } catch (e) {
      // Fallback to English if Turkish locale fails
      return DateFormat('MMMM yyyy').format(month);
    }
  }

  @override
  Widget build(BuildContext context) {
    final monthlyRecordsAsync = ref.watch(monthlyRecordsProvider(_currentMonth));
    final monthlyFocusTimeAsync = ref.watch(monthlyFocusTimeProvider(_currentMonth));

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        title: const Text(
          'İstatistikler',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          if (orientation == Orientation.portrait) {
            return Column(
              children: [
                Expanded(child: _buildCalendar(monthlyRecordsAsync)),
                _buildMonthlyStats(monthlyFocusTimeAsync),
              ],
            );
          } else {
            // Landscape Layout
            return Row(
              children: [
                Expanded(
                  flex: 3,
                  child: _buildCalendar(monthlyRecordsAsync, isLandscape: true),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: SingleChildScrollView(
                      child: _buildMonthlyStats(monthlyFocusTimeAsync, isLandscape: true),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildCalendar(AsyncValue<Map<DateTime, DailyRecord>> monthlyRecordsAsync, {bool isLandscape = false}) {
    return monthlyRecordsAsync.when(
      data: (recordsMap) {
        final calendar = TableCalendar<DailyRecord>(
          firstDay: DateTime.utc(2020, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: _focusedDay,
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          calendarFormat: isLandscape ? CalendarFormat.twoWeeks : CalendarFormat.month,
          shouldFillViewport: isLandscape ? false : true, // Fill in portrait, shrink in landscape
          rowHeight: isLandscape ? 38 : 52, // Slightly increased from 32 to 38 for fit
          startingDayOfWeek: StartingDayOfWeek.monday,
          locale: 'tr_TR',
          headerStyle: HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            leftChevronIcon: const Icon(Icons.chevron_left),
            rightChevronIcon: const Icon(Icons.chevron_right),
            titleTextStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          calendarStyle: CalendarStyle(
            outsideDaysVisible: false,
            weekendTextStyle: TextStyle(color: Colors.grey[600]),
            defaultTextStyle: TextStyle(color: Colors.grey[800]),
            selectedDecoration: BoxDecoration(
              color: AppTheme.primaryRed.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            todayDecoration: BoxDecoration(
              color: AppTheme.primaryRed.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
          ),
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
            });
          },
          onPageChanged: (focusedDay) {
            setState(() {
              _focusedDay = focusedDay;
              _currentMonth = DateTime(focusedDay.year, focusedDay.month, 1);
            });
          },
          eventLoader: (day) {
            final normalizedDay = DateTime(day.year, day.month, day.day);
            final record = recordsMap[normalizedDay];
            return record != null ? [record] : [];
          },
          calendarBuilders: CalendarBuilders(
            defaultBuilder: (context, day, focusedDay) {
              final normalizedDay = DateTime(day.year, day.month, day.day);
              final record = recordsMap[normalizedDay];
              final isToday = isSameDay(day, DateTime.now());
              final isSelected = isSameDay(day, _selectedDay);

              return CalendarTomatoBuilder(
                day: day,
                focusedDay: focusedDay,
                record: record,
                isSelected: isSelected,
                isToday: isToday,
                isCompact: isLandscape,
              );
            },
            todayBuilder: (context, day, focusedDay) {
              final normalizedDay = DateTime(day.year, day.month, day.day);
              final record = recordsMap[normalizedDay];
              final isSelected = isSameDay(day, _selectedDay);

              return CalendarTomatoBuilder(
                day: day,
                focusedDay: focusedDay,
                record: record,
                isSelected: isSelected,
                isToday: true,
                isCompact: isLandscape,
              );
            },
            selectedBuilder: (context, day, focusedDay) {
              final normalizedDay = DateTime(day.year, day.month, day.day);
              final record = recordsMap[normalizedDay];
              final isToday = isSameDay(day, DateTime.now());

              return CalendarTomatoBuilder(
                day: day,
                focusedDay: focusedDay,
                record: record,
                isSelected: true,
                isToday: isToday,
                isCompact: isLandscape,
              );
            },
          ),
        );

        if (isLandscape) {
             return Center(
               child: SingleChildScrollView(
                 child: calendar,
               ),
             );
        }
        return calendar;
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Text('Hata: $error'),
      ),
    );
  }


  Widget _buildMonthlyStats(AsyncValue<int> monthlyFocusTimeAsync, {bool isLandscape = false}) {
    return Container(
      padding: EdgeInsets.all(isLandscape ? 12 : 20), // Reduced padding
      // Use constrained width/height or expanded logic from parent
      // For landscape, we might want it to fill the height or be centered.
      // The parent 'Center' handles the positioning if it's small.
      decoration: BoxDecoration(
        color: AppTheme.lightGray,
        borderRadius: isLandscape
            ? BorderRadius.circular(20)
            : const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Important for landscape center
        children: [
          FutureBuilder<String>(
            future: _getFormattedMonth(_currentMonth),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Text(
                  snapshot.data!,
                  style: TextStyle(
                    fontSize: isLandscape ? 16 : 18, // Smaller font
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                );
              }
              return Text(
                'Yükleniyor...',
                style: TextStyle(
                  fontSize: isLandscape ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              );
            },
          ),
          SizedBox(height: isLandscape ? 8 : 12),
          monthlyFocusTimeAsync.when(
            data: (totalMinutes) {
              final hours = totalMinutes ~/ 60;
              final minutes = totalMinutes % 60;
              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.timer,
                        color: AppTheme.primaryRed,
                        size: isLandscape ? 20 : 24, // Smaller icon
                      ),
                      const SizedBox(width: 8),
                      Text(
                        hours > 0
                            ? '$hours saat $minutes dakika'
                            : '$minutes dakika',
                        style: TextStyle(
                          fontSize: isLandscape ? 18 : 20, // Smaller font
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryRed,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Toplam Odaklanma Süresi',
                    style: TextStyle(
                      fontSize: isLandscape ? 12 : 14, // Smaller font
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (error, stack) => Text('Hata: $error'),
          ),
        ],
      ),
    );
  }
}
