# Ручна регресія Sprint 5

Перевірки виконано 08.12.2026 на навчальному стенді `automationintesting.online`. Для функціональних кейсів використовувався Chrome. Вимірювання мережі виконано в Chromium 156.0.8078.129. Початкові результати взято з [журналу Sprint 3](../sprint3/execution-log.xlsx).

| Кейс | Результат | Спостереження |
|---|---|---|
| TC-001 | Passed | Видно назву, опис готелю й Book Now. Rooms, Booking і Contact переходять до відповідних розділів. Admin відкриває форму входу. |
| TC-002 | Passed | Картка Single містить £100 за ніч, опис і TV, WiFi, Safe. Посилання відкриває Single Room з датами 20–22.11.2026 в URL. |
| TC-003 | Passed | На 05–07.04.2027 створено тестове бронювання Single. Після оновлення доступні Double і Suite, Single відфільтровано. |
| TC-004 | Passed | Поточний клієнтський маршрут `/ui-api/room` з датами 20–22.11.2026 повернув HTTP 200 за 44,4 мс із лімітом 2000 мс. У кейсі Sprint 3 зазначено попередній маршрут `/api/room`. [Вимірювання](evidence/mironenko/TC-004.json) |
| TC-005 | Passed | Після прокручування до Send Us a Message всі шість посилань навігації залишились у видимій шапці. |
| TC-006 | Passed | Після появи доступного Single за £100 підтверджено бронювання на 10–12.03.2027. Після оновлення фільтра на 11–13.03.2027 картки цього номера немає. Double і Suite залишилися в результатах. [Issue #2](https://github.com/borismaria09-byte/StayNow-project/issues/2) |
| TC-007 | Failed | Профіль 2G Custom 250/50 кбіт/с, затримка 300 мс, кеш вимкнено. Завантаження тривало 13 966,7 мс за ліміту 3000 мс. [Вимірювання](evidence/mironenko/TC-007.json) · [Issue #3](https://github.com/borismaria09-byte/StayNow-project/issues/3) |
| TC-008 | Passed | На сторінці Single є опис, зручності, календар, Room Policies і Price Summary. |
| TC-009 | Passed | Початкові дати 01–03.12.2026 минули. Для доступного інтервалу 15–17.01.2027 отримано Booking Confirmed із правильними датами. |
| TC-010 | Passed | Дати 10–12.12.2026 вибрано в гостьовій формі. На сторінці першого доступного номера Double показано календар December 2026 і позначку Selected. |
| TC-011 | Passed | Чотири поля в формі доступні для вводу. Cancel закриває форму і повертає Reserve Now. |
| TC-012 | Passed | Замість минулих дат вибрано 15–17.01.2027. Single показав £200 за дві ночі, £25 Cleaning fee, £15 Service fee та £240 разом. |
| TC-013 | Passed | Для доступного інтервалу 15–17.01.2027 форма відхилила `invalid_email` і телефон із трьох цифр. Показано окремі помилки email і довжини телефону. |
| TC-014 | Passed | Після відправки валідних даних форма зникла, відобразилася подяка з ім’ям і темою. |
| TC-015 | Passed | Картка Single містить зображення, назву, опис, зручності з іконками, £100 per night і Book now. |
| TC-016 | Passed | Порожня форма показала п’ять повідомлень `may not be blank`. Форма залишилася на сторінці. |
| TC-017 | Passed | Над Reserve Now відображено повідомлення валідації порожніх полів. Підтвердження бронювання не з’явилося. |
| TC-018 | Passed | Тема із трьох символів відхилена. Форма залишилася на сторінці й показала допустиму довжину 5–100 символів. |
| TC-019 | Failed | Після входу в меню є Rooms, Report, Branding, Messages і Front Page. Help або Documentation відсутні. Logout відкриває гостьову сторінку, а повторний перехід до Admin показує Login. [Issue #1](https://github.com/borismaria09-byte/StayNow-project/issues/1) |
| TC-020 | Passed | Після правильного входу відкрився `/admin/rooms`, у шапці з’явився Logout. Результат також підтверджує [UI-07](ui-results-mykhailenko.md). |
| TC-026 | Failed | Під час ретесту з позначенням 999-Mir-S5 створено Single за £150. Гостьова картка нового номера доступна, але в ній показано лише тип Single. Назва з адмінпанелі відсутня. [Issue #4](https://github.com/borismaria09-byte/StayNow-project/issues/4) |
| TC-029 | Failed | Під час ретесту підтверджено бронювання Single на 21–22.12.2026. Запис з’явився в Report. Клік залишає календар відкритим без деталей, Delete і Cancel. [Issue #5](https://github.com/borismaria09-byte/StayNow-project/issues/5) |

## Повторна перевірка призначених дефектів

| Issue | Дата й виконавець | Висновок | Доказ |
|---|---|---|---|
| [#25](https://github.com/borismaria09-byte/StayNow-project/issues/25) | 08.12.2026, Міроненко Микита | **Reopened** | UT-08 і граничний випадок UT-11 для 7 днів повертають 500,00 грн замість 0,00. Рішення КТ підтверджено за [Windows Surefire](surefire-v2-windows/junit-v2/). |
| [#28](https://github.com/borismaria09-byte/StayNow-project/issues/28) | 08.12.2026, Міроненко Микита | **Verified/Closed** | Усі випадки UT-07, UT-10 й UT-14 пройшли на v2. Рішення КТ підтверджено за [Windows Surefire](surefire-v2-windows/junit-v2/). |
| [#4](https://github.com/borismaria09-byte/StayNow-project/issues/4) | 08.12.2026, Міроненко Микита | **STILL OPEN** за критерієм TC-026 | У Rooms додано 999-Mir-S5, Single, Accessible, £150 і WiFi. В Our Rooms після пошуку на 21–22.12.2026 видно нову картку Single за £150 з посиланням на `/reservation/4`. Назви 999-Mir-S5 на гостьовій картці немає. |
| [#5](https://github.com/borismaria09-byte/StayNow-project/issues/5) | 08.12.2026, Міроненко Микита | **STILL OPEN** | Бронювання SprintFive RetestFive на 21–22.12.2026 підтверджено. У Report видно запис кімнати 101. Після кліку URL лишився `/admin/report`, деталі й дії Delete або Cancel не відобразились. |

## Додаткова перевірка demo #6 і #7

**[#6 — вибір періоду в Report](https://github.com/borismaria09-byte/StayNow-project/issues/6).** Ретест 13.12.2026, віддалений Chrome, Restful Booker Platform demo. Відповідальний за результат — Міроненко Микита, замість запланованого виконавця. Результат — **STILL OPEN**.

У розділі Admin → Report натиснуто дати 13 і 16 грудня 2026 року. Календар не виділив діапазон і не сформував звіту за цими датами. Полів початку й кінця періоду немає. Next переключив календар на січень 2027 року, Back повернув грудень 2026 року. Today, Back і Next керують місячним переглядом. [Скриншот календаря](evidence/retest-2026-12-13/demo-06-report-calendar.jpg).

**[#7 — узгодженість гостьових форм](https://github.com/borismaria09-byte/StayNow-project/issues/7).** Контрольний ретест 12.12.2026 за київським часом, віддалений Chrome, зовнішній demo Restful Booker Platform v2.2. Відповідальний за запис результату — Міроненко Микита. Результат — **STILL OPEN**.

1. У Send Us a Message натиснуто Submit із порожніми полями. Підписи Name, Email, Phone, Subject та Message розміщені над полями. Серед повідомлень є `Name may not be blank` і `Email may not be blank`.
2. У картці Single відкрито Book now → Reserve Now. У формі є placeholders Firstname, Lastname, Email і Phone з іконками. Після повторного Reserve Now з порожніми полями з’явилися `Firstname should not be blank`, `must not be empty` і `size must be between 11 and 21`.

Червоний стиль повідомлень, який зафіксував Давид у TC-032, збігається в обох формах. За U-20 перевіряються також розміщення підписів і формат повідомлень. Ці відмінності відтворилися. Бронювання й повідомлення не створено.
