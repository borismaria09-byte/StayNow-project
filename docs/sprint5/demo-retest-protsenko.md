# Demo Retest & Regression Testing Report

- **Project:** Restful Booker Platform Demo (`https://automationintesting.online`)
- **Tester:** David Protsenko
- **Date:** 2026-12-09
- **Scope:** Demo Issues Retest (`Issue #1–#5`, `Issue #10`) & Regression Suite (`TC-021–TC-039`)
- **Environments:** Desktop & Responsive Viewport (`1280px`, `768px`, `375px`, `320×480px`), Firefox / Chrome, Network Throttling (`Regular 2G`, `Disable Cache`)

---

## 1. Executive Summary

- **Demo Issues Retest:** Out of 6 tracked defects retested, **1 is `FIXED`** (`Issue #2`) and **5 remain `STILL OPEN`** (`Issue #1`, `Issue #3`, `Issue #4`, `Issue #5`, `Issue #10`).
- **Regression Suite (`TC-021–TC-039`):** **15 Passed**, **4 Failed** (`TC-026`, `TC-029`, `TC-038`, `TC-039`).
- **Key Findings:** Overlapping date availability filtering (`Issue #2`) has been resolved, and boundary check-in/check-out date handling (`TC-037`) works properly. However, custom room titles are still omitted from guest room cards (`Issue #4`), report calendar entries remain non-interactive (`Issue #5`), reversed search date ranges are not validated (`TC-038`), concurrent booking requests crash the page (`Issue #10`), and 2G page load exceeds 10 seconds (`Issue #3`).

---

## 2. Demo Issues Retest Results

| Issue ID | Summary | Retest Steps & Actual Result | Status | Linked TC |
| :--- | :--- | :--- | :--- | :--- |
| **Issue #1** | Missing Help / Documentation section in Admin panel | Logged into `/admin` and inspected the top navigation bar. Only `Rooms`, `Report`, `Branding`, `Messages`, `Front Page`, and `Logout` are available; no Help or Documentation link exists. | **STILL OPEN** | — |
| **Issue #2** | Booked room remains visible on overlapping dates | Booked `Single` room for `17/06/2027 – 19/06/2027`, then searched overlapping dates `18/06/2027 – 20/06/2027` via `Check Availability`. The `Single` room card was properly excluded from available rooms. | **FIXED** | `TC-037` |
| **Issue #3** | Slow page load performance on 2G network | Loaded `https://automationintesting.online` in Firefox DevTools (`Disable Cache` + `Regular 2G`). Metrics: `DOMContentLoaded: 10.09 s`, `load: 10.10 s`, `Finish: 13.83 s` (`1.14 MB` transferred across `31` requests); hero banner background image had not finished rendering at `load`. | **STILL OPEN** | — |
| **Issue #4** | Custom room number/name missing on Front Page card | Created room `999-Davyd` (`Single`, `Accessible: true`, `Price: 150`, `WiFi`) in Admin. On the Front Page under *Our Rooms*, the card rendered with generic title `Single` and `£150 per night`, omitting `999-Davyd`. | **STILL OPEN** | `TC-026` |
| **Issue #5** | Booking details/delete modal fails to open in Report calendar | Navigated to `Admin -> Report` (`May 2027`) and clicked the booking entry `Ivan Petrenko - Room: ...` on May 10. No modal opened and no delete control appeared. | **STILL OPEN** | `TC-029` |
| **Issue #10** | Concurrent booking triggers `This page couldn't load` error | Opened `Single` booking form for `24/06/2027 – 26/06/2027` in two browser tabs, completed booking in Tab 2, then clicked `Reserve Now` in Tab 1. Tab 1 crashed to `This page couldn't load` instead of showing a conflict validation message. | **STILL OPEN** | `TC-039` |

---

## 3. Regression Test Execution Log (`TC-021–TC-039`)

| TC ID | Scenario | Actual Result | Status | Defect |
| :--- | :--- | :--- | :--- | :--- |
| **TC-021** | Admin login with valid username (`admin`) & invalid password (`wrongpass`) | Login rejected with error alert; access denied. | **Passed** | — |
| **TC-022** | Admin login with invalid username (`wrongadmin`) & valid password (`password`) | Login rejected with error alert; access denied. | **Passed** | — |
| **TC-023** | Admin login with empty username and password | Login rejected with error alert; access denied. | **Passed** | — |
| **TC-024** | Direct URL navigation to `/admin/rooms` after `Logout` | Unauthenticated request redirected/blocked by Login screen. | **Passed** | — |
| **TC-025** | Admin Login form UI elements & password masking | `Login` header, input placeholders, and password masking present (`Front Page` / `Logout` links appear after login). | **Passed** | — |
| **TC-026** | E2E room creation (`999-Davyd`) & display on Front Page | Room created in Admin, but guest card shows `Single` instead of `999-Davyd`. | **Failed** | `Issue #4` |
| **TC-027** | Room creation validation with empty `Room #` | Creation blocked with red banner: `Failed to create room`. | **Passed** | — |
| **TC-028** | Contact form submission & viewing in `Admin -> Messages` | Message from `Davyd Test` opened in modal; unread badge decremented from `2` to `1`. | **Passed** | — |
| **TC-029** | Open/delete booking from `Admin -> Report` calendar | Clicking booking entry produces no response; modal does not open. | **Failed** | `Issue #5` |
| **TC-030** | Guest booking visibility in `Admin -> Report` | Booking `Ivan Petrenko - Room: ...` appears on May 10, 2027 in monthly calendar. | **Passed** | — |
| **TC-031** | Empty Contact form submission validation | Blocked; red alert box displays field validation messages. | **Passed** | — |
| **TC-032** | Booking form validation GUI consistency vs Contact form | Consistent red validation alert styling across both forms. | **Passed** | — |
| **TC-033** | Admin responsive layout check in Chrome (`1280`, `768`, `375px`) | Renders cleanly with collapsed mobile nav and no horizontal scroll. | **Passed** | — |
| **TC-034** | Admin responsive layout check in Firefox (`1280`, `768`, `320×480px`) | Clean responsive layout with hamburger menu and full-width inputs. | **Passed** | — |
| **TC-035** | Session termination & protected route access check | Session properly invalidated upon logout; `/admin/rooms` requires login. | **Passed** | — |
| **TC-036** | Admin session persistence across tab navigation | Authenticated session persists across `Rooms`, `Report`, and `Messages`. | **Passed** | — |
| **TC-037** | Back-to-back boundary dates search (`15–17.06` & `19–21.06.2027`) | `Single` room remains available on adjacent check-in/check-out dates. | **Passed** | — |
| **TC-038** | Search availability with `Check-Out` earlier than `Check-In` (`15/06` -> `12/06/2027`) | System does not reject reversed dates and still displays room cards. | **Failed** | New Bug |
| **TC-039** | Concurrent double-booking conflict handling (two tabs) | Second booking attempt crashes to `This page couldn't load`. | **Failed** | `Issue #10` |

## 4. Follow-up retest on 2026-12-10

- **TC-036 — Passed.** David Protsenko recorded that after 31 minutes of inactivity, navigation in `/admin` redirected to the Login page. The retest is recorded in the [regression log](regression-log.xlsx).
- **TC-038 — Failed.** The reversed date-range result is linked to the existing [Issue #8](https://github.com/borismaria09-byte/StayNow-project/issues/8).
