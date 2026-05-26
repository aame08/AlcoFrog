import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift;
import '../database/app_database.dart';

class MyDrinksScreen extends StatefulWidget {
  const MyDrinksScreen({super.key});

  @override
  State<MyDrinksScreen> createState() => _MyDrinksScreen();
}

class _MyDrinksScreen extends State<MyDrinksScreen> {
  final AppDatabase _db = AppDatabase();
  List<Drink> _customDrinks = [];
  List<DrinkCategory> _categories = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final categories = await _db.select(_db.drinkCategories).get();

    final query = _db.select(_db.drinks)
      ..where((tbl) => tbl.isCustom.equals(true));
    final drinks = await query.get();

    setState(() {
      _categories = categories;
      _customDrinks = drinks;
    });
  }

  String _categoryName(int categoryId) {
    return _categories.where((c) => c.id == categoryId).firstOrNull?.name ??
        'Без категории';
  }

  Future<void> _deleteDrink(Drink drink) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Удаление напитка'),
        content: Text('Удалить "${drink.name}" из ваших напитков?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.greenAccent.shade200,
            ),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await (_db.delete(
        _db.drinks,
      )..where((tbl) => tbl.id.equals(drink.id))).go();
      _loadData();
    }
  }

  Future<void> _editDrink(Drink drink) async {
    final nameController = TextEditingController(text: drink.name);
    final strengthMinController = TextEditingController(
      text: drink.strengthMin?.toString() ?? '',
    );
    final strengthMaxController = TextEditingController(
      text: drink.strengthMax?.toString() ?? '',
    );
    int? selectedCategoryId = drink.categoryId;
    String? nameError;

    await showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Редактирование напитка'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  value: selectedCategoryId,
                  decoration: const InputDecoration(
                    labelText: 'Категория',
                    border: OutlineInputBorder(),
                  ),
                  items: _categories.map((cat) {
                    return DropdownMenuItem(
                      value: cat.id,
                      child: Text(cat.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setDialogState(() => selectedCategoryId = value);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Название',
                    errorText: nameError,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (_) => setDialogState(() => nameError = null),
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
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
                      child: Text('-'),
                    ),
                    Expanded(
                      child: TextField(
                        controller: strengthMaxController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Макс. %',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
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

                await (_db.update(
                  _db.drinks,
                )..where((tbl) => tbl.id.equals(drink.id))).write(
                  DrinksCompanion(
                    categoryId: drift.Value(selectedCategoryId!),
                    name: drift.Value(nameController.text.trim()),
                    strengthMin: drift.Value(min),
                    strengthMax: drift.Value(max),
                  ),
                );

                Navigator.pop(dialogContext);
                _loadData();
              },
              child: const Text('Сохранить'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мои напитки'), centerTitle: true),
      body: _customDrinks.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.local_bar_outlined,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Нет пользовательских напитков.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Добавьте свои напитки на странице\nдобавления записи в категории "Другое"',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _customDrinks.length,
              itemBuilder: (context, index) {
                final drink = _customDrinks[index];
                return Card(
                  margin: const EdgeInsetsGeometry.only(bottom: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: _buildDrinkIcon(drink),
                    title: Text(drink.name),
                    subtitle: Text(
                      '${_categoryName(drink.categoryId)} · '
                      '${drink.strengthMin ?? '?'}–${drink.strengthMax ?? '?'}%',
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          _editDrink(drink);
                        } else if (value == 'delete') {
                          _deleteDrink(drink);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'edit',
                          child: Row(
                            children: [
                              Icon(Icons.edit, size: 20),
                              SizedBox(width: 8),
                              Text('Редактировать'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete, size: 20),
                              SizedBox(width: 8),
                              Text('Удалить'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildDrinkIcon(Drink drink) {
    final iconPath = drink.iconPath;
    if (iconPath != null && iconPath.isNotEmpty) {
      return CircleAvatar(
        backgroundColor: Colors.green.shade50,
        child: Image.asset(
          iconPath,
          width: 25,
          height: 25,
          errorBuilder: (context, error, stackTrace) =>
              _buildIconFallback(drink),
        ),
      );
    }
    return CircleAvatar(
      backgroundColor: Colors.green.shade50,
      child: _buildIconFallback(drink),
    );
  }

  Widget _buildIconFallback(Drink drink) {
    final letter = drink.name.isNotEmpty ? drink.name[0].toUpperCase() : '?';
    return Text(
      letter,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.green.shade800,
      ),
    );
  }
}
