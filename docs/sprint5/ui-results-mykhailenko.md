# Sprint 5 — Результати UI-07 та UI-08 (Михайленко Р.)

**Дата/час:** 08.12.2026, завершення 14:03:46 (UTC+02:00, Київ)  
**Виконавець:** Михайленко Ростислав (КТ, відповідальний за UI-07/UI-08)  
**Тип перевірки:** повторний запуск UI/WebDriver-тестів Sprint 4 на поточному **зовнішньому demo-застосунку**  
**Результат:** **2/2 PASS**, Failures = **0**, Errors = **0**, Skipped = **0**, `BUILD SUCCESS`, процес Maven = **0**  
**Джерело фактичних даних:** консольний вивід PowerShell, наданий виконавцем 08.12.2026.  
**Статус доказів:** агрегований підсумок підтверджено консольним виводом; локальні файли Surefire XML/TXT та повний лог поки **не додані до репозиторію**.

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

## Локальні докази та подальші дії

- Повний консольний лог на ПК виконавця: `C:\Users\Admin\AppData\Local\Temp\staynow-ui07-ui08.log`.
- XML/TXT Maven Surefire після запуску за замовчуванням: `D:\lab5Tzyaps\StayNow-project\target\surefire-reports\TEST-ua.kpi.tzyapz.staynow.ui.MykhailenkoUiTest.xml` і однойменний `.txt` файл.
- Для повного архівування потрібно додати **саме ці файли**, перевіривши дату та SHA запуску, до погодженої папки артефактів Sprint 5; не замінювати ними XML-звіти **v2 JUnit**, які має підготувати Міроненко М.
- Окремо залишаються до перевірки demo Issues [#8](https://github.com/borismaria09-byte/StayNow-project/issues/8), [#9](https://github.com/borismaria09-byte/StayNow-project/issues/9), [#10](https://github.com/borismaria09-byte/StayNow-project/issues/10) та module Issues [#12](https://github.com/borismaria09-byte/StayNow-project/issues/12), [#13](https://github.com/borismaria09-byte/StayNow-project/issues/13).
- **Цей результат не є запуском JUnit-тестів на модулі v2** та не може замінювати перший прогін п'яти класів Sprint 4, призначений Міроненку М.

**Висновок:** індивідуальний UI-набір Михайленка Р. у Sprint 5 пройшов **2/2 без Failures, Errors або Skipped**.
