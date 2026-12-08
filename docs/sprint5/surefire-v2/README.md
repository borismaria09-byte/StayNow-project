# Контрольний прогін регресії Sprint 5

Прогін виконано 08.12.2026 на погодженому коміті [`65d6a84`](https://github.com/borismaria09-byte/StayNow-project/commit/65d6a84ab85b8c79749ff102334c13337160bd4b). Середовище прогону — Linux x86_64, Debian OpenJDK 21.0.13.1, Apache Maven 3.9.9, Surefire 3.2.5, Chromium Headless Shell і ChromeDriver 156.0.8078.129. Тут збережено 10 пар вихідних XML і TXT цього контрольного прогону.

| Набір | Період | Виконань | Passed | Failures | Errors | Skipped |
|---|---|---:|---:|---:|---:|---:|
| JUnit | Sprint 4, v1 | 59 | 48 | 11 | 0 | 0 |
| JUnit | Sprint 5, v2 | 59 | 53 | 6 | 0 | 0 |
| WebDriver | Sprint 4, фінальний прогін 20.11 | 8 | 8 | 0 | 0 | 0 |
| WebDriver | Sprint 5, поточний demo | 8 | 8 | 0 | 0 | 0 |
| Усі автотести | Sprint 5 | 67 | 61 | 6 | 0 | 0 |

Порівняння всіх 59 JUnit-виконань за класом, методом і номером набору даних дало 45 Passed → Passed, 8 Failed → Passed, 3 Passed → Failed і 3 Failed → Failed. Три нові падіння мають спільну причину. Вони пов’язані з листопадовим тарифом [#31](https://github.com/borismaria09-byte/StayNow-project/issues/31).

Для JUnit робочий каталог — `code/modules/staynow/v2`. Там застосовано POM v2 і зібрано звіти з `target/surefire-reports/`. WebDriver виконано на `automationintesting.online` тим самим набором Sprint 4. Для цього окремого прогону параметр `-f` вказував на кореневий POM, у якому містяться UI-тести. Звіти WebDriver зібрано з кореневого `target/surefire-reports/`. Попередження Selenium про версію Chrome DevTools Protocol не вплинули на підсумок цього прогону.

[Звіти v1 та пояснення baseline](../surefire-v1/README.md) · [Фінальний UI-прогін Sprint 4](../../sprint4/surefire-summary.md)
