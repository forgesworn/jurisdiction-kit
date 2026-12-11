# Inventory: what the project runs and ships

The law attaches to running a service far more than to publishing code. So the first job is to find out, from the repository, what the project operates, what it ships as a default, and what a user's device contacts because of it.

## The rule on evidence

Treat the script as a search aid. For each finding record **confirmed**, **inferred** or **unknown**, its scope, and `path:line` or a dated operational source. Distinguish repository code, the shipped build and the running service. A configuration template, comment or host name can suggest where to look. Test legal and marketing claims against independent evidence. State what was searched when nothing is found.

## 1. Run the script

```sh
scripts/project-inventory.sh /path/to/project
```

The script reads the working tree, including non-ignored untracked files in Git. For a released version, verify which files were shipped. It searches selected paths, languages and patterns. Review omissions, errors, abbreviated matches and any unsupported languages, generated settings or external hosting configuration. Follow up manually where they affect a conclusion.

## 2. Answer these from its output

Open the file at each `path:line` that matters and read around it before answering.

| # | Question | Script section | Then |
|---|---|---|---|
| 1 | What could the operator host? | 3 | Read the deploy README or each service file: what is each thing for? Label each: a default for every user, an optional kit, or present but not wired in |
| 2 | What hosts does the client ship as defaults? | 1 | Open each first place. Is it a default, a fallback, a lookup, a link in a page? |
| 3 | Which of those does the operator run? | 1, 3 | Check routing, deployment records, operator control and third-party hosting separately |
| 4 | What third parties does a user's device contact? | 1, 2 | Trace each candidate to a call site. Distinguish client and server, automatic requests, opt-in actions, examples and links. Record trigger, recipient and data sent |
| 5 | Can one person's content reach another through anything the operator hosts? | 3 | Chat, files, calls, comments, feeds, presence |
| 6 | Can a stranger find people or content? | 11 | |
| 7 | Does anything the operator runs hold a key to content? | 6 | Trace key creation, access and actual decryption. Identify who controls the component, whether it runs in this deployment and which conversations it can read. Distinguish a user device, a self-hosted option and an operator-run bot. Mark unknowns |
| 8 | What is stored, where, for how long? | 3, 8 | Retention and logging settings in deploy files |
| 9 | Are there accounts, or age checks? | 10 | |
| 10 | Could money change hands? | 4, 5 | A kit, a donation path or a payment address that is present counts, even if switched off. Say which. The host of a payment address is a third party too |
| 11 | Do agents or bots read content, and where do they send it? | 4, 7 | Follow actual calls, arguments, provider settings and enablement. An SDK alone establishes no transfer |
| 12 | When did the service start? | 12 | Git dates are leads only. Establish when the service entered scope, including later feature changes, from operational records or owner confirmation |
| 13 | Who do the documents say runs it? | 13 | Record it as written. Do not investigate the person |
| 14 | Who may use each server the operator runs? | 3 | The last three lists in the section: what the web host passes to a service, what the app calls on its own origin, and the lines that say who may use it. Verify actual enforcement, including upstream controls. Unknown access remains unknown |
| 15 | Which position is the project in today? | 1, 3 | One of the positions in `SKILL.md`, per deployment. Then ask the owner which they mean to be in |

## Traps

- **A default is a choice.** A server the user can change is still one the operator chose for everybody who did not.
- **Trace defaults through the deployment.** Follow `/turn`, `/upload` and other same-origin paths through proxy and hosting rules. Confirm control of the service separately from ownership of a domain or the choice of a default.
- **What the owner means to run is not in the code.** A kit in the repository, even one deployed today, may be there for the owner's own use and open to the public by oversight. Report what is open, and ask.
- **Present is not deployed.** A deploy kit does not show the thing is running. Say "kit present, deployment not verified" unless it can be seen live.
- **A server is not a legal classification.** Record what each endpoint does and who controls room or service admission. Raw transport and access facilities need the separate analysis in law note 2.11; an account allowlist or one installed copy does not settle who counts as a user.
- **Inbound exceptions to a closed server.** Where a closed server accepts writes from strangers for some addresses (sealed direct messages, signer requests, contact forms), list each accepted address with `path:line` and whose it is. Law note 2.12 turns on that list.
- **Check the scope of absolute claims.** A confirmed operator-held decryption key can contradict "never" for the affected conversations. Absence of a text match proves neither access nor secrecy.
- **Check beyond the host list.** Inspect update checks, lookups, SDK defaults, platform resources and runtime URLs, including those assembled from configuration.
- **Old links outlive new defaults.** A default that was removed may still be named in links already handed out.
- **If the documents leave something unnamed on purpose**, a host or a person, leave it unnamed in the report. Refer to it as the documents do.

## Output

For each question record the finding, evidence and uncertainty. Map each processing activity to the parties deciding its purpose and means, the parties following instructions, recipients and locations. Flag missing contracts or deployment details. Apply the law separately.
