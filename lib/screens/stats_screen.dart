import 'dart:math';

import 'package:drift/drift.dart' hide Column;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../database/app_database.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreen();
}

class _StatsScreen extends State<StatsScreen> {
  final AppDatabase _db = AppDatabase();

  int _totalEntries = 0;
  int _totalDays = 0;
  double _totalVolume = 0;
  double _avgVolumePerDay = 0;
  int _daysInPeriod = 0;
  int _currentStreak = 0;
  bool _isDrinkingStreak = false;

  List<Map<String, dynamic>> _topDrinks = [];
  List<Map<String, dynamic>> _topCategories = [];
  List<Map<String, dynamic>> _monthlyStats = [];

  int _periodIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final now = DateTime.now();
    DateTime startDate;
    switch (_periodIndex) {
      case 0:
        startDate = DateTime(now.year, 1, 1);
        break;
      case 1:
        startDate = DateTime(now.year, now.month, 1);
        break;
      default:
        startDate = DateTime(2000);
    }
    final endDate = DateTime(now.year, now.month, now.day);

    _daysInPeriod = endDate.difference(startDate).inDays + 1;

    await Future.wait([
      _loadSummary(startDate),
      _loadStreak(),
      _loadTopDrinks(startDate),
      _loadTopCategories(startDate),
      _loadMonthlyStats(),
    ]);
  }

  Future<void> _loadSummary(DateTime startDate) async {
    final startDateStr =
        '${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}';

    final countQuery = _db.selectOnly(_db.drinkEntries)
      ..addColumns([_db.drinkEntries.id.count()])
      ..where(_db.drinkEntries.date.isBiggerOrEqualValue(startDateStr));
    final countResult = await countQuery.getSingle();
    final totalEntries = countResult.read(_db.drinkEntries.id.count()) ?? 0;

    final daysQuery = _db.selectOnly(_db.drinkEntries)
      ..addColumns([_db.drinkEntries.date])
      ..where(_db.drinkEntries.date.isBiggerOrEqualValue(startDateStr))
      ..distinct;
    final daysResult = await daysQuery.get();
    final totalDays = daysResult.length;

    final volumeQuery = _db.selectOnly(_db.drinkEntries)
      ..addColumns([_db.drinkEntries.volumeL.sum()])
      ..where(_db.drinkEntries.date.isBiggerOrEqualValue(startDateStr));
    final volumeResult = await volumeQuery.getSingle();
    final totalVolume =
        (volumeResult.read(_db.drinkEntries.volumeL.sum()) ?? 0.0).toDouble();

    final avgVolume = totalDays > 0 ? totalVolume / totalDays : 0.0;

    setState(() {
      _totalEntries = totalEntries;
      _totalDays = totalDays;
      _totalVolume = totalVolume;
      _avgVolumePerDay = avgVolume;
    });
  }

  Future<void> _loadStreak() async {
    final rows =
        await (_db.selectOnly(_db.drinkEntries)
              ..addColumns([_db.drinkEntries.date])
              ..distinct)
            .get();

    final dates =
        rows
            .map((row) {
              final dateStr = row.read(_db.drinkEntries.date);
              if (dateStr == null) return null;
              final parts = dateStr.split('-');
              return DateTime(
                int.parse(parts[0]),
                int.parse(parts[1]),
                int.parse(parts[2]),
              );
            })
            .whereType<DateTime>()
            .toList()
          ..sort((a, b) => b.compareTo(a));

    if (dates.isEmpty) {
      setState(() {
        _currentStreak = 0;
        _isDrinkingStreak = false;
      });
      return;
    }

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final lastDrinkDate = dates.first;
    final diffToLast = todayDate.difference(lastDrinkDate).inDays;

    if (diffToLast == 0) {
      _isDrinkingStreak = true;
      _currentStreak = 1;
      for (int i = 1; i < dates.length; i++) {
        if (dates[i - 1].difference(dates[i]).inDays == 1) {
          _currentStreak++;
        } else {
          break;
        }
      }
    } else {
      _isDrinkingStreak = false;
      _currentStreak = diffToLast;
    }

    setState(() {});
  }

  Future<void> _loadTopDrinks(DateTime startDate) async {
    final startDateStr =
        '${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}';

    final query = _db.select(_db.drinkEntries).join([
      innerJoin(_db.drinks, _db.drinks.id.equalsExp(_db.drinkEntries.drinkId)),
    ])..where(_db.drinkEntries.date.isBiggerOrEqualValue(startDateStr));

    final rows = await query.get();

    final Map<int, Map<String, dynamic>> drinkMap = {};
    for (final row in rows) {
      final drink = row.readTable(_db.drinks);
      final entry = row.readTable(_db.drinkEntries);

      if (!drinkMap.containsKey(drink.id)) {
        drinkMap[drink.id] = {
          'name': drink.name,
          'iconPath': drink.iconPath,
          'count': 0,
          'totalVolume': 0.0,
        };
      }
      drinkMap[drink.id]!['count'] = drinkMap[drink.id]!['count'] + 1;
      drinkMap[drink.id]!['totalVolume'] =
          (drinkMap[drink.id]!['totalVolume'] as double) +
          (entry.volumeL ?? 0.0);
    }

    final sorted = drinkMap.values.toList()
      ..sort((a, b) => (b['count'] as int).compareTo(a['count'] as int));

    setState(() => _topDrinks = sorted.take(5).toList());
  }

  Future<void> _loadTopCategories(DateTime startDate) async {
    final startDateStr =
        '${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}';

    final query = _db.select(_db.drinkEntries).join([
      innerJoin(_db.drinks, _db.drinks.id.equalsExp(_db.drinkEntries.drinkId)),
      innerJoin(
        _db.drinkCategories,
        _db.drinkCategories.id.equalsExp(_db.drinks.categoryId),
      ),
    ])..where(_db.drinkEntries.date.isBiggerOrEqualValue(startDateStr));

    final rows = await query.get();

    final Map<int, Map<String, dynamic>> catMap = {};
    for (final row in rows) {
      final cat = row.readTable(_db.drinkCategories);
      final entry = row.readTable(_db.drinkEntries);

      if (!catMap.containsKey(cat.id)) {
        catMap[cat.id] = {'name': cat.name, 'count': 0, 'totalVolume': 0.0};
      }
      catMap[cat.id]!['count'] = catMap[cat.id]!['count'] + 1;
      catMap[cat.id]!['totalVolume'] =
          (catMap[cat.id]!['totalVolume'] as double) + (entry.volumeL ?? 0.0);
    }

    final sorted = catMap.values.toList()
      ..sort((a, b) => (b['count'] as int).compareTo(a['count'] as int));

    setState(() => _topCategories = sorted.take(5).toList());
  }

  Future<void> _loadMonthlyStats() async {
    final rows =
        await (_db.selectOnly(_db.drinkEntries)
              ..addColumns([
                _db.drinkEntries.date,
                _db.drinkEntries.volumeL.sum(),
              ])
              ..groupBy([_db.drinkEntries.date]))
            .get();

    final Map<String, double> monthlyMap = {};
    for (final row in rows) {
      final dateStr = row.read(_db.drinkEntries.date);
      final volume = (row.read(_db.drinkEntries.volumeL.sum()) ?? 0.0)
          .toDouble();
      if (dateStr == null || dateStr.length < 7) continue;
      final monthKey = dateStr.substring(0, 7);
      monthlyMap[monthKey] = (monthlyMap[monthKey] ?? 0.0) + volume;
    }

    final sortedKeys = monthlyMap.keys.toList()..sort();
    final stats = sortedKeys
        .map((key) => {'month': key, 'volume': monthlyMap[key]!})
        .toList();

    setState(() => _monthlyStats = stats);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Статистика'), centerTitle: true),
      body: RefreshIndicator(
        onRefresh: _loadStats,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: _totalEntries == 0 && _totalDays == 0
              ? _buildEmptyState()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPeriodSelector(),
                    const SizedBox(height: 20),
                    _buildDonutWithNumbers(),
                    const SizedBox(height: 24),
                    _buildStreakSection(),
                    const SizedBox(height: 24),
                    _buildTopDrinksSection(),
                    const SizedBox(height: 24),
                    _buildTopCategoriesSection(),
                    const SizedBox(height: 24),
                    _buildMonthlyChartSection(),
                    const SizedBox(height: 32),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Row(
      children: [
        _buildPeriodChip('Год', 0),
        const SizedBox(width: 8),
        _buildPeriodChip('Месяц', 1),
        const SizedBox(width: 8),
        _buildPeriodChip('Всё время', 2),
      ],
    );
  }

  Widget _buildPeriodChip(String label, int index) {
    final isSelected = _periodIndex == index;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: Colors.green,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black87,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      onSelected: (_) {
        setState(() => _periodIndex = index);
        _loadStats();
      },
    );
  }

  Widget _buildDonutWithNumbers() {
    final drinkPercent = _daysInPeriod > 0
        ? (_totalDays / _daysInPeriod * 100)
        : 0.0;
    final soberPercent = 100.0 - drinkPercent;

    return Row(
      children: [
        SizedBox(
          width: 140,
          height: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  sectionsSpace: 3,
                  centerSpaceRadius: 40,
                  sections: [
                    PieChartSectionData(
                      value: drinkPercent.clamp(1, 100),
                      color: Colors.green,
                      showTitle: false,
                    ),
                    PieChartSectionData(
                      value: soberPercent.clamp(1, 100),
                      color: Colors.grey.shade200,
                      showTitle: false,
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${drinkPercent.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'дней',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildNumberRow('Общий объём', _formatVolume(_totalVolume)),
              const SizedBox(height: 12),
              _buildNumberRow(
                'Средний объём в день',
                _formatVolume(_avgVolumePerDay),
              ),
              const SizedBox(height: 12),
              _buildNumberRow('Всего записей', '$_totalEntries'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNumberRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildStreakSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _isDrinkingStreak ? Colors.pink.shade50 : Colors.green.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _isDrinkingStreak
              ? Colors.pink.shade200
              : Colors.green.shade200,
        ),
      ),
      child: Row(
        children: [
          Icon(
            _isDrinkingStreak
                ? Icons.warning_amber_rounded
                : Icons.check_circle,
            color: _isDrinkingStreak ? Colors.pink : Colors.green,
            size: 40,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isDrinkingStreak ? 'Дней подряд с алкоголем' : 'Сухая серия',
                  style: const TextStyle(fontSize: 14),
                ),
                Text(
                  '$_currentStreak ${_pluralDays(_currentStreak)}',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: _isDrinkingStreak
                        ? Colors.pink.shade700
                        : Colors.green.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopDrinksSection() {
    if (_topDrinks.isEmpty) return const SizedBox.shrink();
    return _buildTopSection('Топ напитков', _topDrinks);
  }

  Widget _buildTopCategoriesSection() {
    if (_topCategories.isEmpty) return const SizedBox.shrink();
    return _buildTopSection('Топ категорий', _topCategories);
  }

  Widget _buildTopSection(String title, List<Map<String, dynamic>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final totalCount = items.fold<int>(
            0,
            (sum, i) => sum + (i['count'] as int),
          );
          final percent = totalCount > 0
              ? (item['count'] as int) / totalCount
              : 0.0;

          return _buildTopItem(
            rank: index + 1,
            icon: title.contains('категор')
                ? CircleAvatar(
                    backgroundColor: Colors.green.shade100,
                    radius: 18,
                    child: Icon(
                      Icons.local_bar,
                      color: Colors.green.shade700,
                      size: 20,
                    ),
                  )
                : _buildDrinkIcon(item['iconPath'] as String?),
            name: item['name'] as String,
            count: item['count'] as int,
            volume: item['totalVolume'] as double,
            percent: percent,
          );
        }),
      ],
    );
  }

  Widget _buildTopItem({
    required int rank,
    required Widget icon,
    required String name,
    required int count,
    required double volume,
    required double percent,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 24,
                child: Text(
                  '$rank.',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade500,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              icon,
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '$count раз · ${_formatVolume(volume)}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${(percent * 100).toStringAsFixed(1)}%',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percent,
              backgroundColor: Colors.grey.shade200,
              color: Colors.green,
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyChartSection() {
    if (_monthlyStats.length < 2) return const SizedBox.shrink();

    final maxVolume = _monthlyStats
        .map((m) => m['volume'] as double)
        .reduce((a, b) => a > b ? a : b);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'По месяцам',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: _monthlyStats.map((month) {
              final volume = month['volume'] as double;
              final monthLabel = month['month'] as String;
              final heightFactor = maxVolume > 0 ? volume / maxVolume : 0.0;
              final barHeight = 150 * heightFactor;

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        volume >= 1.0
                            ? volume.toStringAsFixed(1)
                            : (volume * 1000).toStringAsFixed(0),
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: max(4, barHeight),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        monthLabel.substring(5),
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bar_chart, size: 80, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            const Text(
              'Пока нет данных для статистики.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            const Text(
              'Добавьте записи о напитках в календаре.',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  String _pluralDays(int count) {
    if (count % 10 == 1 && count % 100 != 11) return 'день';
    if (count % 10 >= 2 &&
        count % 10 <= 4 &&
        (count % 100 < 10 || count % 100 >= 20))
      return 'дня';
    return 'дней';
  }

  String _formatVolume(double volume) {
    if (volume >= 1.0) return '${volume.toStringAsFixed(2)} л';
    return '${(volume * 1000).toStringAsFixed(0)} мл';
  }

  Widget _buildDrinkIcon(String? iconPath) {
    return CircleAvatar(
      backgroundColor: Colors.green.shade50,
      radius: 18,
      child: iconPath != null && iconPath.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                iconPath,
                width: 28,
                height: 28,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.wine_bar, color: Colors.green, size: 20),
              ),
            )
          : const Icon(Icons.wine_bar, color: Colors.green, size: 20),
    );
  }
}
