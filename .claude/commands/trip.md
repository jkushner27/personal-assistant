---
description: Scaffold and plan a trip end-to-end.
argument-hint: "<destination> <dates, e.g. May 4-7 2026>"
---

Scaffold a trip and begin planning.

Trip: $ARGUMENTS.

## Steps

1. Delegate to the `travel` agent via Task.
2. The `travel` agent creates `context/travel/<YYYY-MM-DD>-<destination-slug>/` with the scaffold files listed in `context/travel/README.md`.
3. It asks the principal (through you) the minimal set of questions needed to start:
   - Purpose of the trip (one sentence)
   - Who's going (principal alone? family? a colleague?)
   - Two or three outcomes that would make the trip a success
4. With those answers, it populates `overview.md` and stubs the rest.
5. Coordinates with `calendar` to block the trip window.
6. Coordinates with `communications` if outbound to hosts/attendees is needed.
7. Coordinates with `family` if logistics at home need coverage during the trip.

## Output

Report back: trip folder path + the first two or three things the principal should decide this week (flights? hotel? specific meetings?).
