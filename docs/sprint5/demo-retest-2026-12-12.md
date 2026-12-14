# Sprint 5 — підсумки ретестів 16 дефектів

У зведенні є результати для шести дефектів модуля та десяти demo-дефектів Sprint 3–4. До контрольної перевірки 14 дефектів від 12.12.2026 додано окремі ретести demo #6 від 13.12.2026 та #7 від 12.12.2026. Для п’яти дефектів зведення спирається на первинні командні ретести Sprint 5.

## Модуль StayNow v2

Тести Sprint 4 на погодженому коміті [`65d6a84`](https://github.com/borismaria09-byte/StayNow-project/commit/65d6a84ab85b8c79749ff102334c13337160bd4b) повторно виконано на Linux із Java 21, ECJ 3.38.0 та JUnit Platform Console 1.10.2. Дев’ять тестових методів дали **22 виконання, 19 Passed і 3 Failed**. Основний Windows-прогін у репозиторії збережено. [Новий лог JUnit](evidence/retest-2026-12-12/module-junit.log) · [Surefire Windows](surefire-v2-windows/junit-v2/)

| Issue | Тести | Результат від 12.12.2026 |
|---|---|---|
| [#12](https://github.com/borismaria09-byte/StayNow-project/issues/12) | UT-17 | **Reopened.** Для дати заїзду в минулому список помилок порожній. |
| [#13](https://github.com/borismaria09-byte/StayNow-project/issues/13) | UT-19 | **Verified/Closed.** Вартість округлюється за HALF_UP. |
| [#19](https://github.com/borismaria09-byte/StayNow-project/issues/19) | UT-13 | **Verified/Closed.** Бронювання рівно на 30 ночей прийнято. |
| [#25](https://github.com/borismaria09-byte/StayNow-project/issues/25) | UT-08, UT-11 | **Reopened.** Дві перевірки для скасування за 7 днів отримали 500,00 грн за очікуваних 0,00 грн. |
| [#26](https://github.com/borismaria09-byte/StayNow-project/issues/26) | UT-12 | **Verified/Closed.** Стикові дати приймаються, а перетини відхиляються. |
| [#28](https://github.com/borismaria09-byte/StayNow-project/issues/28) | UT-07, UT-10, UT-14 | **Verified/Closed.** Пройшли перевірки п’ятничної надбавки й підсумкової ціни. |

## Зовнішній demo Restful Booker Platform

| Issue | Дата й джерело | Фактичний результат |
|---|---|---|
| [#1](https://github.com/borismaria09-byte/StayNow-project/issues/1) | 09.12.2026, Проценко Давид | **STILL OPEN.** У меню адмінпанелі відсутні Help і Documentation. [Звіт](demo-retest-protsenko.md) |
| [#2](https://github.com/borismaria09-byte/StayNow-project/issues/2) | 12.12.2026, контроль на demo у віддаленому Chrome | **Відтворено.** Після підтвердження Single на 26–28.12.2026 та пошуку на 27–29.12.2026 картка того самого номера `/reservation/1` лишилася доступною. Попередні позитивні ретести 08–09.12 збережено як історичні. Рішення КТ від 14.12.2026: **Reopened (Major/P2)**, контрольний TC-006 — FAIL. [Коментар з рішенням і доказом](https://github.com/borismaria09-byte/StayNow-project/issues/2#issuecomment-7709863463). [Результат пошуку](evidence/retest-2026-12-12/demo-02-overlap.jpg) |
| [#3](https://github.com/borismaria09-byte/StayNow-project/issues/3) | 08.12.2026, Міроненко Микита | **STILL OPEN.** За обмеження 2G зафіксовано 13 966,7 мс при порозі 3 000 мс. [Виміри](evidence/mironenko/TC-007.json) |
| [#4](https://github.com/borismaria09-byte/StayNow-project/issues/4) | 09.12.2026, Проценко Давид | **STILL OPEN.** Гостьова картка нового номера за £150 показала тип Single без заданої в адмінпанелі назви. [Звіт](demo-retest-protsenko.md) · [Скриншот](protsenko/issue-04-tc-026.jpg) |
| [#5](https://github.com/borismaria09-byte/StayNow-project/issues/5) | 09.12.2026, Проценко Давид | **STILL OPEN.** Клік по бронюванню в Report не відкрив деталі й дії видалення. [Звіт](demo-retest-protsenko.md) · [Скриншот](protsenko/issue-05-tc-029.jpg) |
| [#6](https://github.com/borismaria09-byte/StayNow-project/issues/6) | 13.12.2026, відповідальний Міроненко Микита | **STILL OPEN.** У Admin → Report неможливо задати довільний діапазон дат. Next і Back перемикають місяць. [Скриншот](evidence/retest-2026-12-13/demo-06-report-calendar.jpg) · [Коментар ретесту](https://github.com/borismaria09-byte/StayNow-project/issues/6#issuecomment-7677028746) |
| [#7](https://github.com/borismaria09-byte/StayNow-project/issues/7) | 12.12.2026, відповідальний за результат Міроненко Микита | **STILL OPEN.** Контактна форма й форма бронювання відрізняються оформленням полів і повідомленнями валідації. [Запис ретесту](demo-retest-mironenko.md) · [Коментар ретесту](https://github.com/borismaria09-byte/StayNow-project/issues/7#issuecomment-7676941221) |
| [#8](https://github.com/borismaria09-byte/StayNow-project/issues/8) | 12.12.2026, контроль на demo у віддаленому Chrome | **STILL OPEN.** Після Check Availability із заїздом 24.12.2026 і виїздом 13.12.2026 відображалися три доступні картки. Інтерфейс не показав помилки порядку дат. [Скриншот](evidence/retest-2026-12-12/demo-08-reversed-dates.jpg) |
| [#9](https://github.com/borismaria09-byte/StayNow-project/issues/9) | 08.12.2026, Михайленко Ростислав | **NOT REPRODUCED.** Після 29 хв без дій розділ Messages відкрився без повторного входу. Джерело містить текстове підтвердження виконавця. [Звіт](demo-retest-mykhailenko.md#issue-9--перевірка-тривалості-сесії-адміністратора) |
| [#10](https://github.com/borismaria09-byte/StayNow-project/issues/10) | 12.12.2026, контроль на demo у віддаленому Chrome | **Конфлікт усе ще обробляється некоректно.** Друга вкладка показала Booking Confirmed для того самого Single і дат 26–28.12.2026 після підтвердження першої броні. Раніше в цьому сценарії фіксували загальну сторінку помилки. Зафіксовано поведінку інтерфейсу. [Друге підтвердження](evidence/retest-2026-12-12/demo-10-second-confirmation.jpg) |

## Актуалізація КТ від 14.12.2026

Issue #2 повторно відкрито за новішим результатом контрольної перевірки 12.12.2026. Основний прогін 08–10.12 (33/39 manual, 56/67 артефактів) не перезаписується; актуалізований зріз останнього результату кожного кейса з TC-006 = FAIL становить 32/39 manual і 55/67 = 82,09%. Це не новий повний прогін. Покриття вимог 36/40 (High 20/21), E та A незмінні. У трекері 17 унікальних Issues: 13 Open/Reopened, 4 Closed/Verified; #33 виключено як дублікат #31. Фінальне продуктове рішення — NO-GO.
