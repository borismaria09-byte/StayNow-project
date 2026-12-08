# Регресійний дефект StayNow v2

## Листопад втратив коефіцієнт низького сезону

Контрольний прогін 08.12.2026 виконано на коміті [`65d6a84`](https://github.com/borismaria09-byte/StayNow-project/commit/65d6a84ab85b8c79749ff102334c13337160bd4b). Дефект порушує BL-40 і впливає на підсумок за BL-50.

| Тест | Очікувано | v1 | v2 |
|---|---|---|---|
| UT-18, заїзд 01.11.2026 | Коефіцієнт 0,80 | Passed | Failed, коефіцієнт 1,00 |
| UT-18, заїзд 30.11.2026 | Коефіцієнт 0,80 | Passed | Failed, коефіцієнт 1,00 |
| UT-01, 10–13.11.2026, тариф 150 грн за ніч | 360,00 грн | Passed | Failed, 450,00 грн |

У `PriceCalculator` версії v2 множина `LOW_SEASON_MONTHS` містить лютий і березень. У листопаді система застосовує звичайний тариф. У прикладі з UT-01 це завищує ціну на 90,00 грн.

Із каталогу `code/modules/staynow/v2` дефект відтворюється командою `mvn "-Dtest=ProtsenkoTest,MykhailenkoTest" test`.

[Issue #31](https://github.com/borismaria09-byte/StayNow-project/issues/31) · [UT-01, звіт v1](surefire-v1/TEST-ua.kpi.tzyapz.staynow.ProtsenkoTest.xml) · [UT-01, звіт v2](surefire-v2/TEST-ua.kpi.tzyapz.staynow.ProtsenkoTest.xml) · [UT-18, звіт v1](surefire-v1/TEST-ua.kpi.tzyapz.staynow.MykhailenkoTest.xml) · [UT-18, звіт v2](surefire-v2/TEST-ua.kpi.tzyapz.staynow.MykhailenkoTest.xml)
