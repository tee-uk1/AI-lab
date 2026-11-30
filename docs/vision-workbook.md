# TJH Kaizen proof of concept: vision workbook (DRAFT for Kevin and Trav)

> **Being rewritten (17 Nov).** Scope changed from a break-only slice to an MVP of the whole hub, built
> to the [Volunteer Hub brief](volunteer-hub-brief.md). Steps 1 and 2 are AGREED
> (Kevin and Trav, 17 Nov, 20:52). Section 3 AGREED (Kevin 19 Nov; Trav's four changes agreed by Kevin 20 Nov).
> Section 4 drafted 20 Nov as five .feature files in [features/](../features/), awaiting Trav.

> **Kevin's answers to Trav's handover (20 Nov, 10:50).** Agreed: Trav's four Step 3 decisions; Lovable's
> rule that setting yourself Active during a break cancels the rest of it; all four prompt 2 assumptions.
> **Manual test (Kevin and Trav, 20 Nov evening):** all four items prompt 2 left untested or buggy PASSED
> by hand: Away from the first day of a break, a Lapsed volunteer coming back on login, no missed-meeting
> reminder for Away volunteers, light and dark mode. Prompt 3 cut to the email time zone fix only (21 Nov).
> Order: send prompt 3, record the results, then
> [Lovable prompt 4](../prompts/2026-11-20-lovable-prompt-4.md) runs the section 4 scenarios as acceptance
> tests (pass or fail per scenario). Trav: please review [features/](../features/), starting with `@widened`
> and the assumptions list in section 4.

> **Handover for Kevin (Trav, 19 Nov evening).**
> - **Step 3 review:** Trav made four decisions, listed under "Decisions from Trav's review" in section 3.
>   Kevin, please agree or push back.
> - **Lovable so far:** after prompt 1, light and dark mode was added in Lovable (not recorded as a
>   prompt file). [Lovable prompt 2](../prompts/2026-11-19-lovable-prompt-2.md) was then sent on 19 Nov,
>   before Kevin agreed the Step 3 changes. That's fine for a prototype; anything Kevin disagrees with can
>   go in prompt 3.
> - **Assumptions in prompt 2 (not yet agreed by either of us):** opening the Hub as a persona counts as a
>   login; agenda and reminder emails go to Active volunteers only; Priya's persona is in Asia/Kolkata;
>   the Support list shows each volunteer's last login date.
> - **Prompt 2 result (Lovable's own report, 20 Nov):** works: Join is 1 click from Home; meeting times
>   show in each persona's time zone (Sam 18:00 London, Priya 23:30 Kolkata); agenda and reminder previews
>   appear the day before; Priya doesn't lapse during or straight after a break; Tom lapses; the Support
>   list shows last login. Likely bug: a break starting 20 Nov showed Away only from 21 Nov. Not tested:
>   Lapsed coming back on login, no missed-meeting reminder for Away volunteers, light and dark mode.
>   Lovable says the first two "already worked", but prompt 1 didn't ask for either.
> - **New rule from Lovable (Kevin, OK?):** setting yourself Active during a break cancels the rest of it.
>   Its other assumptions match our decisions.
>
> **Kevin, your turn (21 Nov):** pull the branch, then open
> [Lovable prompt 3](../prompts/2026-11-21-lovable-prompt-3.md). It fixes the Away bug, makes Lovable
> actually test the three untested items, and shows email times in each recipient's time zone. Click
> through items 1 to 4 yourself first if you like, add any changes to Trav's Step 3 decisions at the end,
> paste it into Lovable, and record what Lovable reports here. Then section 4 (AI-BDD).

Started 17 Nov 2026; drafts added 17 Nov evening. Agile Delivery AI Lab team build, submission closes
Sun 22 Nov 23:59. Everything marked "Draft (Claude)" is a starting point to argue with, not a decision.
Strike through rather than delete so we can see what changed. Fictional data only.

## Read me first: what's settled, what isn't

Settled (Kevin, 17 Nov):
- We are building an MVP of the whole Volunteer Hub, to the [brief](volunteer-hub-brief.md), reusing
  Trav's [TJH Volunteer Hub](https://tjh-volunteer-hub.pages.dev/) freely.
- The volunteer coordinator knows and is OK with it. TJH branding may be used.
- This replaces the 21 Oct registration idea (JTBD OKR alignment tool).
- What "MVP" means for the Lab: Phase 1 works end to end (calendar; joining a meeting records
  attendance; emails shown as previews in an outbox, nothing really sent). Phases 2 and 3 are clickable
  screens with fictional data, with the Sheets, Drive, Slack and testimonial-tool integrations simulated
  on screen. The brief's out-of-scope list becomes the build constraints.

Trav's hub, reviewed 17 Nov (signed in as Kevin): Home, Calendar (own time zone), Onboarding (9 steps,
agreement is step 1), My hours, Taking a break (dates, up to 3 months, admins emailed), Who's who
(online dot only), Groups, Resources, Who to ask; quick links to Slack, ClickUp, Stellafai; request and
feedback forms marked "Soon". It shows some real names: the demo needs a fictional-only account.

Answered (Kevin, 17 Nov, 20:20):
- Support is a person and a Slack channel.
- "Misses meetings" means the Weekly Volunteer Meeting, which is for all volunteers.
- Status (active, away, stepped back, lapsed) is set by the volunteer for themselves, or by Support, or
  becomes "lapsed" automatically after 21 days with no Hub login.

- Support and the volunteer coordinator are the same person (Kevin, 17 Nov, 20:26).
- The friendly reminder goes after 1 missed Weekly Volunteer Meeting.
- When the 21-day rule marks someone lapsed, they get a message in the same "always welcome" tone.
- ClickUp: the Hub simply gives the volunteer the link to
  [START HERE: Key Documents](https://doc.clickup.com/9017905915/d/h/8cr4mqv-4177/3d5d46eccac94b0).
  No ClickUp integration in the build.

Out of scope for the Lab build (from the brief, plus Lab rules): replacing ClickUp or any existing tool;
a general-purpose platform; anything that adds process without removing more; sending real email;
real volunteer data; any AI judgement of individual volunteers (status changes only by the volunteer, by
Support, or by the 21-day no-login rule).

## 0. How we work (first pairing session, 15 minutes)

Team agreement (AgileMania AI-Enabled SM, "1-2-4-All" cut to two of us): 5 minutes each alone, 5 minutes
together, then check it against the Scrum values.
- When we pair, and how we hand over between sessions:
- Who decides what when we disagree (Draft (Claude): Kevin as PO on what, Trav on how):
- Where things live (repo or Drive):

Definition of Done: AGREED by Kevin and Trav, 17 Nov. Anything shown in the Loom meets all six.
1. Every scenario in Step 4 passes when we click through it.
2. Fictional data only, and the page says so (keep the "Demo only: please use made-up details." banner).
3. No real email is sent: emails appear as previews in an outbox.
4. Works on a phone screen.
5. The Loom flow runs end to end without anything faked by hand: sign up, agree, join, attendance
   updates, filter by status.
6. The prompts used to build it are saved in the repo.

## 1. Jobs to be Done: pick the problem (AGREED 17 Nov)

Who (Ulwick's three customer types):
| Customer type | Who at TJH |
|---|---|
| Job executor | The volunteer, from first interest to stepping back |
| Lifecycle support | The people who run volunteering: the volunteer coordinator and Working Group leads |
| Buyer | The TJH board, which decides on adoption (Kevin sits on it: say so in the pitch) |

Job statements:
- Volunteer: "Get started and keep contributing as a TJH volunteer."
- People running volunteering: "See who is volunteering, and what they need, without chasing."

Job map against the brief (P1 to P3 = brief phase) and Trav's hub:
| Job step | Brief requirement | In Trav's hub? |
|---|---|---|
| Define | Role descriptions, map of how TJH works (P2) | Partly: "How we work" onboarding step |
| Locate | Calendar (P1); launchpad links (P2) | Yes: calendar; Slack, ClickUp, Stellafai links |
| Prepare | Login with agreements built into signup (P2); self-service onboarding into Slack, ClickUp (P3) | Partly: agreement is onboarding step 1, tools step 3 |
| Confirm | Skills matching (P3) | Partly: "Share your skills" step |
| Execute | Meeting entry point that captures attendance (P1); task pickup, time tracking (P3) | Partly: join link (no attendance seen); My hours yes; no task pickup |
| Monitor | Email updates (P1); active vs lapsed visibility (P2); group requests Now / Next / Later (P3) | Partly: online dot; request form "Soon" |
| Modify | "I'm away" (P2) | Yes: Taking a break |
| Conclude | "I'm stepping back" (P2); feedback, testimonials (P2, P3) | No: feedback form "Soon" |

Desired outcomes (Ulwick: direction + unit of measure + object of control + contextual clarifier).
All five kept (Kevin, 17 Nov). Hypotheses: not yet tested with volunteers.
- a. Minimise the time it takes a new volunteer to find and join their first meeting. (Locate, Execute)
- b. Minimise the number of tools a new volunteer has to search to find what they need. (Locate)
- c. Minimise the likelihood that a volunteer starts without agreeing to TJH policies. (Prepare)
- d. Minimise the effort it takes to record who attended a meeting. (Execute)
- e. Minimise the time it takes to see who is active, away or has stepped back. (Monitor)

What happens today, and what we want (Kevin, 17 Nov). Today there is no set process. Wanted:
- Joins: invited to visit [START HERE: Key Documents](https://doc.clickup.com/9017905915/d/h/8cr4mqv-4177/3d5d46eccac94b0)
  in ClickUp, and to introduce themselves at the next Weekly Volunteer Meeting. (That page lists 17
  documents, including Volunteer Onboarding Process, Volunteer list, Working Groups, OKRs, KPIs, the
  Kanban board, Definitions of Ready and Done, the retro board, Volunteer Hub & Notes, Weekly Wednesday
  Volunteer Meeting Agenda & Notes, Meetups, List of Tools & Vendors and Glossary.)
- Misses meetings: a friendly notification and an encouraging reminder to come next time.
- Takes a break or stops: Support is notified. The volunteer is thanked for their efforts, wished luck,
  and told they are always welcome back, to volunteer again or simply to ask TJH for help and support.

## 2. Scrum.org Module 2: agree it (AGREED by Kevin and Trav, 17 Nov)

Everything below is Draft (Claude), built only from the brief and Step 1. The course's point: writing
these together matters more than the words, so each of you write your own pitch first, then merge.

Agenda: elevator pitch 15 min (5 alone, 10 merging), trade-off sliders 15, Product Goal 15, stakeholder
grid 10, Definition of Done (section 0) 5.

### Elevator pitch (Geoffrey Moore template): AGREED by Kevin and Trav, 17 Nov

For all TJH volunteers,
who find getting started difficult and overwhelming,
the TJH Volunteer Hub is one place for the resources and information volunteers need, with links to
the other apps TJH uses, and handles the few things they don't,
that gives every volunteer one front door to everything they need.
Unlike today's Start Here page, the roster Sheet, and agreements and attendance handled by hand,
it captures attendance as people join a meeting.

### Trade-off sliders (Rob Thomsett): AGREED by Kevin and Trav, 17 Nov

Fixed, outside the sliders: fictional data only; the brief's out-of-scope list.
5 = won't bend, 1 = bends first:
| Dimension | Position |
|---|---|
| Deadline (Sun 22 Nov 23:59) | 5 |
| Phase 1 working end to end (calendar, join records attendance, emails in an outbox) | 4 |
| Fit with the brief and Trav's hub, so TJH can adopt it | 3 |
| Breadth of Phases 2 and 3 on screen (status, feedback, launchpad, hours, requests) | 2 |
| Polish (looks, wording, edge cases) | 1 |

### Product Goal: AGREED by Kevin and Trav, 17 Nov (option B)

"A new volunteer finds and joins their first Weekly Volunteer Meeting from the Hub, and their
attendance is recorded as they join, with nobody typing it in, and Support can see at a glance who is
active, away, stepped back or lapsed. Confirmed in a 2-minute Loom: a fictional new volunteer signs up
(agreeing to TJH policies), joins the meeting, Support's attendance list updates, and Support filters
volunteers by status."

Loom outline (about 90 seconds; the Lab accepts a live link or a 1 to 2 minute Loom):
| Time | What the viewer sees | Proves |
|---|---|---|
| 0 to 15s | Fictional new volunteer signs up and must agree to TJH policies | outcome c |
| 15 to 30s | Hub home: Start Here link, calendar, links to TJH apps | outcomes a, b |
| 30 to 55s | Clicks Join on the Weekly Volunteer Meeting; Support's attendance list updates by itself | outcome d |
| 55 to 80s | Support's view, filtered by active, away, stepped back, lapsed | outcome e |
| 80 to 90s | One learning, one next step | showcase format |

How the demo can show each Step 1 outcome:
| Outcome | Shown in the demo by |
|---|---|
| a. Time to find and join first meeting | Clicks from sign-up to "Join the meeting" |
| b. Tools a new volunteer must search | Everything reachable from the Hub's launchpad |
| c. Starting without agreeing to policies | Can't finish sign-up without agreeing |
| d. Effort to record attendance | Attendance list fills itself; zero typing |
| e. Time to see who is active, away, lapsed | One screen, filterable by status |

### Stakeholders (Power / Interest grid): AGREED by Kevin and Trav, 17 Nov

Grid below confirmed as drafted: Working Group leads have no more power than "keep informed"; no one is
missing. For the Lab, Kevin and Trav play the Support role themselves (reviewing the build and in the
demo); the real coordinator already knows about the build and is OK with it.


| Stakeholder | Draft quadrant | What they care about |
|---|---|---|
| Support: the volunteer coordinator, plus a Slack channel | Manage closely | Who's active; attendance without admin; fewer manual chases |
| TJH board | Keep satisfied | Adoption, cost to maintain, policy fit |
| Working Group leads | Keep informed | Who can help; group requests |
| Volunteers | Keep informed | Getting started fast; being welcomed back |

## 3. Objective Stories: shape it (AGREED: Kevin 19 Nov, Trav's review 19 Nov, Kevin agreed Trav's changes 20 Nov)

Template (Shalloway): For <stakeholder> in <situation>, the objective is to <achieve end> through
<capability or action>. This enables <subsequent outcome>. We will know it is successful when <success
criteria>. It must respect <constraints and unacceptable outcomes>.

Shalloway's two pointers used here: describe the capability at the least implementation-specific level
we know, and chain the stories so each one's "This enables" is the means for the next (A to B to C,
then D and E).

Decisions behind these stories (Kevin, 19 Nov):
- Five stories, one per Loom step. Phases 2 and 3 breadth screens get no stories (slider at 2).
- Stakeholders in stories: volunteers and Support only.
- "Attended" means clicked Join in the Hub. The demo does not check whether they stayed.
- The missed-meeting reminder goes only to Active volunteers.
- A new volunteer starts as Active. Outcome a target: Join within 3 clicks of finishing sign-up.
- Breaks: up to 3 months, starting within the next 6 months (Trav's rule); back to Active
  automatically on the return date.
- Stepping back: reason optional, seen only by Support.
- Lovable prompt 1 sends the reminder to anyone who misses; fix that in prompt 2, leave prompt 1 as is.

Decisions from Trav's review (Trav, 19 Nov; agreed by Kevin, 20 Nov):
- The 21-day no-login clock pauses while a volunteer is Away; it starts again from their return date.
- A Lapsed volunteer becomes Active again automatically when they next log in to the Hub.
- Agreed with Kevin: Lapsed means 21 days with no Hub login (not missed meetings, which the reminder covers).
- Success criteria tightened: Story E sends an agenda and a reminder 24 hours before each Weekly
  Volunteer Meeting; Story B checks the meeting time for a volunteer in another time zone.

Story A. Sign up and agree, Draft (Claude):
For a new volunteer who has just decided to join TJH, the objective is to start volunteering having
agreed to TJH policies, through a sign-up that can't be finished without that agreement. This enables
them to reach the Hub and their first meeting (Story B). We will know it is successful when a fictional
volunteer can't finish sign-up without ticking the agreement, and once they do they land on the Hub
home, appear in Support's volunteer list as Active, and a welcome email appears in the Outbox. It must
respect: fictional data only; placeholder policy text, not TJH's real policies; no real login or email.
Traces to: outcome c; Loom 0 to 15s; DoD 2, 3; Lovable prompt 1 items 1 and 6.

Story B. Find and join the first meeting, Draft (Claude):
For a new volunteer who has just signed up and doesn't know where anything lives, the objective is to
find what they need and their first Weekly Volunteer Meeting without searching other tools, through one
home with the Start Here link, the calendar and links to TJH's other apps. This enables them to join and
introduce themselves (Story C). We will know it is successful when they reach Join on the next Weekly
Volunteer Meeting within 3 clicks of finishing sign-up, the Start Here link opens the ClickUp page,
every launchpad tool is reachable from the Hub, and a fictional volunteer in another time zone sees the
meeting at their own local time. It must respect: the Hub links out and never copies or
replaces ClickUp, Slack, Drive or the roster Sheet; no ClickUp integration; meeting times in the
volunteer's own time zone.
Traces to: outcomes a, b; Loom 15 to 30s; Kevin's 17 Nov answers on ClickUp; Trav's hub (time zone).

Story C. Attendance as a side effect of joining, Draft (Claude):
For Support after a Weekly Volunteer Meeting, the objective is to know who attended without anyone typing
it in, through the Hub's Join button recording attendance as each person joins. This enables the
missed-meeting reminder (Story E) and helps show who is active (Story D). We will know it is successful
when a fictional volunteer clicks Join, the meeting link opens, and Support's attendance list for that
meeting shows them, with no typing. It must respect: "attended" means clicked Join in the Hub, so the
demo doesn't check whether they stayed and anyone joining another way isn't counted; placeholder
meeting link.
Traces to: outcome d; Loom 30 to 55s; DoD 5; brief Phase 1.

Story D. See who's active, away, stepped back or lapsed, Draft (Claude):
For Support deciding who to involve and who to welcome back, the objective is to see everyone's status at
a glance, through a volunteer list that volunteers keep current themselves ("I'm away", "I'm stepping
back"), that Support can change, and that the 21-day rule updates. This enables the right message to go
to the right person (Story E). We will know it is successful when filtering by each status shows exactly
the fictional volunteers with that status; a volunteer who books a break shows as Away from its first day
and Active again on the return date, and doesn't lapse while Away (the 21-day clock starts again from
the return date); moving the demo date past 21 days with no login shows them as Lapsed; and a Lapsed
volunteer who logs in shows as Active again. It must respect: status changes only by the volunteer, by Support or by the 21-day rule, with no
other judgement of individuals; breaks up to 3 months, starting within the next 6 months; the stepping
back reason is optional and seen only by Support; it doesn't replace the roster Sheet (integration
simulated on screen).
Traces to: outcome e; Loom 55 to 80s; Kevin's 17 Nov answers; out-of-scope list.

Story E. The right email at the right moment, Draft (Claude):
For volunteers at the moments the brief names (joining, meetings, missing one, a break, stepping back,
lapsing), the objective is to hear something friendly and useful without anyone writing it by hand,
through emails the Hub sends. This enables volunteers to come back and Support to stop chasing. We will
know it is successful when each trigger puts one preview (to, subject, body, date) in the Outbox: a
welcome after sign-up; an agenda and a reminder 24 hours before each Weekly Volunteer Meeting; one encouraging reminder to an Active
volunteer who didn't click Join on that week's Weekly Volunteer Meeting, and none to anyone Away,
Stepped back or Lapsed; a notice to Support plus a thank-you and "always welcome back" message when
someone takes a break or steps back; an "always welcome" message when someone lapses. It must respect:
no real email is ever sent; warm tone, never guilt-tripping.
Traces to: brief Phase 1 email; DoD 3; Kevin's 17 Nov answers on reminders and tone.

Superseded 19 Nov (earlier break-only slice drafts):

~~Story 1, Draft (Claude):~~
~~For a volunteer who needs time off, the objective is to let TJH know I'm away through booking a break~~
~~in the hub. This enables my working group to plan without me. We will know it is successful when Who's~~
~~who shows me as away from the first day of the break and active again on my return date. It must respect:~~
~~breaks of up to 3 months starting within the next 6 months (Trav's existing rule); only I can set my own~~
~~status; fictional data in the demo.~~

~~Story 2, Draft (Claude):~~
~~For a volunteer who wants to stop volunteering, the objective is to step back cleanly through a~~
~~"stepping back" option with an optional reason. This enables the coordinator to update the roster and~~
~~thank them. We will know it is successful when Who's who shows "Stepped back" and the coordinator sees a~~
~~notice. It must respect: the reason is optional and seen only by coordinators; no guilt-trip wording;~~
~~on-screen notice only in the demo, no real email.~~

~~Story 3, Draft (Claude):~~
~~For the volunteer coordinator planning the week, the objective is to see who is available through a~~
~~status filter on Who's who. This enables work to go to people who are around. We will know it is~~
~~successful when filtering by "Away" shows exactly the volunteers with a break covering today. It must~~
~~respect: it does not replace the Google Sheet roster or ClickUp; no status is inferred from activity.~~

## 4. AI-BDD: build it (DRAFT 20 Nov, awaiting Trav)

Discovery is sections 1 to 3. Formulation: each story's success criteria as Given / When / Then, one file
per story in [features/](../features/), 41 scenarios. Draft (Claude), fictional names, demo date fixed per
scenario. The "widen it with AI" pass below was done in the same draft: those scenarios are tagged
`@widened`. Automation: [Lovable prompt 4](../prompts/2026-11-20-lovable-prompt-4.md) asks Lovable to run
every scenario and report pass or fail, which is Definition of Done 1.

| Story | File | Scenarios |
|---|---|---|
| A. Sign up and agree | [a-sign-up-and-agree.feature](../features/a-sign-up-and-agree.feature) | 4 |
| B. Find and join the first meeting | [b-find-and-join-first-meeting.feature](../features/b-find-and-join-first-meeting.feature) | 5 |
| C. Attendance on Join | [c-attendance-on-join.feature](../features/c-attendance-on-join.feature) | 4 |
| D. Status | [d-volunteer-status.feature](../features/d-volunteer-status.feature) | 17 |
| E. Emails in the Outbox | [e-emails-in-outbox.feature](../features/e-emails-in-outbox.feature) | 11 |

Rules the scenarios had to assume (not decided by Kevin or Trav; agree or change):
1. Lapsed means more than 21 full days with no login: last login 20 Nov, still Active on 11 Dec, Lapsed on
   12 Dec (matches prompt 2's "22 days past last login" check).
2. A break of exactly 3 months is allowed (20 Nov to 20 Feb); one day more is refused.
3. A break starting on 21 May 2027 is refused from a demo date of 20 Nov 2026 (more than 6 months ahead).
4. Clicking Join twice counts as one attendance; joining a working group meeting doesn't count for the
   Weekly Volunteer Meeting.
5. The missed-meeting reminder is in the Outbox by midday the day after the meeting.
6. The break and stepping back emails go when the volunteer books or chooses, not when the break starts.
7. The lapse message goes once per lapse.
8. Sign-up needs both name and email, and the policy text is labelled as a placeholder.
9. Tom is a volunteer Lovable seeded (not in prompt 1); scenarios use him for lapsing.
10. Missing a meeting never changes status (follows from the agreed three routes, listed to be explicit).

Not covered by a scenario: Phase 2 and 3 breadth screens (no stories, slider at 2); light and dark mode
and phone layout (prompt 3 item 4 and DoD 4: check by eye); email tone is `@manual`.

Superseded 20 Nov (earlier break-only slice scenarios, 17 Nov):

    Feature: Volunteer availability status (SUPERSEDED, do not build)

      Background:
        Given the demo date is 18 Nov 2026
        And "Sam Okafor" is an active volunteer in the Ops working group

      Scenario: Booking a break does not change status before it starts
        When Sam books a break from 20 Nov 2026, back on 4 Dec 2026
        Then Who's who shows Sam as "Active"
        And Sam's profile shows "Away 20 Nov to 4 Dec"

      Scenario: Status changes on the first day of the break
        Given Sam has a break from 20 Nov 2026, back on 4 Dec 2026
        When the demo date is 20 Nov 2026
        Then Who's who shows Sam as "Away, back on 4 Dec"

      Scenario: Status returns to active on the return date
        Given Sam has a break from 20 Nov 2026, back on 4 Dec 2026
        When the demo date is 4 Dec 2026
        Then Who's who shows Sam as "Active"

      Scenario: A break longer than 3 months is refused
        When Sam tries to book a break from 20 Nov 2026, back on 1 Mar 2027
        Then Sam sees "Breaks can be up to 3 months"
        And no break is saved

      Scenario: Stepping back
        When Sam chooses "I'm stepping back" and leaves the reason blank
        Then Who's who shows Sam as "Stepped back"
        And the coordinator sees a notice that Sam has stepped back

      Scenario: Coordinator filters by status
        Given "Priya Shah" has a break covering the demo date
        When the coordinator filters Who's who by "Away"
        Then only Priya is listed

      Scenario: A volunteer cannot change someone else's status
        Given I am signed in as "Sam Okafor"
        When I open Priya's profile
        Then I see no way to change Priya's status

Widen it with AI (RCICO, AgileMania). Used for the 20 Nov draft (Claude acting as the tester); kept for reference:
- Role: act as the test member of a Three Amigos session.
- Context: TJH Volunteer Hub, a volunteer non-profit's internal site; paste sections 3 and 4.
- Instruction: add scenarios for boundary values, negative paths and each persona (volunteer, working
  group lead, coordinator).
- Constraint: Gherkin only; fictional names; no features beyond the three stories; list every rule you
  had to assume instead of inventing it.
- Output: one .feature file, then the list of assumptions.
Then Kevin and Trav review it (Three Amigos with the AI as the test rep) before anything is built.

Hand-over prompt for the build tool. Draft (Claude), to finish together:
- Context: what TJH is, who uses the hub, link to the current hub (if extending it).
- Personas: volunteer, coordinator (fictional names, demo banner kept).
- Acceptance criteria: the reviewed .feature file, pasted in full.
- Constraints: the story constraints above; no real email; use the official TJH logos, colours and fonts
  in [brand-guide.md](brand-guide.md) (Kevin, 17 Nov).
- Done: section 0's Definition of Done.
- Ask it to list its assumptions before it builds.

## 5. Prompt chain (AgileMania Agentic AI and Prompt Engineering)

Sections 1 to 4 are the chain: each output feeds the next. Start each AI step with "ask me clarifying
questions before answering"; end it with "critique this against the Definition of Done". Save each
prompt in the shared folder: the chain may be worth submitting alongside the build (the Lab accepts
prompts and templates).

## 6. Demo shape (DRAFT 20 Nov, awaiting Kevin and Trav)

Loom: intro to the problem, Stories A to E, then a conclusion on how the Hub solves it (Kevin, 20 Nov).
Outline, recording checklist and script: [loom-outline-and-script.md](loom-outline-and-script.md).

~~"How it works" in three steps, then "choose your persona" (volunteer, coordinator), fictional data~~
~~throughout. The 1 to 2 minute Loom follows Sam booking a break, then the coordinator's filter.~~
(Superseded 20 Nov: that was the break-only slice demo.)

### Submitted Sun 22 Nov 2026 (confirmation email 18:22 GMT, to Travers Gardner and Kevin North)

- Link: [tjh-volunteer-hub.lovable.app](https://tjh-volunteer-hub.lovable.app)
- Walkthrough video: [youtu.be/iupsT_1CGos](https://youtu.be/iupsT_1CGos)
- Challenge focus: Stakeholder updates and reporting
- Tools used: Lovable, Claude Code
- Judging 23 to 29 Nov; results at the closing session, Mon 30 Nov 18:00 GMT (Teams).

"What does it do?", as submitted: 984 characters (form limit 1,000), trimmed from 1,192 on 22 Nov.

> Getting started as a volunteer at The Job Hackers is overwhelming. Everything exists, but it's scattered
> across ClickUp, Slack, Drive and a spreadsheet, and attendance is tracked by hand. The Volunteer Hub is a
> prototype that gives volunteers one place to start. New volunteers agree to the policies as part of
> signing up, then land on one home page with the Start Here guide, a Launchpad of links to the team's
> tools, and the next Weekly Volunteer Meeting one click away in their own local time. Clicking Join opens
> the meeting and records attendance, so nobody types it in. The volunteer coordinator (Support) sees
> everyone's status at a glance: volunteers mark themselves Away or Stepped back, and anyone with no login
> for 21 days shows as Lapsed. Routine emails are drafted into an Outbox: the agenda and a reminder before
> each meeting, a nudge after a missed one, and an "always welcome" note for lapsed volunteers. It links to
> ClickUp, Slack and Drive instead of replacing them.

## 7. Saved for the TJH pitch (after the Lab)

- Press release / Cover Story, dated a few months after TJH adopts it.
- Impact map: Goal, Actors, Impacts, Deliverables.
- Buy a Feature or 35 with volunteers; MoSCoW or Kano; watch for HiPPO and squeaky-wheel anti-patterns.
- Now / Next / Later (the brief already uses it).
- Open question for TJH: what makes a volunteer "active", and when are they "lapsed"?

## Sources

All in this repo under [sources/](../sources/) unless linked.

- [Volunteer Hub brief](volunteer-hub-brief.md) (Kevin, 17 Nov 2026)
- Trav's prototype: [TJH Volunteer Hub](https://tjh-volunteer-hub.pages.dev/) (reviewed 17 Nov: Home, Taking a break, Volunteers)
- Kevin's [HealthConnect](https://healthconnect-care-flow.lovable.app/) (AgileMania AI-Enabled PO course)
- Scrum.org Stakeholder Collaboration, Modules 1 to 3: sources/Scrum.org Stakeholder Collaboration/
- AgileMania AI-Enabled PO, AI-Enabled SM, Agentic AI, AI-Driven BDD, developer effectiveness:
  sources/AgileMania/ (handwritten notes transcribed in sources/transcriptions/)
- Alan Shalloway, "From User Stories to Objective Stories": sources/Success Engineering/
- Tony Ulwick, JTBD Needs Framework, Strategyn playbook and related papers; JTBD Untangled OD case 7: sources/JTBD/
