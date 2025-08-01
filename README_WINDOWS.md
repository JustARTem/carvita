# CarVita Windows Desktop

Версия приложения CarVita для Windows desktop с адаптивным интерфейсом.

## Особенности Windows Desktop версии

### Адаптивный интерфейс
- **Desktop layout (≥1270px)**: Боковая панель навигации + основная область контента
- **Mobile layout (<1270px)**: Стандартная мобильная верстка с нижней навигацией
- Минимальное разрешение: 1270 x 720 пикселей

### Desktop-специфичные улучшения
- Боковая панель навигации с быстрым доступом к автомобилям
- Сеточная верстка для списков автомобилей
- Увеличенные области контента для лучшего использования пространства
- Адаптивные карточки и виджеты

## Установка и запуск

### Предварительные требования
- Flutter SDK 3.7.2 или выше
- Windows 10/11
- Visual Studio 2019 или выше (для компиляции)

### Шаги установки

1. **Клонируйте репозиторий**
   ```bash
   git clone <repository-url>
   cd carvita
   ```

2. **Включите поддержку Windows**
   ```bash
   flutter config --enable-windows-desktop
   ```

3. **Установите зависимости**
   ```bash
   flutter pub get
   ```

4. **Запустите приложение**
   ```bash
   flutter run -d windows
   ```

### Сборка релизной версии

```bash
flutter build windows --release
```

Собранное приложение будет находиться в `build/windows/runner/Release/`.

## Структура адаптивного интерфейса

### Desktop Layout (≥1270px)
```
┌─────────────────────────────────────────────────────────┐
│ Sidebar (280px) │           Main Content Area          │
│                 │                                       │
│ • Navigation    │  • Header                            │
│ • Quick Access  │  • Content Grid                      │
│                 │  • Responsive Cards                  │
└─────────────────────────────────────────────────────────┘
```

### Mobile Layout (<1270px)
```
┌─────────────────┐
│     Header      │
├─────────────────┤
│                 │
│   Main Content  │
│                 │
├─────────────────┤
│ Bottom Nav Bar  │
└─────────────────┘
```

## Компоненты адаптивного интерфейса

### DesktopLayoutWrapper
Основной компонент для определения типа layout на основе ширины экрана.

### ResponsiveBuilder
Утилита для создания адаптивных виджетов.

### AdaptiveScaffold
Адаптивный Scaffold с поддержкой боковой панели для desktop.

### DesktopSidebar
Боковая панель навигации с:
- Логотипом приложения
- Навигационными элементами
- Быстрым доступом к автомобилям

## Настройка размера окна

Размер окна по умолчанию: 1270 x 720 пикселей
Минимальный размер: 1270 x 720 пикселей

Настройки можно изменить в `windows/runner/main.cpp`:

```cpp
Win32Window::Point origin(10, 10);
Win32Window::Size size(1270, 720);
```

## Поддерживаемые функции

- ✅ Адаптивная верстка
- ✅ Боковая панель навигации
- ✅ Сеточная верстка для списков
- ✅ Увеличенные области контента
- ✅ Адаптивные карточки
- ✅ Все функции мобильной версии

## Известные ограничения

- Некоторые мобильные жесты не поддерживаются на desktop
- Уведомления работают только в фоновом режиме
- Быстрые действия (quick actions) ограничены на desktop

## Разработка

### Добавление новых адаптивных экранов

1. Используйте `ResponsiveBuilder` для определения типа layout
2. Создайте отдельные методы для desktop и mobile контента
3. Используйте `DesktopSidebar` для desktop layout
4. Тестируйте на разных разрешениях экрана

### Пример структуры экрана

```dart
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, isDesktop) {
        if (isDesktop) {
          return Scaffold(
            body: Row(
              children: [
                DesktopSidebar(currentIndex: 0),
                Expanded(child: _buildDesktopContent(context)),
              ],
            ),
          );
        } else {
          return Scaffold(
            appBar: AppBar(),
            body: _buildMobileContent(context),
            bottomNavigationBar: MainBottomNavigationBar(currentIndex: 0),
          );
        }
      },
    );
  }
}
```

## Поддержка

При возникновении проблем с Windows desktop версией:

1. Проверьте, что Flutter поддерживает Windows desktop
2. Убедитесь, что все зависимости совместимы
3. Проверьте минимальные системные требования
4. Создайте issue в репозитории проекта 