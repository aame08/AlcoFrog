import 'package:drift/drift.dart';

import 'app_database.dart';

Future<void> seedDefaultData(AppDatabase db) async {
  final categoryCount =
      await (db.selectOnly(db.drinkCategories)
            ..addColumns([db.drinkCategories.id.count()]))
          .map((row) => row.read(db.drinkCategories.id.count()) ?? 0)
          .getSingle();

  if (categoryCount > 0) return;

  final beerCategory = await db
      .into(db.drinkCategories)
      .insert(DrinkCategoriesCompanion(name: const Value('Пиво и сидр')));

  final wineCategory = await db
      .into(db.drinkCategories)
      .insert(DrinkCategoriesCompanion(name: const Value('Вино')));

  final fortifiedCategory = await db
      .into(db.drinkCategories)
      .insert(DrinkCategoriesCompanion(name: const Value('Крепленое')));

  final strongCategory = await db
      .into(db.drinkCategories)
      .insert(DrinkCategoriesCompanion(name: const Value('Крепкий алкоголь')));

  final liqueursCategory = await db
      .into(db.drinkCategories)
      .insert(
        DrinkCategoriesCompanion(
          name: const Value('Ликеры и Сладкие настойки'),
        ),
      );

  final anotherCategory = await db
      .into(db.drinkCategories)
      .insert(DrinkCategoriesCompanion(name: const Value('Другое')));

  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(beerCategory),
          name: const Value('Пиво легкое / Безалкогольное'),
          strengthMin: const Value(0.0),
          strengthMax: const Value(3.5),
          iconPath: const Value('assets/alco_icons/light_beer.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(beerCategory),
          name: const Value('Пиво светлое / Пшеничное'),
          strengthMin: const Value(4.0),
          strengthMax: const Value(5.5),
          iconPath: const Value('assets/alco_icons/beer_light.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(beerCategory),
          name: const Value('Пиво темное / Полутемное'),
          strengthMin: const Value(4.5),
          strengthMax: const Value(6.5),
          iconPath: const Value('assets/alco_icons/dark_beer.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(beerCategory),
          name: const Value('Пиво крепкое / Крафт'),
          strengthMin: const Value(7.0),
          strengthMax: const Value(14.0),
          iconPath: const Value('assets/alco_icons/strong_beer.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(beerCategory),
          name: const Value('Сидр / Пуаре'),
          strengthMin: const Value(4.5),
          strengthMax: const Value(7.5),
          iconPath: const Value('assets/alco_icons/cider.png'),
          isCustom: const Value(false),
        ),
      );

  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(wineCategory),
          name: const Value('Сухое вино'),
          strengthMin: const Value(10.5),
          strengthMax: const Value(14.5),
          iconPath: const Value('assets/alco_icons/dry_wine.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(wineCategory),
          name: const Value('Полусладкое / Полусухое вино'),
          strengthMin: const Value(9.0),
          strengthMax: const Value(12.5),
          iconPath: const Value('assets/alco_icons/semi-sweet_wine.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(wineCategory),
          name: const Value('Шампанское / Игристое Брют'),
          strengthMin: const Value(11.0),
          strengthMax: const Value(12.5),
          iconPath: const Value('assets/alco_icons/champagne.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(wineCategory),
          name: const Value('Игристое сладкое / Полусладкое'),
          strengthMin: const Value(7.0),
          strengthMax: const Value(10.0),
          iconPath: const Value('assets/alco_icons/sparkling_sweet.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(wineCategory),
          name: const Value('Десертное / Сладкое вино'),
          strengthMin: const Value(12.0),
          strengthMax: const Value(16.0),
          iconPath: const Value('assets/alco_icons/dessert_wine.png'),
          isCustom: const Value(false),
        ),
      );

  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(fortifiedCategory),
          name: const Value('Портвейн / Херес / Мадера'),
          strengthMin: const Value(17.0),
          strengthMax: const Value(22.0),
          iconPath: const Value('assets/alco_icons/port_wine.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(fortifiedCategory),
          name: const Value('Вермут / Ароматное'),
          strengthMin: const Value(14.0),
          strengthMax: const Value(28.0),
          iconPath: const Value('assets/alco_icons/vermouth.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(fortifiedCategory),
          name: const Value('Кагор / Сладкое крепленое'),
          strengthMin: const Value(16.0),
          strengthMax: const Value(18.0),
          iconPath: const Value('assets/alco_icons/cahors.png'),
          isCustom: const Value(false),
        ),
      );

  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(strongCategory),
          name: const Value('Водка / Самогон / Чача'),
          strengthMin: const Value(38.0),
          strengthMax: const Value(50.0),
          iconPath: const Value('assets/alco_icons/vodka.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(strongCategory),
          name: const Value('Виски / Бурбон'),
          strengthMin: const Value(40.0),
          strengthMax: const Value(45.0),
          iconPath: const Value('assets/alco_icons/whiskey.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(strongCategory),
          name: const Value('Коньяк / Бренди / Кальвадос'),
          strengthMin: const Value(38.0),
          strengthMax: const Value(42.0),
          iconPath: const Value('assets/alco_icons/cognac.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(strongCategory),
          name: const Value('Ром'),
          strengthMin: const Value(37.5),
          strengthMax: const Value(50.0),
          iconPath: const Value('assets/alco_icons/rum.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(strongCategory),
          name: const Value('Текила / Мескаль'),
          strengthMin: const Value(35.0),
          strengthMax: const Value(42.0),
          iconPath: const Value('assets/alco_icons/tequila.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(strongCategory),
          name: const Value('Джин'),
          strengthMin: const Value(37.5),
          strengthMax: const Value(47.0),
          iconPath: const Value('assets/alco_icons/gin.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(strongCategory),
          name: const Value('Абсент / Крепкие настойки'),
          strengthMin: const Value(55.0),
          strengthMax: const Value(80.0),
          iconPath: const Value('assets/alco_icons/absinthe.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(strongCategory),
          name: const Value('Сакэ / Рисовое вино'),
          strengthMin: const Value(13.0),
          strengthMax: const Value(18.0),
          iconPath: const Value('assets/alco_icons/sake.png'),
          isCustom: const Value(false),
        ),
      );

  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(liqueursCategory),
          name: const Value('Сливочные / Десертные ликеры'),
          strengthMin: const Value(15.0),
          strengthMax: const Value(20.0),
          iconPath: const Value('assets/alco_icons/liquor.png'),
          isCustom: const Value(false),
        ),
      );
  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(liqueursCategory),
          name: const Value('Фруктово-травяные ликеры и биттеры'),
          strengthMin: const Value(25.0),
          strengthMax: const Value(45.0),
          iconPath: const Value('assets/alco_icons/tincture.png'),
          isCustom: const Value(false),
        ),
      );

  await db
      .into(db.drinks)
      .insert(
        DrinksCompanion(
          categoryId: Value(anotherCategory),
          name: const Value('Коктейли'),
          strengthMin: const Value(7.0),
          strengthMax: const Value(10.0),
          iconPath: const Value('assets/alco_icons/cocktail.png'),
          isCustom: const Value(false),
        ),
      );
}
