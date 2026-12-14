# Sprint 5 — Результати UI-07 та UI-08 (Михайленко Р.)

**Дата/час:** 08.12.2026, завершення 14:03:46 (UTC+02:00, Київ)  
**Виконавець:** Михайленко Ростислав (КТ, відповідальний за UI-07/UI-08)  
**Тип перевірки:** повторний запуск UI/WebDriver-тестів Sprint 4 на поточному **зовнішньому demo-застосунку**  
**Результат:** **2/2 PASS**, Failures = **0**, Errors = **0**, Skipped = **0**, `BUILD SUCCESS`, процес Maven = **0**  
**Джерело фактичних даних:** консольний вивід PowerShell, наданий виконавцем 08.12.2026.  
**Статус доказів:** первинний індивідуальний прогін 08.12 підтверджено консольним виводом PowerShell; його повний локальний лог не збережено в репозиторії. Окремо на `main` збережено Windows Surefire XML/TXT для `MykhailenkoUiTest` (2 tests, 0 failures, 0 errors, 0 skipped) як частину загального UI-прогону 09.12. Це додатковий архівний доказ, а не первинний лог 08.12.

## Середовище і версія

| Параметр | Фактичне значення |
|---|---|
| Git SHA після `git pull --ff-only origin main` | `62f3b71dfbacaf03feec77e572127e0d5a4bf697` |
| Git-оновлення | `65d6a84..62f3b71`, Fast-forward |
| Робочий каталог | `D:\lab5Tzyaps\StayNow-project` (кореневий Maven-проєкт **v1**) |
| Maven-проєкт | `ua.kpi.tzyapz:staynow-module:1.0.0` |
| ОС | Windows 11, build 26300 |
| Java / Maven | Microsoft OpenJDK 21.0.13.0.2 LTS / Apache Maven 3.10.0 |
| Google Chrome | `158.0.8127.108` |
| Selenium | `4.21.0` (з `pom.xml`) |
| Сайт перевірки | `https://automationintesting.online/` |

## Команда

```powershell
cd "D:\lab5Tzyaps\StayNow-project"
git status --short
git pull --ff-only origin main
git rev-parse HEAD

$mvn = "$env:USERPROFILE\Downloads\apache-maven-3.10.0-bin\apache-maven-3.10.0\bin\mvn.cmd"
$log = "$env:TEMP\staynow-ui07-ui08.log"
& $mvn "-Dtest=MykhailenkoUiTest" "-DexcludedGroups=none" test 2>&1 |
    Tee-Object -FilePath $log
```

## Висновки за сценаріями

| ID | Вимога, TC | Сценарій | Результат |
|---|---|---|---|
| **UI-07** | F-80 / TC-020 | Авторизований адміністратор переходить до `/admin/rooms`; відображається Logout | **PASS** |
| **UI-08** | F-70 / TC-014 | Успішне надсилання контактної форми; повідомлення подяки містить ім'я й тему, форма зникає | **PASS** |

Вивід Surefire:

```text
Running ua.kpi.tzyapz.staynow.ui.MykhailenkoUiTest
Tests run: 2, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 28.31 s
BUILD SUCCESS
Total time: 42.625 s
Finished at: 2026-12-08T14:03:46+02:00
Maven exit code: 0
```

**Попередження:** Selenium/CDP не знайшов реалізацію для Chrome 158 (`Unable to find CDP implementation matching 158`). Це попередження, не помилка тестів; обидва сценарії виконано успішно.

## Докази та подальші дії

- Первинний PowerShell-лог індивідуального запуску 08.12.2026 зберігався локально: `C:\Users\Admin\AppData\Local\Temp\staynow-ui07-ui08.log`. Сам файл у репозиторій не додано.
- Додатковий архівний Windows Surefire-звіт для того самого класу тестів збережено в репозиторії:
  - [XML: MykhailenkoUiTest](surefire-v2-windows/webdriver-demo/TEST-ua.kpi.tzyapz.staynow.ui.MykhailenkoUiTest.xml)
  - [TXT: MykhailenkoUiTest](surefire-v2-windows/webdriver-demo/ua.kpi.tzyapz.staynow.ui.MykhailenkoUiTest.txt)
  - Результат у збереженому звіті: 2 tests, 0 failures, 0 errors, 0 skipped.
- Збережений XML/TXT належить до окремого загального Windows UI-прогону 09.12.2026. Його не слід подавати як оригінальний лог індивідуального запуску 08.12.2026.
- Повторні перевірки demo Issues [#8](https://github.com/borismaria09-byte/StayNow-project/issues/8), [#9](https://github.com/borismaria09-byte/StayNow-project/issues/9), [#10](https://github.com/borismaria09-byte/StayNow-project/issues/10) описані окремо в [demo-retest-mykhailenko.md](demo-retest-mykhailenko.md). Module Issues [#12](https://github.com/borismaria09-byte/StayNow-project/issues/12) і [#13](https://github.com/borismaria09-byte/StayNow-project/issues/13) підтверджуються Windows Surefire для JUnit v2.
- **Цей результат не є запуском JUnit-тестів на модулі v2** та не може замінювати перший прогін п'яти класів Sprint 4, призначений Міроненку М.

**Висновок:** індивідуальний UI-набір Михайленка Р. у Sprint 5 пройшов **2/2 без Failures, Errors або Skipped**; додатковий архівний Windows Surefire-звіт також підтверджує 2/2 Passed.
