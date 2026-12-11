---
name: legal-cover
description: Check a project against the written-up law notes in jurisdiction-kit and draft or update its legal cover (position, risk assessment, privacy notice, terms, report runbook). Use when asked whether software or an online service is legal, what it owes under UK law, to write or refresh a project's docs/legal, or to bring a law note up to date. Covers UK online services and software publishing within the note's scope.
---

# Legal cover

The law is already written up in `law/` of the jurisdiction-kit repository: dated, with every claim marked by how it was checked. This skill applies it to a project. The point is to stop repeating research. Read the note, inventory the project, write down where the project stands.

What comes out is drafts and findings for the owner to decide on. It is not legal advice. Never say a project "complies" or "is compliant"; say what applies, what is in place and what is owed.

## Two scripts do the searching

```sh
scripts/law-notes.sh status                          # every note, its dates, and whether it is due
scripts/law-notes.sh sections gb/online-services     # the headings
scripts/law-notes.sh section gb/online-services 2.6  # one section
scripts/law-notes.sh watch gb/online-services        # what is expected to change

scripts/project-inventory.sh /path/to/project        # what the project runs, ships and contacts
```

Run them from this skill's folder. Both are read-only and need no model.

`law-notes.sh` finds the notes beside the skill, through a symlink if the skill was installed by one. Exit code 2 means there is no local copy: read the notes at the address it prints. Exit 3 flags an overdue or undated note. Exit 4 flags watch items due for checking. Read the output for the relevant note even on a non-zero exit.

Read `law/README.md` once for the evidence marks: `[P]` primary source read, `[S]` secondary, `[U]` unchecked.

## Pick the job

| Asked | Do |
|---|---|
| Is this legal? What do we owe? | The check, below |
| Write or refresh the project's legal documents | The check, then [references/documents.md](references/documents.md) |
| The project has legal documents. Are they still true? | [references/gap-check.md](references/gap-check.md) |
| Check factual accuracy only | Use the inventory and parts 1–2 of the gap check. Report evidence and unknowns only. Skip legal research, duties, fees and deadlines |
| Write or update a law note | [references/updating-notes.md](references/updating-notes.md) |

Checks are read-only. Keep project drafting and shared note maintenance separate. Write only the requested material. A gap or a change in the law calls for research and a finding, without automatically editing either repository.

## Check currency and limits

Run `status`, then read sections 1, 12 and 13 of the GB note before drawing conclusions. Review the relevant sections and change log. Watch dates are research reminders. Verify material watch items, overdue or disputed claims, and the current rules behind a consequential recommendation against official sources. Check commencement and transitional provisions. Distinguish proposals, rules made but not in force, and duties in force. If a source is unavailable, mark the issue unresolved and explain which decision depends on it. Keep project details out of searches.

## Name the position first

Which duties attach depends on what the operator runs and for whom, far more than on what the software can do.

| Position | The operator runs | Note sections (GB) |
|---|---|---|
| User | Nothing. They use a service somebody else provides, or run a group on it | 2.2 |
| Publisher | Nothing a user's device is sent to, or a static site only | 1, 6, 6.1 |
| Publisher with defaults | Nothing, and ships defaults that point at servers other people run | 2.2, 3.2 |
| Closed operator | Servers for themselves, their household, or the people who work on the project | 2.10, 3.9 |
| Infrastructure operator | Transport or another access facility for an underlying service; classify both roles before assigning duties | 2.2, 2.11, 3, 5 |
| Public operator | A public user-to-user or search service, after the service/provider and exemption tests | 2, 3, 4, 5 |

- Say which position the code and the deployment put the project in **today**, with evidence. An open endpoint is a fact to classify, not proof by itself of a regulated user-to-user service. Apply the access-facility distinction in 2.11 to raw transport infrastructure, and separately check any underlying service the same operator provides.
- A closed server that still accepts messages from strangers addressed to the operator is classified under 2.12, not settled by "it is only my inbox". Record what the inbox is for (the project, or the operator as a private person) and list whose keys or addresses it accepts mail for. Any accepted address that is not the operator's, or a person acting for the project, makes it somebody else's inbox.
- Bundling a server, counting logins, encrypting traffic or calling an installation personal does not itself settle provider status. Keep the note's unresolved applications marked `[U]`.
- Establish the intended position before drafting. Ask if the owner has left it unclear. Moving to a lighter position is often less work than meeting the duties of a heavier one, and it is the owner's choice.
- If they differ, list what the move takes: each default, path and open endpoint that has to go or be closed. Documents are true only once that is done.
- One project can be in two positions: a public site that runs nothing, and the owner's own closed deployment on another host. Take each deployment separately.
- For a website, test each relevant regime independently. Check user-to-user and search functions, UK links and exemptions (2.1, 2.13), data handling (3), device storage and access (4), economic activity including indirect funding (8), and company disclosures (9.2). A free site without public posts can still need some of these checks. Flag any separate Part 5 question as outside the note.

## The check

1. **Inventory what the project runs and ships.** Run `scripts/project-inventory.sh` and follow [references/inventory.md](references/inventory.md). Give a file and line for code findings or a dated source for operational evidence.
2. **Scope each deployment.** Answer the note's scoping questions. Distinguish confirmed facts, inferences and unresolved facts. Record the evidence separately for shipped code, configuration and live operation. If legal documents exist, include the [gap check](references/gap-check.md) before any requested drafting.
3. **Report** the present and intended position, which duties apply and why, what is in place, what is owed in priority order, and what remains uncertain. Cite note sections, dates and any fresh sources. Separate statutory duties from optional safeguards and owner choices. Give a deadline only with its verified trigger, otherwise state the timing rule and leave an `[INPUT: ...]` marker.
4. **State the limits.** Include the note's exclusions (section 13), the limits of the search and any unverified deployment. Highlight relevant gaps such as payments, cryptoassets, consumer rights, copyright, recording and territorial differences.

Carry the note's evidence marks into the report. Preserve `[S]` and `[U]` unless a fresh source supports a separate finding. A primary source mark records what was read. Applying it to this project still needs reasoning.

## Which model

The two scripts do the searching and need no model. What is left is judgement: setting what the documents claim beside what the code does.

Run that on a capable model at medium effort. At the time of writing:

| Host | Use |
|---|---|
| Claude Code | The `legal-cover-opus` agent: Opus at medium effort. Pass it the project path and the job |
| Codex | The session's model at medium reasoning effort |

If the host is a stronger model than that, it delegates and reviews. It does not do the work itself.

The smallest tier is not enough. In trials it found the paperwork gaps, but it passed a claim that the operator "cannot read" content with the line naming the key holder in front of it. Do not use it for the check or the gap check.

Go above medium only for an open question the note itself flags, such as who the provider is. Hand over the inventory and the question, nothing more. A solicitor can settle such a question too, but suggest one only where the answer would change what the owner does, say first what designing the question away would take, and say that the advice is optional.

Reuse in-date primary research for background. Follow the currency checks above for decisions.

## Rules

- **Verify the facts.** Treat inventory matches as leads and legal copy as claims. Verify key access for the relevant operator, version and conversations. A client-held key alone proves nothing about operator access.
- **Notes hold the law. Project documents hold facts and decisions.** Link to the note for the law; do not copy it across. Keep project facts out of the notes.
- **Decisions belong to the owner.** Leave `[DECISION: ...]`, `[INPUT: ...]` and `[LEGAL REVIEW: ...]` markers where a choice, a fact or a lawyer is needed. Do not pick a minimum age, name a person or choose a legal basis on the owner's behalf.
- **Protect identities.** Use roles for internal procedures. Preserve deliberately unnamed hosts and people. Flag missing required disclosures without identifying anyone yourself.
- **Minimise before naming.** Consider removing unnecessary logs, forms, tracking or services. Reassess the remaining processing and control, including what others do on the operator's behalf. Respect a pseudonym where possible. Flag unresolved mandatory identity disclosures as blockers to relying on the draft, with the applicable rule and an owner decision.
- **Keep proportion.** Describe documented enforcement history (2.9) separately from legal duties. Avoid predicting the likelihood of enforcement from a few cases. Never present a `[U]` reading as a requirement.
- **Report applicable costs.** Check material rates and eligibility before quoting a figure. Do not pay, register, incorporate or instruct anybody.
- **Respect the scope.** No commits, pushes, pull requests, publication, deployment or contact with others without the owner's authorisation.
- **If the note does not cover it, say so.** Do not fill a gap from memory. Name the gap and offer to extend the note.
- **Dates matter.** Quote the note's full verification date and dates of relevant partial checks in each legal assessment.
