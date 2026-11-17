# TJH Kaizen proof of concept: vision workbook (DRAFT for Kevin and Trav)

> **Being rewritten (17 Nov, 19:45).** Scope changed from a break-only slice to an MVP of the whole hub,
> built to the [Volunteer Hub brief](volunteer-hub-brief.md). Sections below still show the earlier slice
> drafts until Step 1 (Jobs to be Done) is agreed.

Started 17 Nov 2026; drafts added 17 Nov evening. Agile Delivery AI Lab team build, submission closes
Sun 22 Nov 23:59. Everything marked "Draft (Claude)" is a starting point to argue with, not a decision.
Strike through rather than delete so we can see what changed. Fictional data only.

## Read me first: what's settled, what isn't

Settled (Kevin, 17 Nov):
- The Kaizen is the problem in the [Volunteer Hub brief](volunteer-hub-brief.md), written as a problem.
- Slice: volunteers say for themselves that they are away or stepping back, and that status is visible.
- The volunteer coordinator knows and is OK with it. TJH branding may be used.
- This replaces the 21 Oct registration idea (JTBD OKR alignment tool).

Found 17 Nov in Trav's hub ([TJH Volunteer Hub](https://tjh-volunteer-hub.pages.dev/), signed in as Kevin):
- Already built: Home ("everything that needs you, in one list"), Calendar, Onboarding (9 steps),
  My hours, Taking a break, Volunteers ("Who's who"), Groups, Resources, Who to ask.
- "Taking a break": From / Back on dates, "up to 3 months, starting within the next 6 months";
  "Everyone can see the dates, and admins get an email". No "stepping back" option.
- "Who's who": name, working group, time zone and an online / offline dot. No away or stepped-back status.
- It shows real names (including Kevin's and Trav's) next to fake ones. The banner says "Demo only:
  please use made-up details".
- So our slice extends what Trav has built, rather than starting from nothing.

Open (round 3, in the chat reply): Kaizen card wording; whether "lapsed" is in scope; build in Trav's
hub or a fresh Lovable app; fictional-only demo account; on-screen notice instead of email.

Out of scope for the Lab build: integrations with ClickUp, Slack, Google Sheets or Drive; sending real
email; inferring anyone's status from their activity; anything needing TJH sign-off.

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

## 1. Jobs to be Done: pick the problem (evening 1, 45 minutes)

How: fill the customer table, agree one job statement (verb + object + context), walk the eight job
steps, circle the step that hurts most, write two or three desired outcomes for it.

Who (Ulwick's three customer types):
| Customer type | Who at TJH | Draft (Claude) |
|---|---|---|
| Job executor | A current volunteer | |
| Lifecycle support | Volunteer coordinator | |
| Buyer / sponsor | TJH board | Decides on adoption |

Core job statement, Draft (Claude): "Fit my volunteering around my job search and the rest of my life."
Related job for the coordinator: "Know who can pick up work this week."

Job map (Ulwick's eight steps). Pain column is from the brief's problem section; the rest is Draft (Claude):
| Step | What the volunteer is doing | Pain we know of |
|---|---|---|
| Define | Realise they need time off or to stop | |
| Locate | Find where to tell TJH | Info scattered across Slack, ClickUp, Sheets |
| Prepare | Pick dates, decide break or stop | |
| Confirm | Check who needs to know | |
| Execute | Tell TJH | "No simple way to tell us they're taking time off or moving on" |
| Monitor | Know it registered | Roster in a Google Sheet, updated by hand |
| Modify | Extend, or come back early | |
| Conclude | Return, or step back cleanly | "Cannot readily surface who is active, lapsed, stepped away" |

Pick: Execute and Monitor (Draft (Claude)): Trav's break booking covers part of Execute; nothing covers
stepping back or seeing status.

Desired outcomes (Ulwick: direction of improvement + unit of measure + object of control + contextual
clarifier). Draft (Claude), untested with volunteers:
- Minimise the time it takes to tell TJH I'm away or stepping back.
- Minimise the likelihood that my working group plans work for me while I'm away.
- (Coordinator) Minimise the time it takes to see who is available this week.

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
