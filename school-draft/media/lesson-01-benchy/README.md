# Урок 1 — фотосессия лодочки (авторский прогон)

Белый eSUN PLA-Basic, заводской `3DBenchy.gcode.3mf`, Box снят, катушка слева.
Высоту не крутили. Зачёт: целая лодочка.

## Нумерация

| файл | зачем в уроке |
|---|---|
| 01-place-window | место: стол, окно |
| 02-spool-holder-left | катушка на левом держателе |
| 03-internal-factory-files | Internal после чистки |
| 04-load-filament | Load / этапы загрузки |
| 05-plate-confirm-benchy | подтверждение плиты, 17m / 10g |
| 06-match-filament-pla | Match filament, PLA |
| 07-heating-clean-nozzle | нагрев, Clean nozzle |
| 08-printing-screen-4pct | экран печати, 210 / 60 |
| 09-first-layer | первый слой сбоку |
| 10-first-layer-top | первый слой сверху |
| 11-progress-hull | печать идёт |
| 12-screen-pause-stop-57pct | кнопки Pause / Stop, 210 / 60 |
| 13-print-complete | конец печати |
| 14-remove-plate | снятие листа |
| 15-flex-release | сгиб листа |
| 16-benchy-bottom | низ / слои |
| 17-benchy-side | бок лодочки |
| 18-benchy-front | нос |
| 19-purge-chute | отсек сброса отходов при подготовке головы (не флешка) |
| 20-prime-line | линия прочистки на листе |
| 21-fluidd-start-temps | Fluidd в начале: 210 / 60 |
| 22-moonraker-temp-graph | график температур после печати |

| 23-calibration-menu | Function → Calibration: Auto Leveling + Input Shaping, Start |
| 24-calibration-running | калибровка идёт |
| 25-calibration-success | Calibration successful |

Platform Calibration (ручная высота) лежит отдельно: `school-draft/media/later-platform-calibration/`.

| 31-door-hatch-closed | дверца и верх закрыты |
| 32-hatch-open | верхний люк / стекло сдвинуто |
| 33-door-open | передняя дверца открыта |
| 34-hatch-closed-top | верх закрыт, вид сверху |
| 35-spool-holder-tube | боковой держатель и трубка внешней катушки |
| 36-filament-slot-pla | слот PLA на экране |
| 37-filament-menu-load-unload | меню Edit / Load / Unload |
| 38-filament-loading | загрузка с внешней катушки, нагрев |

| 39-sheet-wash | мойка листа вне принтера |
| 40-sheet-dry | сушка листа |
| 41-sheet-clean | чистый сухой лист |

`meta/` — JSON задания и урезанный temperature store.

## Цифры с машины

- Файл: сопло 210 °C, стол 60 °C, оценка ~17 мин, ~10,5 г
- Факт: печать ~24 мин (history job 000026), нить ~3616 мм
- Этикетка eSUN: 210–230 °C → допуск 15 °C открыт

Исходная папка `Desktop/benchy` после отбора удалена; дубликаты не храним.

| 42-internal-models-grid | заводские модели во Internal |
| 43-internal-models-more | продолжение списка Internal |
| 44-voron-cube-confirm | Voron_Design_Cube — 2-я задача уровня |
| 45-platform-leveling-confirm | Platform leveling block — 3-я задача уровня |
| 46-hotbed-leveling-confirm | Hot bed leveling block (заводской, не задача урока) |
| 47-kickstart-torture-not-for-lesson | Kickstart_TortureTest (не брать в урок) |

| 50-firmware-update | Firmware → Update |
| 51-function-menu | Function: Calibration / Filament Drying / Platform Calibration |
| 52-wifi-connected | Wi‑Fi подключён |
