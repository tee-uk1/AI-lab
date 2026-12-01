# Volunteer Hub brief (problem and scope)

Source: Kevin, 17 Nov 2026. The problem and scope we are building to (replaces the full proposal as
the source). Text as supplied, with punctuation lightly normalised.

## The problem

We have heard consistently that getting started as a Job Hackers volunteer is difficult and
overwhelming. The information a new volunteer needs is real and it exists, it is just scattered:

- Our current volunteer hub has a "Start Here" section and a list of opportunities, but the opportunity
  list is not well maintained and duplicates content already on the website.
- Meeting schedules, sample agendas, and the list of regular meetings live in one place; the
  documentation lives in ClickUp; the volunteer roster lives in a Google Sheet; conversation lives in
  Slack; files live in Google Drive.
- We have no easy entry point into meetings, which makes attendance tracking manual and inconsistent.
- We do no time tracking at all today.
- We cannot readily surface who is currently active, who has lapsed, and who has stepped away, and
  volunteers have no simple way to tell us they're taking time off or moving on.
- Volunteer agreements, feedback collection, and mailing list updates are all handled by hand.

The result is friction for new volunteers and limited visibility for everyone else.

## What we're building

The Volunteer Hub is best thought of as an app launcher: closer to something like Okta than to a
bespoke platform. It is the front door to volunteering at The Job Hackers: it links out to the tools we
already use, and it owns the few things nothing else does well.

Deliberately not over-engineered. This starts as a dynamic site, not a fully configurable application.
It is a custom app that The Job Hackers supports and maintains. It does not replace ClickUp, Slack,
Google Drive, or our volunteer tracker: it launches into them.

### Phase 1: MVP (the things we need most)
- Calendar of volunteer meetings and events
- Entry point into meetings, so attendance is captured as a side effect of joining
- Email sending: agendas, reminders, and volunteer updates

### Phase 2: Visibility and onboarding
- Login provisioning, with volunteer agreements built into signup
- Volunteer feedback collection
- Active vs. lapsed volunteer visibility; self-service "I'm away" / "I'm stepping back" signals
- Launchpad links to ClickUp boards, OKRs, the roadmap, and role descriptions: a map of how The Job
  Hackers actually works
- Integration with the Google Sheets volunteer tracker and Google Drive

### Phase 3: Later (nice to have, needs more planning)
- Time tracking
- Skills matching and task pickup ("I'll work on this")
- Self-service onboarding into Slack and ClickUp
- Slack integration
- Integration with the testimonial feedback tool
- Group requests surfaced as Now / Next / Later, so teams can broadcast what they need help with

### Out of scope
- Replacing ClickUp or any tool we already rely on
- A fully configurable, general-purpose platform
- Anything that adds process without removing more than it adds
