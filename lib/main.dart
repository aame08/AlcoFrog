import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'database/app_database.dart';
import 'database/prepopulate.dart';
import 'screens/stats_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/add_drink_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase();
  await seedDefaultData(db);

  runApp(const AlcoFrog());
}

class AlcoFrog extends StatelessWidget {
  const AlcoFrog({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AlcoFrog',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xff9ae29b),
        useMaterial3: true,
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 1;
  final AppDatabase _db = AppDatabase();

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      const StatsScreen(),
      CalendarTab(db: _db),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.bar_chart),
            selectedIcon: Icon(Icons.bar_chart, color: Colors.green),
            label: 'Статистика',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            selectedIcon: Icon(Icons.calendar_month, color: Colors.green),
            label: 'Календарь',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            selectedIcon: Icon(Icons.settings, color: Colors.green),
            label: 'Настройки',
          ),
        ],
      ),
    );
  }
}

class CalendarTab extends StatefulWidget {
  final AppDatabase db;

  const CalendarTab({super.key, required this.db});

  @override
  State<CalendarTab> createState() => _CalendarTabState();
}

class _CalendarTabState extends State<CalendarTab> {
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  Set<DateTime> _daysWithDrinks = {};
  List<Map<String, dynamic>> _selectedDayEntries = [];

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  @override
  void initState() {
    super.initState();
    _loadDrinkDays().then((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkAndShowWarning();
      });
    });
    _loadSelectedDayEntries();
  }

  void _checkAndShowWarning() {
    if (_hasDrinkingStreak()) {
      _showDrinkingWarning();
    }
  }

  Future<void> _loadDrinkDays() async {
    final rows =
        await (widget.db.selectOnly(widget.db.drinkEntries)
              ..addColumns([widget.db.drinkEntries.date])
              ..distinct)
            .get();

    final days = <DateTime>{};
    for (final row in rows) {
      final dateStr = row.read(widget.db.drinkEntries.date);
      if (dateStr == null) continue;
      final parts = dateStr.split('-');
      days.add(
        DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2])),
      );
    }

    setState(() => _daysWithDrinks = days);
  }

  Future<void> _loadSelectedDayEntries() async {
    final dateStr =
        '${_selectedDay.year}-'
        '${_selectedDay.month.toString().padLeft(2, '0')}-'
        '${_selectedDay.day.toString().padLeft(2, '0')}';

    final query = widget.db.select(widget.db.drinkEntries).join([
      innerJoin(
        widget.db.drinks,
        widget.db.drinks.id.equalsExp(widget.db.drinkEntries.drinkId),
      ),
    ])..where(widget.db.drinkEntries.date.equals(dateStr));

    final rows = await query.get();

    setState(() {
      _selectedDayEntries = rows.map((row) {
        final drink = row.readTable(widget.db.drinks);
        return {
          'drinkName': drink.name,
          'volumeL': row.readTable(widget.db.drinkEntries).volumeL ?? 0.0,
          'iconPath': drink.iconPath,
          'entryId': row.readTable(widget.db.drinkEntries).id,
        };
      }).toList();
    });
  }

  void _openAddDrinkPage() async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AddDrinkPage(selectedDate: _selectedDay, db: widget.db),
      ),
    );

    if (saved == true) {
      _loadDrinkDays();
      _loadSelectedDayEntries();
    }
  }

  bool _isFutureDay(DateTime day) {
    final compareDay = DateTime(day.year, day.month, day.day);
    return compareDay.isAfter(_today);
  }

  Widget _buildDayCell(DateTime day, DateTime focusedDay) {
    final isFuture = _isFutureDay(day);
    final isToday = isSameDay(day, _today);
    final isSelected = isSameDay(day, _selectedDay);
    final hasDrink = _daysWithDrinks.any((d) => isSameDay(d, day));
    final isWeekend =
        day.weekday == DateTime.saturday || day.weekday == DateTime.sunday;

    IconData iconData;
    Color iconColor;
    Color textColor;

    if (isFuture) {
      iconData = Icons.wine_bar_outlined;
      iconColor = Colors.grey.shade300;
      textColor = Colors.grey.shade400;
    } else if (isSelected && !hasDrink) {
      iconData = Icons.wine_bar_outlined;
      iconColor = Colors.green.shade400;
      textColor = Colors.black87;
    } else if (hasDrink || (isSelected && hasDrink)) {
      iconData = Icons.wine_bar_rounded;
      iconColor = Colors.green.shade600;
      textColor = Colors.black87;
    } else if (isToday && !hasDrink) {
      iconData = Icons.wine_bar_outlined;
      iconColor = Colors.green.shade200;
      textColor = Colors.black87;
    } else {
      iconData = Icons.wine_bar_outlined;
      iconColor = Colors.grey.shade300;
      textColor = Colors.black87;
    }

    if (isWeekend && !isToday && !isSelected && !hasDrink && !isFuture) {
      textColor = Colors.pink.shade300;
    }

    return Container(
      margin: const EdgeInsets.all(3),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(iconData, size: 45, color: iconColor),
          Align(
            alignment: const Alignment(0, -0.5),
            child: Text(
              '${day.day}',
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: (isSelected || isToday)
                    ? FontWeight.bold
                    : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrinkIcon(String? iconPath) {
    if (iconPath != null && iconPath.isNotEmpty) {
      return Image.asset(
        iconPath,
        width: 50,
        height: 50,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.wine_bar, color: Colors.green, size: 20);
        },
      );
    }
    return const Icon(Icons.wine_bar, color: Colors.green, size: 20);
  }

  bool _hasDrinkingStreak() {
    if (_daysWithDrinks.length < 3) return false;

    final sortedDays = _daysWithDrinks.toList()..sort((a, b) => a.compareTo(b));

    int streak = 1;
    for (int i = 1; i < sortedDays.length; i++) {
      final diff = sortedDays[i].difference(sortedDays[i - 1]).inDays;
      if (diff == 1) {
        streak++;
        if (streak >= 3) return true;
      } else {
        streak = 1;
      }
    }
    return false;
  }

  void _showDrinkingWarning() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.green, size: 28),
            SizedBox(width: 8),
            Text('Внимание!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/disgruntled_frog.png',
                height: 120,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.local_hospital,
                    size: 64,
                    color: Colors.pink,
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Вы употребляете алкоголь 3 или более дней подряд. '
              'КАП не одобряет такие действия. '
              'Организуйте небольшой перерыв. ',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Я знаю, что делаю.',
              style: TextStyle(color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Календарь'),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _focusedDay = _today;
                _selectedDay = _today;
              });
              _loadSelectedDayEntries();
            },
            child: const Text(
              'Сегодня',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          TableCalendar(
            availableCalendarFormats: const {CalendarFormat.month: 'Месяц'},
            calendarFormat: CalendarFormat.month,
            focusedDay: _focusedDay,
            firstDay: DateTime(2000),
            lastDay: DateTime(3000),
            calendarBuilders: CalendarBuilders(
              defaultBuilder: (context, day, focusedDay) {
                return _buildDayCell(day, focusedDay);
              },
              todayBuilder: (context, day, focusedDay) {
                return _buildDayCell(day, focusedDay);
              },
              selectedBuilder: (context, day, focusedDay) {
                return _buildDayCell(day, focusedDay);
              },
              markerBuilder: (context, day, events) {
                return const SizedBox.shrink();
              },
              outsideBuilder: (context, day, focusedDay) {
                return const SizedBox.shrink();
              },
            ),
            enabledDayPredicate: (day) {
              return !_isFutureDay(day);
            },
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              if (_isFutureDay(selectedDay)) return;

              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
              _loadSelectedDayEntries();

              final hasDrink = _daysWithDrinks.any(
                (d) => isSameDay(d, selectedDay),
              );
              if (!hasDrink) {
                _openAddDrinkPage();
              }
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            startingDayOfWeek: StartingDayOfWeek.monday,
            calendarStyle: const CalendarStyle(
              cellMargin: EdgeInsets.all(2),
              markersAutoAligned: false,
              markerSize: 0,
            ),
            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
              leftChevronIcon: Icon(Icons.chevron_left, color: Colors.green),
              rightChevronIcon: Icon(Icons.chevron_right, color: Colors.green),
              titleTextStyle: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            eventLoader: (day) => [],
          ),

          const Divider(height: 1),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Text(
                  '${_selectedDay.day}.${_selectedDay.month}.${_selectedDay.year}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                FloatingActionButton.small(
                  heroTag: 'add_entry',
                  onPressed: _openAddDrinkPage,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          Expanded(
            child: _selectedDayEntries.isEmpty
                ? const Center(
                    child: Text(
                      'Нет записей за этот день.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _selectedDayEntries.length,
                    itemBuilder: (context, index) {
                      final entry = _selectedDayEntries[index];
                      final vol = entry['volumeL'] as double;
                      final volText = vol >= 0.1
                          ? '${vol.toStringAsFixed(2)} л'
                          : '${(vol * 1000).toStringAsFixed(0)} мл';
                      final iconPath = entry['iconPath'] as String?;
                      final entryId = entry['entryId'] as int;

                      return Dismissible(
                        key: Key('entry_$entryId'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          color: Colors.pink,
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        confirmDismiss: (direction) async {
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Удалить запись?'),
                              content: Text(
                                'Удалить "${entry['drinkName']}" — $volText?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text('Отмена'),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text('Удалить'),
                                ),
                              ],
                            ),
                          );
                          if (confirmed == true) {
                            await (widget.db.delete(
                              widget.db.drinkEntries,
                            )..where((tbl) => tbl.id.equals(entryId))).go();
                            await _loadDrinkDays();
                            _loadSelectedDayEntries();
                            return true;
                          }
                          return false;
                        },
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: _buildDrinkIcon(iconPath),
                          ),
                          title: Text(entry['drinkName'] as String),
                          trailing: Text(
                            volText,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
