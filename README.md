# САПР. Лабораторная работа № 2

Мастер и ведомое устройство APB на SystemVerilog. В первом задании запись младшего бита в регистр `0x0` выбирает `0xAAAAAAAA` или `0x55555555`. Во втором задании используются четыре 32-битных регистра.

| Смещение | Данные |
| --- | --- |
| `0x0` | Номер в списке |
| `0x4` | Дата в BCD, ДДММГГГГ |
| `0x8` | Первые четыре буквы фамилии в ASCII |
| `0xC` | Первые четыре буквы имени в ASCII |

## Запуск

В PowerShell запустить `run.ps1`, передав номер, дату и по четыре буквы фамилии и имени латиницей. Если `vsim.exe` не в PATH, указать его путь в `-ModelSim`.

```powershell
./run.ps1 -Number 22 -Date 01.01.2000 -Surname TEST -GivenName USER
```

Дата и буквы в команде приведены для примера. Скрипт генерирует `profile.svh` внутри `build/` и запускает оба режима и проверку всех 32 разрядов. При успехе в журнале появляются `PASS lab2 DEMO_MODE=1`, `PASS lab2 DEMO_MODE=0` и `PASS lab2 patterns`. В `build/` сохраняются журнал ModelSim и диаграммы WLF.

## Кодовое покрытие

После запуска ModelSim перейти в каталог `build/` и собрать тесты в Verilator 5.050 или новее.

```sh
verilator --binary --timing --coverage --coverage-per-instance -fno-inline \
  --top-module coverage_top -GEXTENDED=1 -CFLAGS '-O2 -std=gnu++20' \
  apb_master.sv apb_slave.sv apb_tb.sv apb_patterns_tb.sv coverage_top.sv
./obj_dir/Vcoverage_top +verilator+coverage+file+coverage.dat
verilator_coverage --annotate-min 1 --annotate coverage coverage.dat
```

Для прогона без проверки разрядов использовать `-GEXTENDED=0`. При сравнении результатов одного модуля одинаковые точки исходника объединяются по экземплярам.
