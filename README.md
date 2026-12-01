# AI-lab

App project — shared between three collaborators.

## Getting started

```bash
git clone https://github.com/tee-uk1/AI-lab.git
cd AI-lab
```

## Working together

1. Pull the latest changes before you start: `git pull`
2. Create a branch for your work: `git checkout -b my-feature`
3. Commit and push: `git push -u origin my-feature`
4. Open a pull request on GitHub so the others can review before merging into `main`.

## AI Lab build: TJH volunteer status (Kaizen proof of concept)

Kevin and Trav's team build for the [Agile Delivery AI Lab](https://agiledeliveryailab.lovable.app/)
(submissions close Sun 22 Nov 2026 23:59; showcase Mon 30 Nov 18:00 GMT).

**The problem.** A Kaizen from a TJH retrospective, built as a proof of concept to show TJH. It comes from
the [Volunteer Hub brief](docs/volunteer-hub-brief.md): getting started as a volunteer is difficult and
overwhelming because the information is scattered, and there is limited visibility for everyone else.

**The build.** An MVP of the Volunteer Hub covering the brief's requirements, reusing the
[TJH Volunteer Hub](https://tjh-volunteer-hub.pages.dev/) prototype, which already has a calendar,
onboarding, hours, break booking and a Who's who list. The volunteer coordinator knows and is OK with it;
TJH branding may be used. Fictional data only.

**How we're working.** Four steps, each feeding the next:

1. Jobs to be Done: pick the problem (job, job map, desired outcomes).
2. Scrum.org Module 2: agree it (elevator pitch, trade-off sliders, Product Goal).
3. Objective Stories: shape it (success criteria and constraints).
4. AI-driven BDD: build it (Given / When / Then scenarios as the spec for the build tool).

| Where | What |
|---|---|
| [docs/volunteer-hub-brief.md](docs/volunteer-hub-brief.md) | The problem and scope we are building to. |
| [docs/brand-guide.md](docs/brand-guide.md) | Official TJH logos, colours (with contrast checks) and fonts. Files in [assets/brand/](assets/brand/). |
| [docs/vision-workbook.md](docs/vision-workbook.md) | The working draft (master copy). "Draft (Claude)" marks a starting point to edit. |
| [docs/technique-cards.md](docs/technique-cards.md) | One card per technique, with sources. |
| [sources/](sources/) | Course materials and articles behind the techniques. Private to this repo: paid or copyrighted, not for sharing outside the team. |
| [sources/transcriptions/](sources/transcriptions/) | Typed transcriptions of handwritten course whiteboards. |
