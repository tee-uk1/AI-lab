# Technique cards

One card per technique in our four-step chain, written in our own words as a quick reference. The
original course materials are in [sources/](../sources/) (private to this repo: paid or copyrighted, not
for sharing outside the team).

## 1. Jobs to be Done (Tony Ulwick, Strategyn)

- Three kinds of customer: the job executor (does the core job), the lifecycle support team (sets up,
  maintains), the buyer (makes the decision).
- Job statement: verb + object + contextual clarifier. Describes the job, never the product.
- Job map, eight steps: define, locate, prepare, confirm, execute, monitor, modify, conclude.
- Desired outcome statement: direction of improvement + unit of measure + object of control +
  contextual clarifier. For example, "Minimise the time it takes to tell TJH I'm away".
- Source: Ulwick, "The Jobs-to-be-Done Needs Framework" (white paper); Ulwick, "Giving Customers a
  Fair Hearing"; Strategyn JTBD Playbook.

## 2. Product vision and alignment (Scrum.org Stakeholder Collaboration, Module 2)

- The collaboration matters more than the artefact: write it together, not alone.
- Elevator pitch (Geoffrey Moore, Crossing the Chasm):
  For <target customer>, who <need>, <product> is a <category> that <benefit>.
  Unlike <current alternative>, it <differentiator>.
- Alternatives: press release or Cover Story (Gamestorming, https://gamestorming.com/cover-story),
  Product Box (Luke Hohmann, Innovation Games).
- Trade-off sliders (Rob Thomsett, Radical Project Management): agree up front which constraints flex
  and which are fixed.
- Product Goal: one measurable step towards the vision that tells everyone the current focus.
- Backlog ordering games: Buy a Feature (Hohmann), 35 (Gamestorming), Business Value Poker.

## 3. Stakeholder map

- Power / Interest grid: manage closely (high, high), keep satisfied (high power), keep informed
  (high interest), monitor (low, low).
- Scrum.org variant: Promoters, Defenders, Latents, Audience.
- Keep it light and revisit it; it's a living map, not a document.

## 4. Objective Stories (Alan Shalloway, Amplio / Success Engineering)

An extension of the user story that makes context, success and constraints explicit:

For <stakeholder> in <situation>, the objective is to <achieve end> through <capability or action>.
This enables <subsequent outcome>. We will know it is successful when <success criteria>.
It must respect <constraints and unacceptable outcomes>.

Source: Alan Shalloway, "From User Stories to Objective Stories", LinkedIn article, 27 Jun 2026.

## 5. AI-driven BDD (AgileMania course)

- BDD lifecycle: Discovery (conversations, real examples) then Formulation (examples written as
  Given / When / Then) then Automation.
- Three Amigos: business (PO), code (developer), test.
- Given = arrange, When = act, Then = assert.
- RCICO prompt: Role, Context, Instruction, Constraint, Output.
- Prompt patterns for widening scenarios: boundary value, negative path, persona driven, data driven,
  coverage.

## 6. Prompting habits (AgileMania Agentic AI course)

- Prompt chaining: each output becomes the next input.
- "Ask me clarifying questions before answering."
- Self-critique: "now critique this against <criteria> and improve it".
- Keep reusable prompts as templates.
- Boundaries: fact-check AI output, no personal data into public models, humans stay accountable,
  never use AI to judge individuals.

## 7. Definition of Done (AgileMania, making developers effective)

- Backlog item + Definition of Done = increment. Without the DoD it is undone work.
- Agree the DoD before building, not after.
