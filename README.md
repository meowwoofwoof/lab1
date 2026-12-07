# Лабораторная работа №1
N = 17
Часть 1: вариант 1, модификатор H
Часть 2: вариант 17
Среда: VirtualBox
Linux nazarova 6.14.0-27-generic #27~24.04.1-Ubuntu SMP PREEMPT_DYNAMIC Tue Jul 22 17:38:49 UTC 2 x86_64 x86_64 x86_64 GNU/Linux
NASM version 2.16.01
gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0
Copyright (C) 2023 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Ubuntu clang version 18.1.3 (1ubuntu1)
Target: x86_64-pc-linux-gnu
Thread model: posix
InstalledDir: /usr/bin
GNU gdb (Ubuntu 15.1-1ubuntu1~24.04.1) 15.1
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
GNU Make 4.3
Built for x86_64-pc-linux-gnu
Copyright (C) 1988-2020 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
GNU ld (GNU Binutils for Ubuntu) 2.42
Copyright (C) 2024 Free Software Foundation, Inc.
This program is free software; you may redistribute it under the terms of
the GNU General Public License version 3 or (at your option) a later version.
This program has absolutely no warranty.
valgrind-3.22.0
Python 3.12.3


## Часть 1. Программирование на ассемблере без libc

### Индивидуальное задание

Номер студента: N = 17.
Вариант: 1.
Модификатор: H (рекурсия).

Задача: подсчитать количество единиц в двоичной
записи 32-битного беззнакового числа.

Максимальный результат равен 32, поэтому для
хранения результата достаточно одного байта.

### Структура проекта

- main.asm — основной ассемблерный модуль.
- check.py — независимая внешняя проверка.
- reference.c — реализация алгоритма на C.
- driver.c — вспомогательная программа для измерений.
- measure.py — измерение инструкций ассемблерных функций.
- measure_c.py — измерение инструкций C-функций.
- Makefile — автоматизация сборки и экспериментов.
- analysis/ — результаты измерений и листинги.

### Сборка и запуск

Все команды выполняются из каталога part1.

    cd ~/lab1/part1
    make all
    ./main
    echo $?

Код завершения 0 означает совпадение результатов
двух реализаций, код 1 — наличие расхождений.

Программа собирается без libc, с точкой входа
_start и статической компоновкой без PIE.

### Описание алгоритмов

Базовая реализация solve_base последовательно
проверяет все 32 бита входного числа с помощью
побитовой маски и логического сдвига вправо.

Модифицированная реализация solve_mod использует
рекурсию. На каждом уровне сохраняется младший
бит числа, после чего выполняется рекурсивный
вызов для числа, сдвинутого вправо на один бит.

Базовый случай рекурсии — входное значение 0.

Аргумент передается через EDI, результат
возвращается через EAX.

Рекурсивная функция соблюдает System V AMD64 ABI,
сохраняет RBX и RBP и обеспечивает выравнивание
стека перед вызовами.

### Самопроверка

    make test

Режим самопроверки включается при ассемблировании
определением SELFTEST.

Используется собственный генератор Xorshift32.
Зерно по умолчанию: 123456789.

Запуск с другим зерном:

    make test SEED=987654321

Самопроверка включает:

- 10 граничных значений;
- 32 степени двойки;
- 1 000 000 псевдослучайных значений.

Всего: 1 000 042 тестовых входа.

Количество расхождений: 0.

### Внешняя независимая проверка

    make check

Проверка реализована на Python с использованием GDB.
Входные данные изменяются в памяти без пересборки.
Адреса определяются по именам символов, размеры —
по таблице символов исполняемого файла.

Независимый эталон вычисляет количество единиц
через bin(value).count("1").

Все внешние тесты пройдены успешно.

### Исследование машинного кода

    make compare
    make listings
    make measure

Результаты сохраняются в каталоге analysis.

| Реализация | Размер, байт | x=13 | x=4294967295 |
|---|---:|---:|---:|
| solve_base | 21 | 195 | 195 |
| solve_mod | 38 | 75 | 523 |
| GCC -O2 | 33 | 198 | 198 |
| Clang -O2 | 220 | 80 | 80 |
| Clang без развёртки | 30 | 196 | 196 |

В двух последних столбцах указано количество
выполненных машинных инструкций.

Флаги ассемблирования:
-f elf64 -g -F dwarf

Флаги компоновки:
-static -no-pie

Флаги компиляции C:
-O2 -march=x86-64 -mno-popcnt -fno-stack-protector

Для эксперимента с отключением развёртки
дополнительно используется -fno-unroll-loops.

Флаги сборки вспомогательной программы:
-O0 -g -no-pie

### Исследование оптимизаций

GCC сохраняет цикл из 32 итераций.

Clang применяет полную развёртку цикла,
а также использует инструкции BT и ADC.

При отключении развёртки размер машинного
кода Clang уменьшается с 220 до 30 байт,
а количество выполненных инструкций
увеличивается с 80 до 196.

### Исследование рекурсии

Максимальная глубина рекурсии — 33 вызова,
включая базовый случай.

На каждом небазовом уровне используется
32 байта стека с учетом адреса возврата.

Дополнительный расход стека на входе
в самый глубокий вызов составляет 1024 байта
относительно входа в первый вызов.

Для воспроизведения эксперимента:

    gdb ./main
    set pagination off
    break _start
    run
    set {unsigned int}&input = 4294967295
    break *solve_mod if $edi == 0
    continue
    bt
    info registers rsp rbp rbx edi
    x/16gx $rsp
    p/x ((unsigned long)$rsp & 0xf)

Ожидаемое значение остатка от деления RSP
на 16 при входе в функцию — 8.

### Очистка

    make clean

Удаляются скомпилированные объектные
и исполняемые файлы. Исходный код и результаты
экспериментов сохраняются.
