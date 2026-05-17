# CI Lab Bash Variant 24

Учебный проект для лабораторной работы по CI/CD с GitHub Actions.

Вариант 24:

- Язык программирования: Bash
- Линтер: ShellCheck
- Тесты: Bats
- Сборка/проверка: bash -n

## Структура проекта

```text
.
├── .github/workflows/ci.yml
├── bin/demo.sh
├── src/math_utils.sh
├── src/text_utils.sh
└── test/*.bats
```

## Локальный запуск

Проверка синтаксиса:

```bash
bash -n src/*.sh
bash -n bin/*.sh
```

Запуск демонстрационного скрипта:

```bash
./bin/demo.sh
```

Линтинг при установленном ShellCheck:

```bash
shellcheck src/*.sh bin/*.sh
```

Тесты при установленном Bats:

```bash
bats test
```
