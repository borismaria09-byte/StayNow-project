# Sprint 5 — живий запуск автонабору

## Підготовка на Windows 11

Відкрити PowerShell у корені локального StayNow. Для запуску потрібні Git, Java 21 та Maven. Відкрити копію погодженого baseline у сусідньому каталозі. Виконати цей блок один раз перед захистом.

```powershell
git fetch origin
git worktree add --detach ..\StayNow-demo 65d6a84ab85b8c79749ff102334c13337160bd4b
Set-Location ..\StayNow-demo\code\modules\staynow\v2
git rev-parse HEAD
mvn -version
```

У виводі `git rev-parse HEAD` має бути `65d6a84ab85b8c79749ff102334c13337160bd4b`. Для короткої репетиції в цьому ж каталозі можна запустити лише UT-01.

```powershell
mvn "-Dtest=ProtsenkoTest#testUt01_calculateTotalPrice" test
```

## Запуск на захисті

Із каталогу `StayNow-demo\code\modules\staynow\v2` виконати п’ять JUnit-класів Sprint 4.

```powershell
git rev-parse HEAD
mvn "-Dtest=BorysTest,MironenkoTest,MykhailenkoTest,ProtsenkoTest,VoloshynTest" test
Get-ChildItem .\target\surefire-reports\TEST-*.xml
```

Зіставити підсумок із [Windows-прогоном](surefire-v2-windows/junit-v2/). На погодженому baseline виконано 59 JUnit-перевірок, 53 Passed, 6 Failures, 0 Errors, 0 Skipped. Maven завершується з `BUILD FAILURE` через невдалі assertions. Для [Issue #31](defects-regression.md) показати UT-01 у `TEST-ua.kpi.tzyapz.staynow.ProtsenkoTest.xml`. UT-01 пройшов на v1, а v2 повернув 450,00 грн за очікуваної ціни 360,00 грн.

Якщо потрібно показати WebDriver, із того самого каталогу запустити Selenium через кореневий POM. Потрібні Chrome і доступ до навчального стенду.

```powershell
mvn -f ..\..\..\..\pom.xml "-Dtest=BorysUiTest,MironenkoUiTest,MykhailenkoUiTest,ProtsenkoUiTest,VoloshynUiTest" "-DexcludedGroups=none" test
```

Кореневі звіти зберігаються в `StayNow-demo\target\surefire-reports`. У [збереженому Windows-прогоні](surefire-v2-windows/webdriver-demo/) пройшли 8 із 8 перевірок. Для повторення обох прогонів зі збором XML, TXT і логів використовувати [run-regression-windows.ps1](run-regression-windows.ps1).
