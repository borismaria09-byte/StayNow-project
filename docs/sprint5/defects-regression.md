# Регресійний дефект StayNow v2

## Листопад втратив коефіцієнт низького сезону

Severity — Major. Priority — P2 за мітками Issue #31.

Дефект порушує BL-40 і впливає на підсумок за BL-50. Його виявлено 08.12.2026 під час контрольного Linux-прогону й підтверджено 09.12.2026 під час основного Windows 11 прогону на коміті [`65d6a84`](https://github.com/borismaria09-byte/StayNow-project/commit/65d6a84ab85b8c79749ff102334c13337160bd4b). У таблиці зіставлено Surefire v1 і v2 Windows.

| Тест | Очікувано | v1 | v2 |
|---|---|---|---|
| UT-18, `seasonFactorAtSeasonBoundaries[14]`, заїзд 01.11.2026 | Коефіцієнт 0,80 | Passed | Failed, коефіцієнт 1,00 |
| UT-18, `seasonFactorAtSeasonBoundaries[15]`, заїзд 30.11.2026 | Коефіцієнт 0,80 | Passed | Failed, коефіцієнт 1,00 |
| UT-01, `testUt01_calculateTotalPrice`, 10–13.11.2026, тариф 150 грн за ніч | 360,00 грн | Passed | Failed, 450,00 грн |

У `PriceCalculator` версії v2 множина `LOW_SEASON_MONTHS` містить лютий і березень. У листопаді система застосовує звичайний тариф. У прикладі з UT-01 це завищує ціну на 90,00 грн.

Із каталогу `code/modules/staynow/v2` виконати `mvn "-Dtest=ProtsenkoTest#testUt01_calculateTotalPrice,MykhailenkoTest#seasonFactorAtSeasonBoundaries" test`. У `target/surefire-reports` звірити три рядки з таблиці. Усі три падіння мають одну першопричину в [Issue #31](https://github.com/borismaria09-byte/StayNow-project/issues/31). [Issue #33](https://github.com/borismaria09-byte/StayNow-project/issues/33) закрито як дублікат.

- UT-01 — [Surefire v1](surefire-v1/TEST-ua.kpi.tzyapz.staynow.ProtsenkoTest.xml) і [Surefire v2 Windows](surefire-v2-windows/junit-v2/TEST-ua.kpi.tzyapz.staynow.ProtsenkoTest.xml).
- UT-18 — [Surefire v1](surefire-v1/TEST-ua.kpi.tzyapz.staynow.MykhailenkoTest.xml) і [Surefire v2 Windows](surefire-v2-windows/junit-v2/TEST-ua.kpi.tzyapz.staynow.MykhailenkoTest.xml).
- [Середовище основного прогону](surefire-v2-windows/environment.txt) і [додатковий Linux-прогін](https://github.com/borismaria09-byte/StayNow-project/tree/078e58cf5f236eb9b8c6a8e82ae104940984be35/docs/sprint5/surefire-v2).
