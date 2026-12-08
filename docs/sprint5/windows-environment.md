# Sprint 5 — Підтвердження тестового середовища Windows 11 (PRE-RUN)

**Дата перевірки:** 08.12.2026  
**Виконавець перевірки:** Михайленко Ростислав (КТ)  
**Мета:** зафіксувати локальне середовище та вихідний стан репозиторію **до запуску тестів v2**.  
**Статус:** середовище перевірено; регресійне тестування v2 **не запускалося**.

## 1. Репозиторій, SHA та робочі каталоги

| Параметр | Перевірене значення |
|---|---|
| Git-репозиторій | [borismaria09-byte/StayNow-project](https://github.com/borismaria09-byte/StayNow-project), `main` |
| Локальний корінь | `D:\lab5Tzyaps\StayNow-project` |
| Стан перед оновленням | `git status --short` — порожній вивід |
| Оновлення | `git pull --ff-only origin main` — **Fast-forward**, успішно |
| `git rev-parse HEAD` після оновлення | `5c93169b9cf261225710499549457fd7df026ed3` |
| Робоча папка **v2** | `D:\lab5Tzyaps\StayNow-project\code\modules\staynow\v2` |
| `Test-Path ".\pom.xml"` у v2 | **True** |

Цей SHA — **знімок підготовчої перевірки**, а не доказ версії майбутнього тестового прогону. Після нових комітів у GitHub SHA зміниться. 
SHA `5c93169b9cf261225710499549457fd7df026ed3` є знімком початкової підготовчої перевірки середовища. Після завершення PRE-RUN підготовки окремо зафіксовано фінальний baseline SHA першого прогону v2 — `65d6a84ab85b8c79749ff102334c13337160bd4b`.

**Фінальний baseline для першого прогону v2:** після завершення PRE-RUN підготовки зафіксовано commit SHA `65d6a84ab85b8c79749ff102334c13337160bd4b`. Саме ця версія використовується як базова для першого регресійного прогону v2. Подальші зміни документації не змінюють зафіксовану версію коду, що тестується.

## 2. Перевірені версії програм

| Компонент | Значення |
|---|---|
| ОС | Microsoft Windows 11 Home Single Language |
| Версія ОС | `10.0.26300`; build **26300**; x64 |
| Java | Microsoft OpenJDK **21.0.13.0.2 LTS** (`21.0.13.0.2+1-LTS`) |
| Java runtime | `C:\Program Files\Microsoft\jdk-21.0.13.21-hotspot` |
| Apache Maven | **3.10.0** |
| Maven home | `C:\Users\Admin\Downloads\apache-maven-3.10.0-bin\apache-maven-3.10.0` |
| Maven time zone / locale | `Europe/Kiev` / `ru_RU`, UTF-8 |
| Google Chrome | **158.0.8127.108** |
| ChromeDriver | Під час цієї підготовчої перевірки **окремо не перевірявся**; Selenium може керувати ним під час майбутнього запуску |

Успішні команди `java -version` та `& $mvn -version` підтверджують доступність Java й Maven. Перша спроба `& $mvn -version` не спрацювала, оскільки PowerShell-змінна `$mvn` ще не була визначена; після її задання Maven успішно вивів версію. **Це не помилка збірки або тестів.**

У `code/modules/staynow/v2/pom.xml` для компіляції визначено Java release 17; інстальована JDK 21 сумісна з таким цільовим рівнем компіляції за умови коректного налаштування Maven.

## 3. Команди підготовчої перевірки (виконано)

```powershell
cd "D:\lab5Tzyaps\StayNow-project"
git status --short
git pull --ff-only origin main
git rev-parse HEAD
cd ".\code\modules\staynow\v2"
Get-Location
Test-Path ".\pom.xml"
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber
java -version
$mvn = "$env:USERPROFILE\Downloads\apache-maven-3.10.0-bin\apache-maven-3.10.0\bin\mvn.cmd"
& $mvn -version
# Версія Chrome через Get-Item ...\chrome.exe та VersionInfo.ProductVersion
```

## 4. Визначені місця журналів майбутніх запусків

Ці шляхи **заплановано**, але результати v2 **ще не сформовано**:

| Артефакт | Запланований шлях |
|---|---|
| Консольний журнал Maven v2 | `$env:TEMP\staynow-v2-test.log` (локальний Windows) |
| Surefire XML/TXT, що згенерує Maven v2 | `D:\lab5Tzyaps\StayNow-project\code\modules\staynow\v2\target\surefire-reports\` |
| Версіонований архів Surefire v2 після запуску | `docs/sprint5/surefire-v2/` |
| Ручний журнал регресії після запуску | `docs/sprint5/regression-log.xlsx` |
| Архів baseline v1 (не змінювати без узгодження) | `docs/sprint5/surefire-v1/` |

**Важливо:** Maven тестів v2 у межах цієї підготовчої перевірки **не викликався**. Команди запуску узгоджуються з `regression-plan.md` та виконуються тільки після рецензії АО Борис Марії. Безпосередньо перед запуском повторно зафіксувати актуальний SHA та час.

## 5. Рішення щодо готовності

**Підготовка Windows-середовища виконана:** підтверджено Git, SHA підготовчого етапу, коректний каталог v2, наявність `pom.xml`, ОС, JDK, Maven, Chrome та шляхи журналів.

**Дозвіл на перший регресійний запуск v2 надано після завершення PRE-RUN рецензії АО Борис Марії.** Усі умови входу, визначені в `regression-plan.md`, закрито. Зафіксований baseline SHA першого прогону: `65d6a84ab85b8c79749ff102334c13337160bd4b`.

Підсумкові результати v2, PASS/FAIL та рішення GO/NO-GO в цьому документі не фіксуються; вони формуються після виконання регресії.
