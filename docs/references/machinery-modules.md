# Машинерия PSS13

В дереве типов paradise.dme найдено 1613 путей /obj/machinery, включая базовые типы, служебные объекты и варианты для карт. Дополнительно приведены 25 вариантов настенного интеркома из /obj/item/radio/intercom. Это перечень типов, количество экземпляров на карте зависит от станции.

## С модульными компонентами

Набор №1 включает регулятор напряжения, блок памяти, шину данных и предохранитель. Для SMES общее количество регуляторов и предохранителей увеличено до трёх каждого вида. Все остальные детали ставятся по одной.

У консолей светодиод отвечает за подсветку клавиатуры. При его отсутствии клавиатура остаётся видимой. Для зарядного порта мехов экран и светодиод зарезервированы под индикацию. Внутренний контроллер интеркома указан отдельно от вариантов самого радио.

### Настройки на карте

Разместите `/obj/effect/mapping_helpers/machinery_modules` на клетке устройства. Чтобы ограничить действие одним типом, задайте `target_type`, например `/obj/machinery/autolathe`. Без фильтра хелпер настроит все подходящие устройства на клетке, включая интеркомы.

В `voltage` укажите целое число от 0 до 240. Для переключателей используйте 1 для включения и 0 для отключения. Пустое поле оставляет прежнее значение.

| Переменная | Компонент |
|---|---|
| `data_bus_enabled` | Шина данных |
| `fuse_enabled` | Предохранитель |
| `motor_enabled` | Мотор |
| `screen_enabled` | Экран |
| `led_enabled` | Светодиод |
| `speaker_enabled` | Динамик |
| `pressure_sensor_enabled` | Датчик давления |
| `gas_sensor_enabled` | Датчик газа |
| `temperature_sensor_enabled` | Датчик температуры |

После загрузки карты хелпер запишет настройки установленных деталей в блок памяти и удалится. Если блока нет, настройки получат сами детали. Шина данных всегда хранит собственную настройку локально. При отключённой шине записи блока памяти начнут действовать после её включения.

### Настройка регулятора

При сборке выставьте 24 В на каждом регуляторе. Если шина данных и блок памяти работают, запись напряжения в блоке памяти имеет приоритет над прошивкой детали.

| Напряжение | Работа машинерии |
|---|---|
| Ниже 20 В | Недостаточно питания |
| 20–23 В | Скорость от 80 до 95% с шагом 5 процентных пунктов на вольт |
| 24 В | Полная скорость |
| 25–28 В | Полная скорость. Риск повреждения случайного модуля от 0,1 до 0,4% в минуту |
| Выше 28 В | Работа останавливается. При наличии питания срабатывает защита от перенапряжения |

У SMES скорость зависит от самого низкого напряжения на трёх линиях, а риск повреждения — от самого высокого.

### `/obj/machinery/abductor` · 1

| Название | Путь DM | Комплектация |
|---|---|---|
| Abductor console | `/obj/machinery/abductor/console` | №1 + экран, светодиод |

### `/obj/machinery/alarm` · 46

| Название | Путь DM | Комплектация |
|---|---|---|
| air alarm | `/obj/machinery/alarm` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/all_access` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/all_access/directional` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/all_access/directional/east` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/all_access/directional/north` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/all_access/directional/south` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/all_access/directional/west` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/directional` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/directional/east` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/directional/north` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/directional/south` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/directional/west` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/disabled` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/engine` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/engine/directional` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/engine/directional/east` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/engine/directional/north` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/engine/directional/south` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/engine/directional/west` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/kitchen_cold_room` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/monitor` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/monitor/directional` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/monitor/directional/east` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/monitor/directional/north` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/monitor/directional/south` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/monitor/directional/west` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/monitor/server` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/ruin` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/ruin/directional` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/ruin/directional/east` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/ruin/directional/north` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/ruin/directional/south` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/ruin/directional/west` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/server` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/server/directional` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/server/directional/east` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/server/directional/north` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/server/directional/south` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/server/directional/west` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/syndicate` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/syndicate/directional` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/syndicate/directional/east` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/syndicate/directional/north` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/syndicate/directional/south` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/syndicate/directional/west` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |
| air alarm | `/obj/machinery/alarm/vox` | №1 + экран, светодиод, датчик давления, датчик газа, датчик температуры |

### `/obj/machinery/autolathe` · 6

| Название | Путь DM | Комплектация |
|---|---|---|
| autolathe | `/obj/machinery/autolathe` | №1 + мотор, экран, светодиод |
| autolathe | `/obj/machinery/autolathe/loaded` | №1 + мотор, экран, светодиод |
| autolathe | `/obj/machinery/autolathe/loaded/upgraded` | №1 + мотор, экран, светодиод |
| autolathe | `/obj/machinery/autolathe/loaded/upgraded/gamma` | №1 + мотор, экран, светодиод |
| syndicate autolathe | `/obj/machinery/autolathe/syndicate` | №1 + мотор, экран, светодиод |
| recharger | `/obj/machinery/autolathe/trapped` | №1 + мотор, экран, светодиод |

### `/obj/machinery/bodyscanner` · 2

| Название | Путь DM | Комплектация |
|---|---|---|
| body scanner | `/obj/machinery/bodyscanner` | №1 + мотор, экран, светодиод |
| body scanner | `/obj/machinery/bodyscanner/upgraded` | №1 + мотор, экран, светодиод |

### `/obj/machinery/chem_dispenser` · 7

| Название | Путь DM | Комплектация |
|---|---|---|
| chem dispenser | `/obj/machinery/chem_dispenser` | №1 + мотор, экран, светодиод, датчик температуры |
| booze dispenser | `/obj/machinery/chem_dispenser/beer` | №1 + мотор, экран, светодиод, датчик температуры |
| booze dispenser | `/obj/machinery/chem_dispenser/beer/upgraded` | №1 + мотор, экран, светодиод, датчик температуры |
| botanical chemical dispenser | `/obj/machinery/chem_dispenser/mutagensaltpeter` | №1 + мотор, экран, светодиод, датчик температуры |
| soda fountain | `/obj/machinery/chem_dispenser/soda` | №1 + мотор, экран, светодиод, датчик температуры |
| soda fountain | `/obj/machinery/chem_dispenser/soda/upgraded` | №1 + мотор, экран, светодиод, датчик температуры |
| chem dispenser | `/obj/machinery/chem_dispenser/upgraded` | №1 + мотор, экран, светодиод, датчик температуры |

### `/obj/machinery/chem_heater` · 1

| Название | Путь DM | Комплектация |
|---|---|---|
| chemical heater | `/obj/machinery/chem_heater` | №1 + мотор, экран, светодиод, датчик температуры |

### `/obj/machinery/chem_master` · 2

| Название | Путь DM | Комплектация |
|---|---|---|
| ChemMaster 3000 | `/obj/machinery/chem_master` | №1 + мотор, экран, светодиод |
| CondiMaster 3000 | `/obj/machinery/chem_master/condimaster` | №1 + мотор, экран, светодиод |

### `/obj/machinery/computer` · 160

| Название | Путь DM | Комплектация |
|---|---|---|
| computer | `/obj/machinery/computer` | №1 + экран, светодиод |
| Accounts Uplink Terminal | `/obj/machinery/computer/account_database` | №1 + экран, светодиод |
| AI Resource Control Console | `/obj/machinery/computer/ai_resource` | №1 + экран, светодиод |
| AI system integrity restorer | `/obj/machinery/computer/aifixer` | №1 + экран, светодиод |
| Консоль аплоуда ИИ | `/obj/machinery/computer/aiupload` | №1 + экран, светодиод |
| internal ai upload | `/obj/machinery/computer/aiupload/dvorak` | №1 + экран, светодиод |
| random arcade | `/obj/machinery/computer/arcade` | №1 + экран, светодиод |
| arcade machine | `/obj/machinery/computer/arcade/battle` | №1 + экран, светодиод |
| NT Magistrate Simulator | `/obj/machinery/computer/arcade/lawyer` | №1 + экран, светодиод |
| The Orion Trail | `/obj/machinery/computer/arcade/orion_trail` | №1 + экран, светодиод |
| NT Recruiter Simulator | `/obj/machinery/computer/arcade/recruiter` | №1 + экран, светодиод |
| area air control | `/obj/machinery/computer/area_atmos` | №1 + экран, светодиод |
| area air control | `/obj/machinery/computer/area_atmos/area` | №1 + экран, светодиод |
| atmospheric alert computer | `/obj/machinery/computer/atmos_alert` | №1 + экран, светодиод |
| central atmospherics computer | `/obj/machinery/computer/atmoscontrol` | №1 + экран, светодиод |
| Консоль аплоуда киборгов | `/obj/machinery/computer/borgupload` | №1 + экран, светодиод |
| cell management computer | `/obj/machinery/computer/brigcells` | №1 + экран, светодиод |
| Bluespace Artillery Control | `/obj/machinery/computer/bsa_control` | №1 + экран, светодиод |
| Bluespace Artillery Control | `/obj/machinery/computer/bsa_control/admin` | №1 + экран, светодиод |
| advanced camera console | `/obj/machinery/computer/camera_advanced` | №1 + экран, светодиод |
| Station Observation Console | `/obj/machinery/computer/camera_advanced/abductor` | №1 + экран, светодиод |
| navigation computer | `/obj/machinery/computer/camera_advanced/shuttle_docker` | №1 + экран, светодиод |
| Admin shuttle navigation computer | `/obj/machinery/computer/camera_advanced/shuttle_docker/admin` | №1 + экран, светодиод |
| skipjack navigation computer | `/obj/machinery/computer/camera_advanced/shuttle_docker/admin/vox` | №1 + экран, светодиод |
| specops navigation computer | `/obj/machinery/computer/camera_advanced/shuttle_docker/ert` | №1 + экран, светодиод |
| syndicate shuttle navigation computer | `/obj/machinery/computer/camera_advanced/shuttle_docker/syndicate` | №1 + экран, светодиод |
| SIT shuttle navigation computer | `/obj/machinery/computer/camera_advanced/shuttle_docker/syndicate/sit` | №1 + экран, светодиод |
| SST shuttle navigation computer | `/obj/machinery/computer/camera_advanced/shuttle_docker/syndicate/sst` | №1 + экран, светодиод |
| Scavenger navigation computer | `/obj/machinery/computer/camera_advanced/shuttle_docker/vox` | №1 + экран, светодиод |
| slime management console | `/obj/machinery/computer/camera_advanced/xenobio` | №1 + экран, светодиод |
| identification computer | `/obj/machinery/computer/card` | №1 + экран, светодиод |
| CentComm identification computer | `/obj/machinery/computer/card/centcom` | №1 + экран, светодиод |
| department management console | `/obj/machinery/computer/card/minor` | №1 + экран, светодиод |
| engineering management console | `/obj/machinery/computer/card/minor/ce` | №1 + экран, светодиод |
| medical management console | `/obj/machinery/computer/card/minor/cmo` | №1 + экран, светодиод |
| security management console | `/obj/machinery/computer/card/minor/hos` | №1 + экран, светодиод |
| supply management console | `/obj/machinery/computer/card/minor/qm` | №1 + экран, светодиод |
| science management console | `/obj/machinery/computer/card/minor/rd` | №1 + экран, светодиод |
| cloning console | `/obj/machinery/computer/cloning` | №1 + экран, светодиод |
| communications console | `/obj/machinery/computer/communications` | №1 + экран, светодиод |
| crew monitoring computer | `/obj/machinery/computer/crew` | №1 + экран, светодиод |
| advanced crew monitoring computer | `/obj/machinery/computer/crew/advanced` | №1 + экран, светодиод |
| cryogenic oversight console | `/obj/machinery/computer/cryopod` | №1 + экран, светодиод |
| robotic storage console | `/obj/machinery/computer/cryopod/robot` | №1 + экран, светодиод |
| maintenance drone control console | `/obj/machinery/computer/drone_control` | №1 + экран, светодиод |
| emergency shuttle console | `/obj/machinery/computer/emergency_shuttle` | №1 + экран, светодиод |
| NGCR monitoring console | `/obj/machinery/computer/fission_monitor` | №1 + экран, светодиод |
| air sensor monitor | `/obj/machinery/computer/general_air_control` | №1 + экран, светодиод |
| large tank control | `/obj/machinery/computer/general_air_control/large_tank_control` | №1 + экран, светодиод |
| Atmospheric graph monitoring console | `/obj/machinery/computer/general_air_control/pt_monitor` | №1 + экран, светодиод |
| guest pass terminal | `/obj/machinery/computer/guestpass` | №1 + экран, светодиод |
| HoP guest pass terminal | `/obj/machinery/computer/guestpass/hop` | №1 + экран, светодиод |
| holodeck control computer | `/obj/machinery/computer/holodeck_control` | №1 + экран, светодиод |
| ID Upgrade Machine | `/obj/machinery/computer/id_upgrader` | №1 + экран, светодиод |
| Library Computer | `/obj/machinery/computer/library` | №1 + экран, светодиод |
| Library Computer | `/obj/machinery/computer/library/syndie` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/drakehound_mine` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/gas_station_notice` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/moonoutpost19` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/moonoutpost19/lobby` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/moonoutpost19/log1` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/moonoutpost19/log2` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/moonoutpost19/rdnote` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/oldstation` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/oldstation/crew_awakening_report` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/oldstation/damage_report` | №1 + экран, светодиод |
| Crew Reawakening Report | `/obj/machinery/computer/loreconsole/oldstation/report` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/skullakin_mine` | №1 + экран, светодиод |
| Tikka's Computer | `/obj/machinery/computer/loreconsole/skullakin_mine/hidden_survivor` | №1 + экран, светодиод |
| Mission Control | `/obj/machinery/computer/loreconsole/skullakin_mine/mission_control` | №1 + экран, светодиод |
| Sensor Monitoring Station | `/obj/machinery/computer/loreconsole/skullakin_mine/monitoring_station` | №1 + экран, светодиод |
| Overseer's Console | `/obj/machinery/computer/loreconsole/skullakin_mine/overseer_console` | №1 + экран, светодиод |
| Security Checkpoint Console | `/obj/machinery/computer/loreconsole/skullakin_mine/security_checkpoint` | №1 + экран, светодиод |
| computer | `/obj/machinery/computer/loreconsole/whiteship` | №1 + экран, светодиод |
| mech bay power control console | `/obj/machinery/computer/mech_bay_power_console` | №1 + экран, светодиод |
| exosuit control console | `/obj/machinery/computer/mecha` | №1 + экран, светодиод |
| medical records console | `/obj/machinery/computer/med_data` | №1 + экран, светодиод |
| medical laptop | `/obj/machinery/computer/med_data/laptop` | №1 + экран, светодиод |
| message monitoring console | `/obj/machinery/computer/message_monitor` | №1 + экран, светодиод |
| power monitoring console | `/obj/machinery/computer/monitor` | №1 + экран, светодиод |
| outdated power monitoring console | `/obj/machinery/computer/monitor/secret` | №1 + экран, светодиод |
| derelict computer | `/obj/machinery/computer/nonfunctional` | №1 + экран, светодиод |
| operating computer | `/obj/machinery/computer/operating` | №1 + экран, светодиод |
| brass operating computer | `/obj/machinery/computer/operating/clockwork` | №1 + экран, светодиод |
| labor camp points manager | `/obj/machinery/computer/prisoner` | №1 + экран, светодиод |
| R&D console | `/obj/machinery/computer/rdconsole` | №1 + экран, светодиод |
| core R&D console | `/obj/machinery/computer/rdconsole/core` | №1 + экран, светодиод |
| public R&D console | `/obj/machinery/computer/rdconsole/public` | №1 + экран, светодиод |
| R&D backup console | `/obj/machinery/computer/rnd_backup` | №1 + экран, светодиод |
| R&D backup console | `/obj/machinery/computer/rnd_backup/station` | №1 + экран, светодиод |
| RnD network manager | `/obj/machinery/computer/rnd_network_controller` | №1 + экран, светодиод |
| RnD network manager | `/obj/machinery/computer/rnd_network_controller/golems` | №1 + экран, светодиод |
| RnD network manager | `/obj/machinery/computer/rnd_network_controller/station` | №1 + экран, светодиод |
| robotics control console | `/obj/machinery/computer/robotics` | №1 + экран, светодиод |
| Satellite control | `/obj/machinery/computer/sat_control` | №1 + экран, светодиод |
| DNA Modifier access console | `/obj/machinery/computer/scan_consolenew` | №1 + экран, светодиод |
| security records | `/obj/machinery/computer/secure_data` | №1 + экран, светодиод |
| security laptop | `/obj/machinery/computer/secure_data/laptop` | №1 + экран, светодиод |
| security camera console | `/obj/machinery/computer/security` | №1 + экран, светодиод |
| invasive camera utility | `/obj/machinery/computer/security/camera_bug` | №1 + экран, светодиод |
| engineering camera monitor | `/obj/machinery/computer/security/engineering` | №1 + экран, светодиод |
| outpost camera monitor | `/obj/machinery/computer/security/mining` | №1 + экран, светодиод |
| telescreen | `/obj/machinery/computer/security/telescreen` | №1 + экран, светодиод |
| chief engineer's monitor | `/obj/machinery/computer/security/telescreen/ce` | №1 + экран, светодиод |
| engine monitor | `/obj/machinery/computer/security/telescreen/engine` | №1 + экран, светодиод |
| entertainment monitor | `/obj/machinery/computer/security/telescreen/entertainment` | №1 + экран, светодиод |
| entertainment monitor | `/obj/machinery/computer/security/telescreen/entertainment/directional` | №1 + экран, светодиод |
| entertainment monitor | `/obj/machinery/computer/security/telescreen/entertainment/directional/east` | №1 + экран, светодиод |
| entertainment monitor | `/obj/machinery/computer/security/telescreen/entertainment/directional/north` | №1 + экран, светодиод |
| entertainment monitor | `/obj/machinery/computer/security/telescreen/entertainment/directional/south` | №1 + экран, светодиод |
| entertainment monitor | `/obj/machinery/computer/security/telescreen/entertainment/directional/west` | №1 + экран, светодиод |
| television | `/obj/machinery/computer/security/telescreen/entertainment/television` | №1 + экран, светодиод |
| interrogation monitor | `/obj/machinery/computer/security/telescreen/interrogation` | №1 + экран, светодиод |
| minisat monitor | `/obj/machinery/computer/security/telescreen/minisat` | №1 + экран, светодиод |
| prison monitor | `/obj/machinery/computer/security/telescreen/prison` | №1 + экран, светодиод |
| research director monitor | `/obj/machinery/computer/security/telescreen/rd` | №1 + экран, светодиод |
| research monitor | `/obj/machinery/computer/security/telescreen/research` | №1 + экран, светодиод |
| turbine vent monitor | `/obj/machinery/computer/security/telescreen/turbine` | №1 + экран, светодиод |
| ai upload monitor | `/obj/machinery/computer/security/telescreen/upload` | №1 + экран, светодиод |
| vault monitor | `/obj/machinery/computer/security/telescreen/vault` | №1 + экран, светодиод |
| security camera monitor | `/obj/machinery/computer/security/wooden_tv` | №1 + экран, светодиод |
| Shuttle Console | `/obj/machinery/computer/shuttle` | №1 + экран, светодиод |
| admin shuttle console | `/obj/machinery/computer/shuttle/admin` | №1 + экран, светодиод |
| vox skipjack console | `/obj/machinery/computer/shuttle/admin/vox` | №1 + экран, светодиод |
| specops shuttle console | `/obj/machinery/computer/shuttle/ert` | №1 + экран, светодиод |
| transport ferry console | `/obj/machinery/computer/shuttle/ferry` | №1 + экран, светодиод |
| ferry console | `/obj/machinery/computer/shuttle/ferry/request` | №1 + экран, светодиод |
| Golem Ship Console | `/obj/machinery/computer/shuttle/golem_ship` | №1 + экран, светодиод |
| golem ship recall terminal | `/obj/machinery/computer/shuttle/golem_ship/recall` | №1 + экран, светодиод |
| labor shuttle console | `/obj/machinery/computer/shuttle/labor` | №1 + экран, светодиод |
| prisoner shuttle console | `/obj/machinery/computer/shuttle/labor/one_way` | №1 + экран, светодиод |
| Mining Shuttle Console | `/obj/machinery/computer/shuttle/mining` | №1 + экран, светодиод |
| nanotrasen shuttle terminal | `/obj/machinery/computer/shuttle/nanotrasen` | №1 + экран, светодиод |
| nanotrasen assault pod control | `/obj/machinery/computer/shuttle/nanotrasen/drop_pod` | №1 + экран, светодиод |
| nanotrasen shuttle recall terminal | `/obj/machinery/computer/shuttle/nanotrasen/recall` | №1 + экран, светодиод |
| Syndicate Infiltration Team Shuttle Console | `/obj/machinery/computer/shuttle/sit` | №1 + экран, светодиод |
| Syndicate Strike Team Shuttle Console | `/obj/machinery/computer/shuttle/sst` | №1 + экран, светодиод |
| syndicate shuttle terminal | `/obj/machinery/computer/shuttle/syndicate` | №1 + экран, светодиод |
| syndicate assault pod control | `/obj/machinery/computer/shuttle/syndicate/drop_pod` | №1 + экран, светодиод |
| syndicate shuttle recall terminal | `/obj/machinery/computer/shuttle/syndicate/recall` | №1 + экран, светодиод |
| Freighter Console | `/obj/machinery/computer/shuttle/trade` | №1 + экран, светодиод |
| Freighter Console | `/obj/machinery/computer/shuttle/trade/sol` | №1 + экран, светодиод |
| Scavenger console | `/obj/machinery/computer/shuttle/vox` | №1 + экран, светодиод |
| Navigation console | `/obj/machinery/computer/shuttle/white_ship` | №1 + экран, светодиод |
| singularity monitoring console | `/obj/machinery/computer/singulo_monitor` | №1 + экран, светодиод |
| supermatter monitoring console | `/obj/machinery/computer/sm_monitor` | №1 + экран, светодиод |
| station alert console | `/obj/machinery/computer/station_alert` | №1 + экран, светодиод |
| Supply Shuttle Console | `/obj/machinery/computer/supplycomp` | №1 + экран, светодиод |
| Supply Ordering Console | `/obj/machinery/computer/supplycomp/public` | №1 + экран, светодиод |
| depot computer | `/obj/machinery/computer/syndicate_depot` | №1 + экран, светодиод |
| syndicate ai terminal | `/obj/machinery/computer/syndicate_depot/aiterminal` | №1 + экран, светодиод |
| depot door control computer | `/obj/machinery/computer/syndicate_depot/doors` | №1 + экран, светодиод |
| reactor control computer | `/obj/machinery/computer/syndicate_depot/selfdestruct` | №1 + экран, светодиод |
| shield control computer | `/obj/machinery/computer/syndicate_depot/shieldcontrol` | №1 + экран, светодиод |
| syndicate communications computer | `/obj/machinery/computer/syndicate_depot/syndiecomms` | №1 + экран, светодиод |
| syndicate teleporter console | `/obj/machinery/computer/syndicate_depot/teleporter` | №1 + экран, светодиод |
| teleporter control console | `/obj/machinery/computer/teleporter` | №1 + экран, светодиод |
| telepad control console | `/obj/machinery/computer/telescience` | №1 + экран, светодиод |
| gas turbine control computer | `/obj/machinery/computer/turbine_computer` | №1 + экран, светодиод |

### `/obj/machinery/door` · 198

| Название | Путь DM | Комплектация |
|---|---|---|
| airlock | `/obj/machinery/door/airlock` | №1 + мотор, светодиод, динамик |
| alien airlock | `/obj/machinery/door/airlock/abductor` | №1 + мотор, светодиод, динамик |
| alien airlock | `/obj/machinery/door/airlock/abductor/manual_rotation` | №1 + мотор, светодиод, динамик |
| alien airlock | `/obj/machinery/door/airlock/abductor/secure` | №1 + мотор, светодиод, динамик |
| alien airlock | `/obj/machinery/door/airlock/abductor/secure/manual_rotation` | №1 + мотор, светодиод, динамик |
| atmospherics airlock | `/obj/machinery/door/airlock/atmos` | №1 + мотор, светодиод, динамик |
| atmospherics airlock | `/obj/machinery/door/airlock/atmos/glass` | №1 + мотор, светодиод, динамик |
| atmospherics airlock | `/obj/machinery/door/airlock/atmos/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| atmospherics airlock | `/obj/machinery/door/airlock/atmos/manual_rotation` | №1 + мотор, светодиод, динамик |
| bananium airlock | `/obj/machinery/door/airlock/bananium` | №1 + мотор, светодиод, динамик |
| bananium airlock | `/obj/machinery/door/airlock/bananium/glass` | №1 + мотор, светодиод, динамик |
| bananium airlock | `/obj/machinery/door/airlock/bananium/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| bananium airlock | `/obj/machinery/door/airlock/bananium/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/bathroom` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/bloody` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/centcom` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/centcom/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/centcom/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/centcom/manual_rotation` | №1 + мотор, светодиод, динамик |
| pinion airlock | `/obj/machinery/door/airlock/clockwork` | №1 + мотор, светодиод, динамик |
| pinion airlock | `/obj/machinery/door/airlock/clockwork/glass` | №1 + мотор, светодиод, динамик |
| pinion airlock | `/obj/machinery/door/airlock/clockwork/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| pinion airlock | `/obj/machinery/door/airlock/clockwork/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/cap` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/cap/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/ce` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/ce/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/cmo` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/cmo/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/hop` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/hop/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/hos` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/hos/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/qm` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/qm/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/rd` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/command/rd/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/corporate` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/corporate/glass` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/friendly` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/friendly/manual_rotation` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/glass` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/glass/friendly` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/glass/friendly/manual_rotation` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/manual_rotation` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/unruned` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/unruned/friendly` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/unruned/friendly/manual_rotation` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/unruned/glass` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/unruned/glass/friendly` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/unruned/glass/friendly/manual_rotation` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/unruned/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| cult airlock | `/obj/machinery/door/airlock/cult/unruned/manual_rotation` | №1 + мотор, светодиод, динамик |
| brittle cult airlock | `/obj/machinery/door/airlock/cult/weak` | №1 + мотор, светодиод, динамик |
| brittle cult airlock | `/obj/machinery/door/airlock/cult/weak/manual_rotation` | №1 + мотор, светодиод, динамик |
| diamond airlock | `/obj/machinery/door/airlock/diamond` | №1 + мотор, светодиод, динамик |
| diamond airlock | `/obj/machinery/door/airlock/diamond/glass` | №1 + мотор, светодиод, динамик |
| diamond airlock | `/obj/machinery/door/airlock/diamond/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| diamond airlock | `/obj/machinery/door/airlock/diamond/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/engineering` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/engineering/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/engineering/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/engineering/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/eva` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/eva/glass` | №1 + мотор, светодиод, динамик |
| external airlock | `/obj/machinery/door/airlock/external` | №1 + мотор, светодиод, динамик |
| external airlock | `/obj/machinery/door/airlock/external/glass` | №1 + мотор, светодиод, динамик |
| external airlock | `/obj/machinery/door/airlock/external/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| external airlock | `/obj/machinery/door/airlock/external/manual_rotation` | №1 + мотор, светодиод, динамик |
| external airlock | `/obj/machinery/door/airlock/external_no_weld` | №1 + мотор, светодиод, динамик |
| external airlock | `/obj/machinery/door/airlock/external_no_weld/manual_rotation` | №1 + мотор, светодиод, динамик |
| freezer airlock | `/obj/machinery/door/airlock/freezer` | №1 + мотор, светодиод, динамик |
| freezer airlock | `/obj/machinery/door/airlock/freezer/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| gold airlock | `/obj/machinery/door/airlock/gold` | №1 + мотор, светодиод, динамик |
| gold airlock | `/obj/machinery/door/airlock/gold/glass` | №1 + мотор, светодиод, динамик |
| gold airlock | `/obj/machinery/door/airlock/gold/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| gold airlock | `/obj/machinery/door/airlock/gold/manual_rotation` | №1 + мотор, светодиод, динамик |
| airtight hatch | `/obj/machinery/door/airlock/hatch` | №1 + мотор, светодиод, динамик |
| airtight hatch | `/obj/machinery/door/airlock/hatch/manual_rotation` | №1 + мотор, светодиод, динамик |
| syndicate hatch | `/obj/machinery/door/airlock/hatch/syndicate` | №1 + мотор, светодиод, динамик |
| Command Center | `/obj/machinery/door/airlock/hatch/syndicate/command` | №1 + мотор, светодиод, динамик |
| Command Center | `/obj/machinery/door/airlock/hatch/syndicate/command/manual_rotation` | №1 + мотор, светодиод, динамик |
| Command Center | `/obj/machinery/door/airlock/hatch/syndicate/command/trapped` | №1 + мотор, светодиод, динамик |
| Command Center | `/obj/machinery/door/airlock/hatch/syndicate/command/trapped/manual_rotation` | №1 + мотор, светодиод, динамик |
| syndicate hatch | `/obj/machinery/door/airlock/hatch/syndicate/manual_rotation` | №1 + мотор, светодиод, динамик |
| syndicate vault hatch | `/obj/machinery/door/airlock/hatch/syndicate/vault` | №1 + мотор, светодиод, динамик |
| syndicate vault hatch | `/obj/machinery/door/airlock/hatch/syndicate/vault/manual_rotation` | №1 + мотор, светодиод, динамик |
| high tech security airlock | `/obj/machinery/door/airlock/highsecurity` | №1 + мотор, светодиод, динамик |
| high tech security airlock | `/obj/machinery/door/airlock/highsecurity/manual_rotation` | №1 + мотор, светодиод, динамик |
| secure armory airlock | `/obj/machinery/door/airlock/highsecurity/red` | №1 + мотор, светодиод, динамик |
| secure armory airlock | `/obj/machinery/door/airlock/highsecurity/red/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/hydroponics` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/hydroponics/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/lawyer` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/lawyer/glass` | №1 + мотор, светодиод, динамик |
| maintenance access | `/obj/machinery/door/airlock/maintenance` | №1 + мотор, светодиод, динамик |
| external airlock access | `/obj/machinery/door/airlock/maintenance/external` | №1 + мотор, светодиод, динамик |
| external airlock access | `/obj/machinery/door/airlock/maintenance/external/glass` | №1 + мотор, светодиод, динамик |
| external airlock access | `/obj/machinery/door/airlock/maintenance/external/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| external airlock access | `/obj/machinery/door/airlock/maintenance/external/manual_rotation` | №1 + мотор, светодиод, динамик |
| maintenance access | `/obj/machinery/door/airlock/maintenance/glass` | №1 + мотор, светодиод, динамик |
| maintenance access | `/obj/machinery/door/airlock/maintenance/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| maintenance access | `/obj/machinery/door/airlock/maintenance/manual_rotation` | №1 + мотор, светодиод, динамик |
| maintenance hatch | `/obj/machinery/door/airlock/maintenance_hatch` | №1 + мотор, светодиод, динамик |
| maintenance hatch | `/obj/machinery/door/airlock/maintenance_hatch/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/medical` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/medical/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/medical/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/medical/manual_rotation` | №1 + мотор, светодиод, динамик |
| mining airlock | `/obj/machinery/door/airlock/mining` | №1 + мотор, светодиод, динамик |
| mining airlock | `/obj/machinery/door/airlock/mining/glass` | №1 + мотор, светодиод, динамик |
| mining airlock | `/obj/machinery/door/airlock/mining/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| mining airlock | `/obj/machinery/door/airlock/mining/manual_rotation` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/atmospheric` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/atmospheric/glass` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/command` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/command/glass` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/engineering` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/engineering/glass` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/glass` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/manual_rotation` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/medical` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/medical/glass` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/research` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/research/glass` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/security` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/security/glass` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/supply` | №1 + мотор, светодиод, динамик |
| large airlock | `/obj/machinery/door/airlock/multi_tile/supply/glass` | №1 + мотор, светодиод, динамик |
| plasma airlock | `/obj/machinery/door/airlock/plasma` | №1 + мотор, светодиод, динамик |
| plasma airlock | `/obj/machinery/door/airlock/plasma/glass` | №1 + мотор, светодиод, динамик |
| plasma airlock | `/obj/machinery/door/airlock/plasma/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| plasma airlock | `/obj/machinery/door/airlock/plasma/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/psych` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/psych/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/public` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/public/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/public/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/public/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/research` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/research/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/research/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/research/manual_rotation` | №1 + мотор, светодиод, динамик |
| sandstone airlock | `/obj/machinery/door/airlock/sandstone` | №1 + мотор, светодиод, динамик |
| sandstone airlock | `/obj/machinery/door/airlock/sandstone/glass` | №1 + мотор, светодиод, динамик |
| sandstone airlock | `/obj/machinery/door/airlock/sandstone/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| sandstone airlock | `/obj/machinery/door/airlock/sandstone/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/science` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/science/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/science/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/science/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/security` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/security/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/security/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/security/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/service` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/service/glass` | №1 + мотор, светодиод, динамик |
| silver airlock | `/obj/machinery/door/airlock/silver` | №1 + мотор, светодиод, динамик |
| silver airlock | `/obj/machinery/door/airlock/silver/glass` | №1 + мотор, светодиод, динамик |
| silver airlock | `/obj/machinery/door/airlock/silver/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| silver airlock | `/obj/machinery/door/airlock/silver/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/spawner` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/spawner/welded` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/survival_pod` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/survival_pod/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/survival_pod/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/survival_pod/manual_rotation` | №1 + мотор, светодиод, динамик |
| shuttle airlock | `/obj/machinery/door/airlock/titanium` | №1 + мотор, светодиод, динамик |
| shuttle airlock | `/obj/machinery/door/airlock/titanium/glass` | №1 + мотор, светодиод, динамик |
| shuttle airlock | `/obj/machinery/door/airlock/titanium/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| shuttle airlock | `/obj/machinery/door/airlock/titanium/manual_rotation` | №1 + мотор, светодиод, динамик |
| tranquillite airlock | `/obj/machinery/door/airlock/tranquillite` | №1 + мотор, светодиод, динамик |
| tranquillite airlock | `/obj/machinery/door/airlock/tranquillite/manual_rotation` | №1 + мотор, светодиод, динамик |
| uranium airlock | `/obj/machinery/door/airlock/uranium` | №1 + мотор, светодиод, динамик |
| uranium airlock | `/obj/machinery/door/airlock/uranium/glass` | №1 + мотор, светодиод, динамик |
| uranium airlock | `/obj/machinery/door/airlock/uranium/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| uranium airlock | `/obj/machinery/door/airlock/uranium/manual_rotation` | №1 + мотор, светодиод, динамик |
| vault door | `/obj/machinery/door/airlock/vault` | №1 + мотор, светодиод, динамик |
| vault door | `/obj/machinery/door/airlock/vault/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/virology` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/virology/glass` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/virology/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/virology/manual_rotation` | №1 + мотор, светодиод, динамик |
| airlock | `/obj/machinery/door/airlock/welded` | №1 + мотор, светодиод, динамик |
| wooden airlock | `/obj/machinery/door/airlock/wood` | №1 + мотор, светодиод, динамик |
| wooden airlock | `/obj/machinery/door/airlock/wood/glass` | №1 + мотор, светодиод, динамик |
| wooden airlock | `/obj/machinery/door/airlock/wood/glass/manual_rotation` | №1 + мотор, светодиод, динамик |
| wooden airlock | `/obj/machinery/door/airlock/wood/manual_rotation` | №1 + мотор, светодиод, динамик |

### `/obj/machinery/firealarm` · 18

| Название | Путь DM | Комплектация |
|---|---|---|
| fire alarm | `/obj/machinery/firealarm` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/directional` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/directional/east` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/directional/north` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/directional/south` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/directional/west` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/no_alarm` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/no_alarm/directional` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/no_alarm/directional/east` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/no_alarm/directional/north` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/no_alarm/directional/south` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/no_alarm/directional/west` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/syndicate` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/syndicate/directional` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/syndicate/directional/east` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/syndicate/directional/north` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/syndicate/directional/south` | №1 + светодиод, динамик |
| fire alarm | `/obj/machinery/firealarm/syndicate/directional/west` | №1 + светодиод, динамик |

### `/obj/machinery/intercom_controller` · 1

| Название | Путь DM | Комплектация |
|---|---|---|
| intercom | `/obj/machinery/intercom_controller` | №1 + экран, динамик |

### `/obj/machinery/magnetic_controller` · 1

| Название | Путь DM | Комплектация |
|---|---|---|
| Magnetic Control Console | `/obj/machinery/magnetic_controller` | №1 + экран, светодиод |

### `/obj/machinery/mech_bay_recharge_port` · 3

| Название | Путь DM | Комплектация |
|---|---|---|
| mech bay power port | `/obj/machinery/mech_bay_recharge_port` | №1 + экран, светодиод |
| mech bay power port | `/obj/machinery/mech_bay_recharge_port/upgraded` | №1 + экран, светодиод |
| mech bay power port | `/obj/machinery/mech_bay_recharge_port/upgraded/unsimulated` | №1 + экран, светодиод |

### `/obj/machinery/mecha_part_fabricator` · 4

| Название | Путь DM | Комплектация |
|---|---|---|
| exosuit fabricator | `/obj/machinery/mecha_part_fabricator` | №1 + мотор, экран, светодиод |
| exosuit fabricator | `/obj/machinery/mecha_part_fabricator/loaded` | №1 + мотор, экран, светодиод |
| exosuit fabricator | `/obj/machinery/mecha_part_fabricator/loaded/station` | №1 + мотор, экран, светодиод |
| exosuit fabricator | `/obj/machinery/mecha_part_fabricator/loaded/upgraded` | №1 + мотор, экран, светодиод |

### `/obj/machinery/mineral` · 4

| Название | Путь DM | Комплектация |
|---|---|---|
| points checking console | `/obj/machinery/mineral/labor_points_checker` | №1 + экран, светодиод |
| prisoner shuttle controller | `/obj/machinery/mineral/labor_prisoner_shuttle_console` | №1 + экран, светодиод |
| production machine console | `/obj/machinery/mineral/processing_unit_console` | №1 + экран, светодиод |
| stacking machine console | `/obj/machinery/mineral/stacking_unit_console` | №1 + экран, светодиод |

### `/obj/machinery/particle_accelerator` · 1

| Название | Путь DM | Комплектация |
|---|---|---|
| Particle Accelerator Control Console | `/obj/machinery/particle_accelerator/control_box` | №1 + экран, светодиод |

### `/obj/machinery/power` · 84

| Название | Путь DM | Комплектация |
|---|---|---|
| area power controller | `/obj/machinery/power/apc` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/critical` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/critical/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/critical/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/critical/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/critical/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/critical/directional/west` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/directional/west` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/important` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/important/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/important/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/important/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/important/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/important/directional/west` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/directional/west` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/empty_charge` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/empty_charge/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/empty_charge/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/empty_charge/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/empty_charge/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/off_station/empty_charge/directional/west` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/critical` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/critical/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/critical/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/critical/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/critical/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/critical/directional/west` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/directional/west` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/important` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/important/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/important/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/important/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/important/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/reinforced/important/directional/west` | №1 + экран, светодиод |
| Main branch, do not use | `/obj/machinery/power/apc/syndicate` | №1 + экран, светодиод |
| Main branch, do not use | `/obj/machinery/power/apc/syndicate/directional` | №1 + экран, светодиод |
| Main branch, do not use | `/obj/machinery/power/apc/syndicate/directional/east` | №1 + экран, светодиод |
| Main branch, do not use | `/obj/machinery/power/apc/syndicate/directional/north` | №1 + экран, светодиод |
| Main branch, do not use | `/obj/machinery/power/apc/syndicate/directional/south` | №1 + экран, светодиод |
| Main branch, do not use | `/obj/machinery/power/apc/syndicate/directional/west` | №1 + экран, светодиод |
| APC off | `/obj/machinery/power/apc/syndicate/off` | №1 + экран, светодиод |
| APC off | `/obj/machinery/power/apc/syndicate/off/directional` | №1 + экран, светодиод |
| APC off | `/obj/machinery/power/apc/syndicate/off/directional/east` | №1 + экран, светодиод |
| APC off | `/obj/machinery/power/apc/syndicate/off/directional/north` | №1 + экран, светодиод |
| APC off | `/obj/machinery/power/apc/syndicate/off/directional/south` | №1 + экран, светодиод |
| APC off | `/obj/machinery/power/apc/syndicate/off/directional/west` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/unbuilt` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/unbuilt/directional` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/unbuilt/directional/east` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/unbuilt/directional/north` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/unbuilt/directional/south` | №1 + экран, светодиод |
| area power controller | `/obj/machinery/power/apc/unbuilt/directional/west` | №1 + экран, светодиод |
| Worn out APC | `/obj/machinery/power/apc/worn_out` | №1 + экран, светодиод |
| Worn out APC | `/obj/machinery/power/apc/worn_out/directional` | №1 + экран, светодиод |
| Worn out APC | `/obj/machinery/power/apc/worn_out/directional/east` | №1 + экран, светодиод |
| Worn out APC | `/obj/machinery/power/apc/worn_out/directional/north` | №1 + экран, светодиод |
| Worn out APC | `/obj/machinery/power/apc/worn_out/directional/south` | №1 + экран, светодиод |
| Worn out APC | `/obj/machinery/power/apc/worn_out/directional/west` | №1 + экран, светодиод |
| P.A.C.M.A.N.-type Portable Generator | `/obj/machinery/power/port_gen/pacman` | №1 + экран, светодиод, датчик температуры |
| M.R.S.P.A.C.M.A.N.-type Portable Generator | `/obj/machinery/power/port_gen/pacman/mrs` | №1 + экран, светодиод, датчик температуры |
| M.R.S.P.A.C.M.A.N.-type Portable Generator | `/obj/machinery/power/port_gen/pacman/mrs/upgraded` | №1 + экран, светодиод, датчик температуры |
| S.U.P.E.R.P.A.C.M.A.N.-type Portable Generator | `/obj/machinery/power/port_gen/pacman/super` | №1 + экран, светодиод, датчик температуры |
| S.U.P.E.R.P.A.C.M.A.N.-type Portable Generator | `/obj/machinery/power/port_gen/pacman/super/upgraded` | №1 + экран, светодиод, датчик температуры |
| P.A.C.M.A.N.-type Portable Generator | `/obj/machinery/power/port_gen/pacman/upgraded` | №1 + экран, светодиод, датчик температуры |
| power storage unit | `/obj/machinery/power/smes` | №1 + экран, светодиод, по 3 регулятора и предохранителя всего |
| power storage unit | `/obj/machinery/power/smes/empty` | №1 + экран, светодиод, по 3 регулятора и предохранителя всего |
| power storage unit | `/obj/machinery/power/smes/engineering` | №1 + экран, светодиод, по 3 регулятора и предохранителя всего |
| magical power storage unit | `/obj/machinery/power/smes/magical` | №1 + экран, светодиод, по 3 регулятора и предохранителя всего |
| electrical transformer | `/obj/machinery/power/smes/transformer` | №1 + экран, светодиод, по 3 регулятора и предохранителя всего |
| power storage unit | `/obj/machinery/power/smes/upgraded` | №1 + экран, светодиод, по 3 регулятора и предохранителя всего |

### `/obj/machinery/r_n_d` · 8

| Название | Путь DM | Комплектация |
|---|---|---|
| Circuit Imprinter | `/obj/machinery/r_n_d/circuit_imprinter` | №1 + мотор, экран, светодиод |
| Circuit Imprinter | `/obj/machinery/r_n_d/circuit_imprinter/loaded` | №1 + мотор, экран, светодиод |
| Circuit Imprinter | `/obj/machinery/r_n_d/circuit_imprinter/loaded/upgraded` | №1 + мотор, экран, светодиод |
| Protolathe | `/obj/machinery/r_n_d/protolathe` | №1 + мотор, экран, светодиод |
| Protolathe | `/obj/machinery/r_n_d/protolathe/loaded` | №1 + мотор, экран, светодиод |
| Protolathe | `/obj/machinery/r_n_d/protolathe/loaded/upgraded` | №1 + мотор, экран, светодиод |
| Scientific Analyzer | `/obj/machinery/r_n_d/scientific_analyzer` | №1 + мотор, светодиод |
| Scientific Analyzer | `/obj/machinery/r_n_d/scientific_analyzer/upgraded` | №1 + мотор, светодиод |

### `/obj/machinery/reagentgrinder` · 3

| Название | Путь DM | Комплектация |
|---|---|---|
| All-In-One Grinder | `/obj/machinery/reagentgrinder` | №1 + мотор, экран |
| All-In-One Grinder | `/obj/machinery/reagentgrinder/empty` | №1 + мотор, экран |
| All-In-One Grinder | `/obj/machinery/reagentgrinder/upgraded` | №1 + мотор, экран |

### `/obj/machinery/recharge_station` · 2

| Название | Путь DM | Комплектация |
|---|---|---|
| cyborg recharging station | `/obj/machinery/recharge_station` | №1 + мотор, светодиод |
| cyborg recharging station | `/obj/machinery/recharge_station/upgraded` | №1 + мотор, светодиод |

### `/obj/machinery/requests_console` · 12

| Название | Путь DM | Комплектация |
|---|---|---|
| Requests Console | `/obj/machinery/requests_console` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/directional` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/directional/east` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/directional/north` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/directional/south` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/directional/west` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/smith` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/smith/directional` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/smith/directional/east` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/smith/directional/north` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/smith/directional/south` | №1 + экран, светодиод |
| Requests Console | `/obj/machinery/requests_console/smith/directional/west` | №1 + экран, светодиод |

### `/obj/machinery/sleeper` · 5

| Название | Путь DM | Комплектация |
|---|---|---|
| sleeper | `/obj/machinery/sleeper` | №1 + мотор, экран, светодиод |
| soothing sleeper | `/obj/machinery/sleeper/clockwork` | №1 + мотор, экран, светодиод |
| sleeper | `/obj/machinery/sleeper/survival_pod` | №1 + мотор, экран, светодиод |
| sleeper | `/obj/machinery/sleeper/syndie` | №1 + мотор, экран, светодиод |
| sleeper | `/obj/machinery/sleeper/upgraded` | №1 + мотор, экран, светодиод |

### `/obj/machinery/suit_storage_unit` · 47

| Название | Путь DM | Комплектация |
|---|---|---|
| suit storage unit | `/obj/machinery/suit_storage_unit` | №1 + мотор, экран |
| atmospherics suit storage unit | `/obj/machinery/suit_storage_unit/atmos` | №1 + мотор, экран |
| atmospherics suit storage unit | `/obj/machinery/suit_storage_unit/atmos/secure` | №1 + мотор, экран |
| blueshield's suit storage unit | `/obj/machinery/suit_storage_unit/blueshield` | №1 + мотор, экран |
| blueshield's suit storage unit | `/obj/machinery/suit_storage_unit/blueshield/secure` | №1 + мотор, экран |
| captain's suit storage unit | `/obj/machinery/suit_storage_unit/captain` | №1 + мотор, экран |
| captain's suit storage unit | `/obj/machinery/suit_storage_unit/captain/secure` | №1 + мотор, экран |
| clown suit storage unit | `/obj/machinery/suit_storage_unit/clown` | №1 + мотор, экран |
| clown suit storage unit | `/obj/machinery/suit_storage_unit/clown/secure` | №1 + мотор, экран |
| chief medical officer's suit storage unit | `/obj/machinery/suit_storage_unit/cmo` | №1 + мотор, экран |
| medical suit storage unit | `/obj/machinery/suit_storage_unit/cmo/sec_storage` | №1 + мотор, экран |
| medical suit storage unit | `/obj/machinery/suit_storage_unit/cmo/sec_storage/secure` | №1 + мотор, экран |
| chief medical officer's suit storage unit | `/obj/machinery/suit_storage_unit/cmo/secure` | №1 + мотор, экран |
| explorer modsuit storage unit | `/obj/machinery/suit_storage_unit/expedition` | №1 + мотор, экран |
| gamma shielded suit storage unit | `/obj/machinery/suit_storage_unit/gamma` | №1 + мотор, экран |
| gamma shielded suit storage unit | `/obj/machinery/suit_storage_unit/gamma/secure` | №1 + мотор, экран |
| gulag suit storage unit | `/obj/machinery/suit_storage_unit/gulag` | №1 + мотор, экран |
| HEV suit storage unit | `/obj/machinery/suit_storage_unit/hev_suit` | №1 + мотор, экран |
| industrial suit storage unit | `/obj/machinery/suit_storage_unit/industrial` | №1 + мотор, экран |
| chief engineer's suit storage unit | `/obj/machinery/suit_storage_unit/industrial/ce` | №1 + мотор, экран |
| chief engineer's suit storage unit | `/obj/machinery/suit_storage_unit/industrial/ce/secure` | №1 + мотор, экран |
| engineering suit storage unit | `/obj/machinery/suit_storage_unit/industrial/engine` | №1 + мотор, экран |
| engineering suit storage unit | `/obj/machinery/suit_storage_unit/industrial/engine/secure` | №1 + мотор, экран |
| mining suit storage unit | `/obj/machinery/suit_storage_unit/lavaland` | №1 + мотор, экран |
| mining suit storage unit | `/obj/machinery/suit_storage_unit/lavaland/ruin` | №1 + мотор, экран |
| mime suit storage unit | `/obj/machinery/suit_storage_unit/mime` | №1 + мотор, экран |
| mime suit storage unit | `/obj/machinery/suit_storage_unit/mime/secure` | №1 + мотор, экран |
| mining suit storage unit | `/obj/machinery/suit_storage_unit/mining` | №1 + мотор, экран |
| mining suit storage unit | `/obj/machinery/suit_storage_unit/mining/secure` | №1 + мотор, экран |
| quartermaster's suit storage unit | `/obj/machinery/suit_storage_unit/qm` | №1 + мотор, экран |
| quartermaster's suit storage unit | `/obj/machinery/suit_storage_unit/qm/secure` | №1 + мотор, экран |
| radiation suit storage unit | `/obj/machinery/suit_storage_unit/radsuit` | №1 + мотор, экран |
| research director's suit storage unit | `/obj/machinery/suit_storage_unit/rd` | №1 + мотор, экран |
| research director's suit storage unit | `/obj/machinery/suit_storage_unit/rd/secure` | №1 + мотор, экран |
| security suit storage unit | `/obj/machinery/suit_storage_unit/security` | №1 + мотор, экран |
| Head of Security's suit storage unit | `/obj/machinery/suit_storage_unit/security/hos` | №1 + мотор, экран |
| Head of Security's suit storage unit | `/obj/machinery/suit_storage_unit/security/hos/secure` | №1 + мотор, экран |
| security suit storage unit | `/obj/machinery/suit_storage_unit/security/secure` | №1 + мотор, экран |
| security suit storage unit | `/obj/machinery/suit_storage_unit/security/space` | №1 + мотор, экран |
| security suit storage unit | `/obj/machinery/suit_storage_unit/security/space/safeguard` | №1 + мотор, экран |
| suit storage unit | `/obj/machinery/suit_storage_unit/standard_unit` | №1 + мотор, экран |
| suit storage unit | `/obj/machinery/suit_storage_unit/standard_unit/secure` | №1 + мотор, экран |
| syndicate suit storage unit | `/obj/machinery/suit_storage_unit/syndicate` | №1 + мотор, экран |
| syndicate suit storage unit | `/obj/machinery/suit_storage_unit/syndicate/empty` | №1 + мотор, экран |
| syndicate suit storage unit | `/obj/machinery/suit_storage_unit/syndicate/secure` | №1 + мотор, экран |
| syndicate suit storage unit | `/obj/machinery/suit_storage_unit/syndicate/secure/traitor` | №1 + мотор, экран |
| syndicate suit storage unit | `/obj/machinery/suit_storage_unit/syndicate/secure/traitor_elite` | №1 + мотор, экран |

### `/obj/item/radio` · 25

| Название | Путь DM | Комплектация |
|---|---|---|
| station intercom (General) | `/obj/item/radio/intercom` | №1 + экран, динамик |
| station intercom (Command) | `/obj/item/radio/intercom/command` | №1 + экран, динамик |
| station intercom (Custom) | `/obj/item/radio/intercom/custom` | №1 + экран, динамик |
| station intercom (General) | `/obj/item/radio/intercom/department` | №1 + экран, динамик |
| station intercom (Medbay) | `/obj/item/radio/intercom/department/medbay` | №1 + экран, динамик |
| station intercom (Security) | `/obj/item/radio/intercom/department/security` | №1 + экран, динамик |
| station intercom (General) | `/obj/item/radio/intercom/directional` | №1 + экран, динамик |
| station intercom (General) | `/obj/item/radio/intercom/directional/east` | №1 + экран, динамик |
| station intercom (General) | `/obj/item/radio/intercom/directional/north` | №1 + экран, динамик |
| station intercom (General) | `/obj/item/radio/intercom/directional/south` | №1 + экран, динамик |
| station intercom (General) | `/obj/item/radio/intercom/directional/west` | №1 + экран, динамик |
| station intercom (Interrogation) | `/obj/item/radio/intercom/interrogation` | №1 + экран, динамик |
| station intercom (General) | `/obj/item/radio/intercom/locked` | №1 + экран, динамик |
| AI intercom | `/obj/item/radio/intercom/locked/ai_private` | №1 + экран, динамик |
| confessional intercom | `/obj/item/radio/intercom/locked/confessional` | №1 + экран, динамик |
| prison intercom | `/obj/item/radio/intercom/locked/prison` | №1 + экран, динамик |
| prison intercom | `/obj/item/radio/intercom/locked/prison/directional` | №1 + экран, динамик |
| prison intercom | `/obj/item/radio/intercom/locked/prison/directional/east` | №1 + экран, динамик |
| prison intercom | `/obj/item/radio/intercom/locked/prison/directional/north` | №1 + экран, динамик |
| prison intercom | `/obj/item/radio/intercom/locked/prison/directional/south` | №1 + экран, динамик |
| prison intercom | `/obj/item/radio/intercom/locked/prison/directional/west` | №1 + экран, динамик |
| pirate radio intercom | `/obj/item/radio/intercom/pirate` | №1 + экран, динамик |
| station intercom (Private) | `/obj/item/radio/intercom/private` | №1 + экран, динамик |
| Special Operations intercom | `/obj/item/radio/intercom/specops` | №1 + экран, динамик |
| illicit intercom | `/obj/item/radio/intercom/syndicate` | №1 + экран, динамик |

## Остальная машинерия

997 типов без назначенного набора.

### `/obj/machinery` · 1

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery` |

### `/obj/machinery/abductor` · 5

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/abductor` |
| experimentation machine | `/obj/machinery/abductor/experiment` |
| experimentation machine | `/obj/machinery/abductor/experiment/broken` |
| Replacement Organ Storage | `/obj/machinery/abductor/gland_dispenser` |
| Alien Telepad | `/obj/machinery/abductor/pad` |

### `/obj/machinery/access_button` · 15

| Название | Путь DM |
|---|---|
| airlock access button | `/obj/machinery/access_button` |
| airlock access button | `/obj/machinery/access_button/directional` |
| airlock access button | `/obj/machinery/access_button/directional/east` |
| airlock access button | `/obj/machinery/access_button/directional/north` |
| airlock access button | `/obj/machinery/access_button/directional/south` |
| airlock access button | `/obj/machinery/access_button/directional/west` |
| airlock access button | `/obj/machinery/access_button/offset` |
| airlock access button | `/obj/machinery/access_button/offset/east` |
| airlock access button | `/obj/machinery/access_button/offset/north` |
| airlock access button | `/obj/machinery/access_button/offset/northeast` |
| airlock access button | `/obj/machinery/access_button/offset/northwest` |
| airlock access button | `/obj/machinery/access_button/offset/south` |
| airlock access button | `/obj/machinery/access_button/offset/southeast` |
| airlock access button | `/obj/machinery/access_button/offset/southwest` |
| airlock access button | `/obj/machinery/access_button/offset/west` |

### `/obj/machinery/ai_node` · 5

| Название | Путь DM |
|---|---|
| AI Node | `/obj/machinery/ai_node` |
| network node | `/obj/machinery/ai_node/network_node` |
| network node | `/obj/machinery/ai_node/network_node/upgraded` |
| processing node | `/obj/machinery/ai_node/processing_node` |
| processing node | `/obj/machinery/ai_node/processing_node/upgraded` |

### `/obj/machinery/ai_powersupply` · 1

| Название | Путь DM |
|---|---|
| AI power supply | `/obj/machinery/ai_powersupply` |

### `/obj/machinery/ai_slipper` · 1

| Название | Путь DM |
|---|---|
| AI liquid dispenser | `/obj/machinery/ai_slipper` |

### `/obj/machinery/ai_status_display` · 6

| Название | Путь DM |
|---|---|
| AI display | `/obj/machinery/ai_status_display` |
| AI display | `/obj/machinery/ai_status_display/directional` |
| AI display | `/obj/machinery/ai_status_display/directional/east` |
| AI display | `/obj/machinery/ai_status_display/directional/north` |
| AI display | `/obj/machinery/ai_status_display/directional/south` |
| AI display | `/obj/machinery/ai_status_display/directional/west` |

### `/obj/machinery/airlock_controller` · 8

| Название | Путь DM |
|---|---|
| airlock controller | `/obj/machinery/airlock_controller` |
| airlock access controller | `/obj/machinery/airlock_controller/access_controller` |
| airlock controller | `/obj/machinery/airlock_controller/air_cycler` |
| airlock controller | `/obj/machinery/airlock_controller/air_cycler/directional` |
| airlock controller | `/obj/machinery/airlock_controller/air_cycler/directional/east` |
| airlock controller | `/obj/machinery/airlock_controller/air_cycler/directional/north` |
| airlock controller | `/obj/machinery/airlock_controller/air_cycler/directional/south` |
| airlock controller | `/obj/machinery/airlock_controller/air_cycler/directional/west` |

### `/obj/machinery/alien_cache` · 1

| Название | Путь DM |
|---|---|
| Alien Cache | `/obj/machinery/alien_cache` |

### `/obj/machinery/anomalous_crystal` · 7

| Название | Путь DM |
|---|---|
| anomalous crystal | `/obj/machinery/anomalous_crystal` |
| anomalous crystal | `/obj/machinery/anomalous_crystal/dark_reprise` |
| anomalous crystal | `/obj/machinery/anomalous_crystal/emitter` |
| anomalous crystal | `/obj/machinery/anomalous_crystal/helpers` |
| anomalous crystal | `/obj/machinery/anomalous_crystal/possessor` |
| anomalous crystal | `/obj/machinery/anomalous_crystal/random` |
| anomalous crystal | `/obj/machinery/anomalous_crystal/theme_warp` |

### `/obj/machinery/anomaly_refinery` · 1

| Название | Путь DM |
|---|---|
| anomaly refinery | `/obj/machinery/anomaly_refinery` |

### `/obj/machinery/atmospherics` · 171

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/atmospherics` |
| gas sensor | `/obj/machinery/atmospherics/air_sensor` |
| machinery | `/obj/machinery/atmospherics/binary` |
| machinery | `/obj/machinery/atmospherics/binary/bump` |
| circulator/heat exchanger | `/obj/machinery/atmospherics/binary/circulator` |
| passive gate | `/obj/machinery/atmospherics/binary/passive_gate` |
| gas pump | `/obj/machinery/atmospherics/binary/pump` |
| gas pump | `/obj/machinery/atmospherics/binary/pump/on` |
| temperature gate | `/obj/machinery/atmospherics/binary/temperature_gate` |
| manual valve | `/obj/machinery/atmospherics/binary/valve` |
| digital valve | `/obj/machinery/atmospherics/binary/valve/digital` |
| digital valve | `/obj/machinery/atmospherics/binary/valve/digital/open` |
| manual valve | `/obj/machinery/atmospherics/binary/valve/open` |
| volumetric gas pump | `/obj/machinery/atmospherics/binary/volume_pump` |
| volumetric gas pump | `/obj/machinery/atmospherics/binary/volume_pump/on` |
| Nuclear Fission Reactor | `/obj/machinery/atmospherics/fission_reactor` |
| Nuclear Fission Reactor | `/obj/machinery/atmospherics/fission_reactor/roundstart` |
| gas flow meter | `/obj/machinery/atmospherics/meter` |
| machinery | `/obj/machinery/atmospherics/pipe` |
| pipe endcap | `/obj/machinery/atmospherics/pipe/cap` |
| pipe endcap | `/obj/machinery/atmospherics/pipe/cap/hidden` |
| scrubbers pipe endcap | `/obj/machinery/atmospherics/pipe/cap/hidden/scrubbers` |
| supply pipe endcap | `/obj/machinery/atmospherics/pipe/cap/hidden/supply` |
| pipe endcap | `/obj/machinery/atmospherics/pipe/cap/visible` |
| scrubbers pipe endcap | `/obj/machinery/atmospherics/pipe/cap/visible/scrubbers` |
| supply pipe endcap | `/obj/machinery/atmospherics/pipe/cap/visible/supply` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden/blue` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden/cyan` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden/green` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden/purple` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden/red` |
| Scrubbers pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden/scrubbers` |
| Air supply pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden/supply` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/hidden/yellow` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible/blue` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible/cyan` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible/green` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible/purple` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible/red` |
| Scrubbers pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible/scrubbers` |
| Air supply pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible/supply` |
| pipe manifold | `/obj/machinery/atmospherics/pipe/manifold/visible/yellow` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/hidden` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/hidden/cyan` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/hidden/green` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/hidden/purple` |
| 4-way scrubbers pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/hidden/scrubbers` |
| 4-way air supply pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/hidden/supply` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/hidden/yellow` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/visible` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/visible/cyan` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/visible/green` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/visible/purple` |
| 4-way scrubbers pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/visible/scrubbers` |
| 4-way air supply pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/visible/supply` |
| 4-way pipe manifold | `/obj/machinery/atmospherics/pipe/manifold4w/visible/yellow` |
| pipe | `/obj/machinery/atmospherics/pipe/simple` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/heat_exchanging` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/heat_exchanging/hidden` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/heat_exchanging/junction` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/heat_exchanging/junction/hidden` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/hidden` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/hidden/blue` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/hidden/cyan` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/hidden/green` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/hidden/purple` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/hidden/red` |
| Scrubbers pipe | `/obj/machinery/atmospherics/pipe/simple/hidden/scrubbers` |
| Air supply pipe | `/obj/machinery/atmospherics/pipe/simple/hidden/supply` |
| Universal pipe adapter | `/obj/machinery/atmospherics/pipe/simple/hidden/universal` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/hidden/yellow` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/visible` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/visible/blue` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/visible/cyan` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/visible/green` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/visible/purple` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/visible/red` |
| Scrubbers pipe | `/obj/machinery/atmospherics/pipe/simple/visible/scrubbers` |
| Air supply pipe | `/obj/machinery/atmospherics/pipe/simple/visible/supply` |
| Universal pipe adapter | `/obj/machinery/atmospherics/pipe/simple/visible/universal` |
| pipe | `/obj/machinery/atmospherics/pipe/simple/visible/yellow` |
| atmoalter | `/obj/machinery/atmospherics/portable` |
| canister | `/obj/machinery/atmospherics/portable/canister` |
| Canister \[Air\] | `/obj/machinery/atmospherics/portable/canister/air` |
| Canister \[CO2\] | `/obj/machinery/atmospherics/portable/canister/carbon_dioxide` |
| Canister \[Custom\] | `/obj/machinery/atmospherics/portable/canister/custom_mix` |
| Canister \[H2\] | `/obj/machinery/atmospherics/portable/canister/hydrogen` |
| Canister: \[N2\] | `/obj/machinery/atmospherics/portable/canister/nitrogen` |
| Canister: \[O2\] | `/obj/machinery/atmospherics/portable/canister/oxygen` |
| Canister: \[N2O\] | `/obj/machinery/atmospherics/portable/canister/sleeping_agent` |
| Canister \[Toxin (Plasma)\] | `/obj/machinery/atmospherics/portable/canister/toxins` |
| Canister \[H2O\] | `/obj/machinery/atmospherics/portable/canister/water_vapor` |
| portable air pump | `/obj/machinery/atmospherics/portable/pump` |
| large portable air pump | `/obj/machinery/atmospherics/portable/pump/big` |
| bluespace portable air pump | `/obj/machinery/atmospherics/portable/pump/bluespace` |
| portable air pump | `/obj/machinery/atmospherics/portable/pump/empty` |
| portable air scrubber | `/obj/machinery/atmospherics/portable/scrubber` |
| Huge Air Scrubber | `/obj/machinery/atmospherics/portable/scrubber/huge` |
| Stationary Air Scrubber | `/obj/machinery/atmospherics/portable/scrubber/huge/stationary` |
| rod housing chamber | `/obj/machinery/atmospherics/reactor_chamber` |
| rod housing chamber | `/obj/machinery/atmospherics/reactor_chamber/heavy_water` |
| rod housing chamber | `/obj/machinery/atmospherics/reactor_chamber/uranium` |
| refill station | `/obj/machinery/atmospherics/refill_station` |
| nitrogen refill station | `/obj/machinery/atmospherics/refill_station/nitrogen` |
| oxygen refill station | `/obj/machinery/atmospherics/refill_station/oxygen` |
| plasma refill station | `/obj/machinery/atmospherics/refill_station/plasma` |
| supermatter crystal | `/obj/machinery/atmospherics/supermatter_crystal` |
| supermatter crystal | `/obj/machinery/atmospherics/supermatter_crystal/engine` |
| supermatter shard | `/obj/machinery/atmospherics/supermatter_crystal/shard` |
| anchored supermatter shard | `/obj/machinery/atmospherics/supermatter_crystal/shard/engine` |
| anchored supermatter shard | `/obj/machinery/atmospherics/supermatter_crystal/shard/hugbox` |
| supermatter crystal | `/obj/machinery/atmospherics/supermatter_crystal/shard/hugbox/fakecrystal` |
| machinery | `/obj/machinery/atmospherics/trinary` |
| gas filter | `/obj/machinery/atmospherics/trinary/filter` |
| gas filter | `/obj/machinery/atmospherics/trinary/filter/flipped` |
| gas filter (Co2 Outlet) | `/obj/machinery/atmospherics/trinary/filter/shadow` |
| gas mixer | `/obj/machinery/atmospherics/trinary/mixer` |
| gas mixer | `/obj/machinery/atmospherics/trinary/mixer/flipped` |
| manual switching valve | `/obj/machinery/atmospherics/trinary/tvalve` |
| manual switching valve | `/obj/machinery/atmospherics/trinary/tvalve/bypass` |
| digital switching valve | `/obj/machinery/atmospherics/trinary/tvalve/digital` |
| digital switching valve | `/obj/machinery/atmospherics/trinary/tvalve/digital/bypass` |
| digital switching valve | `/obj/machinery/atmospherics/trinary/tvalve/digital/flipped` |
| digital switching valve | `/obj/machinery/atmospherics/trinary/tvalve/digital/flipped/bypass` |
| manual switching valve | `/obj/machinery/atmospherics/trinary/tvalve/flipped` |
| manual switching valve | `/obj/machinery/atmospherics/trinary/tvalve/flipped/bypass` |
| machinery | `/obj/machinery/atmospherics/unary` |
| cryo cell | `/obj/machinery/atmospherics/unary/cryo_cell` |
| cryo cell | `/obj/machinery/atmospherics/unary/cryo_cell/loaded` |
| cryo cell | `/obj/machinery/atmospherics/unary/cryo_cell/loaded/upgraded` |
| generator input | `/obj/machinery/atmospherics/unary/generator_input` |
| heat exchanger | `/obj/machinery/atmospherics/unary/heat_exchanger` |
| air injector | `/obj/machinery/atmospherics/unary/outlet_injector` |
| air injector | `/obj/machinery/atmospherics/unary/outlet_injector/on` |
| oxygen generator | `/obj/machinery/atmospherics/unary/oxygen_generator` |
| passive vent | `/obj/machinery/atmospherics/unary/passive_vent` |
| large passive vent | `/obj/machinery/atmospherics/unary/passive_vent/high_volume` |
| large passive vent | `/obj/machinery/atmospherics/unary/passive_vent/high_volume/shadow` |
| connector port | `/obj/machinery/atmospherics/unary/portables_connector` |
| reactor gas intake | `/obj/machinery/atmospherics/unary/reactor_gas_node` |
| Reactor Gas Extractor | `/obj/machinery/atmospherics/unary/reactor_gas_node/output` |
| pressure tank | `/obj/machinery/atmospherics/unary/tank` |
| Pressure Tank (Air) | `/obj/machinery/atmospherics/unary/tank/air` |
| Pressure Tank (Carbon Dioxide) | `/obj/machinery/atmospherics/unary/tank/carbon_dioxide` |
| Pressure Tank (Nitrogen) | `/obj/machinery/atmospherics/unary/tank/nitrogen` |
| Pressure Tank (Nitrous Oxide) | `/obj/machinery/atmospherics/unary/tank/nitrous_oxide` |
| Pressure Tank (Oxygen) | `/obj/machinery/atmospherics/unary/tank/oxygen` |
| Unidentified Gas Tank | `/obj/machinery/atmospherics/unary/tank/oxygen_agent_b` |
| Pressure Tank (Toxins) | `/obj/machinery/atmospherics/unary/tank/toxins` |
| thermal tansfer plate | `/obj/machinery/atmospherics/unary/thermal_plate` |
| Temperature control unit | `/obj/machinery/atmospherics/unary/thermomachine` |
| Temperature control unit | `/obj/machinery/atmospherics/unary/thermomachine/freezer` |
| Temperature control unit | `/obj/machinery/atmospherics/unary/thermomachine/freezer/on` |
| Cold room temperature control unit | `/obj/machinery/atmospherics/unary/thermomachine/freezer/on/coldroom` |
| Server room temperature control unit | `/obj/machinery/atmospherics/unary/thermomachine/freezer/on/server` |
| Temperature control unit | `/obj/machinery/atmospherics/unary/thermomachine/heater` |
| Temperature control unit | `/obj/machinery/atmospherics/unary/thermomachine/heater/on` |
| Temperature control unit | `/obj/machinery/atmospherics/unary/thermomachine/upgraded` |
| air vent | `/obj/machinery/atmospherics/unary/vent_pump` |
| large air vent | `/obj/machinery/atmospherics/unary/vent_pump/high_volume` |
| air vent | `/obj/machinery/atmospherics/unary/vent_pump/on` |
| air vent | `/obj/machinery/atmospherics/unary/vent_pump/siphon` |
| air vent | `/obj/machinery/atmospherics/unary/vent_pump/siphon/on` |
| air scrubber | `/obj/machinery/atmospherics/unary/vent_scrubber` |
| air scrubber | `/obj/machinery/atmospherics/unary/vent_scrubber/on` |
| air scrubber | `/obj/machinery/atmospherics/unary/vent_scrubber/on/toxins` |
| air scrubber | `/obj/machinery/atmospherics/unary/vent_scrubber/on/toxins_siphon` |

### `/obj/machinery/autochef` · 1

| Название | Путь DM |
|---|---|
| autochef | `/obj/machinery/autochef` |

### `/obj/machinery/autoclave` · 1

| Название | Путь DM |
|---|---|
| autoclave | `/obj/machinery/autoclave` |

### `/obj/machinery/barsign` · 2

| Название | Путь DM |
|---|---|
| Bar Sign | `/obj/machinery/barsign` |
| Bar Sign | `/obj/machinery/barsign/ghost_bar` |

### `/obj/machinery/biogenerator` · 4

| Название | Путь DM |
|---|---|
| biogenerator | `/obj/machinery/biogenerator` |
| biogenerator | `/obj/machinery/biogenerator/loaded` |
| biogenerator | `/obj/machinery/biogenerator/loaded/upgraded` |
| biogenerator | `/obj/machinery/biogenerator/upgraded` |

### `/obj/machinery/blackbox_recorder` · 1

| Название | Путь DM |
|---|---|
| Blackbox Recorder | `/obj/machinery/blackbox_recorder` |

### `/obj/machinery/bluespace_beacon` · 16

| Название | Путь DM |
|---|---|
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/cerestation` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/cerestation/brig` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/cerestation/cargo` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/cerestation/departures` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/cerestation/engineering` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/cerestation/medbay` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/cerestation/science` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/cerestation/service` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/omegastation` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/omegastation/gamma_armory1` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/omegastation/gamma_armory2` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/omegastation/sec1` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/omegastation/sec2` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/syndicate` |
| Bluespace Gigabeacon | `/obj/machinery/bluespace_beacon/syndicate/infiltrator` |

### `/obj/machinery/bookbinder` · 1

| Название | Путь DM |
|---|---|
| Book Binder | `/obj/machinery/bookbinder` |

### `/obj/machinery/bottler` · 1

| Название | Путь DM |
|---|---|
| bottler unit | `/obj/machinery/bottler` |

### `/obj/machinery/bsa` · 8

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/bsa` |
| Bluespace Artillery Generator | `/obj/machinery/bsa/back` |
| Bluespace Artillery Bore | `/obj/machinery/bsa/front` |
| Bluespace Artillery | `/obj/machinery/bsa/full` |
| Bluespace Artillery | `/obj/machinery/bsa/full/admin` |
| Bluespace Artillery | `/obj/machinery/bsa/full/admin/east` |
| Bluespace Artillery | `/obj/machinery/bsa/full/east` |
| Bluespace Artillery Fusor | `/obj/machinery/bsa/middle` |

### `/obj/machinery/button` · 7

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/button` |
| machinery | `/obj/machinery/button/indestructible` |
| Window Tint Control | `/obj/machinery/button/windowtint` |
| Window Tint Control | `/obj/machinery/button/windowtint/east` |
| Window Tint Control | `/obj/machinery/button/windowtint/north` |
| Window Tint Control | `/obj/machinery/button/windowtint/south` |
| Window Tint Control | `/obj/machinery/button/windowtint/west` |

### `/obj/machinery/camera` · 12

| Название | Путь DM |
|---|---|
| security camera | `/obj/machinery/camera` |
| security camera | `/obj/machinery/camera/all` |
| security camera | `/obj/machinery/camera/autoname` |
| security camera | `/obj/machinery/camera/emp_proof` |
| motion-sensitive security camera | `/obj/machinery/camera/motion` |
| motion-sensitive security camera | `/obj/machinery/camera/motion/dvorak` |
| security camera | `/obj/machinery/camera/portable` |
| security camera | `/obj/machinery/camera/portable/camera_bug` |
| Hardened Bomb-Test Camera | `/obj/machinery/camera/toxins` |
| security camera | `/obj/machinery/camera/tracking_head` |
| security camera | `/obj/machinery/camera/tracking_head/dvorak` |
| security camera | `/obj/machinery/camera/xray` |

### `/obj/machinery/cell_charger` · 2

| Название | Путь DM |
|---|---|
| cell charger | `/obj/machinery/cell_charger` |
| cell charger | `/obj/machinery/cell_charger/upgraded` |

### `/obj/machinery/clonepod` · 3

| Название | Путь DM |
|---|---|
| cloning pod | `/obj/machinery/clonepod` |
| cloning pod | `/obj/machinery/clonepod/biomass` |
| cloning pod | `/obj/machinery/clonepod/upgraded` |

### `/obj/machinery/clonescanner` · 2

| Название | Путь DM |
|---|---|
| cloning scanner | `/obj/machinery/clonescanner` |
| cloning scanner | `/obj/machinery/clonescanner/upgraded` |

### `/obj/machinery/compost_bin` · 1

| Название | Путь DM |
|---|---|
| compost bin | `/obj/machinery/compost_bin` |

### `/obj/machinery/computer4` · 1

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/computer4` |

### `/obj/machinery/conveyor` · 20

| Название | Путь DM |
|---|---|
| conveyor belt | `/obj/machinery/conveyor` |
| conveyor belt | `/obj/machinery/conveyor/auto` |
| conveyor belt | `/obj/machinery/conveyor/auto/ccw` |
| conveyor belt | `/obj/machinery/conveyor/counterclockwise` |
| conveyor belt | `/obj/machinery/conveyor/east` |
| conveyor belt | `/obj/machinery/conveyor/east/ccw` |
| conveyor belt | `/obj/machinery/conveyor/north` |
| conveyor belt | `/obj/machinery/conveyor/north/ccw` |
| conveyor belt | `/obj/machinery/conveyor/northeast` |
| conveyor belt | `/obj/machinery/conveyor/northeast/ccw` |
| conveyor belt | `/obj/machinery/conveyor/northwest` |
| conveyor belt | `/obj/machinery/conveyor/northwest/ccw` |
| conveyor belt | `/obj/machinery/conveyor/south` |
| conveyor belt | `/obj/machinery/conveyor/south/ccw` |
| conveyor belt | `/obj/machinery/conveyor/southeast` |
| conveyor belt | `/obj/machinery/conveyor/southeast/ccw` |
| conveyor belt | `/obj/machinery/conveyor/southwest` |
| conveyor belt | `/obj/machinery/conveyor/southwest/ccw` |
| conveyor belt | `/obj/machinery/conveyor/west` |
| conveyor belt | `/obj/machinery/conveyor/west/ccw` |

### `/obj/machinery/conveyor_switch` · 2

| Название | Путь DM |
|---|---|
| conveyor switch | `/obj/machinery/conveyor_switch` |
| conveyor switch | `/obj/machinery/conveyor_switch/oneway` |

### `/obj/machinery/cooker` · 2

| Название | Путь DM |
|---|---|
| cooker | `/obj/machinery/cooker` |
| cereal maker | `/obj/machinery/cooker/cerealmaker` |

### `/obj/machinery/cooking` · 18

| Название | Путь DM |
|---|---|
| Default Cooking Appliance | `/obj/machinery/cooking` |
| deep fryer | `/obj/machinery/cooking/deepfryer` |
| deep fryer | `/obj/machinery/cooking/deepfryer/loaded` |
| deep fryer | `/obj/machinery/cooking/deepfryer/loaded/upgraded` |
| grill | `/obj/machinery/cooking/grill` |
| grill | `/obj/machinery/cooking/grill/loaded` |
| grill | `/obj/machinery/cooking/grill/loaded/reactor` |
| grill | `/obj/machinery/cooking/grill/loaded/upgraded` |
| ice cream mixer | `/obj/machinery/cooking/ice_cream_mixer` |
| ice cream mixer | `/obj/machinery/cooking/ice_cream_mixer/loaded` |
| ice cream mixer | `/obj/machinery/cooking/ice_cream_mixer/loaded/upgraded` |
| oven | `/obj/machinery/cooking/oven` |
| oven | `/obj/machinery/cooking/oven/loaded` |
| oven | `/obj/machinery/cooking/oven/loaded/upgraded` |
| stovetop | `/obj/machinery/cooking/stovetop` |
| stovetop | `/obj/machinery/cooking/stovetop/loaded` |
| stovetop | `/obj/machinery/cooking/stovetop/loaded/upgraded` |
| stovetop | `/obj/machinery/cooking/stovetop/upgraded` |

### `/obj/machinery/crema_switch` · 1

| Название | Путь DM |
|---|---|
| crematorium igniter | `/obj/machinery/crema_switch` |

### `/obj/machinery/cryopod` · 6

| Название | Путь DM |
|---|---|
| cryogenic freezer | `/obj/machinery/cryopod` |
| cryogenic freezer | `/obj/machinery/cryopod/offstation` |
| cryogenic freezer | `/obj/machinery/cryopod/offstation/right` |
| cryogenic freezer | `/obj/machinery/cryopod/right` |
| robotic storage unit | `/obj/machinery/cryopod/robot` |
| robotic storage unit | `/obj/machinery/cryopod/robot/offstation` |

### `/obj/machinery/deepstorage_teleporter` · 1

| Название | Путь DM |
|---|---|
| package teleporter | `/obj/machinery/deepstorage_teleporter` |

### `/obj/machinery/defibrillator_mount` · 3

| Название | Путь DM |
|---|---|
| defibrillator mount | `/obj/machinery/defibrillator_mount` |
| defibrillator mount | `/obj/machinery/defibrillator_mount/loaded` |
| defibrillator mount | `/obj/machinery/defibrillator_mount/loaded/locked` |

### `/obj/machinery/disco` · 3

| Название | Путь DM |
|---|---|
| radiant dance machine mark IV | `/obj/machinery/disco` |
| radiant dance machine mark IV | `/obj/machinery/disco/chaos_staff` |
| radiant dance machine mark V | `/obj/machinery/disco/immobile` |

### `/obj/machinery/dish_drive` · 1

| Название | Путь DM |
|---|---|
| dish drive | `/obj/machinery/dish_drive` |

### `/obj/machinery/disposal` · 2

| Название | Путь DM |
|---|---|
| disposal unit | `/obj/machinery/disposal` |
| delivery chute | `/obj/machinery/disposal/delivery_chute` |

### `/obj/machinery/dna_scannernew` · 2

| Название | Путь DM |
|---|---|
| DNA modifier | `/obj/machinery/dna_scannernew` |
| DNA modifier | `/obj/machinery/dna_scannernew/upgraded` |

### `/obj/machinery/dna_vault` · 1

| Название | Путь DM |
|---|---|
| DNA Vault | `/obj/machinery/dna_vault` |

### `/obj/machinery/dnaforensics` · 1

| Название | Путь DM |
|---|---|
| DNA analyzer | `/obj/machinery/dnaforensics` |

### `/obj/machinery/doomsday_device` · 1

| Название | Путь DM |
|---|---|
| устройство судного дня | `/obj/machinery/doomsday_device` |

### `/obj/machinery/door` · 52

| Название | Путь DM |
|---|---|
| door | `/obj/machinery/door` |
| firelock | `/obj/machinery/door/firedoor` |
| firelock | `/obj/machinery/door/firedoor/border_only` |
| firelock | `/obj/machinery/door/firedoor/border_only/closed` |
| firelock | `/obj/machinery/door/firedoor/closed` |
| heavy firelock | `/obj/machinery/door/firedoor/heavy` |
| imposing wall | `/obj/machinery/door/flock` |
| door | `/obj/machinery/door/morgue` |
| door | `/obj/machinery/door/morgue/manual_rotation` |
| blast door | `/obj/machinery/door/poddoor` |
| reinforced blast door | `/obj/machinery/door/poddoor/impassable` |
| gamma armory hatch | `/obj/machinery/door/poddoor/impassable/gamma` |
| gamma armory hatch | `/obj/machinery/door/poddoor/impassable/gamma/manual_rotation` |
| reinforced blast door | `/obj/machinery/door/poddoor/impassable/manual_rotation` |
| blast door | `/obj/machinery/door/poddoor/manual_rotation` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/impassable` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/impassable/manual_rotation` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/impassable/quad` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/impassable/quad/manual_rotation` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/impassable/triple` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/impassable/triple/manual_rotation` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/manual_rotation` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/quad` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/quad/manual_rotation` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/triple` |
| large pod door | `/obj/machinery/door/poddoor/multi_tile/triple/manual_rotation` |
| blast door | `/obj/machinery/door/poddoor/preopen` |
| blast door | `/obj/machinery/door/poddoor/preopen/manual_rotation` |
| shutters | `/obj/machinery/door/poddoor/shutters` |
| shutters | `/obj/machinery/door/poddoor/shutters/manual_rotation` |
| shutters | `/obj/machinery/door/poddoor/shutters/preopen` |
| shutters | `/obj/machinery/door/poddoor/shutters/preopen/manual_rotation` |
| radiation shutters | `/obj/machinery/door/poddoor/shutters/radiation` |
| radiation shutters | `/obj/machinery/door/poddoor/shutters/radiation/manual_rotation` |
| radiation shutters | `/obj/machinery/door/poddoor/shutters/radiation/preopen` |
| radiation shutters | `/obj/machinery/door/poddoor/shutters/radiation/preopen/manual_rotation` |
| windowed shutters | `/obj/machinery/door/poddoor/shutters/window` |
| windowed shutters | `/obj/machinery/door/poddoor/shutters/window/preopen` |
| interior door | `/obj/machinery/door/window` |
| Branch, do not add stuff here | `/obj/machinery/door/window/antitheft` |
| .custom placement | `/obj/machinery/door/window/antitheft/normal` |
| .custom placement | `/obj/machinery/door/window/antitheft/reversed` |
| Do not make stuff here, its needed for code to not collapse | `/obj/machinery/door/window/brigdoor` |
| Branch, do not add stuff here | `/obj/machinery/door/window/classic` |
| .custom placement | `/obj/machinery/door/window/classic/normal` |
| .custom placement | `/obj/machinery/door/window/classic/reversed` |
| brass windoor | `/obj/machinery/door/window/clockwork` |
| Branch, do not add stuff here | `/obj/machinery/door/window/reinforced` |
| .custom placement | `/obj/machinery/door/window/reinforced/normal` |
| .custom placement | `/obj/machinery/door/window/reinforced/reversed` |
| interior door | `/obj/machinery/door/window/survival_pod` |

### `/obj/machinery/door_control` · 23

| Название | Путь DM |
|---|---|
| remote door-control | `/obj/machinery/door_control` |
| Door Bolt Control | `/obj/machinery/door_control/bolt_control` |
| Door Bolt Control | `/obj/machinery/door_control/bolt_control/east` |
| Door Bolt Control | `/obj/machinery/door_control/bolt_control/north` |
| Door Bolt Control | `/obj/machinery/door_control/bolt_control/south` |
| Door Bolt Control | `/obj/machinery/door_control/bolt_control/west` |
| Door Bolt Control (Secured) | `/obj/machinery/door_control/no_emag` |
| Door Bolt Control (Secured) | `/obj/machinery/door_control/no_emag/east` |
| Door Bolt Control (Secured) | `/obj/machinery/door_control/no_emag/no_cyborg` |
| Door Bolt Control (Secured) | `/obj/machinery/door_control/no_emag/north` |
| Door Bolt Control (Secured) | `/obj/machinery/door_control/no_emag/south` |
| Door Bolt Control (Secured) | `/obj/machinery/door_control/no_emag/west` |
| Door Control | `/obj/machinery/door_control/normal` |
| Door Control | `/obj/machinery/door_control/normal/east` |
| Door Control | `/obj/machinery/door_control/normal/north` |
| Door Control | `/obj/machinery/door_control/normal/south` |
| Door Control | `/obj/machinery/door_control/normal/west` |
| Shutters Control | `/obj/machinery/door_control/shutter` |
| Shutters Control | `/obj/machinery/door_control/shutter/east` |
| Shutters Control | `/obj/machinery/door_control/shutter/north` |
| Shutters Control | `/obj/machinery/door_control/shutter/south` |
| Shutters Control | `/obj/machinery/door_control/shutter/west` |
| increment ticket counter | `/obj/machinery/door_control/ticket_machine_button` |

### `/obj/machinery/door_timer` · 9

| Название | Путь DM |
|---|---|
| door timer | `/obj/machinery/door_timer` |
| Cell 1 | `/obj/machinery/door_timer/cell_1` |
| Cell 2 | `/obj/machinery/door_timer/cell_2` |
| Cell 3 | `/obj/machinery/door_timer/cell_3` |
| Cell 4 | `/obj/machinery/door_timer/cell_4` |
| Cell 5 | `/obj/machinery/door_timer/cell_5` |
| Cell 6 | `/obj/machinery/door_timer/cell_6` |
| Cell 7 | `/obj/machinery/door_timer/cell_7` |
| Cell 8 | `/obj/machinery/door_timer/cell_8` |

### `/obj/machinery/doppler_array` · 1

| Название | Путь DM |
|---|---|
| tachyon-doppler array | `/obj/machinery/doppler_array` |

### `/obj/machinery/driver_button` · 2

| Название | Путь DM |
|---|---|
| mass driver button | `/obj/machinery/driver_button` |
| supermatter launch trigger | `/obj/machinery/driver_button/sm_drop_button` |

### `/obj/machinery/drone_fabricator` · 1

| Название | Путь DM |
|---|---|
| drone fabricator | `/obj/machinery/drone_fabricator` |

### `/obj/machinery/dye_generator` · 1

| Название | Путь DM |
|---|---|
| Dye Generator | `/obj/machinery/dye_generator` |

### `/obj/machinery/economy` · 138

| Название | Путь DM |
|---|---|
| Financial System Interface | `/obj/machinery/economy` |
| Arcade Game | `/obj/machinery/economy/arcade` |
| Claw Game | `/obj/machinery/economy/arcade/claw` |
| Claw Game | `/obj/machinery/economy/arcade/claw/syndi` |
| Nanotrasen automatic teller machine | `/obj/machinery/economy/atm` |
| Nanotrasen automatic teller machine | `/obj/machinery/economy/atm/directional` |
| Nanotrasen automatic teller machine | `/obj/machinery/economy/atm/directional/east` |
| Nanotrasen automatic teller machine | `/obj/machinery/economy/atm/directional/north` |
| Nanotrasen automatic teller machine | `/obj/machinery/economy/atm/directional/south` |
| Nanotrasen automatic teller machine | `/obj/machinery/economy/atm/directional/west` |
| Nanotrasen Merchandise Vendor | `/obj/machinery/economy/merch` |
| slot machine | `/obj/machinery/economy/slot_machine` |
| Vendomat | `/obj/machinery/economy/vending` |
| ArtVend | `/obj/machinery/economy/vending/artvend` |
| ArtVend | `/obj/machinery/economy/vending/artvend/free` |
| Vendomat | `/obj/machinery/economy/vending/assist` |
| Vendomat | `/obj/machinery/economy/vending/assist/free` |
| AtmosDrobe | `/obj/machinery/economy/vending/atmosdrobe` |
| AutoDrobe | `/obj/machinery/economy/vending/autodrobe` |
| AutoDrobe | `/obj/machinery/economy/vending/autodrobe/free` |
| BarDrobe | `/obj/machinery/economy/vending/bardrobe` |
| Booze-O-Mat | `/obj/machinery/economy/vending/boozeomat` |
| Booze-O-Mat | `/obj/machinery/economy/vending/boozeomat/syndicate_access` |
| CargoDrobe | `/obj/machinery/economy/vending/cargodrobe` |
| PTech | `/obj/machinery/economy/vending/cart` |
| PTech | `/obj/machinery/economy/vending/cart/free` |
| ChapDrobe | `/obj/machinery/economy/vending/chapdrobe` |
| ChefDrobe | `/obj/machinery/economy/vending/chefdrobe` |
| ChemDrobe | `/obj/machinery/economy/vending/chemdrobe` |
| Mr. Chang | `/obj/machinery/economy/vending/chinese` |
| Mr. Chang | `/obj/machinery/economy/vending/chinese/free` |
| ShadyCigs Deluxe | `/obj/machinery/economy/vending/cigarette` |
| ShadyCigs Ultra | `/obj/machinery/economy/vending/cigarette/beach` |
| ShadyCigs Ultra | `/obj/machinery/economy/vending/cigarette/beach/centcomm` |
| ShadyCigs Deluxe | `/obj/machinery/economy/vending/cigarette/free` |
| ShadyCigs Deluxe | `/obj/machinery/economy/vending/cigarette/syndicate` |
| ShadyCigs Deluxe | `/obj/machinery/economy/vending/cigarette/syndicate/free` |
| ClothesMate | `/obj/machinery/economy/vending/clothing` |
| ClothesMate | `/obj/machinery/economy/vending/clothing/free` |
| Solar's Best Hot Drinks | `/obj/machinery/economy/vending/coffee` |
| Solar's Best Hot Drinks | `/obj/machinery/economy/vending/coffee/free` |
| Robust Softdrinks | `/obj/machinery/economy/vending/cola` |
| Robust Softdrinks | `/obj/machinery/economy/vending/cola/black` |
| Robust Softdrinks | `/obj/machinery/economy/vending/cola/free` |
| Robust Softdrinks | `/obj/machinery/economy/vending/cola/generic` |
| Автомат с космической колой | `/obj/machinery/economy/vending/cola/red` |
| Автомат с космической колой | `/obj/machinery/economy/vending/cola/red/free` |
| Robust Softdrinks | `/obj/machinery/economy/vending/cola/starkist` |
| CritterCare | `/obj/machinery/economy/vending/crittercare` |
| CritterCare | `/obj/machinery/economy/vending/crittercare/free` |
| CrewVend 3000 | `/obj/machinery/economy/vending/custom` |
| DetDrobe | `/obj/machinery/economy/vending/detdrobe` |
| Plasteel Chef's Dinnerware Vendor | `/obj/machinery/economy/vending/dinnerware` |
| Plasteel Chef's Dinnerware Vendor | `/obj/machinery/economy/vending/dinnerware/free` |
| EngiDrobe | `/obj/machinery/economy/vending/engidrobe` |
| EngiDrobe | `/obj/machinery/economy/vending/engidrobe/free` |
| Robco Tool Maker | `/obj/machinery/economy/vending/engineering` |
| Engi-Vend | `/obj/machinery/economy/vending/engivend` |
| ExploreDrobe | `/obj/machinery/economy/vending/exploredrobe` |
| GeneDrobe | `/obj/machinery/economy/vending/genedrobe` |
| Hatlord 9000 | `/obj/machinery/economy/vending/hatdispenser` |
| Hatlord 9000 | `/obj/machinery/economy/vending/hatdispenser/free` |
| HydroDrobe | `/obj/machinery/economy/vending/hydrodrobe` |
| NutriMax | `/obj/machinery/economy/vending/hydronutrients` |
| NutriMax | `/obj/machinery/economy/vending/hydronutrients/syndicate_druglab` |
| MegaSeed Servitor | `/obj/machinery/economy/vending/hydroseeds` |
| PrisonSeed Servitor | `/obj/machinery/economy/vending/hydroseeds/perma` |
| MegaSeed Servitor | `/obj/machinery/economy/vending/hydroseeds/syndicate_druglab` |
| JaniDrobe | `/obj/machinery/economy/vending/janidrobe` |
| LawDrobe | `/obj/machinery/economy/vending/lawdrobe` |
| Liberation Station | `/obj/machinery/economy/vending/liberationstation` |
| MagiVend | `/obj/machinery/economy/vending/magivend` |
| NanoMed Plus | `/obj/machinery/economy/vending/medical` |
| SyndiMed Plus | `/obj/machinery/economy/vending/medical/syndicate_access` |
| MediDrobe | `/obj/machinery/economy/vending/medidrobe` |
| MineDrobe | `/obj/machinery/economy/vending/minedrobe` |
| Nanotrasen Food | `/obj/machinery/economy/vending/nt_food` |
| Nanotrasen Food | `/obj/machinery/economy/vending/nt_food/free` |
| NT Ammunition | `/obj/machinery/economy/vending/nta` |
| NT Ammunition | `/obj/machinery/economy/vending/nta/admin` |
| NT ERT Medium Gear & Ammunition | `/obj/machinery/economy/vending/nta/blue` |
| NT ERT Engineer Gear | `/obj/machinery/economy/vending/nta/engineer` |
| NT ERT Light Gear & Ammunition | `/obj/machinery/economy/vending/nta/green` |
| NT ERT Janitor Gear | `/obj/machinery/economy/vending/nta/janitor` |
| NT ERT Medical Gear | `/obj/machinery/economy/vending/nta/medical` |
| NT ERT Heavy Gear & Ammunition | `/obj/machinery/economy/vending/nta/red` |
| NT ERT Death Wish Gear & Ammunition | `/obj/machinery/economy/vending/nta/yellow` |
| Toximate 3000 | `/obj/machinery/economy/vending/plasmaresearch` |
| RoboDrobe | `/obj/machinery/economy/vending/robodrobe` |
| Robotech Deluxe | `/obj/machinery/economy/vending/robotics` |
| SciDrobe | `/obj/machinery/economy/vending/scidrobe` |
| SecDrobe | `/obj/machinery/economy/vending/secdrobe` |
| SecTech | `/obj/machinery/economy/vending/security` |
| Shoelord 9000 | `/obj/machinery/economy/vending/shoedispenser` |
| Shoelord 9000 | `/obj/machinery/economy/vending/shoedispenser/free` |
| Castivend | `/obj/machinery/economy/vending/smith` |
| Getmore Chocolate Corp | `/obj/machinery/economy/vending/snack` |
| Getmore Chocolate Corp | `/obj/machinery/economy/vending/snack/free` |
| Getmore Chocolate Corp | `/obj/machinery/economy/vending/snack/trapped` |
| BODA | `/obj/machinery/economy/vending/sovietsoda` |
| Suitlord 9000 | `/obj/machinery/economy/vending/suitdispenser` |
| Suitlord 9000 | `/obj/machinery/economy/vending/suitdispenser/free` |
| Sustenance Vendor | `/obj/machinery/economy/vending/sustenance` |
| SyndiChem | `/obj/machinery/economy/vending/syndichem` |
| Suspicious Cigarette Machine | `/obj/machinery/economy/vending/syndicigs` |
| Getmore Chocolate Corp | `/obj/machinery/economy/vending/syndisnack` |
| YouTool | `/obj/machinery/economy/vending/tool` |
| YouTool | `/obj/machinery/economy/vending/tool/free` |
| Syndicate Donksoft Toy Vendor | `/obj/machinery/economy/vending/toyliberationstation` |
| Syndicate Donksoft Toy Vendor | `/obj/machinery/economy/vending/toyliberationstation/secured` |
| TrainDrobe | `/obj/machinery/economy/vending/traindrobe` |
| ViroDrobe | `/obj/machinery/economy/vending/virodrobe` |
| MacVulpix Deluxe Food | `/obj/machinery/economy/vending/vulpix` |
| MacVulpix Deluxe Food | `/obj/machinery/economy/vending/vulpix/free` |
| NanoMed | `/obj/machinery/economy/vending/wallmed` |
| NanoMed | `/obj/machinery/economy/vending/wallmed/directional` |
| NanoMed | `/obj/machinery/economy/vending/wallmed/directional/east` |
| NanoMed | `/obj/machinery/economy/vending/wallmed/directional/north` |
| NanoMed | `/obj/machinery/economy/vending/wallmed/directional/south` |
| NanoMed | `/obj/machinery/economy/vending/wallmed/directional/west` |
| Advanced Nanomed | `/obj/machinery/economy/vending/wallmed/emergency_ntmed` |
| Advanced Nanomed | `/obj/machinery/economy/vending/wallmed/emergency_ntmed/directional` |
| Advanced Nanomed | `/obj/machinery/economy/vending/wallmed/emergency_ntmed/directional/east` |
| Advanced Nanomed | `/obj/machinery/economy/vending/wallmed/emergency_ntmed/directional/north` |
| Advanced Nanomed | `/obj/machinery/economy/vending/wallmed/emergency_ntmed/directional/south` |
| Advanced Nanomed | `/obj/machinery/economy/vending/wallmed/emergency_ntmed/directional/west` |
| survival pod emergency medical supply | `/obj/machinery/economy/vending/wallmed/survival_pod` |
| survival pod emergency medical supply | `/obj/machinery/economy/vending/wallmed/survival_pod/directional` |
| survival pod emergency medical supply | `/obj/machinery/economy/vending/wallmed/survival_pod/directional/east` |
| survival pod emergency medical supply | `/obj/machinery/economy/vending/wallmed/survival_pod/directional/north` |
| survival pod emergency medical supply | `/obj/machinery/economy/vending/wallmed/survival_pod/directional/south` |
| survival pod emergency medical supply | `/obj/machinery/economy/vending/wallmed/survival_pod/directional/west` |
| SyndiMed Plus | `/obj/machinery/economy/vending/wallmed/syndicate` |
| SyndiMed Plus | `/obj/machinery/economy/vending/wallmed/syndicate/directional` |
| SyndiMed Plus | `/obj/machinery/economy/vending/wallmed/syndicate/directional/east` |
| SyndiMed Plus | `/obj/machinery/economy/vending/wallmed/syndicate/directional/north` |
| SyndiMed Plus | `/obj/machinery/economy/vending/wallmed/syndicate/directional/south` |
| SyndiMed Plus | `/obj/machinery/economy/vending/wallmed/syndicate/directional/west` |

### `/obj/machinery/field` · 3

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/field` |
| Containment Field | `/obj/machinery/field/containment` |
| Field Generator | `/obj/machinery/field/generator` |

### `/obj/machinery/fishtank` · 4

| Название | Путь DM |
|---|---|
| placeholder tank | `/obj/machinery/fishtank` |
| fish bowl | `/obj/machinery/fishtank/bowl` |
| fish tank | `/obj/machinery/fishtank/tank` |
| wall aquarium | `/obj/machinery/fishtank/wall` |

### `/obj/machinery/flasher` · 2

| Название | Путь DM |
|---|---|
| Mounted flash | `/obj/machinery/flasher` |
| portable flasher | `/obj/machinery/flasher/portable` |

### `/obj/machinery/flasher_button` · 1

| Название | Путь DM |
|---|---|
| flasher button | `/obj/machinery/flasher_button` |

### `/obj/machinery/floodlight` · 3

| Название | Путь DM |
|---|---|
| emergency floodlight | `/obj/machinery/floodlight` |
| emergency floodlight | `/obj/machinery/floodlight/anchored` |
| emergency floodlight | `/obj/machinery/floodlight/anchored/darker_on` |

### `/obj/machinery/gameboard` · 1

| Название | Путь DM |
|---|---|
| Virtual Gameboard | `/obj/machinery/gameboard` |

### `/obj/machinery/gateway` · 3

| Название | Путь DM |
|---|---|
| gateway | `/obj/machinery/gateway` |
| gateway | `/obj/machinery/gateway/centeraway` |
| gateway | `/obj/machinery/gateway/centerstation` |

### `/obj/machinery/gibber` · 3

| Название | Путь DM |
|---|---|
| Gibber | `/obj/machinery/gibber` |
| Gibber | `/obj/machinery/gibber/autogibber` |
| Gibber | `/obj/machinery/gibber/upgraded` |

### `/obj/machinery/gravity_generator` · 3

| Название | Путь DM |
|---|---|
| gravitational generator | `/obj/machinery/gravity_generator` |
| gravitational generator | `/obj/machinery/gravity_generator/main` |
| gravitational generator | `/obj/machinery/gravity_generator/main/station` |

### `/obj/machinery/grey_autocloner` · 1

| Название | Путь DM |
|---|---|
| technocracy cloning pod | `/obj/machinery/grey_autocloner` |

### `/obj/machinery/hologram` · 2

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/hologram` |
| holopad | `/obj/machinery/hologram/holopad` |

### `/obj/machinery/holosign` · 2

| Название | Путь DM |
|---|---|
| holosign | `/obj/machinery/holosign` |
| surgery holosign | `/obj/machinery/holosign/surgery` |

### `/obj/machinery/holosign_switch` · 5

| Название | Путь DM |
|---|---|
| holosign switch | `/obj/machinery/holosign_switch` |
| holosign switch | `/obj/machinery/holosign_switch/east` |
| holosign switch | `/obj/machinery/holosign_switch/north` |
| holosign switch | `/obj/machinery/holosign_switch/south` |
| holosign switch | `/obj/machinery/holosign_switch/west` |

### `/obj/machinery/hydroponics` · 4

| Название | Путь DM |
|---|---|
| hydroponics tray | `/obj/machinery/hydroponics` |
| hydroponics tray | `/obj/machinery/hydroponics/constructable` |
| hydroponics tray | `/obj/machinery/hydroponics/constructable/upgraded` |
| soil | `/obj/machinery/hydroponics/soil` |

### `/obj/machinery/icemachine` · 1

| Название | Путь DM |
|---|---|
| Cream-Master Deluxe | `/obj/machinery/icemachine` |

### `/obj/machinery/igniter` · 3

| Название | Путь DM |
|---|---|
| igniter | `/obj/machinery/igniter` |
| igniter | `/obj/machinery/igniter/on` |
| igniter | `/obj/machinery/igniter/shadow` |

### `/obj/machinery/ignition_switch` · 1

| Название | Путь DM |
|---|---|
| ignition switch | `/obj/machinery/ignition_switch` |

### `/obj/machinery/iv_drip` · 1

| Название | Путь DM |
|---|---|
| IV drip | `/obj/machinery/iv_drip` |

### `/obj/machinery/jukebox` · 5

| Название | Путь DM |
|---|---|
| музыкальный автомат | `/obj/machinery/jukebox` |
| музыкальный автомат | `/obj/machinery/jukebox/bar` |
| концертная установка | `/obj/machinery/jukebox/concertspeaker` |
| танцевальный диско-шар - тип IV | `/obj/machinery/jukebox/disco` |
| танцевальный диско-шар - тип IV | `/obj/machinery/jukebox/disco/indestructible` |

### `/obj/machinery/keycard_auth` · 6

| Название | Путь DM |
|---|---|
| Keycard Authentication Device | `/obj/machinery/keycard_auth` |
| Keycard Authentication Device | `/obj/machinery/keycard_auth/directional` |
| Keycard Authentication Device | `/obj/machinery/keycard_auth/directional/east` |
| Keycard Authentication Device | `/obj/machinery/keycard_auth/directional/north` |
| Keycard Authentication Device | `/obj/machinery/keycard_auth/directional/south` |
| Keycard Authentication Device | `/obj/machinery/keycard_auth/directional/west` |

### `/obj/machinery/kitchen_machine` · 3

| Название | Путь DM |
|---|---|
| Base Kitchen Machine | `/obj/machinery/kitchen_machine` |
| микроволновка | `/obj/machinery/kitchen_machine/microwave` |
| микроволновка | `/obj/machinery/kitchen_machine/microwave/upgraded` |

### `/obj/machinery/light` · 62

| Название | Путь DM |
|---|---|
| light fixture | `/obj/machinery/light` |
| light fixture | `/obj/machinery/light/built` |
| light fixture | `/obj/machinery/light/built/directional` |
| light fixture | `/obj/machinery/light/built/directional/east` |
| light fixture | `/obj/machinery/light/built/directional/north` |
| light fixture | `/obj/machinery/light/built/directional/south` |
| light fixture | `/obj/machinery/light/built/directional/west` |
| light fixture | `/obj/machinery/light/clockwork` |
| light fixture | `/obj/machinery/light/clockwork/built` |
| brass floor light | `/obj/machinery/light/clockwork/floor` |
| brass floor light | `/obj/machinery/light/clockwork/floor/built` |
| light fixture | `/obj/machinery/light/clockwork/small` |
| light fixture | `/obj/machinery/light/clockwork/small/built` |
| light fixture | `/obj/machinery/light/directional` |
| light fixture | `/obj/machinery/light/directional/east` |
| light fixture | `/obj/machinery/light/directional/north` |
| light fixture | `/obj/machinery/light/directional/south` |
| light fixture | `/obj/machinery/light/directional/west` |
| light fixture | `/obj/machinery/light/exterior` |
| light fixture | `/obj/machinery/light/exterior/outdoors` |
| light fixture | `/obj/machinery/light/exterior/warning` |
| light fixture | `/obj/machinery/light/flock` |
| floor light | `/obj/machinery/light/floor` |
| floor light | `/obj/machinery/light/floor/built` |
| floor light | `/obj/machinery/light/floor/has_bulb` |
| floor light | `/obj/machinery/light/floor/has_bulb/flock` |
| light fixture | `/obj/machinery/light/nightshifted` |
| light fixture | `/obj/machinery/light/nightshifted/directional` |
| light fixture | `/obj/machinery/light/nightshifted/directional/east` |
| light fixture | `/obj/machinery/light/nightshifted/directional/north` |
| light fixture | `/obj/machinery/light/nightshifted/directional/south` |
| light fixture | `/obj/machinery/light/nightshifted/directional/west` |
| light fixture | `/obj/machinery/light/small` |
| light fixture | `/obj/machinery/light/small/built` |
| light fixture | `/obj/machinery/light/small/built/directional` |
| light fixture | `/obj/machinery/light/small/built/directional/east` |
| light fixture | `/obj/machinery/light/small/built/directional/north` |
| light fixture | `/obj/machinery/light/small/built/directional/south` |
| light fixture | `/obj/machinery/light/small/built/directional/west` |
| light fixture | `/obj/machinery/light/small/directional` |
| light fixture | `/obj/machinery/light/small/directional/east` |
| light fixture | `/obj/machinery/light/small/directional/north` |
| light fixture | `/obj/machinery/light/small/directional/south` |
| light fixture | `/obj/machinery/light/small/directional/west` |
| light fixture | `/obj/machinery/light/small/nightshifted` |
| light fixture | `/obj/machinery/light/small/nightshifted/directional` |
| light fixture | `/obj/machinery/light/small/nightshifted/directional/east` |
| light fixture | `/obj/machinery/light/small/nightshifted/directional/north` |
| light fixture | `/obj/machinery/light/small/nightshifted/directional/south` |
| light fixture | `/obj/machinery/light/small/nightshifted/directional/west` |
| spotlight | `/obj/machinery/light/spot` |
| spotlight | `/obj/machinery/light/spot/directional` |
| spotlight | `/obj/machinery/light/spot/directional/east` |
| spotlight | `/obj/machinery/light/spot/directional/north` |
| spotlight | `/obj/machinery/light/spot/directional/south` |
| spotlight | `/obj/machinery/light/spot/directional/west` |
| light fixture | `/obj/machinery/light/very_dim` |
| light fixture | `/obj/machinery/light/very_dim/directional` |
| light fixture | `/obj/machinery/light/very_dim/directional/east` |
| light fixture | `/obj/machinery/light/very_dim/directional/north` |
| light fixture | `/obj/machinery/light/very_dim/directional/south` |
| light fixture | `/obj/machinery/light/very_dim/directional/west` |

### `/obj/machinery/light_construct` · 16

| Название | Путь DM |
|---|---|
| light fixture frame | `/obj/machinery/light_construct` |
| brass light fixture frame | `/obj/machinery/light_construct/clockwork` |
| brass floor light fixture frame | `/obj/machinery/light_construct/clockwork/floor` |
| small brass light fixture frame | `/obj/machinery/light_construct/clockwork/small` |
| light fixture frame | `/obj/machinery/light_construct/directional` |
| light fixture frame | `/obj/machinery/light_construct/directional/east` |
| light fixture frame | `/obj/machinery/light_construct/directional/north` |
| light fixture frame | `/obj/machinery/light_construct/directional/south` |
| light fixture frame | `/obj/machinery/light_construct/directional/west` |
| floor light fixture frame | `/obj/machinery/light_construct/floor` |
| small light fixture frame | `/obj/machinery/light_construct/small` |
| small light fixture frame | `/obj/machinery/light_construct/small/directional` |
| small light fixture frame | `/obj/machinery/light_construct/small/directional/east` |
| small light fixture frame | `/obj/machinery/light_construct/small/directional/north` |
| small light fixture frame | `/obj/machinery/light_construct/small/directional/south` |
| small light fixture frame | `/obj/machinery/light_construct/small/directional/west` |

### `/obj/machinery/light_switch` · 6

| Название | Путь DM |
|---|---|
| light switch | `/obj/machinery/light_switch` |
| light switch | `/obj/machinery/light_switch/east` |
| light switch | `/obj/machinery/light_switch/north` |
| light switch | `/obj/machinery/light_switch/off` |
| light switch | `/obj/machinery/light_switch/south` |
| light switch | `/obj/machinery/light_switch/west` |

### `/obj/machinery/magma_crucible` · 1

| Название | Путь DM |
|---|---|
| magma crucible | `/obj/machinery/magma_crucible` |

### `/obj/machinery/magnetic_module` · 1

| Название | Путь DM |
|---|---|
| Electromagnetic Generator | `/obj/machinery/magnetic_module` |

### `/obj/machinery/mass_driver` · 2

| Название | Путь DM |
|---|---|
| mass driver | `/obj/machinery/mass_driver` |
| supermatter mass driver | `/obj/machinery/mass_driver/sm_mass_driver` |

### `/obj/machinery/mass_driver_frame` · 1

| Название | Путь DM |
|---|---|
| mass driver frame | `/obj/machinery/mass_driver_frame` |

### `/obj/machinery/message_server` · 1

| Название | Путь DM |
|---|---|
| Messaging Server | `/obj/machinery/message_server` |

### `/obj/machinery/microscope` · 1

| Название | Путь DM |
|---|---|
| microscope | `/obj/machinery/microscope` |

### `/obj/machinery/mineral` · 14

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/mineral` |
| mining equipment vendor | `/obj/machinery/mineral/equipment_vendor` |
| explorer equipment vendor | `/obj/machinery/mineral/equipment_vendor/explorer` |
| golem ship equipment vendor | `/obj/machinery/mineral/equipment_vendor/golem` |
| labor camp equipment vendor | `/obj/machinery/mineral/equipment_vendor/labor` |
| coin press | `/obj/machinery/mineral/mint` |
| ore redemption machine | `/obj/machinery/mineral/ore_redemption` |
| ore redemption machine | `/obj/machinery/mineral/ore_redemption/golem` |
| labor camp ore redemption machine | `/obj/machinery/mineral/ore_redemption/labor` |
| ore redemption machine | `/obj/machinery/mineral/ore_redemption/upgraded` |
| furnace | `/obj/machinery/mineral/processing_unit` |
| smart hopper | `/obj/machinery/mineral/smart_hopper` |
| stacking machine | `/obj/machinery/mineral/stacking_machine` |
| unloading machine | `/obj/machinery/mineral/unloading_machine` |

### `/obj/machinery/monkey_recycler` · 1

| Название | Путь DM |
|---|---|
| Monkey Recycler | `/obj/machinery/monkey_recycler` |

### `/obj/machinery/navbeacon` · 2

| Название | Путь DM |
|---|---|
| navigation beacon | `/obj/machinery/navbeacon` |
| navigation beacon | `/obj/machinery/navbeacon/invisible` |

### `/obj/machinery/newscaster` · 12

| Название | Путь DM |
|---|---|
| newscaster | `/obj/machinery/newscaster` |
| newscaster | `/obj/machinery/newscaster/directional` |
| newscaster | `/obj/machinery/newscaster/directional/east` |
| newscaster | `/obj/machinery/newscaster/directional/north` |
| newscaster | `/obj/machinery/newscaster/directional/south` |
| newscaster | `/obj/machinery/newscaster/directional/west` |
| security newscaster | `/obj/machinery/newscaster/security_unit` |
| security newscaster | `/obj/machinery/newscaster/security_unit/directional` |
| security newscaster | `/obj/machinery/newscaster/security_unit/directional/east` |
| security newscaster | `/obj/machinery/newscaster/security_unit/directional/north` |
| security newscaster | `/obj/machinery/newscaster/security_unit/directional/south` |
| security newscaster | `/obj/machinery/newscaster/security_unit/directional/west` |

### `/obj/machinery/nuclear_centrifuge` · 2

| Название | Путь DM |
|---|---|
| Fuel Enrichment Centrifuge | `/obj/machinery/nuclear_centrifuge` |
| Fuel Enrichment Centrifuge | `/obj/machinery/nuclear_centrifuge/upgraded` |

### `/obj/machinery/nuclear_rod_fabricator` · 2

| Название | Путь DM |
|---|---|
| Nuclear Fuel Rod Fabricator | `/obj/machinery/nuclear_rod_fabricator` |
| Nuclear Fuel Rod Fabricator | `/obj/machinery/nuclear_rod_fabricator/upgraded` |

### `/obj/machinery/nuclearbomb` · 4

| Название | Путь DM |
|---|---|
| Nuclear Fission Explosive | `/obj/machinery/nuclearbomb` |
| Nuclear Fission Explosive | `/obj/machinery/nuclearbomb/syndicate` |
| training nuclear bomb | `/obj/machinery/nuclearbomb/training` |
| Nuclear Fission Explosive | `/obj/machinery/nuclearbomb/undeployed` |

### `/obj/machinery/optable` · 2

| Название | Путь DM |
|---|---|
| operating table | `/obj/machinery/optable` |
| operating table | `/obj/machinery/optable/abductor` |

### `/obj/machinery/organ_analyzer` · 1

| Название | Путь DM |
|---|---|
| Organ Analysis Chamber | `/obj/machinery/organ_analyzer` |

### `/obj/machinery/pandemic` · 2

| Название | Путь DM |
|---|---|
| PanD.E.M.I.C 2200 | `/obj/machinery/pandemic` |
| PanD.E.M.I.C 2200 | `/obj/machinery/pandemic/upgraded` |

### `/obj/machinery/papershredder` · 1

| Название | Путь DM |
|---|---|
| paper shredder | `/obj/machinery/papershredder` |

### `/obj/machinery/particle_accelerator` · 1

| Название | Путь DM |
|---|---|
| Particle Accelerator | `/obj/machinery/particle_accelerator` |

### `/obj/machinery/pdapainter` · 1

| Название | Путь DM |
|---|---|
| PDA painter | `/obj/machinery/pdapainter` |

### `/obj/machinery/phone` · 2

| Название | Путь DM |
|---|---|
| starline telephone | `/obj/machinery/phone` |
| centcom master starline | `/obj/machinery/phone/centcomm` |

### `/obj/machinery/photocopier` · 5

| Название | Путь DM |
|---|---|
| photocopier | `/obj/machinery/photocopier` |
| fax machine | `/obj/machinery/photocopier/faxmachine` |
| long range fax machine | `/obj/machinery/photocopier/faxmachine/longrange` |
| syndicate long range fax machine | `/obj/machinery/photocopier/faxmachine/longrange/syndie` |
| Syndicate photocopier | `/obj/machinery/photocopier/syndie` |

### `/obj/machinery/plantgenes` · 3

| Название | Путь DM |
|---|---|
| plant DNA manipulator | `/obj/machinery/plantgenes` |
| plant DNA manipulator | `/obj/machinery/plantgenes/seedvault` |
| plant DNA manipulator | `/obj/machinery/plantgenes/upgraded` |

### `/obj/machinery/poolcontroller` · 4

| Название | Путь DM |
|---|---|
| Pool Controller | `/obj/machinery/poolcontroller` |
| Water Controller | `/obj/machinery/poolcontroller/invisible` |
| Water Controller | `/obj/machinery/poolcontroller/invisible/nuclear` |
| Sea Controller | `/obj/machinery/poolcontroller/invisible/sea` |

### `/obj/machinery/porta_turret` · 32

| Название | Путь DM |
|---|---|
| turret | `/obj/machinery/porta_turret` |
| turret | `/obj/machinery/porta_turret/ai_turret` |
| hallway turret | `/obj/machinery/porta_turret/ai_turret/disable` |
| Centcomm turret | `/obj/machinery/porta_turret/centcom` |
| pulse turret | `/obj/machinery/porta_turret/centcom/pulse` |
| Syndicate Pop-Up Turret | `/obj/machinery/porta_turret/inflatable_turret` |
| ship defense turret | `/obj/machinery/porta_turret/meatpacker_ship` |
| \ | `/obj/machinery/porta_turret/mining_turret` |
| turret | `/obj/machinery/porta_turret/ruin` |
| turret | `/obj/machinery/porta_turret/ruin/accellerator` |
| turret | `/obj/machinery/porta_turret/ruin/immolator` |
| turret | `/obj/machinery/porta_turret/ruin/lwap` |
| turret | `/obj/machinery/porta_turret/ruin/plasma` |
| turret | `/obj/machinery/porta_turret/ruin/tesla` |
| turret | `/obj/machinery/porta_turret/ruin/xray` |
| Syndicate Defence Laser Turret | `/obj/machinery/porta_turret/spacebattle` |
| turret | `/obj/machinery/porta_turret/syndicate` |
| machine gun turret (4.6x30mm) | `/obj/machinery/porta_turret/syndicate/assault_pod` |
| turret | `/obj/machinery/porta_turret/syndicate/black_mesa` |
| turret | `/obj/machinery/porta_turret/syndicate/black_mesa/blackops` |
| Heavy Defence Turret | `/obj/machinery/porta_turret/syndicate/black_mesa/heavy` |
| turret | `/obj/machinery/porta_turret/syndicate/black_mesa/hecu` |
| machine gun turret (7.62) | `/obj/machinery/porta_turret/syndicate/exterior` |
| mounted grenade launcher (40mm) | `/obj/machinery/porta_turret/syndicate/grenade` |
| machine gun turret (.45) | `/obj/machinery/porta_turret/syndicate/interior` |
| turret | `/obj/machinery/porta_turret/syndicate/pod` |
| turret | `/obj/machinery/porta_turret/syndicate/pod/nuke_ship_interior` |
| machine gun turret (5.56x45mm) | `/obj/machinery/porta_turret/syndicate/turret_outpost` |
| mounted turret | `/obj/machinery/porta_turret/syndicate/vehicle_turret` |
| turret | `/obj/machinery/porta_turret/tag` |
| turret | `/obj/machinery/porta_turret/tag/blue` |
| turret | `/obj/machinery/porta_turret/tag/red` |

### `/obj/machinery/porta_turret_construct` · 1

| Название | Путь DM |
|---|---|
| turret frame | `/obj/machinery/porta_turret_construct` |

### `/obj/machinery/power` · 29

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/power` |
| Bluespace harvester | `/obj/machinery/power/bluespace_tap` |
| gas turbine compressor | `/obj/machinery/power/compressor` |
| gas electrolyzer | `/obj/machinery/power/electrolyzer` |
| gas electrolyzer | `/obj/machinery/power/electrolyzer/upgraded` |
| emitter | `/obj/machinery/power/emitter` |
| emitter | `/obj/machinery/power/emitter/cherenkov` |
| grounding rod | `/obj/machinery/power/grounding_rod` |
| Laser Terminal | `/obj/machinery/power/laser_terminal` |
| Placeholder Generator | `/obj/machinery/power/port_gen` |
| radiation collector array | `/obj/machinery/power/rad_collector` |
| radiation collector array | `/obj/machinery/power/rad_collector/pre_activated` |
| reactor output terminal | `/obj/machinery/power/reactor_power` |
| ominous beacon | `/obj/machinery/power/singularity_beacon` |
| ominous beacon | `/obj/machinery/power/singularity_beacon/syndicate` |
| solar panel | `/obj/machinery/power/solar` |
| solar panel | `/obj/machinery/power/solar/fake` |
| solar panel control | `/obj/machinery/power/solar_control` |
| solar panel control | `/obj/machinery/power/solar_control/autostart` |
| thermoelectric generator | `/obj/machinery/power/teg` |
| terminal | `/obj/machinery/power/terminal` |
| tesla coil | `/obj/machinery/power/tesla_coil` |
| solar tracker | `/obj/machinery/power/tracker` |
| power transmission laser | `/obj/machinery/power/transmission_laser` |
| power transmission laser | `/obj/machinery/power/transmission_laser/east` |
| power transmission laser | `/obj/machinery/power/transmission_laser/north` |
| power transmission laser | `/obj/machinery/power/transmission_laser/west` |
| treadmill | `/obj/machinery/power/treadmill` |
| gas turbine generator | `/obj/machinery/power/turbine` |

### `/obj/machinery/prize_counter` · 1

| Название | Путь DM |
|---|---|
| Prize Counter | `/obj/machinery/prize_counter` |

### `/obj/machinery/processor` · 2

| Название | Путь DM |
|---|---|
| кухонный комбайн | `/obj/machinery/processor` |
| кухонный комбайн | `/obj/machinery/processor/upgraded` |

### `/obj/machinery/quantumpad` · 1

| Название | Путь DM |
|---|---|
| quantum pad | `/obj/machinery/quantumpad` |

### `/obj/machinery/r_n_d` · 3

| Название | Путь DM |
|---|---|
| R&D Device | `/obj/machinery/r_n_d` |
| R&D Server | `/obj/machinery/r_n_d/server` |
| R&D Server | `/obj/machinery/r_n_d/server/station` |

### `/obj/machinery/radar` · 1

| Название | Путь DM |
|---|---|
| Doppler Radar | `/obj/machinery/radar` |

### `/obj/machinery/readybutton` · 1

| Название | Путь DM |
|---|---|
| Ready Declaration Device | `/obj/machinery/readybutton` |

### `/obj/machinery/recharger` · 4

| Название | Путь DM |
|---|---|
| recharger | `/obj/machinery/recharger` |
| recharger | `/obj/machinery/recharger/upgraded` |
| wall recharger | `/obj/machinery/recharger/wallcharger` |
| wall recharger | `/obj/machinery/recharger/wallcharger/upgraded` |

### `/obj/machinery/recycler` · 3

| Название | Путь DM |
|---|---|
| recycler | `/obj/machinery/recycler` |
| dangerous old crusher | `/obj/machinery/recycler/deathtrap` |
| recycler | `/obj/machinery/recycler/upgraded` |

### `/obj/machinery/salvage_redemption` · 1

| Название | Путь DM |
|---|---|
| salvage redemption machine | `/obj/machinery/salvage_redemption` |

### `/obj/machinery/satellite` · 2

| Название | Путь DM |
|---|---|
| Defunct Satellite | `/obj/machinery/satellite` |
| Meteor Shield Satellite | `/obj/machinery/satellite/meteor_shield` |

### `/obj/machinery/seed_extractor` · 2

| Название | Путь DM |
|---|---|
| seed extractor | `/obj/machinery/seed_extractor` |
| seed extractor | `/obj/machinery/seed_extractor/upgraded` |

### `/obj/machinery/shield` · 5

| Название | Путь DM |
|---|---|
| Emergency energy shield | `/obj/machinery/shield` |
| cult barrier | `/obj/machinery/shield/cult` |
| cult barrier | `/obj/machinery/shield/cult/barrier` |
| sanguine barrier | `/obj/machinery/shield/cult/narsie` |
| Invoker's Shield | `/obj/machinery/shield/cult/weak` |

### `/obj/machinery/shieldgen` · 3

| Название | Путь DM |
|---|---|
| emergency shield projector | `/obj/machinery/shieldgen` |
| military shield generator | `/obj/machinery/shieldgen/raven` |
| overclocked shield generator | `/obj/machinery/shieldgen/telecomms` |

### `/obj/machinery/shieldwall` · 2

| Название | Путь DM |
|---|---|
| Shield | `/obj/machinery/shieldwall` |
| energy shield | `/obj/machinery/shieldwall/syndicate` |

### `/obj/machinery/shieldwallgen` · 2

| Название | Путь DM |
|---|---|
| Shield Generator | `/obj/machinery/shieldwallgen` |
| Shield Generator | `/obj/machinery/shieldwallgen/telecomms` |

### `/obj/machinery/shower` · 6

| Название | Путь DM |
|---|---|
| shower | `/obj/machinery/shower` |
| shower | `/obj/machinery/shower/directional` |
| shower | `/obj/machinery/shower/directional/east` |
| shower | `/obj/machinery/shower/directional/north` |
| shower | `/obj/machinery/shower/directional/south` |
| shower | `/obj/machinery/shower/directional/west` |

### `/obj/machinery/shuttle_manipulator` · 1

| Название | Путь DM |
|---|---|
| shuttle manipulator | `/obj/machinery/shuttle_manipulator` |

### `/obj/machinery/smartfridge` · 26

| Название | Путь DM |
|---|---|
| SmartFridge | `/obj/machinery/smartfridge` |
| disk compartmentalizer | `/obj/machinery/smartfridge/disks` |
| Drink Showcase | `/obj/machinery/smartfridge/drinks` |
| drying rack | `/obj/machinery/smartfridge/drying_rack` |
| Food Storage | `/obj/machinery/smartfridge/food` |
| Food Storage | `/obj/machinery/smartfridge/food/chef` |
| Food Storage | `/obj/machinery/smartfridge/food/syndicate_druglab` |
| food and drink cart | `/obj/machinery/smartfridge/foodcart` |
| identification card compartmentalizer | `/obj/machinery/smartfridge/id` |
| Refrigerated Medicine Storage | `/obj/machinery/smartfridge/medbay` |
| SmartFridge | `/obj/machinery/smartfridge/secure` |
| Smart Chemical Storage | `/obj/machinery/smartfridge/secure/chemistry` |
| Smart Chemical Storage | `/obj/machinery/smartfridge/secure/chemistry/preloaded` |
| Smart Chemical Storage | `/obj/machinery/smartfridge/secure/chemistry/preloaded/syndicate` |
| Smart Virus Storage | `/obj/machinery/smartfridge/secure/chemistry/virology` |
| Smart Virus Storage | `/obj/machinery/smartfridge/secure/chemistry/virology/preloaded` |
| Smart Virus Storage | `/obj/machinery/smartfridge/secure/chemistry/virology/preloaded/syndicate` |
| Circuit Board Storage | `/obj/machinery/smartfridge/secure/circuits` |
| AI Laws Storage | `/obj/machinery/smartfridge/secure/circuits/aiupload` |
| Experimental Laws Storage | `/obj/machinery/smartfridge/secure/circuits/aiupload/experimental` |
| High-Risk Laws Storage | `/obj/machinery/smartfridge/secure/circuits/aiupload/highrisk` |
| Slime Extract Storage | `/obj/machinery/smartfridge/secure/extract` |
| Secure Refrigerated Medicine Storage | `/obj/machinery/smartfridge/secure/medbay` |
| Seed Storage | `/obj/machinery/smartfridge/seeds` |
| survival pod storage | `/obj/machinery/smartfridge/survival_pod` |
| dusty survival pod storage | `/obj/machinery/smartfridge/survival_pod/empty` |

### `/obj/machinery/smithing` · 6

| Название | Путь DM |
|---|---|
| smithing machine | `/obj/machinery/smithing` |
| casting basin | `/obj/machinery/smithing/casting_basin` |
| kinetic assembler | `/obj/machinery/smithing/kinetic_assembler` |
| lava furnace | `/obj/machinery/smithing/lava_furnace` |
| power hammer | `/obj/machinery/smithing/power_hammer` |
| weapon assembler | `/obj/machinery/smithing/scientific_assembler` |

### `/obj/machinery/snow_machine` · 1

| Название | Путь DM |
|---|---|
| snow machine | `/obj/machinery/snow_machine` |

### `/obj/machinery/space_heater` · 1

| Название | Путь DM |
|---|---|
| space heater | `/obj/machinery/space_heater` |

### `/obj/machinery/sparker` · 1

| Название | Путь DM |
|---|---|
| Mounted igniter | `/obj/machinery/sparker` |

### `/obj/machinery/status_display` · 12

| Название | Путь DM |
|---|---|
| status display | `/obj/machinery/status_display` |
| status display | `/obj/machinery/status_display/directional` |
| status display | `/obj/machinery/status_display/directional/east` |
| status display | `/obj/machinery/status_display/directional/north` |
| status display | `/obj/machinery/status_display/directional/south` |
| status display | `/obj/machinery/status_display/directional/west` |
| supply status display | `/obj/machinery/status_display/supply_display` |
| supply status display | `/obj/machinery/status_display/supply_display/directional` |
| supply status display | `/obj/machinery/status_display/supply_display/directional/east` |
| supply status display | `/obj/machinery/status_display/supply_display/directional/north` |
| supply status display | `/obj/machinery/status_display/supply_display/directional/south` |
| supply status display | `/obj/machinery/status_display/supply_display/directional/west` |

### `/obj/machinery/syndicatebomb` · 12

| Название | Путь DM |
|---|---|
| syndicate bomb | `/obj/machinery/syndicatebomb` |
| generic summoning badmin bomb | `/obj/machinery/syndicatebomb/badmin` |
| clown bomb | `/obj/machinery/syndicatebomb/badmin/clown` |
| clown bomb | `/obj/machinery/syndicatebomb/badmin/clown/shuttle_loan` |
| D.V.O.R.A.K's Doomsday Device | `/obj/machinery/syndicatebomb/doomsday` |
| emp bomb | `/obj/machinery/syndicatebomb/emp` |
| bomb | `/obj/machinery/syndicatebomb/empty` |
| spider clan bomb | `/obj/machinery/syndicatebomb/ninja` |
| spider clan EMP bomb | `/obj/machinery/syndicatebomb/ninja/emp` |
| spider bomb | `/obj/machinery/syndicatebomb/ninja/spiders` |
| syndicate bomb | `/obj/machinery/syndicatebomb/shuttle_loan` |
| training bomb | `/obj/machinery/syndicatebomb/training` |

### `/obj/machinery/tcomms` · 10

| Название | Путь DM |
|---|---|
| Telecommunications Device | `/obj/machinery/tcomms` |
| Telecommunications Core | `/obj/machinery/tcomms/core` |
| Telecommunications Core | `/obj/machinery/tcomms/core/station` |
| Telecommunications Relay | `/obj/machinery/tcomms/relay` |
| Telecommunications Relay | `/obj/machinery/tcomms/relay/cc` |
| Telecommunications Relay | `/obj/machinery/tcomms/relay/dvorak` |
| Telecommunications Relay | `/obj/machinery/tcomms/relay/engineering` |
| Telecommunications Relay | `/obj/machinery/tcomms/relay/mining` |
| Telecommunications Relay | `/obj/machinery/tcomms/relay/ruskie` |
| Telecommunications Relay | `/obj/machinery/tcomms/relay/start_off` |

### `/obj/machinery/telecomms` · 1

| Название | Путь DM |
|---|---|
| machinery | `/obj/machinery/telecomms` |

### `/obj/machinery/telepad` · 2

| Название | Путь DM |
|---|---|
| telepad | `/obj/machinery/telepad` |
| telepad | `/obj/machinery/telepad/upgraded` |

### `/obj/machinery/telepad_cargo` · 1

| Название | Путь DM |
|---|---|
| cargo telepad | `/obj/machinery/telepad_cargo` |

### `/obj/machinery/teleport` · 20

| Название | Путь DM |
|---|---|
| teleport | `/obj/machinery/teleport` |
| teleporter hub | `/obj/machinery/teleport/hub` |
| teleporter hub | `/obj/machinery/teleport/hub/upgraded` |
| permanent teleporter | `/obj/machinery/teleport/perma` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/cerestation` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/cerestation/brig` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/cerestation/cargo` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/cerestation/departures` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/cerestation/engineering` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/cerestation/medbay` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/cerestation/science` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/cerestation/service` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/omegastation` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/omegastation/gamma_armory1` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/omegastation/gamma_armory2` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/omegastation/sec1` |
| permanent teleporter | `/obj/machinery/teleport/perma/preset/omegastation/sec2` |
| station | `/obj/machinery/teleport/station` |
| station | `/obj/machinery/teleport/station/upgraded` |

### `/obj/machinery/the_singularitygen` · 2

| Название | Путь DM |
|---|---|
| Gravitational Singularity Generator | `/obj/machinery/the_singularitygen` |
| energy ball generator | `/obj/machinery/the_singularitygen/tesla` |

### `/obj/machinery/ticket_machine` · 1

| Название | Путь DM |
|---|---|
| ticket machine | `/obj/machinery/ticket_machine` |

### `/obj/machinery/transformer` · 7

| Название | Путь DM |
|---|---|
| Automatic Robotic Factory 5000 | `/obj/machinery/transformer` |
| genetic scrambler | `/obj/machinery/transformer/dnascrambler` |
| Auto-equipper 9000 | `/obj/machinery/transformer/equipper` |
| genetic blueprint applier | `/obj/machinery/transformer/gene_applier` |
| Mimetech Greyscaler | `/obj/machinery/transformer/mime` |
| species transmogrifier | `/obj/machinery/transformer/transmogrifier` |
| Automatic X-Ray 5000 | `/obj/machinery/transformer/xray` |

### `/obj/machinery/treadmill_monitor` · 1

| Название | Путь DM |
|---|---|
| Treadmill Monitor | `/obj/machinery/treadmill_monitor` |

### `/obj/machinery/turretid` · 4

| Название | Путь DM |
|---|---|
| turret control panel | `/obj/machinery/turretid` |
| turret control panel | `/obj/machinery/turretid/lethal` |
| turret control panel | `/obj/machinery/turretid/stun` |
| turret control panel | `/obj/machinery/turretid/syndicate` |

### `/obj/machinery/vox_shop` · 1

| Название | Путь DM |
|---|---|
| Киконсоль Закиказов | `/obj/machinery/vox_shop` |

### `/obj/machinery/vox_trader` · 1

| Название | Путь DM |
|---|---|
| Расчичетчикик | `/obj/machinery/vox_trader` |

### `/obj/machinery/washing_machine` · 1

| Название | Путь DM |
|---|---|
| washing machine | `/obj/machinery/washing_machine` |

### `/obj/machinery/wish_granter_dark` · 1

| Название | Путь DM |
|---|---|
| Исполнитель Желаний | `/obj/machinery/wish_granter_dark` |
