# Эмулятор датчика температуры и LED

Тестовое задание на Qt Quick + C++. Раз в 2 секунды генерируется случайная температура (по умолчанию 20–35 °C, диапазон меняется в настройках), и если она выше порога (30 °C) — загорается светодиод. Каждые 5 секунд в консоль летит JSON вида `{"led":"ON","temp":31.2}`. Светодиод можно включать/выключать и вручную кнопками LED ON/OFF, а отдельный таймер показывает, сколько секунд он уже непрерывно горит. Сверху — ToolBar с переключением между главной страницей и настройками.

Стек: Qt 6.10.2 (Quick Controls, стиль Universal), C++17, CMake + Ninja, MinGW-w64 13.1.

`src/` — бэкенд (`SensorController` с таймерами измерения/публикации/часов LED), `qml/` — интерфейс.

## Готовая сборка

В [Releases](../../releases) лежит `sensor-led-emulator-win64-release.zip` — Windows x64, со всеми зависимостями (собрана через `windeployqt --release --compiler-runtime`). Распаковать и запустить `sensor_led_emulator.exe`, ничего дополнительно ставить не нужно.

## Сборка из исходников

```
"C:/Qt/Tools/CMake_64/bin/cmake.exe" -S . -B build-release -G Ninja ^
  -DCMAKE_PREFIX_PATH="C:/Qt/6.10.2/mingw_64" ^
  -DCMAKE_CXX_COMPILER="C:/Qt/Tools/mingw1310_64/bin/g++.exe" ^
  -DCMAKE_MAKE_PROGRAM="C:/Qt/Tools/Ninja/ninja.exe" ^
  -DCMAKE_BUILD_TYPE=Release

"C:/Qt/Tools/CMake_64/bin/cmake.exe" --build build-release
```

Для автономного запуска нужно ещё прогнать деплой рядом с exe:

```
"C:/Qt/6.10.2/mingw_64/bin/windeployqt.exe" --release --compiler-runtime --qmldir qml dist/sensor_led_emulator.exe
```

Приложение консольное (`WIN32_EXECUTABLE OFF`), так что рядом с окном открывается консоль с JSON-логом.
