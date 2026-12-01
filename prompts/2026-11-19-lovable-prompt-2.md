# Lovable prompt 2 (19 Nov 2026)

Built from: Step 3 Objective Stories in docs/vision-workbook.md (Kevin's 19 Nov decisions and Trav's
19 Nov review). Follows prompt 1 and a later light and dark mode change in Lovable.

---

Update the TJH Volunteer Hub. Keep everything that already works, including light and dark mode, the
brand colours and the demo controls. Only change what's listed here.

1. MISSED-MEETING REMINDER: ACTIVE VOLUNTEERS ONLY
- "Missed" means the volunteer didn't click Join on that week's Weekly Volunteer Meeting.
- Send the one friendly reminder only to Active volunteers. Never send it to anyone who is Away, Stepped
  back or Lapsed.

2. BREAKS AND THE 21-DAY LAPSE RULE
- A volunteer who books a break shows as Away from its first day, and goes back to Active automatically
  on their return date.
- While someone is Away, they can't lapse. Their 21-day no-login clock starts again from their return date.

3. COMING BACK FROM LAPSED
- In this demo, opening the Hub as a volunteer (through the persona switcher or sign-up) counts as a login.
- A Lapsed volunteer who logs in becomes Active again automatically. No message to Support is needed.
- In the Support volunteer list, show each volunteer's last login date, so the lapse rule is easy to follow
  on screen.

4. MEETING AGENDA AND REMINDER EMAILS
- 24 hours before each Weekly Volunteer Meeting, put two previews in the Outbox for each Active volunteer:
  the agenda, and a reminder with the Join link.
- These are timed against the Demo date picker, so moving the date forward makes them appear.

5. TIME ZONES
- Give the "Volunteer (Priya Shah)" persona a different time zone from the other personas (for example
  Asia/Kolkata).
- Meeting times on Home and the Calendar show in the current persona's own time zone, with the time zone
  name next to the time.

6. QUICK PATH TO THE FIRST MEETING
- After finishing sign-up, a new volunteer can reach Join on the next Weekly Volunteer Meeting in 3 clicks
  or fewer (ideally a Join button straight on Home).

CHECK THESE WORK (use the Demo date picker and persona switcher)
- An Active volunteer who misses Wednesday's meeting gets one reminder; an Away one gets none.
- A volunteer on a 4-week break doesn't lapse during it, and shows as Active on the return date.
- Moving the date 22 days past someone's last login shows them as Lapsed; switching to them makes them
  Active again.
- Agenda and reminder previews appear in the Outbox the day before each Weekly Volunteer Meeting.
- Switching between Sam and Priya shows the same meeting at different local times.
- All of the above looks right in both light and dark mode.

When you've made the changes, list any assumptions you made.
