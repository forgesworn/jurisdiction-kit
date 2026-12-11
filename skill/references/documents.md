# Drafting a project's legal documents

Write these in the project's own repository, by convention under `docs/legal/`, with an index that says they are drafts. Do the check in `SKILL.md` first: the inventory decides which documents are needed and what goes in them.

Two public worked examples, both drafts:

- Historical drafts for operated infrastructure: <https://github.com/forgesworn/kithmoot/tree/main/docs/legal/archive>. Check a project's current position separately from these archived examples.
- A static app with no defaults: <https://github.com/forgesworn/wildbloom/tree/main/docs/legal>

Read the one closer to the project for shape. Do not copy its facts.

## Which documents

| Document | Needed when | Note sections (GB) |
|---|---|---|
| Position on scope | Always. One page on whether the project is a service, and why | 1, 2.1, 2.2, 2.11 |
| Illegal content risk assessment | Regulated Part 3 service | 2.3, 2.4 |
| Children's access assessment | Regulated Part 3 service | 2.4, 2.5 |
| Children's risk assessment | Treated as likely to be accessed by children | 2.4, 2.5 |
| Privacy notice | Controller transparency duties apply. Check each processing activity and any exceptions | 3, 4 |
| Terms | Applicable service duties or proposed terms of use | 2.3, 8 |
| Report handling runbook | The operator handles reports. Include statutory reporting where applicable | 2.3, 2.6 |
| Index | Always. Lists the documents and what must be true before they are relied on | |

If the position is "software, not a service", the position document and a short privacy notice may be all that is needed. Say what would change that position.

Use these starting points alongside the individual tests above. Draft for the agreed position only once the deployment matches it. Separate optional project records from statutory requirements.

| Position | Documents | Note sections (GB) |
|---|---|---|
| Publisher, with or without defaults | Position on scope. Cover any website logs, update checks and other default contacts. Identify who can act on reports if relevant | 2.2, 3.1, 3.2, 4 |
| Closed operator | Internal scope record. Test exemptions and privacy duties for each use | 2.10, 3.9 |
| Infrastructure operator | Position separating transport from the underlying service, with unresolved classifications marked. Privacy information for data handled. Apply further duties only where their tests are met | 2.2, 2.11, 3, 5 |
| Public operator | Apply each test above to the service and provider | 2, 3, 4, 5 |

## Every document

- Opens with a banner: draft, date, not legal advice, not reviewed by a lawyer, drafted from the code at a named commit.
- States facts from the inventory, each traceable to code. Keep file and line references or dated operational evidence in an internal record. Mark any differences from the named commit.
- Links to the law note for the law. One sentence of law and a section reference, not a restatement.
- Leaves markers for what is not yours to decide:
  - `[DECISION: ...]` a choice for the owner;
  - `[INPUT: ...]` a fact only the owner has;
  - `[LEGAL REVIEW: ...]` a point for a lawyer, only where the answer would change what the owner does. The banner already says no lawyer has read the document; do not add review markers for that alone.
- Uses roles for internal responsibilities. Leave required but unprovided identity details as explicit inputs.
- Says plainly what the operator cannot do. Do not promise a capability the software lacks.

## Privacy notice: what must be in it

From the note's data protection section. Check each against the inventory.

- Identify each controller and its contact details, any applicable representative and data protection officer. If required identity is missing, leave an `[INPUT: ...]` marker and flag the draft as incomplete.
- Describe the purposes, data, retention or criteria and lawful basis per activity. Include relevant legitimate interests and any consent withdrawal right. Leave choices for the owner.
- Distinguish data collected directly (Article 13) from other sources (Article 14). Check required versus optional supply and consequences for direct collection. For indirect collection give categories, sources and any public origin. Check timing, further uses and exceptions (3.2).
- Cover recipients or categories, including contacts triggered by defaults and agents. Include applicable international transfers, adequacy or safeguards and access to them (3.8). Verify the actual arrangements.
- Explain device storage, access to content and who holds usable keys. Consider children and any separate PECR duties.
- Cover applicable rights, including objection, portability and complaints to the controller and regulator. Check any significant automated decisions, profiling, logic and consequences.

## Report runbook: what must be in it

- How a report arrives, without needing an account.
- What the operator can act on, surface by surface, verified against the deployed software. Mark anything unverified.
- Check whether the statutory CSEA reporting duty applies (2.6). If it does, specify responsible roles, registration, authorised submission route, priority criteria, statutory timescales, follow-up and retention periods with their start events. Distinguish public reporting channels.
- Do not ask anyone to view, download, copy or forward suspect material to verify a report. Escalate unresolved handling questions to the authorised safeguarding lead.
- Owners decide operational arrangements within statutory limits. Keep optional internal targets separate. Flag any capability gap that prevents meeting a duty.

## Published pages

Trace how pages are produced. After changing a draft, identify any published pages that now differ and mark unverified versions. Do not publish them.

## Finish

Group open markers by kind and report applicable costs, verified deadline triggers and unresolved questions under the reporting rules in `SKILL.md`.
