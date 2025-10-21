# Руководство по обновлению зависимостей

## Проблема

В текущий момент окружение не имеет доступа к npm registry (registry.yarnpkg.com), поэтому обновление зависимостей невозможно.

## Текущие зависимости

### Production Dependencies
- `consola`: ^3.4.2

### Development Dependencies
- `@types/esm`: ^3.2.2
- `@types/node`: ^22.15.17
- `@typescript-eslint/eslint-plugin`: ^8.32.0
- `@typescript-eslint/parser`: ^8.32.0
- `@viapip/eslint-config`: ^0.1.1
- `@yarnpkg/doctor`: ^4.0.3
- `changelogen`: ^0.6.1
- `eslint`: ^9.26.0
- `jsonc-eslint-parser`: ^2.4.0
- `lint-staged`: ^15.5.2
- `pkgroll`: ^2.12.2
- `simple-git-hooks`: ^2.13.0
- `tslib`: ^2.8.1
- `tsx`: ^4.19.4
- `typescript`: ^5.8.3
- `esm`: ^3.2.25
- `esno`: ^4.8.0

## Как обновить зависимости когда появится сеть

### Вариант 1: Используя готовый скрипт

```bash
chmod +x update-deps.sh
./update-deps.sh
```

Этот скрипт:
1. Обновит все зависимости до последних версий
2. Запустит typecheck для проверки типов TypeScript
3. Запустит build для проверки сборки
4. Запустит линтер для проверки стиля кода
5. Протестирует запуск dev скрипта

### Вариант 2: Ручное обновление

```bash
# Обновить все зависимости
yarn up '*'

# Проверить что код компилируется
yarn typecheck

# Собрать проект
yarn build

# Проверить линтером
yarn lint

# Протестировать запуск
yarn dev
```

### Вариант 3: Обновление отдельных пакетов

Если нужно обновить только определенные пакеты:

```bash
# Обновить конкретный пакет
yarn up <package-name>

# Например:
yarn up typescript
yarn up eslint
```

## Проверка после обновления

После обновления зависимостей обязательно проверьте:

1. **TypeScript компиляция**: `yarn typecheck`
2. **Сборка проекта**: `yarn build`
3. **Линтинг**: `yarn lint`
4. **Запуск**: `yarn dev`

## Коммит изменений

После успешного обновления и проверки:

```bash
git add package.json yarn.lock
git commit -m "chore: update dependencies to latest versions

- Updated all dependencies to their latest versions
- Verified typecheck, build, and lint pass
- Tested dev script runs correctly

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>"

git push -u origin claude/update-dependencies-011CUKpnZLRsoHkAHtygJddJ
```

## Ожидаемые обновления

При наличии подключения к сети будут обновлены все зависимости до последних совместимых версий согласно семантическому версионированию (semver), указанному в package.json с помощью символа `^`.
