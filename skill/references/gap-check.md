# Gap check: are the project's legal documents still true?

Legal documents go stale in two ways: the project changes, or the law does. Check both. Run this before a release that adds a server, a default, a feature that reaches other users, or a payment.

For a factual-only request, use parts 1–2 and report the evidence and limits. For a legal assessment, complete all four checks and the report.

Follow the scope in `SKILL.md` and check currency before assessing the law. Compare the position for each deployment today with the one the documents describe. If a change is planned, report current obligations separately from the steps to move. Keep the check read-only unless the owner also requested drafting.

## 1. Test every claim against the code

Do the inventory first ([inventory.md](inventory.md)), and write down the answer to its question 7 in one sentence before going on: which operator-controlled components, if any, can decrypt which content in this deployment?

Section 14 highlights possible claims that content cannot be read. Compare their wording to the verified answer. A client-held key, a comment or an optional self-hosted kit cannot establish operator access.

Then pull the rest of the documents' factual claims out and test each one:

```sh
grep -nEi "cannot|can not|never|do not|does not|don't|no longer|only|nobody|nothing" docs/legal/*.md site/*/index.html
```

Check the actual files in section 13 and look for other routes, formats or generated pages it missed. Separate archives, drafts and live copies. Check each current document on its own. A mention elsewhere cannot fill a missing disclosure.

For each claim about what the service does or holds, find the inventory row that makes it true. Three outcomes:

- **Supported.** Independent evidence covers the claim in its stated context.
- **Contradicted.** Verified behaviour conflicts with the claim. Identify the affected deployment and users.
- **Unsupported.** Nothing either way. Report as not verified.

## 2. Look for what the documents leave out

Start from section 14 of the inventory. It lists the hosts and providers no legal document names, and quotes what the documents say about agents, device storage and money. A host the documents cover by kind ("independent public relays") is covered only if the kind fits what that host is used for: a relay used to look people up is not covered by a sentence about relays that carry a room.

Then go down the inventory and ask of each row: do the documents say this?

| Inventory row | The documents should say |
|---|---|
| Every third party a device contacts (question 4) | Who, when, and what they learn. Each one, by name or by kind |
| Anything the operator runs that holds a key (7) | That it does, and for which conversations |
| Agents or bots that read content (11) | That they do, and where content goes |
| What is kept on the device (8) | What and why |
| Each server the operator runs (1) | What it sees and how long it keeps it |
| A payment path, present or live (10) | Verify enablement and economic context under 8 and 8.1. Flag out-of-scope payment questions |

Report a gap when a verified activity needs disclosure and the relevant document omits it. Separate optional transparency improvements.

## 3. Check each document against what it must contain

Use the lists in [documents.md](documents.md): "Privacy notice: what must be in it" and "Report runbook: what must be in it". Read the note section each item comes from. Two that are often wrong:

- **The reporting route for child sexual abuse content.** The note gives the statutory route. Where the duty applies, check scope, statutory routing, deadlines and retention against 2.6.
- **The right to complain to the controller.** The note gives the date it came in. Check whether a controller notice must include it under 3.2.

Then the housekeeping:

| Look for | Usual cause |
|---|---|
| Markers still open: `[DECISION]`, `[INPUT]`, `[LEGAL REVIEW]` | Nobody adopted the drafts. The script counts them |
| Assessments missing or late against a verified deadline | Same |
| The operator named only by a project name | See the note's section on who the operator is |
| Published pages that differ from the drafts | One was edited and the other was not |
| Documents written for a position the project is not in | What the operator runs changed, or was never what the owner meant |

Use the note's own verbs. If the note says an assessment is carried out and recorded, do not write that it is submitted.

## 4. Has the law moved?

```sh
scripts/law-notes.sh status
scripts/law-notes.sh watch gb/online-services
```

- Check relevant changes against official sources before relying on the note. Report any discrepancy with a link and date. Edit the shared note only when requested.
- Compare the documents' dates with the note's change log.
- For each deadline record the statutory trigger, verified event date and evidence. A Git commit, including one touching deploy files, cannot establish when duties began. If unknown, give the timing rule and an `[INPUT: ...]` marker. Leave timeliness unresolved.
- For applicable fees, check rates and eligibility. State the verified amount or range and any missing eligibility facts.

## 5. Report

One table, most serious first. Contradicted claims and missing third parties go above housekeeping.

| Gap | Evidence | Note section | Who decides |
|---|---|---|---|

Include the deadlines, costs, exclusions, verification dates and limits required by `SKILL.md`. Draft fixes only when requested.
