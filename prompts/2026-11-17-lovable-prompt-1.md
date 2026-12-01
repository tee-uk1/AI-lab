# Lovable prompt 1 (17 Nov 2026)

Built from: docs/volunteer-hub-brief.md, Steps 1 and 2 in docs/vision-workbook.md (agreed by Kevin and
Trav), docs/brand-guide.md. Attach assets/brand/tjh-logo-lapis-333399.png and tjh-logo-white-FFFFFF.png.

---

Build a clickable MVP of the TJH Volunteer Hub for The Job Hackers (TJH), a volunteer non-profit. This is a
demo for a 2-minute video, so use fictional data only and no backend: keep all data in the browser
(local state or localStorage) and seed it with made-up people.

WHAT IT IS
For all TJH volunteers, who find getting started difficult and overwhelming, the Hub is one place for the
resources and information volunteers need, with links to the other apps TJH uses, and it handles the few
things they don't. Unlike today's Start Here page, roster spreadsheet, and agreements and attendance handled
by hand, it captures attendance as people join a meeting. It is a front door that links out to existing
tools; it never replaces them.

DEMO CONTROLS (always visible in a slim top bar)
- Banner text: "Demo only: please use made-up details."
- Persona switcher: "New volunteer (Sam Okafor)", "Volunteer (Priya Shah)", "Support (Alex Morgan)".
  Support is the volunteer coordinator.
- "Demo date" picker, so we can move time forward to show reminders and the 21-day lapse rule.
- "Reset demo data" button.

MUST WORK END TO END (highest priority)
1. Sign-up: a new volunteer enters name and email, and cannot finish until they tick that they agree to
   TJH volunteer policies (show a short placeholder policy text).
2. Home: a welcome, a "Start here" card linking to
   https://doc.clickup.com/9017905915/d/h/8cr4mqv-4177/3d5d46eccac94b0 (opens in a new tab), a prompt to
   introduce yourself at the next Weekly Volunteer Meeting, and the next meetings.
3. Calendar: volunteer meetings and events, shown in the user's time zone. Seed a Weekly Volunteer Meeting
   every Wednesday (for all volunteers) plus a few working group meetings.
4. Join a meeting: a "Join" button opens a placeholder meeting link in a new tab AND records attendance
   for that person automatically. Nobody types attendance in.
5. Support view: an attendance list per meeting that updates as people join, and a volunteer list with
   status (Active, Away, Stepped back, Lapsed), filterable by status.
6. Email outbox: no real email is ever sent. Every email the Hub "sends" appears as a preview in an
   Outbox page (to, subject, body, date). Include: welcome after sign-up, meeting agenda, meeting reminder,
   volunteer update, and the messages in the rules below.

RULES
- Missed meeting: if a volunteer misses 1 Weekly Volunteer Meeting, they get a friendly, encouraging
  reminder to come next time (in the Outbox).
- Status can be set by the volunteer for themselves, or by Support. It becomes Lapsed automatically after
  21 days with no Hub login; the volunteer then gets a friendly "you're always welcome" message.
- Taking a break ("I'm away") or stopping ("I'm stepping back"): Support is notified (an Outbox message and
  a note in the Support view). The volunteer is thanked for their efforts, wished luck, and told they are
  always welcome at The Job Hackers to volunteer again, or simply to ask for help and support.
- Breaks: up to 3 months, starting within the next 6 months.
- No AI or automatic judgement of individual volunteers beyond the 21-day rule.

ALSO INCLUDE (simple, clickable screens with fictional data)
- Launchpad: link cards to Slack, ClickUp (the Start here link), Google Drive, the volunteer tracker
  spreadsheet, OKRs, the roadmap and role descriptions. Use "#" placeholders except the Start here link.
- Feedback: a short volunteer feedback form; answers listed in the Support view.
- My hours: log time given; weekly total.
- Skills and task pickup: volunteers list their skills; working groups post requests shown as
  Now / Next / Later, and a volunteer can click "I'll work on this".
- Show Slack, Google Sheets, Google Drive and testimonial-tool integrations as on-screen "simulated" notes
  only.

BRAND
- Logos attached: Lapis logo on light backgrounds, white logo on Lapis.
- Colours: Lapis Lazuli #333399 (primary: header, buttons, links, headings), Deep Saffron #FF9933 (calls
  to action), Sunglow #FFCC33 (notices, Away), Mute Green #99CC99 (success, Active), text #231F20, white
  backgrounds.
- Contrast: white text only on Lapis; on Saffron, Sunglow and Green use #231F20 or Lapis text, never white.
- Fonts (Google Fonts): Lato for body text and UI; Poppins for headings.
- Clean, friendly, uncluttered. Works on a phone screen.

OUT OF SCOPE
Replacing ClickUp or any existing tool; a general-purpose configurable platform; real logins; real email;
real people's data; anything that adds process without removing more than it adds.

When you've built it, list any assumptions you made.
