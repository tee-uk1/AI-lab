# Lovable prompt 4 (20 Nov 2026): acceptance test run

Built from: the Step 4 scenarios in [features/](../features/) (drafted 20 Nov, Three Amigos review by Kevin
and Trav before sending). Send AFTER prompt 3 has been run and its results recorded in the workbook.
Paste everything below the line, then paste the five .feature files after it, in order A to E.

---

Here are the acceptance scenarios for the TJH Volunteer Hub, written in Gherkin (Given / When / Then),
one file per feature. Please do this in order:

1. Reset the demo data before each scenario. Treat the demo date as midday on the date given.
2. Run every scenario by clicking through with the Demo date picker and persona switcher. Don't assume
   anything already works.
3. Report a table: feature, scenario, PASS or FAIL, and what you saw. Skip scenarios tagged @manual and
   say so.
4. Then fix every FAIL, without changing anything that passed, and re-run only the scenarios you fixed.
5. If a scenario needs data you don't have (for example nobody in one of the statuses), add fictional
   seed data rather than changing the scenario, and tell me what you added.
6. If a scenario contradicts something you already built, don't pick a side: list it and ask me.

Keep light and dark mode, brand colours, the demo banner and everything else that already works.

When you've finished, give me the final table and list any new assumptions you made.

[Paste features/a-sign-up-and-agree.feature]
[Paste features/b-find-and-join-first-meeting.feature]
[Paste features/c-attendance-on-join.feature]
[Paste features/d-volunteer-status.feature]
[Paste features/e-emails-in-outbox.feature]
