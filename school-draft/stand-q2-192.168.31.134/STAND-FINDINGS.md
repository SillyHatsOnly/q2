# Стенд Q2 — съёмка по сети (16.12.2026)

**IP:** `192.168.31.134`  
**Доступ:** Moonraker HTTP `:80` и `:7125` (доверенные клиенты LAN, без пароля в запросах).  
**Веб-UI:** Fluidd на корне `http://192.168.31.134/`  
**Сырьё:** этот каталог (`config/`, `api/`).

Снято агентом по запросу автора курса. Это **авторский архив стенда**, не ученическая раздача паролей/SSH.

---

## Идентификация машины

| Поле | Значение |
|------|----------|
| Hostname | `linaro-alip` |
| machine_name | QIDI |
| ОС | Debian 11, kernel 5.10.160, aarch64, ~500 MB RAM |
| Сервисы | klipper, klipper-mcu, moonraker, crowsnest — active |
| Box | подключён (`enable_box=1`, MCU `mcu_box1`) |
| Polar Cooler | `enable_polar_cooler=1` в saved_variables |
| Кинематика | CoreXY · max_velocity 600 · max_accel 20000 |
| Объём осей (toolhead) | X −1…275 · Y −1…295 · Z −2…265 мм |

**Q2 vs Q2C:** на стенде есть **`[heater_generic chamber]`** (активный нагрев) → это **Q2 с камерой**, не Q2C.

---

## Прошивки / MCU

| MCU | Версия | Чип (из constants) |
|-----|--------|-------------------|
| `mcu` (плата) | **02.01.01.09** | stm32f407xx · serial USB `Klipper_QIDI_MAIN_V2_1.0.9_…` |
| `mcu THR` (голова) | **02.02.01.08** | stm32f103xe |
| `mcu mcu_box1` | **KLP_MCU_MKS_V2_1.1.3** | stm32f401xc |
| Moonraker API | 1.4.0 (`moonraker_version` в API = `?`) | |
| Klipper `software_version` в `/printer/info` | `?` (QIDI не отдаёт строку) | |

Путь конфига на машине: `/home/mks/printer_data/config/printer.cfg` (в info); Moonraker root config отдаёт те же файлы.

---

## Includes `printer.cfg`

```
[include MCU_ID.cfg]
[include timelapse.cfg]
[include klipper-macros-qd/*.cfg]   # gcode_macro.cfg + KAMP_Settings.cfg
[include box.cfg]
```

Каталог `config/KAMP/*.cfg` на диске **есть**, но **не подключён** include’ом из `printer.cfg`. Рабочий KAMP — внутри `klipper-macros-qd/KAMP_Settings.cfg` (адаптивный `BED_MESH_CALIBRATE` встроен в файл; отдельный `Adaptive_Meshing.cfg` в этом include **закомментирован**, логика при этом в самом `KAMP_Settings.cfg` есть).

---

## Mesh / кривизна стола

**Штатные параметры `[bed_mesh]`:**

- `mesh_min: 10,10` · `mesh_max: 260,260`
- `probe_count: 6,6`
- `algorithm: lagrange` · `mesh_pps: 2,2` · `speed: 100` · `horizontal_move_z: 5`

**Профили в SAVE_CONFIG / runtime:**

| Профиль | Сетка | Диапазон XY | Z min…max | Размах |
|---------|-------|-------------|-----------|--------|
| **default** | 6×6 | 10–260 × 10–260 | −0.119 … +0.216 мм | **0.335 мм** |
| **kamp** | 6×6 | ~27.4–255.6 × 10–260 | −0.115 … +0.236 мм | **0.351 мм** |

`saved_variables.profile_name = 'kamp'` — последний/предпочтительный профиль для печати — **адаптивный**.

CSV матриц: `api/mesh_default.csv`, `api/mesh_kamp.csv`.

**Зонд:** не BLTouch. Секция **`[probe_air]`** на THR (c_sensor, `z_offset: -0.07` в cfg). Homing Z: `endstop_pin: probe:z_virtual_endstop`.

**Где смотреть ученику:** Fluidd → Bed Mesh (карта в API есть). Имена пунктов **тачскрина** этим съёмом не закрыты — нужен кадр с экрана принтера.

**Правило для L5:** карту читать; числа/`[bed_mesh]`/Save&Restart — преподаватель. Адаптивная сетка (KAMP) на этом стенде **есть в прошивочном пакете QIDI**, но это макрос/конфиг, не «кнопка зоны нагрева».

---

## Камера (нагрев полости)

| Факт | Деталь |
|------|--------|
| Нагреватель | `[heater_generic chamber]` · max_temp **70** · PID задан |
| Макрос | **`M141`** → `SET_HEATER_TEMPERATURE HEATER=chamber`, цель **ограничена 65 °C** |
| Датчик защиты | `Chamber_Thermal_Protection_Sensor` |
| Вентиляторы камеры | `fan_generic chamber_circulation_fan` · `controller_fan chamber_fan` |
| Сейчас (съёмка) | chamber ~18 °C, target 0 |

**«Прогреть участок стола»** в конфиге **нет**. Есть прогрев **всей камеры** (`M141` / heater chamber) и отдельно mesh/KAMP.

UI тачскрина нагрева камеры — **ещё снять кадром**; с веба: Fluidd видит `heater_generic chamber`.

---

## Input Shaper / PA / PID

| Параметр | Значение на стенде |
|----------|-------------------|
| IS X | **ei @ 45.2 Hz** |
| IS Y | **mzv @ 50.6 Hz** |
| Resonance tester | `lis2dw` · точка 135,135,10 · 5…133 Hz |
| Макросы | `SHAPER_CALIBRATE`, `AUTOTUNE_SHAPERS` |
| Pressure Advance | **0.032** (extruder runtime) |
| Bed PID | Kp 71.231 / Ki 1.218 / Kd 1041.758 |
| Chamber PID | Kp 63.418 / Ki 1.342 / Kd 749.125 |

IS **штатно откалиброван и сохранён** в SAVE_CONFIG — для L5: «зачем» + что после обновления прошивки гоняют снова; не тюнинг учеником.

---

## Вентиляторы (словарь для вечеров А/Б)

| Имя в cfg | Роль |
|-----------|------|
| `heater_fan hotend_fan` | охлаждение радиатора хотэнда (от 50 °C) |
| `fan_generic cooling_fan` | обдув модели (part cooling) |
| `fan_generic auxiliary_cooling_fan` | доп. обдув |
| `fan_generic chamber_circulation_fan` | циркуляция камеры |
| `controller_fan chamber_fan` | вентилятор зоны камеры/платы |
| `controller_fan board_fan` | плата |

Имя белого «поплывшего» канала в cfg **не подписано** — нужен фотокадр головы.

---

## Box / слоты (контекст L4, не пересказывать в L5)

- 4 слота активны (0–3), цвета/материалы в `saved_variables` (QFG90 и т.д.).
- `box.cfg` + MCU box.
- Макросы резки: `CUT_FILAMENT_1` и др.

**Зона исключения 11×16 мм** в конфигах **не найдена** текстом — в ученический текст **не ставить**, пока не подтвердите на столе/wiki кадром.

---

## Бэкап / откат (процедура для плана — закрыто с сети)

**Что сохранять:** как минимум  
`printer.cfg`, `saved_variables.cfg`, `box.cfg`, `MCU_ID.cfg`, `klipper-macros-qd/*.cfg`, при изменениях — `moonraker.conf`.  
Каталог `KAMP/` на диске — держать в архиве на случай ручных экспериментов.

**Как скачать (проверено):**  
`GET http://192.168.31.134/server/files/config/<path>`  
или Fluidd → Configuration → Download.  
Имя архива: `q2-backup-YYYYMMDD-HHMM/` + этот набор.

**Откат (не прогоняли деструктивно):**  
1) залить файлы через Fluidd Upload / `POST /server/files/upload?root=config`  
2) преподаватель: **Save & Restart** / `FIRMWARE_RESTART`  
3) прогнать ABL + Input Shaping при необходимости  
Ученик: факт бэкапа в журнале; живой Upload/Restart — преподаватель.

SSH в курс не входит; root по сети не использовался.

---

## Ускорение старта — что реально на стенде

| Идея | Статус на этом Q2 |
|------|-------------------|
| Кнопка «прогреть только зону стола» | **Нет** |
| KAMP / адаптивный mesh под объект | **Да** (макрос `BED_MESH_CALIBRATE` + профиль `kamp`) — кругозор / демо преп., не правка учеником |
| Правка `mesh_min/max` / probe_count в cfg | Да, через Fluidd+Save&Restart — **только преп.** |
| `M141` прогрев камеры | Да, штатный макрос |
| Отключение ABL с тачскрина/слайсера | **Не проверено с сети** — кадр экрана / Studio |

Формулировка для Г: идея «мерить меньше» = KAMP на этом стенде; «прогреть кусок стола» — нет; практика кнопки — только со скрина тачскрина, если найдёте.

---

## Веб-камера

Fluidd webcam `Qidi` · MJPEG `/webcam/?action=stream` · снимок сохранён: `api/webcam_snapshot.jpg` (640×480).

---

## Макросы

95 объектов `gcode_macro *` в runtime. Список: `api/macros_list.txt`.  
Ключевые для курса: `M141`, `BED_MESH_CALIBRATE` (KAMP), `SHAPER_CALIBRATE`, `PRINT_START`/`PRINT_END`, `CUT_FILAMENT_1`, `LED_ON`/`OFF`, `save_zoffset`/`set_zoffset`.

---

## Что сеть не закрыла (осталось руками/кадром)

1. Подписи меню **тачскрина**: нагрев камеры, Bed Leveling on/off при старте файла, Input Shaping пункт.  
2. Фото **поплывшего канала** / точное бытовое имя детали на ревизии головы.  
3. Печать/посадка запасного канала (материал называет преп.).  
4. Зона резака 11×16 — подтвердить или вычеркнуть.  
5. Поведение **после** обновления прошивки (сброс cfg) — не тестировали.  
6. Восстановление бэкапа end-to-end — описано, не прогоняли (чтобы не трогать живую машину без нужды).

---

## Закрытие чеклиста L5 (сетевая часть)

| Пункт плана | Статус |
|-------------|--------|
| Q2 или Q2C | **Q2** (есть chamber heater) |
| Карта стола без root | **Да** — Fluidd / Moonraker `bed_mesh` |
| UI нагрева камеры | Веб: да (`heater_generic chamber`, `M141`). Тачскрин: кадр |
| Input shaper | **Да** — сохранён ei/mzv; макрос калибровки есть |
| Путь бэкапа | **Да** — download config из Fluidd/API; откат = upload + restart преп. |
| Ускорение старта | KAMP да; «зона нагрева» нет; ABL-off UI — кадр |
| Канал обдув | Имя/кадр — не с сети |
| Зона 11×16 | **Не подтверждена** в cfg |
| Фильтр воздуха | Не видно в cfg как отдельная секция |
| ABL+IS после обновления | Логика курса остаётся; на стенде IS уже в SAVE_CONFIG |
