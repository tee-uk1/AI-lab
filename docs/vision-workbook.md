# TJH Kaizen proof of concept: vision workbook (DRAFT for Kevin and Trav)

> **Being rewritten (17 Nov).** Scope changed from a break-only slice to an MVP of the whole hub, built
> to the [Volunteer Hub brief](volunteer-hub-brief.md). Step 1 is agreed (17 Nov, 20:10). Sections 2 to 4
> still show the earlier slice drafts and will be redone step by step.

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

Open (to settle in later steps):
- "Notify Support": who or what is Support (a person, a Slack channel, an inbox)?
- "Misses meetings": which meetings is a volunteer expected at, and after how many misses does the
  reminder go?
- What makes a volunteer "active", and when are they "lapsed"? (A question for TJH.)

Out of scope for the Lab build (from the brief, plus Lab rules): replacing ClickUp or any existing tool;
a general-purpose platform; anything that adds process without removing more; sending real email;
real volunteer data; inferring anyone's status from their activity.

## 0. How we work (first pairing session, 15 minutes)

Team agreement (AgileMania AI-Enabled SM, "1-2-4-All" cut to two of us): 5 minutes each alone, 5 minutes
together, then check it against the Scrum values.
- When we pair, and how we hand over between sessions:
- Who decides what when we disagree (Draft (Claude): Kevin as PO on what, Trav on how):
- Where things live (repo or Drive):

Definition of Done for anything we show (AgileMania "make developers effective": PBI + DoD = increment;
without it, undone work):
- Every scenario in section 4 passes when we click through it.
- Fictional data only, and the page says so.
- Works on a phone screen.
-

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

## 2. Scrum.org Module 2: agree it (evening 2, one 60-minute session)

Agenda, Draft (Claude): elevator pitch 15 min (each alone, then merge), trade-off sliders 15, Product
Goal 15, stakeholder grid 10, Definition of Done 5.

Elevator pitch (Geoffrey Moore template). Draft (Claude):
For TJH volunteers and the coordinators who plan around them,
who need a simple way to say "I'm away" or "I'm stepping back",
Hub status is a self-service status in the Volunteer Hub
that keeps everyone's availability visible without chasing.
Unlike a Slack message or a hand-edited Google Sheet,
it is set by the volunteer in a few clicks and shows on Who's who straight away.

Trade-off sliders (1 most flexible, 5 fixed, no two the same). Draft (Claude):
| Dimension | Position | Why |
|---|---|---|
| Fictional data only | Not a slider | Fixed: Lab rule and TJH AI Policy |
| Deadline (22 Nov 23:59) | 5 | Fixed by the Lab |
| Volunteer sets own status | 4 | Trust; no monitoring |
| Fit with Trav's hub and the brief | 3 | So it can be adopted |
| Scope | 2 | Cut stories before missing the date |
| Polish | 1 | "Progress beats polish" |

Product Goal. Draft (Claude):
"Every volunteer can set themselves as active, away or stepping back, and anyone can see that status on
Who's who, confirmed in the showcase demo when a coordinator answers 'who is away this week?' from one
screen."
(The earlier OKR link came from the full proposal, which is no longer a source.)

Stakeholders (Power / Interest grid, AgileMania blackboard). Draft (Claude), fill the quadrant together:
| Stakeholder | Quadrant | What they care about |
|---|---|---|
| Volunteer coordinator | | |
| Volunteers | | |
| Working Group leads | | |
| TJH board | | |

## 3. Objective Stories: shape it (evening 2 or 3, 30 minutes)

Template (Shalloway): For <stakeholder> in <situation>, the objective is to <achieve end> through
<capability or action>. This enables <subsequent outcome>. We will know it is successful when <success
criteria>. It must respect <constraints and unacceptable outcomes>.

Story 1, Draft (Claude):
For a volunteer who needs time off, the objective is to let TJH know I'm away through booking a break
in the hub. This enables my working group to plan without me. We will know it is successful when Who's
who shows me as away from the first day of the break and active again on my return date. It must respect:
breaks of up to 3 months starting within the next 6 months (Trav's existing rule); only I can set my own
status; fictional data in the demo.

Story 2, Draft (Claude):
For a volunteer who wants to stop volunteering, the objective is to step back cleanly through a
"stepping back" option with an optional reason. This enables the coordinator to update the roster and
thank them. We will know it is successful when Who's who shows "Stepped back" and the coordinator sees a
notice. It must respect: the reason is optional and seen only by coordinators; no guilt-trip wording;
on-screen notice only in the demo, no real email.

Story 3, Draft (Claude):
For the volunteer coordinator planning the week, the objective is to see who is available through a
status filter on Who's who. This enables work to go to people who are around. We will know it is
successful when filtering by "Away" shows exactly the volunteers with a break covering today. It must
respect: it does not replace the Google Sheet roster or ClickUp; no status is inferred from activity.

## 4. AI-BDD: build it (evening 3, 45 minutes, then hand over)

Discovery is sections 1 to 3. Formulation is below: each story's success criteria as Given / When / Then.
Draft (Claude), all names fictional. The demo needs a way to set "today", so the dates can be shown.

    Feature: Volunteer availability status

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

Widen it with AI (RCICO, AgileMania). Draft (Claude):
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
- Constraints: the story constraints above; TJH branding allowed (Kevin, 17 Nov); no real email.
- Done: section 0's Definition of Done.
- Ask it to list its assumptions before it builds.

## 5. Prompt chain (AgileMania Agentic AI and Prompt Engineering)

Sections 1 to 4 are the chain: each output feeds the next. Start each AI step with "ask me clarifying
questions before answering"; end it with "critique this against the Definition of Done". Save each
prompt in the shared folder: the chain may be worth submitting alongside the build (the Lab accepts
prompts and templates).

## 6. Demo shape (reuse from Kevin's HealthConnect build)

"How it works" in three steps, then "choose your persona" (volunteer, coordinator), fictional data
throughout. The 1 to 2 minute Loom follows Sam booking a break, then the coordinator's filter.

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
