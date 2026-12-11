# Sprint 5 — актуальні артефакти й правила обліку

**Основний журнал:** [regression-log.xlsx](regression-log.xlsx). [regression-log-consolidated.xlsx](regression-log-consolidated.xlsx) тепер є його **ідентичною копією**, щоб не залишати підсумок 32/6/1 до ретесту TC-036. Попередню версію збережено в [архіві](archive/prior-consolidated-before-TC036.xlsx).

- Ручні TC: **39/39 виконано, 33 Passed, 6 Failed**, TC-036 Passed після ретесту 10.12.2026.
- JUnit: **20 методів, 15 Passed, 5 Failed**; через параметризацію **53/59** Surefire executions Passed.
- UI: **8 методів, 8 Passed**.
- Загальний **case-based PR = 56/67 = 83,58%** (за методичкою; поріг 90%).
- Automation Rate = 28/67 = **41,79%**; success of automated executions = 61/67 = **91,04%** (інша метрика).
- Coverage: **36/40 = 90%**, High: **20/20 = 100%**; непокриті P-20, S-10, U-10, D-10.
- Дефекти: 17 унікальних, 5 Closed і 12 Open. #31 — нова регресія, #33 — Duplicate.
- [Повний 9-розділовий звіт](quality-report.md), [аудит АО](auditor-opinion.md), [план презентації](presentation-plan-10-slides.md).
- [Windows Surefire](surefire-v2-windows/) — основний, [Linux](surefire-v2/) — контрольний.
- Архів двох гілок (попередні файли main): [archive/main-2026-12-11/](archive/main-2026-12-11/).

**Рішення NO-GO.** PR #32 залишити Draft до рецензії СМ та перевірки фінальних DOCX/PDF/PPTX.\n