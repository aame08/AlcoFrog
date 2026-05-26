import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';

import '../database/app_database.dart';

class _SelectedDrinkEntry {
  final Drink drink;
  final TextEditingController volumeController;
  String? volumeError;

  _SelectedDrinkEntry({required this.drink})
    : volumeController = TextEditingController();

  bool get isVolumeValid {
    final text = volumeController.text.replaceAll(',', '.');
    final vol = double.tryParse(text);
    return vol != null && vol > 0;
  }

  void dispose() => volumeController.dispose();
}

class AddDrinkPage extends StatefulWidget {
  final DateTime selectedDate;
  final AppDatabase db;

  const AddDrinkPage({super.key, required this.selectedDate, required this.db});

  @override
  State<AddDrinkPage> createState() => _AddDrinkPageState();
}

class _AddDrinkPageState extends State<AddDrinkPage> {
  List<DrinkCategory> _categories = [];
  List<Drink> _allDrinks = [];
  int? _selectedCategoryId;
  int? _otherCategoryId;

  final List<_SelectedDrinkEntry> _selectedEntries = [];
  final _scrollController = ScrollController();

  final List<double> _quickVolumes = [
    0.05,
    0.1,
    0.15,
    0.25,
    0.33,
    0.4,
    0.5,
    0.7,
    0.75,
    1.0,
  ];

  Set<int> get _selectedDrinksIds =>
      _selectedEntries.map((e) => e.drink.id).toSet();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    for (final entry in _selectedEntries) {
      entry.dispose();
    }
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final categories = await widget.db.select(widget.db.drinkCategories).get();
    final drinks = await widget.db.select(widget.db.drinks).get();
    setState(() {
      _categories = categories;
      _allDrinks = drinks;

      _otherCategoryId = categories
          .where((c) => c.name.toLowerCase().contains('другое'))
          .firstOrNull
          ?.id;
    });
  }

  List<Drink> get _filteredDrinks {
    if (_selectedCategoryId == null) return _allDrinks;

    return _allDrinks
        .where((d) => d.categoryId == _selectedCategoryId)
        .toList();
  }

  bool get _allVolumesValid {
    if (_selectedEntries.isEmpty) return false;
    return _selectedEntries.every((e) => e.isVolumeValid);
  }

  void _addDrink(Drink drink) {
    if (_selectedDrinksIds.contains(drink.id)) return;

    setState(() {
      _selectedEntries.add(_SelectedDrinkEntry(drink: drink));
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void _removeDrink(int index) {
    setState(() {
      _selectedEntries[index].dispose();
      _selectedEntries.removeAt(index);
    });
  }

  void _showAddCustomDrinkDialog() {
    final nameController = TextEditingController();
    final strengthMinController = TextEditingController();
    final strengthMaxController = TextEditingController();
    String? nameError;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Добавление напитка'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Название',
                  hintText: 'Например: Hooch',
                  errorText: nameError,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (_) => setDialogState(() => nameError = null),
                autofocus: true,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: strengthMinController,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Мин. %',
                        hintText: '4.0',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text('–'),
                  ),
                  Expanded(
                    child: TextField(
                      controller: strengthMaxController,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Макс. %',
                        hintText: '20.0',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Отмена'),
            ),
            FilledButton(
              onPressed: () async {
                if (nameController.text.trim().isEmpty) {
                  setDialogState(() => nameError = 'Введите название.');
                  return;
                }
                final min = double.tryParse(
                  strengthMinController.text.replaceAll(',', '.'),
                );
                final max = double.tryParse(
                  strengthMaxController.text.replaceAll(',', '.'),
                );
                final drinkId = await widget.db
                    .into(widget.db.drinks)
                    .insert(
                      DrinksCompanion(
                        categoryId: drift.Value(_otherCategoryId!),
                        name: drift.Value(nameController.text.trim()),
                        strengthMin: drift.Value(min),
                        strengthMax: drift.Value(max),
                        iconPath: const drift.Value(
                          'assets/alco_icons/alcohol.png',
                        ),
                        isCustom: const drift.Value(true),
                      ),
                    );
                Navigator.pop(dialogContext);
                await _loadData();
                final newDrink = _allDrinks.firstWhere((d) => d.id == drinkId);
                _addDrink(newDrink);
                setState(() => _selectedCategoryId = _otherCategoryId);
              },
              child: const Text('Добавить'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveAll() async {
    if (_selectedEntries.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Выберите хотя бы один напиток.')),
      );
      return;
    }

    bool hasErrors = false;
    for (final entry in _selectedEntries) {
      if (!entry.isVolumeValid) {
        entry.volumeError = 'Введите объём';
        hasErrors = true;
      } else {
        entry.volumeError = null;
      }
    }
    if (hasErrors) {
      setState(() {});
      return;
    }

    final dateStr =
        '${widget.selectedDate.year}-'
        '${widget.selectedDate.month.toString().padLeft(2, '0')}-'
        '${widget.selectedDate.day.toString().padLeft(2, '0')}';

    for (final entry in _selectedEntries) {
      final text = entry.volumeController.text.replaceAll(',', '.');
      final vol = double.parse(text);

      await widget.db
          .into(widget.db.drinkEntries)
          .insert(
            DrinkEntriesCompanion(
              drinkId: drift.Value(entry.drink.id),
              date: drift.Value(dateStr),
              volumeL: drift.Value(vol),
            ),
          );
    }

    if (mounted) Navigator.pop(context, true);
  }

  Widget _buildDrinkIcon(Drink drink, {double size = 40}) {
    final iconPath = drink.iconPath;

    if (iconPath != null && iconPath.isNotEmpty) {
      return Image.asset(
        iconPath,
        width: size,
        height: size,
        errorBuilder: (context, error, stackTrace) {
          return _buildIconFallback(drink, size);
        },
      );
    }
    return _buildIconFallback(drink, size);
  }

  Widget _buildIconFallback(Drink drink, double size) {
    final letter = drink.name.isNotEmpty ? drink.name[0].toUpperCase() : '?';

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: TextStyle(
          fontSize: size * 0.5,
          fontWeight: FontWeight.bold,
          color: Colors.green.shade900,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Что вы пили?'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context, false),
        ),
        actions: [
          TextButton(
            onPressed: _allVolumesValid ? _saveAll : null,
            child: const Text(
              'Сохранить',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: _categories.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Container(
                  color: Colors.green.shade100,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      children: [
                        _buildCategoryChip(null, 'Все'),
                        ..._categories.map(
                          (cat) => _buildCategoryChip(cat.id, cat.name),
                        ),
                        if (_selectedCategoryId == _otherCategoryId ||
                            _selectedCategoryId == null)
                          Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: ActionChip(
                              avatar: const Icon(
                                Icons.add,
                                size: 18,
                                color: Colors.white,
                              ),
                              label: const Text(
                                'Свой',
                                style: TextStyle(color: Colors.white),
                              ),
                              onPressed: _showAddCustomDrinkDialog,
                              backgroundColor: Colors.green.shade400,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const Divider(height: 1),

                Expanded(
                  child: ListView(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    children: [
                      Text(
                        _selectedCategoryId == null
                            ? 'Все напитки'
                            : _categories
                                  .firstWhere(
                                    (c) => c.id == _selectedCategoryId,
                                  )
                                  .name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      ..._buildDrinkGrid(),

                      if (_selectedEntries.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        Text(
                          'Выбрано (${_selectedEntries.length})',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ..._buildSelectedEntries(),
                      ],
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  List<Widget> _buildDrinkGrid() {
    final drinks = _filteredDrinks;
    final List<Widget> rows = [];

    for (int i = 0; i < drinks.length; i += 2) {
      final drink1 = drinks[i];
      final drink2 = i + 1 < drinks.length ? drinks[i + 1] : null;

      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Expanded(child: _buildDrinkCard(drink1)),
              const SizedBox(width: 8),
              Expanded(
                child: drink2 != null
                    ? _buildDrinkCard(drink2)
                    : const SizedBox(),
              ),
            ],
          ),
        ),
      );
    }
    return rows;
  }

  Widget _buildDrinkCard(Drink drink) {
    final isSelected = _selectedDrinksIds.contains(drink.id);

    return GestureDetector(
      onTap: () => _addDrink(drink),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                _buildDrinkIcon(drink, size: 100),
                if (isSelected)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(2),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              drink.name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? Colors.green.shade800 : Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${drink.strengthMin ?? '?'}–${drink.strengthMax ?? '?'}%',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSelectedEntries() {
    return _selectedEntries.asMap().entries.map((mapEntry) {
      final index = mapEntry.key;
      final entry = mapEntry.value;

      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.green.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildDrinkIcon(entry.drink, size: 28),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    entry.drink.name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.green.shade800,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 20, color: Colors.pink),
                  onPressed: () => _removeDrink(index),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: entry.volumeController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Объём',
                hintText: '0.5',
                suffixText: 'л',
                errorText: entry.volumeError,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
              onChanged: (_) {
                setState(() => entry.volumeError = null);
              },
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _quickVolumes.map((vol) {
                final isActive = entry.volumeController.text == vol.toString();
                return ChoiceChip(
                  label: Text(
                    vol >= 0.1
                        ? '${vol.toStringAsFixed(2)} л'
                        : '${(vol * 1000).toStringAsFixed(0)} мл',
                    style: TextStyle(
                      fontSize: 12,
                      color: isActive ? Colors.white : Colors.black87,
                    ),
                  ),
                  selected: isActive,
                  selectedColor: Colors.green,
                  onSelected: (_) {
                    entry.volumeController.text = vol.toString();
                    setState(() => entry.volumeError = null);
                  },
                );
              }).toList(),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildCategoryChip(int? categoryId, String label) {
    final isSelected = _selectedCategoryId == categoryId;
    return Padding(
      padding: const EdgeInsetsGeometry.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        selectedColor: Colors.green,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
        onSelected: (_) {
          setState(() => _selectedCategoryId = categoryId);
        },
      ),
    );
  }
}
