# Рецепти

**Лука Милошев** | Индекс: **221116**

Лабораториска вежба 2 по предметот *Мобилни информациски системи*.

Flutter апликација за рецепти што користи API од [TheMealDB](https://www.themealdb.com/api.php).

## Функционалности

- Листа на категории на јадења (име, слика, опис) со пребарување
- Јадења по категорија во grid со пребарување
- Детален рецепт: слика, состојки, инструкции и YouTube линк
- Рандом рецепт преку копче во AppBar

## Структура

```
lib/
  models/     # Category, Meal, MealDetail
  services/   # ApiService (HTTP повици)
  screens/    # categories, meals, meal detail
  widgets/    # CategoryCard, MealCard
```

## Стартување

```
flutter pub get
flutter run
```
