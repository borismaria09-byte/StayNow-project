# Sprint 5 — рішення КТ за підсумками Windows-регресії

**Керівник тестування:** Михайленко Ростислав (ФБ-41)  
**Дата:** 09.12.2026  
**Основне середовище:** Windows 11, Microsoft OpenJDK 21, Maven 3.10.0, Chrome 158  
**Baseline:** `65d6a84ab85b8c79749ff102334c13337160bd4b`  
**Докази:** [Surefire Windows](surefire-v2-windows/) · [Додатковий контрольний Linux-прогін](surefire-v2/).

## 1. Автоматизована регресія

| Набір | Виконано | Passed | Failures | Errors | Skipped |
|---|---:|---:|---:|---:|---:|
| JUnit v2 | 59 | 53 | 6 | 0 | 0 |
| WebDriver demo | 8 | 8 | 0 | 0 | 0 |
| **Разом** | **67** | **61** | **6** | **0** | **0** |

Основними доказами для Sprint 5 є звіти **Windows** у `surefire-v2-windows/`. Linux-звіти залишено як додатковий контрольний прогін; їх **не слід видаляти або видавати за Windows**. Усі шість падінь повторилися на обох ОС. Частка успішних автоматизованих виконань: **61/67 ≈ 91,04 %**; ця величина сама по собі не означає GO.

## 2. Рішення КТ щодо 6 module Issues

| Issue | Пов'язані UT | Рішення КТ на v2 | Доказ |
|---|---|---|---|
| [#12](https://github.com/borismaria09-byte/StayNow-project/issues/12) | UT-17 | **Reopened / still defective**: CHECK_IN_IN_PAST не повертається | Windows MykhailenkoTest |
| [#13](https://github.com/borismaria09-byte/StayNow-project/issues/13) | UT-19 | **Verified / Closed**: HALF_UP працює | Windows MykhailenkoTest |
| [#19](https://github.com/borismaria09-byte/StayNow-project/issues/19) | UT-13 | **Verified / Closed**: граничні 30 ночей приймаються | Windows BorysTest |
| [#25](https://github.com/borismaria09-byte/StayNow-project/issues/25) | UT-08, UT-11 | **Reopened / still defective**: штраф 500.00 замість 0.00 | Windows MironenkoTest, VoloshynTest |
| [#26](https://github.com/borismaria09-byte/StayNow-project/issues/26) | UT-12 | **Verified / Closed**: стикові дати коректні | Windows VoloshynTest |
| [#28](https://github.com/borismaria09-byte/StayNow-project/issues/28) | UT-07, UT-10, UT-14 | **Verified / Closed**: надбавка у перевірених сценаріях | Windows Surefire |

Рішення зафіксовані у відповідних GitHub Issues коментарями КТ. `Closed/Verified` означає підтверджене виправлення саме дефекту, не загальне рішення про реліз продукту.

## 3. Новий regression defect: #31 та #33

**Основний дефект:** [#31](https://github.com/borismaria09-byte/StayNow-project/issues/31). У `PriceCalculator` v2 з набору `LOW_SEASON_MONTHS` вилучено листопад. За UT-18 коефіцієнт `1.00` замість `0.80`, за UT-01 підсумок `450.00` замість `360.00`. **#31 залишається OPEN**.

[**#33**](https://github.com/borismaria09-byte/StayNow-project/issues/33) описує ту саму причину в UT-01 і **закритий як Duplicate of #31**. У метриках **рахувати один** новий регресійний дефект, а не два. Пояснення у #33 про окрему знижку 20% не відповідає перевіреній бізнес-логіці сезонного коефіцієнта.

## 4. Ручна регресія: що вже підтверджено і що залишилося

- Міроненко: TC-001–TC-020, **18 Passed / 2 Failed**.
- Проценко: TC-021–TC-039, у його звіті зазначено **15 Passed / 4 Failed**, але потрібно звірити фактичні кроки двох сценаріїв зі Sprint 3.
- **TC-035:** за звітом Михайленка виконано перевірку активності сесії через **29 хвилин**, Passed; незалежні часові мітки відсутні. Опис Давида про Logout не замінює цього сценарію.
- **TC-036:** **Passed** за повторною перевіркою Давида 10.12.2026: після **31 хв бездіяльності** перехід у /admin перенаправив на Login. Текстовий доказ є в demo-retest-protsenko.md та regression-log.xlsx; незалежних часових скриншотів немає.
- **TC-038:** Failed, посилання на вже наявний [Issue #8](https://github.com/borismaria09-byte/StayNow-project/issues/8), а не «New Bug».
- **TC-039:** Failed, пов'язано з [Issue #10](https://github.com/borismaria09-byte/StayNow-project/issues/10); результати Давида на Single сильніші, ніж попередній ретест Михайленка на Double.

Після документованого ретесту TC-036 виконано **39/39 ручних TC**, з них **33 Passed / 6 Failed / 0 Pending**. АО підтвердила підсумок у `auditor-opinion.md`.

## 5. Рішення про реліз

**Поточне рішення: NO-GO, підтверджене висновком АО**, оскільки pass rate за 67 унікальними TC/методами = **56/67 = 83,58 %**, менше порогу **90 %**, та відкриті модульні дефекти **#12, #25, #31**. Матриця: **36/40 = 90 %** вимог, High = **20/20 = 100 %**. Чотири непокриті вимоги: P-20, S-10, U-10, D-10. Пороги затвердженого [плану](regression-plan.md) не змінюємо заднім числом.

## 6. Розбіжність гілок і наступні кроки

1. Звести `regression-log.xlsx` із гілки `sprint5/mykyta-regression` (67 автоматизованих виконань, 39 рядків TC) та результати Давида в `main`, **не перезаписавши жоден із наборів даних**.
2. TC-036 перевірено 10.12.2026 і позначено Passed; TC-038 пов’язано із #8, TC-035 підтверджено текстовим свідченням. Зберегти обмеження доказів щодо часових міток.
3. Звірити зв'язки з `traceability-matrix.xlsx`, фінальні метрики й висновок аудитора Борис Марії.
4. Перед злиттям PR #32 узгодити фінальні DOCX/PDF та PPTX/PDF з АО і СМ; усунути конфлікти з `main` без втрати Excel-даних.


## Оновлення КТ 11.12.2026

- [Issue #2](https://github.com/borismaria09-byte/StayNow-project/issues/2) **Verified/Closed** за ретестами TC-006 і TC-037.
- Унікальних дефектів: **17**, із них **5 Closed/Verified** та **12 Open/Reopened**. Дублікат #33 не враховується як окремий дефект.
- Усі 39 ручних TC отримали результат; однак **NO-GO** визначається низьким case-based PR (83,58%) і відкритою регресією #31.

## Підсумок інтеграції гілок, 11.12.2026

Конфлікт PR #32 усунуто merge-комітом `32fd0298bd5b95f6c23206c7c1dc951a4acd9dc7` з двома батьківськими комітами: PR-гілка та остання `main` на момент інтеграції. Файли `regression-log.xlsx`, `traceability-matrix.xlsx`, `quality-report-sections-6-8.docx` з PR збережено на основних шляхах, попередні main-версії — в [archive/main-2026-12-11/](archive/main-2026-12-11/). Поточний [regression-log-consolidated.xlsx](regression-log-consolidated.xlsx) — ідентична копія поточного `regression-log.xlsx`; стару версію 32/6/1 збережено як [архів](archive/prior-consolidated-before-TC036.xlsx). Рішення за метриками: ручні 33/6, 39/39 виконано; case-based PR 56/67 = 83,58%; **NO-GO**. Канонічний інтегрований звіт: [quality-report.md](quality-report.md). PR залишається Draft для рецензії; `main` цим оновленням не змінювали.
