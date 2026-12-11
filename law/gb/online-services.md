# United Kingdom: running an online service

| | |
|---|---|
| Jurisdiction | GB |
| Verified | 28 September 2026 |
| Review by | 28 March 2027, or sooner if a watch list item moves |
| Status | Research notes. Not legal advice. No lawyer has reviewed them |

What UK law asks of somebody who publishes software, or runs a service that
carries messages, files or calls between people. Written with small
operators and open-source projects in mind.

Evidence marks are explained in the [index](../README.md): `[P]` primary
source read, `[S]` secondary source, `[U]` unchecked.

## 1. Start here

The duties below attach to **running a service**. Writing and publishing
software attracts almost none of them. Work out which you do.

| Question | If yes, read |
|---|---|
| Do you only publish source code or binaries? | Section 6. Check separate hosting, data handling, commercial activity and defaults below |
| Do you only use a service somebody else provides, as a member or as the person who runs a group on it? | 2.2. The duties are the provider's |
| Do you operate a site, even one with no sales or posts? | Check search and user-to-user scope in 2.1, personal data in 3, device access in 4, economic activity in 8 and company disclosures in 9.2 independently |
| Do you host an app that talks only to servers the user names, with no defaults of yours? | 2.2, then sections 3 and 4 |
| Does any party process personal data, including logs, reports or identifiers? | 3.1 to 3.5 and 3.7 to 3.9. Identify each party's role and check indirect collection and overseas access |
| Does an app or site store or access anything on a device? | Section 4 |
| Does the service search across websites or databases? | 2.1 and 2.13 |
| Do you ship defaults that point only at servers somebody else runs? | 2.2, then 3.2 for naming them |
| Do you run, or ship as a default, any server through which one person's content reaches another? A relay, a TURN server, a file store, a forwarder, a chat server | First classify the service and access facility under 2.2 and 2.11; then the applicable parts of 2, 3, 4, 5 and 7 |
| Do you offer packet forwarding or other communications transport to general users? | Classify it under 7; if it is a public communications service or network, also check 4.1 separately from device storage |
| Do you run servers only for yourself, your household, or the closed group that works on your project? | 2.10 and 3.9 |
| Do you run a server that accepts messages from strangers addressed only to you? | 2.12 |
| Do you publish, ship or run a way for clients to find other people's servers: adverts, defaults, a built-in list, a directory or an index? | 2.13 |
| Could somebody under 18 plausibly use it? | 2.5 and 3.6 |
| Do you hold a key to anybody's content? | 5.4 |
| Is there any economic activity, including third-party funding or revenue? | Section 8. For voluntary donations, 8.1 |
| Is the operator a project name and not a registered company? | Section 9 |
| Will a company run the service? What its directors take on personally | 9.1 |
| Does a company run or name itself on any website? | 9.2 |

## 2. Online Safety Act 2023

Regulator: Ofcom.

### 2.1 Scope

A user-to-user service is "an internet service by means of which content
that is generated directly on the service by a user of the service, or
uploaded to or shared on the service by a user of the service, may be
encountered by another user, or other users, of the service" (section 3)
`[P]`. It does not matter whether content is in fact shared, so long as the
service has a function that allows it `[P]`.

A search service includes an internet service with a search engine.
Searching just one website or database is excluded from that definition.
Check mixed functionality under sections 3(5)–(7) and 4(7). See 2.13
for directories and indexes (sections 3, 4 and 229) `[P]`.

For either route, check links with the UK and applicable exemptions
(section 4 and Schedule 1) `[P]`. Check Part 5 separately if relevant
(section 13). A service has UK links if:

- it has a significant number of UK users, or the UK is one of its target
  markets; or
- it can be used in the UK by individuals, and there are reasonable grounds
  to believe there is a material risk of significant harm to individuals in
  the UK from its content `[P]`.

The Act does not define "significant". Ofcom: "Service providers should be
able to explain their judgement, especially if they think they do not have a
significant number of UK users" `[P]`. Ofcom has read it, in an enforcement
decision, as UK user numbers that are "material in the context of the
service, rather than necessarily large or substantial" `[S]`. The lowest
figure in a published decision is an average of 855 UK visitors a month
`[S]`. Ofcom counts a visitor as a user, registered or not `[S]`; the Act
says registration does not matter (section 227(2)) `[P]`.

User-to-user exemptions, Schedule 1 Part 1 `[P]`. For search, check the separate exclusions in Schedule 1.

| Exempt where the only user content is | Note |
|---|---|
| Email | |
| SMS or MMS | |
| One-to-one live aural communications | Voice only, two people only. Text, video and group calls are outside it |
| Comments or reviews on the provider's own content | "Limited functionality" |
| Internal business use | A closed group, for the purposes of the business. See 2.10 |
| A service provided by a public body, or by an education or childcare provider | |

Text chat, video, group calls and file sharing do not qualify for the
email/SMS/one-to-one-audio exemptions merely because they are private.
Other exemptions, including internal business use, need their own tests.

End-to-end encryption does not take a service out of scope. The duties apply
to a provider that cannot read its own traffic, and that fact shapes which
measures are possible and proportionate `[S]`.

### 2.2 Who the provider is

Section 226 `[P]`: the provider of a user-to-user service is "the entity
that has control over who can use the user-to-user part of the service (and
that entity alone)". Where individuals and not an entity have that control,
the provider is those individuals.

An individual can therefore be a provider in their own right.

Somebody who runs a group on another provider's platform is not the
provider. Asked who answers for a volunteer community group run on a social
media platform, Ofcom pointed to "the provider of the regulated service"
`[P]`.

Ofcom on decentralised services `[P]`: "services should approach it in the
same way, whether they are decentralised or not", and "If a user operates a
decentralised service, and the above applies, it is possible that they are
the provider." This is a conditional test, not a rule that every room
creator or self-hoster is a regulated provider. Distinguish operating the
underlying service from ordinary group administration on another service
and from supplying an access facility `[U]`.

**Open question: designs where nobody controls admission.** No Ofcom
guidance on where publishing software ends and providing a service begins
was found `[U]`. Four positions are open. All are readings, not settled
law:

- **A static app with no defaults and no infrastructure** is software. The
  operator stores nothing, chooses no server, and brokers no encounter
  between users. The reading weakens the moment a default server is shipped,
  or the operator runs anything that stores, lists or indexes content.
- **An app whose defaults are servers other people run** sits between the
  two. The publisher chooses the defaults and controls nobody's admission
  to them, and section 226 turns on control over who can use the service.
  Each independent operator needs classification for the service and role
  it actually provides; transport access is not automatically provision of
  the underlying user-to-user service (2.11) `[U]`. The publisher still owes
  the privacy notice an account of the third parties its defaults contact
  (3.2).
- **An operator that runs default infrastructure** treats itself as the
  provider, in respect of what it runs. This is a cautious provisional
  reading, not a rule that every transport server is a regulated
  user-to-user service. Apply the access-facility distinction in 2.11.

- **An operator of a closed deployment** is the provider of it, and may be
  exempt or outside the Act. See 2.10.

Whichever is taken, write the reasoning down and keep it. Revisit it before
shipping a default, adding discovery (2.13), search, a feed, comments or
presence, or starting to run a server.

Somebody who self-hosts operates their own deployment. Whether they provide
a regulated user-to-user service needs the ordinary service, UK-links,
exemption and control tests. Installing a client or selecting the guests in
an ordinary conversation is not by itself enough `[U]`. Do not assign a
publisher's possible duties to every ordinary room inviter by definition.

### 2.3 Duties for regulated Part 3 services

Use this as a starting point for user-to-user services of any size
`[P]`, subject to the qualifications below. For search and combined
services check the applicable search duties separately.

- Carry out an illegal content risk assessment and keep a written record of
  every one. The record is kept, not filed: nothing read for this note asks
  a small service to send its assessment to Ofcom unless Ofcom asks for it
  `[U]`.
- Review it, Ofcom recommends at least annually, and before any significant
  change to the service.
- Take proportionate steps to prevent users encountering illegal content,
  and swiftly remove it on becoming aware of it.
- Explain how in terms of service or a publicly available statement.
- Let people report illegal content easily, and run a complaints procedure.
- Name a person accountable for the illegal content and reporting duties
  (Codes of Practice measure ICU A2) `[U]`.
- Carry out a children's access assessment (2.4) `[P]`.
- Check the reporting duty for child sexual exploitation and abuse
  (CSEA) content, including commencement and provider location (2.6) `[P]`.
- Answer an Ofcom information notice `[U]`.

Copyright is outside "illegal content" for these purposes `[U]`.

### 2.4 Deadlines

| Service | Duty | When |
|---|---|---|
| New Part 3 service or one entering or re-entering scope, with both sets of guidance available | Illegal content risk assessment and children's access assessment | Within the three-month period beginning on the day the service enters scope (Schedule 3 paragraphs 3–4) `[P]` |
| First or again treated as likely to be accessed by children, with children's risk assessment guidance available | Children's risk assessment | Within the three-month period beginning on that day (Schedule 3 paragraph 5 and section 37) `[P]` |
| Existing on 16 December 2024 | Illegal content risk assessment | 16 March 2025 `[S]` |
| Existing | Children's access assessment | 16 April 2025 `[S]` |
| Existing and likely to be accessed by children | Children's risk assessment | 24 July 2025 `[S]` |

Check the actual trigger for each service. A feature change can bring
an existing service into scope. Section 37 also covers late access
assessments and Ofcom decisions `[P]`. If the date is unknown, record the
timing rule and request operational evidence before calculating a due date.

### 2.5 Children

A provider can conclude that children cannot access the service only if it
uses highly effective age assurance `[S]`. Otherwise the question is whether
a significant number of children use it, or it is of a kind likely to
attract them; "significant" can be a small number `[S]`.

If children are likely to access it: a children's risk assessment, and the
children's safety duties under Ofcom's Protection of Children Codes `[S]`.

**Under-16 proposal, checked 11 December 2026.** Parliament received
draft affirmative regulations on 8 December 2026. The following describes
the draft only. Check approval, final text and commencement before relying
on it `[P]`.

- Draft regulations 3–4 concern access through an account on a restricted
  service. The proposed test requires a regulated user-to-user service
  likely to be accessed by children, with encountering regulated user
  content as a main function, a qualifying feature and no regulation 5
  exemption. The feature test covers an infinite feed, or specified
  engagement metrics, recommendations or time-limited content combined
  with a significant function of interacting with regulated user content.
  Check the detailed definitions and UK scope `[P]`.
- Draft regulation 5 turns on **primary function**. Examples include
  voice or video calling, direct messaging to sender-specified recipients
  or groups, video games and collaboration on software or written
  documents `[P]`. A messaging feature alone does not settle a mixed
  service's classification `[U]`. Assess existing Part 3 duties separately.
- Draft regulation 1 proposes 26 May 2027 for the account restrictions,
  including highly effective age checks. Some provisions would start the
  day after making. Under draft regulation 9, regulated user-to-user
  services above one million monthly active UK users on average at that
  point would assess status and, if notifiable, notify Ofcom by 29 April
  2027 `[P]`. This threshold concerns notification.

### 2.6 Reporting child sexual exploitation and abuse content

**In force for regulated user-to-user services from 7 April 2026.**
Check the separate commencement position for search functions. Sections
66 and 70 require systems and processes to secure reporting so far as
possible. Check whether the material is detected and unreported within
section 70, including relevant foreign or group reporting arrangements.
Detection includes being alerted by another person. For a UK provider the
duty covers all such content on the service. A non-UK provider must limit
reports to UK-linked content under the statutory test `[P]`.

Where reporting to the National Crime Agency (NCA) applies, SI 2026/268
sets the following requirements `[P]`:

- Regulations 3–6. Check third-party arrangements, registration before
  first submission and authorised roles. Use the industry portal or API.
  Follow the schedules for information and format. Supplement an initial
  report as further required information becomes available.
- Regulation 6(6)–(7). Report immediately for an immediate threat to life
  or immediate risk of serious harm to a child. Report as soon as
  reasonably practicable for possible serious harm in the near future or
  a possible urgent safeguarding need. Otherwise report without undue
  delay.
- Regulation 7. The registering party must answer an NCA request about
  itself or a report as soon as reasonably practicable and within seven days.
- Regulation 8. After an NCA report, retain its reference for five years
  from issue. The one-year period from submission covers the detected
  content, submitted information, material used to judge it and specified
  associated user data. Check the categories and two-week lookback in
  paragraph (2) for the latter. This provision concerns reported cases.

Section 69 covers materially false information supplied knowingly or
recklessly `[P]`. Keep public reporting routes separate from the provider's
statutory arrangements. For this review use process evidence only. Never
open, copy or forward suspected material to verify a report.

### 2.7 What a small service is outside

| Regime | Threshold | Mark |
|---|---|---|
| Fees payable to Ofcom | Qualifying worldwide revenue of £250 million or more, and UK revenue of £10 million or more | `[S]` |
| Category 2B | More than 3 million UK monthly users, and direct messaging | `[S]` |
| Category 1 | More than 34 million UK monthly users with a recommender system, or more than 7 million with a recommender system and sharing | `[U]` |
| Registration with Ofcom | None exists for small services | `[U]` |

### 2.8 Scanning private messages

Section 121 lets Ofcom require a service to use accredited technology to
find child abuse content, in public and private communications. No notice
has been issued, and the accreditation framework it depends on was not in
place as of mid-2026 `[S]`.

### 2.9 Penalties and enforcement

Up to £18 million or 10% of qualifying worldwide revenue, whichever is
greater `[P]`.

As reported on 17 September 2026: eleven providers fined, over £7 million in
total, mainly pornography services and a suicide forum `[S]`. That describes
where Ofcom has started, not who owes the duties.

Ofcom on small services `[P]`:

- "We are not setting out to penalise small, low risk services trying to
  comply in good faith."
- "We will take a reasonable approach to enforcement with smaller services
  that present low risk to UK users, only taking action where it is
  proportionate and appropriate."
- "Regulated services cannot apply for an exemption."
- A small service that has assessed its risks as low across all harms is
  expected to have terms that are easy to find and understand, a way to
  report illegal material with a process behind it, the ability to review
  content and take it down quickly, and "a specific individual responsible
  for compliance who we can contact if we need to".

That is an approach to enforcement. It does not take a service out of scope.

### 2.10 Closed and personal services

Running servers for your own use is lawful. What varies is whether the Act's
duties attach, and that turns on who else uses them.

| Who uses the servers | Position | Mark |
|---|---|---|
| The provider alone | No second user can encounter anything, so the definition in section 3 is not met. A reading | `[U]` |
| The closed group that works on a business or project | Exempt if all internal business conditions below are met, Schedule 1 paragraph 7 | `[P]` |
| Family and friends, by invitation | No exemption names it. Regulated only if it has links with the UK (2.1). No decision on a closed service of a handful of people was found | `[U]` |
| Anybody who finds it | Assess the service, UK links, provider and exemptions under 2.1–2.2 | `[U]` |

**The internal business exemption**, paragraph 7 `[P]`. All three must hold:

- the service is "an internal resource or tool for a business";
- the person carrying on the business is the provider;
- it is "available only to a closed group of people": the provider, officers,
  "persons who work for" the provider "(including as employees or
  volunteers)", and others they authorise "for the purposes of any
  activities of the business", such as a contractor or consultant.

"Business" here "includes trade, profession, educational institution or
other concern (whether or not carried on for profit)" `[P]`. An unpaid
open-source project is a concern in that sense `[U]`.

**The provider's own people are not users.** Section 227(3) `[P]`: a provider
who is an individual, the officers of one that is an entity, the people who
work for it including volunteers, and its contractors are not users when
acting in the course of the provider's business.

**Closed means closed.** Because a visitor counts as a user (2.1), keep a
private deployment free of any public page that shows user content, open
sign-up, or endpoint that takes content from whoever finds it `[U]`. An inbox that
accepts strangers' messages addressed only to the operator is a narrower case:
see 2.12.

If a closed service does turn out to be regulated, what it owes is in 2.3:
assessments that are made, recorded and kept.

### 2.11 Transport infrastructure and personal endpoints

**The access-facility distinction**, primary text read 23 October 2026.
Section 226(12) excludes a person providing an access facility from being
treated, by that role, as controlling admission to the underlying
user-to-user service `[P]`. Section 146(10) tests whether the facility can
be withdrawn or changed to impede UK users' access to that service, or a
part of it; 146(12) includes infrastructure and apparatus `[P]`.

The Act's explanatory notes, paragraphs 932–933, distinguish infrastructure
supplied to other services on a business-to-business basis and give examples
including hosting, content delivery networks and software-as-a-service
`[P]`. These are explanatory notes, not a determination about every
transport product.

**Applying that distinction to packet relays remains open.** No primary
source read for this update expressly classifies STUN, TURN, an encrypted
QUIC relay or a bundled peer-to-peer endpoint under these provisions
`[U]`. Check the underlying service, control of room or service admission,
and the infrastructure role separately. A provider operating its own
communications service cannot assume its transport component removes its
separate role as that service's provider `[U]`.

**Automatically supplied transport.** An app whose users control room
membership, while an operator supplies a default packet relay and issues
transport credentials, needs both roles examined. Absence of room keys,
room identifiers or a member directory supports a factual distinction
between transport access and room admission; it is not itself a statutory
exemption `[U]`. Assess whether the operator also provides the underlying
communications service, including the combined offering and the practical
effect of refusing transport access. A separate hostname, a contractor,
short-lived credentials or calling the service generic infrastructure does
not by itself settle that question `[U]`.

**Dependence is not itself admission control.** Section 146(10)'s
access-facility test expressly includes the ability to impede access by
withdrawing or changing the facility `[P]`. The fact that withholding
transport can prevent a communication therefore cannot, on its own,
distinguish an infrastructure provider from the underlying service
provider `[U]`. Assess the actual application-service role. A default
packet relay and automatic transport credentials are relevant facts, not
automatic proof of that role. Absence of a TURN-specific ruling is
uncertainty in the application, not a statutory prohibition `[U]`.

An authenticated relay account is not necessarily the legal boundary of
the user-to-user service. Registration is immaterial under 227(2), and the
provider's exclusion under 227(3) applies only while acting in the course
of its business `[P]`. The explanatory notes, paragraph 936, distinguish
personal use by the same person `[P]`. One installed copy or one relay
login therefore does not establish a single-user exemption `[U]`.

Bundling transport code does not itself answer who provides a service.
An endpoint used only for its owner's communications is a different
architecture from a node relaying unrelated third parties' traffic, but
the exact legal consequences require applying the provisions to its facts
`[U]`. Personal processing under UK GDPR is a separate test (3.9).

**Infrastructure is not outside all legal process.** Section 100(5)(d)
expressly includes access-facility providers in Ofcom's information powers;
section 146 provides for court-ordered access restrictions `[P]`. Data
protection and investigatory-powers questions remain separate (3 and 5).
Do not describe an access facility as legally unregulated in every respect.

**Identity-addressed discovery and mesh transit.** Publishing embedded
networking code does not by itself make its publisher or every endpoint
user a service provider. Distinguish ordinary private endpoints, forwarding
for unrelated parties, public gateways and the underlying application
service. Identify who controls application admission, transport resources
and each encryption endpoint. Independent routing strengthens the publisher
argument where it removes actual operational authority; it does not remove
an application-service role the publisher retains `[U]`.

A signed endpoint advertisement attributes a statement to a key and can
support freshness checks under an expiry/replay policy. It does not itself
grant access, establish the operator's legal identity, prove present
reachability or provide an exemption. Classify any operated discovery,
directory or signalling service separately (2.13); an address advert is not
room membership authority `[U]`. A gateway's actual decryption and admission
boundaries matter, not merely its use of encrypted links. Forwarding for
unrelated users is a separate operating role even when voluntary or bundled
with a client; do not assume every ordinary endpoint performs it `[U]`.

### 2.12 An inbox strangers can write to

The shape: a server the operator runs that refuses everything from strangers
except messages addressed to the operator. Strangers cannot read the server
and cannot reach each other through it. A personal relay that accepts sealed
direct messages addressed only to the operator's own keys is an example.

**What the Act says.**

- Section 3(1): a user-to-user service is one by which content generated,
  uploaded or shared "by a user of the service ... may be encountered by
  another user, or other users, of the service" `[P]`. Section 3(2)(a): "it
  does not matter if content is actually shared with another user or users as
  long as a service has a functionality that allows such sharing" `[P]`.
- Section 233(2)(e) lists "sending direct messages to or speaking to other
  users of the service" as a functionality `[P]`. Section 236: "content" is
  anything communicated "whether publicly or privately, including written
  material or messages"; to "encounter" is to "read, view, hear or otherwise
  experience" `[P]`. A private message is content, and reading it is
  encountering it.
- Section 227(2): it "does not matter whether a person is registered to use a
  service" `[P]`. A stranger who writes to the server is a user of it.
- Section 227(3)(a): references to a user do not include, "where the provider
  of the service is an individual or individuals, that individual or those
  individuals", but only "when acting in the course of the provider's
  business" `[P]`. Section 227(4) defines that as acting in the course of the
  provider's business of providing the service, or of "a business, trade,
  profession or other concern ... carried on (whether or not for profit) by
  the provider of the service" and "for the purposes of which the service is
  provided" `[P]`. Section 227(3)(c) and (d) extend the same exclusion to
  "persons who work for the provider (including as employees or volunteers)"
  and to contractors and consultants `[P]`.
- The explanatory notes on section 227: an employee "would not count as a user
  if uploading content to the service in the course of their employment ...
  However, they would count as a user of the service if uploading content to
  that service in a personal capacity" `[P]`.
- Schedule 1 paragraph 1 exempts a service only where "emails are the only
  user-generated content" `[P]`. Paragraph 7, internal business services,
  needs the service to be "available only to a closed group of people" `[P]`.
  Neither describes an inbox open to anybody on a protocol that is not email.

**How it applies, by context.** None of this has been decided by Ofcom or a
court for this shape; every row is a reading `[U]`.

| Who reads what strangers send | Reading | Mark |
|---|---|---|
| Only the operator, and the inbox exists for the operator's project or other concern (contact for a project, its bug reports, its signing requests) | The operator is not a user while acting in the course of that concern (227(3)(a), (4)(b)). The stranger's content reaches nobody who counts as "another user", so section 3(1) is not met | `[U]` |
| Only the operator, reading as a private person (friends and strangers writing socially) | The explanatory notes treat personal-capacity use as use by a user. If the operator is then "another user", the stranger's message to them meets section 3(1) on a plain reading, and no Schedule 1 exemption fits | `[U]` |
| People who work on the operator's project, as well as the operator | Same as the first row only if they are acting for the provider in the course of the concern (227(3)(c), (d)). Their keys are users while they read in a personal capacity | `[U]` |
| Anybody else whose address the server accepts mail for | Somebody else's inbox hosted for them. Strangers' content reaches another user; this is the core of section 3(1) | `[U]` |

Points that follow:

- **What the inbox is for decides the answer.** The same software is a project
  contact point on one reading and a personal messaging service on another.
  Record which, and keep the accepted addresses to the operator's own keys,
  or to keys of people acting for the project.
- **A machine reader counts the same way.** A signer, bot or agent the
  operator runs, reading messages addressed to it, reads them for the
  operator. Whether a bot is ever a "user" is not settled by the Act `[U]`.
- **Nothing from one stranger may reach another.** Once that can happen, the
  inbox reading falls away and 2.1 applies in full.
- **Low priority, not nil.** Even on the less favourable rows, a service whose
  only stranger content is messages to one person is the smallest and lowest
  risk shape the Act can reach; see 2.9 for how Ofcom says it treats small,
  low-risk services `[U]`.
- **Data protection is separate.** Holding strangers' messages, even sealed,
  makes the operator a controller of whatever personal data they carry, unless
  the household exemption applies (3.1, 3.9).

### 2.13 Discovering transport servers: adverts, defaults, lists and directories

The question: a client has to find relays or other transport servers run by
independent operators. Four designs are common, from lightest to heaviest:

- (a) operators publish their own signed adverts to servers they choose,
  and clients read them from servers the user picks; the software publisher
  runs nothing;
- (b) as (a), but the client ships default read servers, run by others, on
  which the adverts are found;
- (c) the publisher ships a hand-picked list of operators inside the client;
- (d) the publisher runs or curates a directory, listing or index of
  operators.

Primary text read 25 October 2026.

**What the Act says.**

- Section 3(1) defines a user-to-user service by content "generated directly
  on the service by a user of the service, or uploaded to or shared on the
  service by a user of the service" that "may be encountered by another
  user, or other users, of the service" `[P]`. Section 3(4): a search service
  is "an internet service that is, or includes, a search engine" `[P]`.
  Section 3(5) to (7): a service of both kinds is a search service only if
  its user content is all of the kinds Schedule 1 exempts (email, SMS, MMS,
  one-to-one live aural, comments on provider content, internal business);
  "Otherwise, it is a user-to-user service" `[P]`.
- Section 228(1): an internet service is "a service that is made available
  by means of the internet" `[P]`.
- Section 55(3): user-generated content is content generated, uploaded or
  shared "by a user of the service" that "may be encountered by another
  user, or other users, of the service by means of the service" `[P]`.
  Section 55(4)(a) includes content generated, uploaded or shared "by means
  of software or an automated tool applied by the user"; 55(4)(b) treats a
  bot as a user where its functions include interacting with user-generated
  content and it "is not controlled by or on behalf of the provider" `[P]`.
  The explanatory notes (paragraph 318): "content shared only between a user
  and the service provider (such as through a customer service chat
  function) would not fall under the definition of user-generated content"
  `[P]`.
- Section 236(1): "content" means "anything communicated by means of an
  internet service, whether publicly or privately, including ... data of any
  description" `[P]`. "Identifying content" is content "the function of
  which is to identify a user of an internet service (for example, a user
  name or profile picture)" `[P]`. Section 236(7): user-generated content
  "does not cease to be such content" when published or displayed by means
  of "software or an automated tool or algorithm applied by the provider"
  `[P]`.
- Provider content. Section 55(7) and Schedule 1 paragraph 4(2): "content
  published on a service by the provider of the service or by a person
  acting on behalf of the provider"; content that is user-generated content
  "is not to be regarded as provider content" `[P]`. Schedule 1 paragraph
  4(1) exempts a service whose users can communicate only by comments or
  reviews on provider content, sharing them elsewhere, likes, emoji, yes/no
  votes, or "rating or scoring the content ... in any way (including giving
  star or numerical ratings)", with identifying content `[P]`. The
  explanatory notes on section 55 (paragraph 320): the exemption "does not
  exclude comments or reviews on user-generated content, such as content
  posted by third party sellers offering goods or services on online
  marketplaces" `[P]`.
- Section 229(1): a search engine "includes a service or functionality which
  enables a person to search some websites or databases" and "does not
  include a service which enables a person to search just one website or
  database" `[P]`. 229(2): a search engine is not "included" in a service
  "if the search engine is controlled by a person who does not control other
  parts of the service" `[P]`. The explanatory notes (paragraph 940): this
  ensures "search engines and vertical search engines are both included",
  and that "websites which only have a search tool internal to the website
  are not considered search services" `[P]`.
- Section 57(3): search results are "content presented to a user of the
  service by operation of the search engine in response to a search request
  made by the user"; 57(4): "search by any means" `[P]`.
- Ofcom's Illegal content Codes of Practice for search services (issued 24
  February 2025) define a general search service as one that "derives search
  results from an underlying search index and presents search results using
  algorithms that rank based on relevance to a search request", and a
  vertical search service as one that "enables users to search for specific
  topics, or products or services offered by third parties with which the
  provider has a relevant arrangement (which may be contractual)" and that
  uses "an API or equivalent technical means to directly query selected
  websites or databases" `[P]`. These are definitions for the Codes'
  measures, not the Act's definition of a search engine.
- Who the provider is. Section 226(2): for a user-to-user service, "the
  entity that has control over who can use the user-to-user part of the
  service (and that entity alone)" `[P]`. 226(4) and (13): for a search
  service, the entity that "has control over the operations of the search
  engine", meaning operations which "enable users ... to make search
  requests" and "generate responses to those requests" `[P]`. The
  explanatory notes (paragraphs 927 and 928): duties fall on whoever
  "directly controls users' access to the functionality that enables users
  to interact or share user-generated content", and for search on whoever
  "controls which search results appear to users and how they appear" `[P]`.
  226(8): for any other internet service, the entity "that has control over
  which content is published or displayed on the service" `[P]`; the notes
  (paragraph 930) say this "is relevant for determining which entities have
  duties under Part 5" `[P]`.
- Access facilities. 226(12) and 146(10) to (12), as in 2.11 `[P]`. Section
  146(11)(b) names "app stores through which a mobile app for a regulated
  service may be downloaded or otherwise accessed" as an example `[P]`.
- Scope still needs UK links and no exemption (section 4, 2.1) `[P]`.

**How it applies, by design.** No Ofcom statement or court decision on
discovery of transport servers was found; every row is a reading `[U]`.

| Design | Reading | Who is the provider | Mark |
|---|---|---|---|
| (a) Operators' own adverts on servers others run; the publisher runs nothing | The advert is content: "data of any description" covers an endpoint address, and an operator's node publishing it is a user acting "by means of software". The service by means of which it is encountered is the server that stores and serves it. On a plain reading the client is software on the user's device, not an internet service the publisher makes available; whether a client-side query across several servers is a search "functionality" under 229(1)(a), and if so whose, is an open question. Signing settles nothing either way (2.11) | Whoever controls who can use each storing server, under 2.2 and 2.11. The advertising operator is a user of that server, and separately the provider of whatever it runs. The publisher provides nothing | `[U]` |
| (b) As (a), with default read servers run by others | As (a). Choosing defaults decides where adverts are looked for, not who can use those servers. This is the publisher-with-defaults position in 2.2; the privacy notice still owes an account of the defaults (3.2) | The operators of the default servers, each for its own server. Not the publisher | `[U]` |
| (c) A hand-picked list built into the client | The list is the publisher's own statement shipped in software. No user generates, uploads or shares it, and it is not encountered by means of an internet service, so it is neither user-to-user nor search. This is publication (section 6) and defaults (2.2, 3.2). If the client fetches the list from a server the publisher runs, the design is (d) | None under the Act for the list. Each listed operator for what it runs | `[U]` |
| (d1) A directory the publisher writes and serves, every entry written by the publisher | Entries are provider content, not user-generated content (55(7)). With nothing users can post that others see, it is not user-to-user. One list or database searched in one place is outside "search engine" (229(1)(b), notes paragraph 940). It is at most an "other" internet service under 226(8), which matters for Part 5 only. If visitors may only rate, review or vote on the publisher's entries, Schedule 1 paragraph 4 is the exemption to test | The publisher, as the one controlling what is published or displayed (226(8)), with no Part 3 duties on this reading | `[U]` |
| (d2) A directory operators submit their own entries to, which others see | A submitted entry is content uploaded by a user and encountered by other users by means of the directory: user-generated content and a user-to-user service on a plain reading (55(3), 3(1)). An endpoint listing is not taken out by being technical data, and "identifying content" is not an exemption on its own. Ratings or reviews on submitted entries are not on provider content, so Schedule 1 paragraph 4 does not reach them (notes paragraph 320) | The directory's operator, as controller of who can submit and use it (226(2)). Not, by listing a server, the provider of that server (226(12)) | `[U]` |
| (d3) An index that gathers adverts from many servers and answers queries | Content gathered from several servers or databases and returned in response to a search request is close to a search engine under 229(1)(a) and 57(3), and close to Ofcom's general search description where results come from the operator's own index, or its vertical one where it queries operators' servers live. The single-database carve-out is about a site's internal search; whether an index built from many sources counts as "just one ... database" is an open question. If it also lets users post content others see, 3(5) to (7) make it user-to-user, and a combined service only if one controller runs both parts (4(7), notes paragraph 941) | Whoever controls the operations that take search requests and generate responses (226(4), (13)). Each indexed operator for what it runs | `[U]` |

**Approving and ranking.**

- **Approving who is listed** in a directory of submitted entries is control
  over who can use the user-to-user part (226(2)). On a plain reading it
  confirms the directory operator as provider; it does not turn submitted
  entries into provider content (55(7) last sentence) `[U]`.
- **Ranking** user-generated entries by the operator's own algorithm
  leaves them user-generated on a plain reading: 236(7) says such content
  "does not cease to be such content" when published or displayed by the
  provider's algorithm `[P]`, and ranking is one way of displaying it `[U]`.
  For a search service, deciding "which
  search results appear to users and how they appear" is what makes an
  entity the provider (notes paragraph 928) `[P]`. Ranking therefore never
  lightens the classification, and in (d3) it is the provider test itself
  `[U]`.
- **Ranking or picking in a built-in list (c)**, or in a directory the
  publisher writes (d1), is the publisher's own content; on a plain reading
  it does not by itself create a user-to-user or search service `[U]`.
  Recommending named operators may raise questions outside the Act, such as
  misdescription or trading rules if money is involved (section 8); this
  note does not cover them.
- **Delisting is not admission to the listed server.** Section 146(11)(b)
  gives "app stores through which a mobile app for a regulated service may
  be downloaded or otherwise accessed" as an example of an access facility
  `[P]`. A directory that can stop users finding a server resembles that
  pattern `[U]`. Whether a directory is an access facility for the servers it lists is an open
  question; either way, listing or delisting a server does not make the
  directory's operator that server's provider (226(12)) `[U]`.

Points that follow:

- **The line is whether the publisher runs anything that stores, lists or
  serves other people's entries.** (a) to (c) run nothing; (d) is always a
  service to classify on its own, separately from the servers it lists
  `[U]`.
- **Who writes the entries decides (d).** Entries the publisher writes are
  its own content; entries operators submit are user content `[U]`.
- **A query across many sources is where search begins.** A fixed list with
  no search request is not search results (57(3)) `[U]`.
- **Data protection is separate.** An entry naming an operator, or a key
  linked to one, can be personal data; holding or publishing it brings in
  section 3 (3.1, 3.2) `[U]`.

## 3. Data protection

UK GDPR, Data Protection Act 2018, Data (Use and Access) Act 2025.
Regulator: the Information Commissioner's Office (ICO).

The dataset carries the headline fields for GB: consent age 13, breach
notification 72 hours. `getJurisdiction('GB').dataProtection`.

### 3.1 When you are a controller

Classify each processing activity separately. A controller determines
the purposes and means, alone or jointly. A processor acts on a
controller's behalf. An organisation can have different roles for
different purposes (UK GDPR Article 4(7)–(8), ICO guidance) `[P]`.
Check who actually decides why data is used and how, including contractual
instructions. Server ownership or outsourcing alone cannot answer this.

Even if the service cannot read message content, check for `[U]`:

- IP addresses, at every server you run;
- identifiers that single out a device or a person, including public keys;
- emails and reports people send you;
- anything your logs keep.

Holding little is a good position. It is not the same as holding nothing.

Identity-addressed discovery and routing can process persistent public keys,
network endpoint adverts, neighbour/routing state and connection metadata.
Encrypted payloads do not establish anonymity or remove this processing.
Check public-advert persistence, identity linkage, diagnostics and the
actual scope of gateway decryption `[U]`.

### 3.2 The privacy notice

Where transparency duties apply, check the following against UK GDPR
Articles 13 and 14, including the relevant exceptions `[P]`.

- For collection directly from the individual, give information at
  collection. Include any requirement to supply the data and the
  consequences of withholding it.
- For indirect collection also give data categories and sources, including
  whether public. Give information within a reasonable time, at most one
  month, and no later than any earlier first communication with the person
  or first disclosure to another recipient as applicable (Article 14(3)).
- Give the controller's identity and contact details, any applicable
  representative and data protection officer contacts, purposes, lawful
  bases, any relevant legitimate interests, recipients or categories and
  retention periods or criteria.
- Address applicable international transfers, adequacy or safeguards and
  how to access them (3.8). Check any automated decisions covered by
  Article 22C, including relevant profiling, logic and likely consequences.
- Explain applicable access, correction, erasure, restriction, objection
  and portability rights, withdrawal of consent, and complaints to the
  controller and regulator. Check further uses before changing purpose.

If the defaults you ship make a person's device contact a third party, say
so, and say what that party learns. Typical cases: a default relay, a
profile or avatar lookup, a name check against somebody's domain, a model
provider behind an agent, an update check `[U]`.

### 3.3 Complaints to the controller

Section 164A of the Data Protection Act 2018, in force 19 June 2026 `[S]`.
A controller must make it easy to complain to it directly, including by
electronic means, acknowledge within 30 days, and respond without undue
delay `[S]`. The privacy notice must mention the right `[P]`.

### 3.4 The data protection fee

| Tier | Fee | Who |
|---|---|---|
| 1 | £52 | Turnover up to £632,000, or no more than 10 staff |
| 2 | £78 | Turnover up to £36 million, or no more than 250 staff |
| 3 | £3,763 | Everybody else |

£5 less by direct debit (regulation 3(5)) `[P]`.

The test is all or nothing. A controller must pay "unless all of the
processing of personal data they undertake is exempt processing"
(regulation 2(1)) `[P]`. One purpose off the list brings the fee.

Exempt only if personal data is processed **solely** for one or more of:
staff administration; advertising, marketing and public relations;
accounts and records; not-for-profit purposes; personal, family or
household affairs; maintaining a public register; judicial functions; or
without an automated system `[P]`. Running a public online service is not
on the list.

The not-for-profit exemption is for "a body or association which is not
established or conducted for profit", processing to establish or maintain
membership or support, or for "providing or administering activities for
individuals who are either a member of the body or association or who have
regular contact with it" `[P]`. Whether an informal project of a few people
is such a body is not settled here `[U]`. The ICO's self-assessment is free.

What a publisher that runs no service is usually left with `[U]`:

| Processing | On the list? |
|---|---|
| A closed server for private life with household and friends | Yes: personal, family or household affairs (3.9) |
| A closed server for an unpaid project's own work | Probably, as recreation or as a not-for-profit body. Not settled |
| The logs of a site the publisher hosts itself | Not named. The ICO page read for this note says nothing about sites or logs |
| Messages and reports people send | Not named |

A publisher that hosts its site with somebody else, keeps no logs of its
own, and takes reports through a platform somebody else runs has little
left to bring within the fee, or within section 3 at all `[U]`.

Taking money changes the answer (section 8). Voluntary donations do not, on
a plain reading (8.1) `[U]`.

There is no exemption for sole traders as such `[S]`.

Not paying when it is due: a penalty of £400 to £4,000 `[P]`.

An exemption from the fee is not an exemption from the law `[P]`.

### 3.5 What the register publishes

For every fee payer, the ICO publishes the name and address of the
controller, its trading names, the tier, and the dates `[P]`. Contact
people are not published. One secondary source says a sole trader can ask
for a home address to be withheld; the ICO pages read for this note did not
confirm it `[S]`.

### 3.6 Children

The Children's code (Age Appropriate Design Code) applies to information
society services likely to be accessed by children `[P]`:

- A child is a person under 18.
- "Likely" means more probable than not.
- It names "online messaging or internet based voice telephony services".
- A service free to the user still counts where it is funded some other
  way. Not-for-profit services are covered "as long as those services can
  be considered as 'economic activity' in a more general sense".

Whether a free project with no funding of any kind is an information
society service is unsettled `[U]`.

### 3.7 Breaches

Notify the Commissioner "without undue delay and, where feasible, not later
than 72 hours after having become aware of it", unless the breach is
unlikely to result in a risk to people's rights and freedoms (Article 33)
`[P]`.

### 3.8 Transfers abroad

Apply the ICO's three questions for a restricted transfer under UK GDPR
`[P]`. Does UK GDPR govern the processing? Does the party being assessed
initiate sending personal information or making it accessible to an
organisation outside the UK? Is the recipient a separate legal entity?
All three must be satisfied. Check who initiates the transfer, especially
where a processor acts on its controller's instructions.

For a restricted transfer check current UK adequacy regulations, including
any limits on the recipient or processing. The ICO lists the EEA,
including France and Ireland, as fully adequate. Where adequacy does not
cover the transfer, verify the actual safeguards and required assessment
or a specific applicable Article 49 exception `[P]`.

Record the parties, access, destination and evidence for the route.
Neither server geography nor professional recognition establishes a
transfer mechanism. Do not use the library's country-pair lookup to
decide UK transfer questions.

### 3.9 Personal and household use

The UK GDPR does not apply to "the processing of personal data by an
individual in the course of a purely personal or household activity"
(Article 2(2)(a)) `[P]`. The fee regulations exempt processing "for the
purposes of their personal, family or household affairs", including for
recreational purposes `[P]`.

So an individual who runs closed servers for themselves, their household
and their friends, as private life and nothing else, is outside both `[U]`.

"Purely" is the limit. Servers used for a project's work, for a business, or
by the public are not a household activity, and section 3 applies to what
they log `[U]`.

## 4. Device storage, cookies and communications privacy

Privacy and Electronic Communications Regulations 2003, regulation 6 and
Schedule A1, as substituted with effect from 5 February 2026 `[P]`.

The rule: do not store information, or gain access to information stored,
on a person's device. Exceptions:

| Exception | Conditions |
|---|---|
| Consent | Clear and comprehensive information first |
| Transmission | Sole purpose is carrying a communication |
| Strictly necessary | For a service the person asked for. Includes security, fraud prevention and fault detection |
| Statistics about use of the service | Clear information, and a simple free way to object |
| Appearance and preferences | Clear information, and a free way to opt out |
| Emergency assistance | Location, on the person's request |

Check each storage or access purpose against the specific exception
conditions. If none applies, check consent before the operation `[P]`.
An app default or a claim that storage helps the app work is insufficient
evidence of strict necessity `[U]`.

### 4.1 Public communications providers

PECR is not only a cookie rule. Where the relevant public communications
provider definitions apply (classify the service separately under 7),
regulations 5, 5A and 7 address service security, personal data breaches and
traffic data `[P]` (current primary texts read 23 October 2026).

- Regulation 5 requires appropriate technical and organisational measures
  to safeguard a public electronic communications service and information
  to subscribers about a remaining significant security risk `[P]`.
- Regulation 5A(2) requires breach notification to the Information
  Commission without undue delay and, where feasible, within 72 hours of
  awareness; 5A(3) provides for notice to affected subscribers/users where
  the adverse-effect test is met, and 5A(8) requires a breach inventory
  `[P]`. The 72-hour wording took effect on 20 August 2025; the Commission
  substitution on 30 September 2026. Do not reuse the former 24-hour limit.
- Regulation 7 requires traffic data which are processed and stored to be
  erased or modified so they cannot be associated with a subscriber/user
  once no longer needed for transmission, subject to its stated exceptions
  `[P]`. This is not a general requirement to create traffic logs.

Whether a particular public TURN or other packet relay is a public
communications provider for these rules remains an application question
`[U]`. Encryption, private rooms and disabled application logs do not alone
answer it. If it is within those definitions, check the other relevant PECR
provisions too; this subsection is not a complete provider assessment.
An available UK GDPR lawful basis does not by itself settle PECR's separate
traffic-data purpose and retention restrictions `[U]`.

## 5. Investigatory powers

### 5.1 Who is a telecommunications operator

Investigatory Powers Act 2016, section 261 `[P]`.

- An operator is a person who "offers or provides a telecommunications
  service to persons in the United Kingdom", or controls or provides a
  telecommunication system in, or controlled from, the UK.
- A telecommunications service is "any service that consists in the
  provision of access to, and of facilities for making use of, any
  telecommunication system (whether or not one provided by the person
  providing the service)".
- That includes "any case where a service consists in or includes
  facilitating the creation, management or storage of communications".

The definition is wide. Running a relay, a TURN server or a message or file
store for people in the UK very probably meets it `[U]`.

**Websites are included too.** The Home Office's Communications Data Code
of Practice, paragraphs 2.3 and 2.5–2.8 (page updated 12 October 2026,
read 23 October 2026), expressly includes website owners. Paragraph 2.8
says a website need not have a chat function `[P]`. Do not promise that
ordinary static hosting avoids this definition. This is a different test
from the Communications Act service definition in section 7.

### 5.2 What follows from being one

Section 66(1)–(3) imposes a duty to comply with a requirement imposed by
notice under a communications-data authorisation, with data minimisation
and a reasonably-practicable limitation `[P]` (read 23 October 2026).
Section 87(1) permits a retention notice where the specified necessity,
proportionality and Judicial Commissioner approval conditions are met;
87(3) limits a required retention period to twelve months `[P]` (same date).
These provisions do not themselves create a blanket twelve-month logging
requirement merely because someone publishes a website `[U]`.

Being within the definition and breaching a duty are separate questions.
Minimising the data held is useful, but is not an exemption from a lawful
notice. Do not equate having no keys today with immunity from future
notices or a guarantee about what a notice may require `[U]`.

- A warrant, authorisation or notice can be served on you, and you must
  give the assistance that is reasonably practicable `[U]`.
- Notices commonly carry a duty not to reveal them `[U]`. If one arrives,
  the next step is a solicitor.

### 5.3 Technical capability notices and the 10,000 floor

Investigatory Powers (Technical Capability) Regulations 2018, SI 2018/353
`[P]`.

Regulation 4(3): "The obligations in Part 1 of Schedule 1 and in Schedule 3
may not be imposed on a relevant telecommunications operator who does not
provide, and does not intend to provide, a telecommunications service to
more than 10,000 persons."

| Schedule | Covers | Floor applies |
|---|---|---|
| 1, Part 1 | Interception | Yes |
| 2 | Communications data | No |
| 3 | Equipment interference | Yes |

Each schedule includes an obligation to "remove electronic protection
applied by or on behalf of the telecommunications operator ... where
reasonably practicable". On a plain reading, encryption applied on users'
own devices with keys the operator never holds is not protection applied by
or on behalf of the operator. That is a reading, not an authority `[U]`.

**Notifying changes.** Section 258A lets the Secretary of State require a
notified operator to report changes to its service in advance. Under
SI 2025/656, regulation 3, in force 6 June 2025 `[P]`, a change is not a
relevant change if it "is made by a relevant operator who does not provide,
and does not intend to provide, a telecommunications or postal service to
more than 10,000 persons", or if it fixes a defect and leaves the intended
function unchanged.

No UK law bans end-to-end encryption `[U]`.

### 5.4 Keys

Regulation of Investigatory Powers Act 2000, section 49, in force `[P]`. A
person believed to hold a key to protected information that was lawfully
obtained can be required to disclose the key or the information, where that
is necessary and proportionate. Failing to comply is an offence under
section 53 `[U]`.

It reaches keys you hold and no others. A design in which the operator
holds no key leaves nothing to disclose.

## 6. Export control

Regulator: the Export Control Joint Unit.

Cryptography is controlled under Category 5 Part 2 of the dual-use list
`[S]`. Published open-source software is released from control:

- Export Control Order 2008, article 18(2): "Nothing in article 10, 11, 12
  or 12A shall be taken to prohibit the transfer of software or technology
  in the public domain" `[P]`.
- Article 2: "in the public domain" means "available without restriction
  upon further dissemination (no account being taken of restrictions
  arising solely from copyright)" `[P]`.
- The dual-use list's General Software Note carries the equivalent release
  `[U]`. A law firm summary reads it as generally exempting open-source
  software, including under licence `[S]`.

Still applies:

- End-use controls can require a licence for items that are not on the
  list `[P]`.
- Sanctions. Knowingly supplying a sanctioned person is a separate
  question `[U]`.
- Software that is not published, or published with restrictions on passing
  it on, does not get the release.

### 6.1 What other people do with published software

Somebody who installs and runs the software is the provider of their own
deployment (2.2). The duties in sections 2 to 5 are theirs.

Publishing general-purpose software does not make the publisher a party to
an offence somebody else commits with it. The offences of encouraging or
assisting crime, Serious Crime Act 2007 Part 2 `[P]`, need a state of mind:

- Section 44: the person "intends to encourage or assist" the offence, and
  "is not to be taken to have intended to encourage or assist the
  commission of an offence merely because such encouragement or assistance
  was a foreseeable consequence of his act".
- Section 45: the person "believes" that the offence "will be committed" and
  that the act "will encourage or assist its commission".
- Section 50 gives a defence of acting reasonably.

What would change the picture `[U]`: presenting the software as a means to
break the law, or helping a particular person in the belief that they are
committing an offence.

A licence grants permission and disclaims warranty. It does not make the
publisher answerable for the use. Licence compliance is not covered
(section 13).

## 7. Telecoms regulation

Communications Act 2003. Regulator: Ofcom.

Section 32(2)–(2B) defines electronic communications services by reference
to internet access, number-based interpersonal communications, or services
whose principal feature is conveying signals, excluding the content-service
part. Section 32(7) defines that content-service part `[P]` (current text
read 23 October 2026). Keep this test separate from the wider investigatory-
powers definition in section 5.1; the label in one Act does not settle the
application of another `[U]`.

A messaging or calling app is a number-independent interpersonal
communications service. The UK did not bring these within Ofcom's General
Conditions `[S]`. Micro-entities are exempt from the measures in the
telecoms security code `[S]`.

For a small number-independent messaging service, no additional duties were
identified on those secondary sources. That conclusion does not classify
a separate public packet-forwarding service `[U]`.

A public TURN service or another encrypted packet relay needs a separate
check against the signal-conveyance limb in section 32(2A)(c). Routing is
included in section 32(8)'s references to conveying signals `[P]` (primary
text read 23 October 2026). Whether a particular transport service falls
within that limb remains an application question `[U]`; moving away from
the Online Safety Act's user-to-user provider role does not answer it.

Ofcom's General Conditions overview, updated 8 April 2026 and read
23 October 2026, explains that each condition specifies the category of
providers to which it applies `[P]`. If the service is an electronic
communications service, check the relevant conditions individually rather
than assume that every telephone-provider duty applies, or that none does
`[U]`. The overview is not a TURN-specific classification, and no complete
General Conditions assessment of packet relays is recorded here.

Public mesh transit, exits and gateways need that same separate
classification. Being embedded in an application or operated voluntarily
does not itself answer the service/public-provider tests. Ordinary endpoint
users do not acquire operator obligations merely by communicating through
such a network `[U]`.

## 8. Trading

Check the activity and the provider against each rule below. Consider
indirect funding and the context of a free service (8.1). The first
payment is an unreliable proxy for scope `[U]`.

**Electronic Commerce (EC Directive) Regulations 2002, regulation 6**, in
force `[P]`. A person providing an information society service must make
available, easily, directly and permanently:

- the name of the service provider;
- the geographic address at which it is established;
- contact details including email;
- registration details, if on a trade register;
- a VAT number, if it has one;
- prices stated clearly, saying whether tax and delivery are included.

Non-commercial online activity is outside the Regulations; a free service
that is part of an economic activity is inside them `[S]`.

**Companies Act 2006, sections 1200 to 1206** `[P]`. An individual or
partnership carrying on business in the UK under a business name must
disclose the individual's name and an address for service:

- on business letters, orders, invoices, receipts and demands for payment;
- in a notice at business premises;
- in writing, immediately, to anybody who asks in the course of business.

Failure is an offence, and can defeat a claim brought by the business.

### 8.1 Donations

The case: a free service that charges no fee and sells nothing, whose users
may give the operator money to keep it running.

**The text.** Regulation 2(1) gives "information society services" the
meaning in the Directive, summarised as "any service normally provided for
remuneration, at a distance, by means of electronic equipment ... and at the
individual request of a recipient of a service" `[P]`. Directive 98/34, which
regulation 2(1) still names, is marked repealed on legislation.gov.uk;
Directive 2015/1535, article 1(1)(b), uses the same words, "normally
provided for remuneration" `[P]`. Recital 18 of
Directive 2000/31: such services, "in so far as they represent an economic
activity, extend to services which are not remunerated by those who receive
them" `[P]`. Government guidance: "The Regulations do not apply to
non-commercial interactions" `[P]`. That backs the secondary source in
section 8.

**The case law.** In McFadden (C-484/14, 2016) the Court of Justice held
that the services must "represent an economic activity", and that
remuneration "does not require the service to be paid for by those for whom
it is performed", citing Papasavvas (C-291/13) `[S]`. A free service was an
information society service where provided "for the purposes of advertising
the goods sold or services supplied by that service provider" `[S]`.
Earlier case law: "the essential characteristic of remuneration lies in the
fact that it constitutes consideration for the service in question"
(Humbel, 263/86) `[S]`. How far these judgments bind UK courts now was not
researched `[U]`.

**Readings.** On a plain reading, a voluntary gift that buys nothing is not
consideration for the service, so donations alone do not make a service
"normally provided for remuneration" `[U]`. An operator that sells nothing
has no goods or services for McFadden's advertising test to attach to `[U]`.
No authority on a donation-funded online service was found: open question
`[U]`. Whether carrying payments between users is itself an economic
activity of the operator was not researched; payments are not covered
(section 13).

**Companies Act.** Sections 1200 to 1206 turn on "carrying on business in
the United Kingdom under a business name". "Business" is defined only as
including "a profession" (section 1208) `[P]`. Whether accepting gifts to
keep a free service running is carrying on business: open question, no
source found `[U]`.

**The ICO fee.** The test in 3.4 turns on what the service itself processes,
not on where its money comes from `[U]`. Donor records fit "keeping
accounts, or records of purchases, sales or other transactions", and, for a
body not conducted for profit, "maintaining membership or support" (Schedule
paragraph 2(2)(f) and (g)) `[P]`, on a plain reading `[U]`. The ICO lets a
not-for-profit make "a profit for its own purposes, as long as the profit is
not used to enrich others" `[P]`. "Turnover" for the tiers means "amounts
derived by the data controller from the provision of goods and services"
(regulation 1) `[P]`; on a plain reading, gifts that buy nothing are not
turnover `[U]`. So donations do not change the answer in 3.4 `[U]`.

## 9. Who the operator is

This runs through every section above.

Identify who actually controls admission or the search function (2.2,
2.13), who decides each processing purpose and means (3.1), and who
trades or operates a company website (8, 9.2). These roles can differ.
A project name alone is insufficient evidence of who fulfils them `[U]`.

- Where controller transparency duties apply, give identity and contact
  details (3.2) `[P]`. Whether a particular pseudonym is sufficient
  identification remains unresolved here `[U]`. Check the fee register
  separately (3.4–3.5).
- Check business-name and service-provider disclosures where applicable
  (8). A company's website has its own disclosure rules even if no sales
  take place on it (9.2) `[P]`.
- Reducing data collection can narrow the questions. Reassess remaining
  processing, including work done by others on the controller's behalf.
  A free site without visitor posts can still involve search (2.1),
  device storage (4) or economic activity (8). Check each independently.

### 9.1 Directors of the operating company

In short, on a plain reading of the provisions below `[U]`:

- Ofcom's and the ICO's penalties for the service's failings are imposed
  on the company, as provider or controller. They are the company's to pay,
  except as the fourth point says.
- A director answers personally for an offence the company commits with the
  director's consent or connivance, or through the director's neglect.
- A director whom the company names to Ofcom as a senior manager answers
  personally if the company commits certain information offences and the
  director did not take all reasonable steps to prevent them.
- A director who also controls the company can be made jointly liable for an
  Ofcom penalty.
- Every director owes the company the general duties of company law, must
  verify their identity at Companies House, and has some personal details on
  the public register.

The detail follows.

**Offences by the company, Online Safety Act section 202.** This applies
where the provider is a legal person. The officer commits the offence "as
well as the entity" where it was "committed with the consent or connivance
of an officer of the entity" or "is attributable to any neglect on the part
of an officer of the entity" `[P]`. "Officer" means "a director, manager,
associate, secretary or other similar officer", or a person purporting to
act as one `[P]`. It covers offences under the Act except those in Part 10
`[P]`. legislation.gov.uk records section 202 as in force "for specified
purposes" from 10 January 2024 (SI 2023/1420) and 7 April 2026 (SI
2026/262) `[P]`. Which purposes, and whether it is now wholly in force, was
not checked `[U]`.

**Information notices, sections 100, 102, 109 and 113.** Ofcom may require
a person to provide "any information that they require for the purpose of
exercising, or deciding whether to exercise, any of their online safety
functions" (section 100(1)) `[P]`. The person must "act in accordance with
the requirements of the notice" and "ensure that the information provided is
accurate in all material respects" (section 102(8)) `[P]`.

For a notice about a user-to-user service given to its provider, it is an
offence (section 109) `[P]`:

- to fail to comply with a requirement of the notice. It is a defence that
  compliance was not reasonably practicable in time and all reasonable steps
  have since been taken;
- to provide information that is false in a material respect, knowing it is
  or reckless as to whether it is;
- to provide encrypted information intending that Ofcom cannot understand
  it;
- to suppress, destroy or alter required information, intending to keep it
  from Ofcom.

Failing to comply carries a fine. The others carry up to two years'
imprisonment on indictment, or a fine, or both (section 113) `[P]`.

Failing to comply can be prosecuted only after a provisional notice, and a
confirmation decision whose time for compliance has run out, and only if
Ofcom has not imposed a penalty or obtained a service or access restriction
order for that failure (section 199(1)) `[P]`. On a plain reading, a failure
to answer a notice meets Ofcom's enforcement process before any prosecution
`[U]`.

Similar offences attach to audit notices and inspections under Schedule 12
(section 111), and to interviews Ofcom requires (section 112) `[P]`.

**The named senior manager, sections 103 and 110.** Where the provider is an
entity, an information notice "may" require it to name "an individual who
the provider considers to be a senior manager of the entity and who may
reasonably be expected to be in a position to ensure compliance with the
requirements of the notice" `[P]`. The provider must inform that individual
`[P]`. A senior manager is someone who "plays a significant role in" deciding
how the entity's compliance with the Act is managed or organised, or in
actually managing or organising it `[P]`.

The named individual commits an offence if the entity commits one of the
section 109 offences and the individual "has failed to take all reasonable
steps to prevent that offence being committed" (section 110) `[P]`. Defences
include "no knowledge of being named", not being a senior manager when the
act occurred, and having been one for too short a time after the notice to
act `[P]`. Penalties follow section 113: a fine where the company failed to
comply, up to two years for the rest `[P]`. Where Ofcom has imposed a penalty
on the entity for the section 109 offence, the individual cannot be
prosecuted under section 110 for failing to prevent it (section 199(4))
`[P]`.

On a plain reading, in a company of a few directors the person named will be
a director `[U]`.

**Confirmation decisions, section 138.** A person given a confirmation
decision commits an offence if, "without reasonable excuse", it fails to
comply with a requirement imposed for a failure of the children's online
safety duties, or with a CSEA or intimate image content requirement `[P]`. Up
to two years on indictment `[P]`. On a plain reading, section 202 can carry
this offence to an officer `[U]`.

**Who pays Ofcom's penalties, Schedules 13 and 15.** The maximum in 2.9
applies "Where a penalty is imposed on a person in respect of a regulated
service provided by that person" `[P]`. That is the provider.

But where "an individual or individuals control" the provider, Ofcom may
give a confirmation decision or penalty notice "jointly to E and to the
individual or individuals who control E" (Schedule 15, paragraph 5) `[P]`.
They are then "jointly and severally liable to comply with the requirements,
or (as the case may be) pay the penalty" `[P]`. Ofcom must first let the
individual make representations on the matters and on "whether joint and
several liability would be appropriate" `[P]`. "Control" means meeting a
condition in section 1162(2)(a), (b), (c) or (d) or (4)(a) of the Companies
Act 2006, as if the individual were an undertaking `[P]`. Section 1162 was
not read for this note `[U]`. On a plain reading, a director who holds most
of the votes, or can appoint most of the board, may be such an individual,
and a director without that control is not `[U]`. Ofcom's guidance on when
it would act jointly (paragraph 6) was not read `[U]`.

**Data protection, Data Protection Act 2018.** Where an offence under the
Act by a company "is proved to have been committed with the consent or
connivance of or to be attributable to neglect on the part of" a director,
manager, secretary or similar officer, that person, "as well as the body
corporate, is guilty of the offence" (section 198) `[P]`. Offences a service
could meet include false statements in answer to an ICO information notice
(section 144), destroying or falsifying what an information or assessment
notice requires (section 148), and altering or erasing personal data to
prevent its disclosure after a subject access request (section 173) `[P]`.
Section 173 names "an officer of the controller" directly among those who can
commit it `[P]`.

An ICO penalty notice requires "the person" to pay (section 155(1)) `[P]`.
The failures it covers in section 149(2) are where "a controller or processor
has failed, or is failing" `[P]`. On a plain reading, the penalty falls on
the company as controller. No provision read for this note makes a director
liable for it `[U]`.

**Company law: the general duties.** The general duties in sections 171 to
177 of the Companies Act 2006 "are owed by a director of a company to the
company" (section 170(1)) `[P]`:

- to act within powers (171);
- to promote the success of the company (172);
- to exercise independent judgment (173);
- to exercise reasonable care, skill and diligence (174);
- to avoid conflicts of interest (175);
- not to accept benefits from third parties (176);
- to declare an interest in a proposed transaction or arrangement (177)
  `[P]`.

Care, skill and diligence are measured against a reasonably diligent person
with the knowledge and experience expected of the role, and with the
director's own (section 174(2)) `[P]`. Companies House: the duties still
apply if "you're not active in your role as director" or "someone else tells
you what to do" `[P]`. The civil consequences of breach (section 178) were
not read `[U]`.

**Limited liability.** GOV.UK: a limited company "is legally separate from
the people who own it", and owners "are responsible for business debts only
up to the value of their financial investment" `[P]`. That is about
shareholders. For directors: "you're still legally responsible for your
company's records, accounts and performance", and "You may be fined,
prosecuted or disqualified from being a company director if you do not meet
your responsibilities" `[P]`. On a plain reading, a penalty on the company
is the company's debt, and a director answers personally for an offence the
director commits, including through section 202 or 198, or for a joint
penalty under Schedule 15 `[U]`. Personal liability on insolvency is not
covered (section 13).

**Identity verification.** A director must verify their identity for
Companies House `[P]`. Through GOV.UK One Login "It is free of charge" `[P]`.
An authorised agent can do it instead, and "may charge a fee" `[P]`. A new
company gives each director's personal code in its registration filing; an
existing director gives it in the company's next confirmation statement
`[P]`. "Your company will be unable to file its confirmation statement
unless all its directors are verified" `[P]`. "If you continue to act as a
director after the deadline without complying with all verification
requirements, you will be committing an offence. The company (or entity) and
all directors may also be committing an offence" `[P]`. The statute behind
this, the Economic Crime and Corporate Transparency Act 2023, was not read
`[U]`.

**What the register shows.** Made public: name, nationality, the month and
year of birth (for directors appointed after 10 October 2015), and a service
address `[P]`. The usual residential address
must be given, but "will not be available on the public register" `[P]`. The
full date of birth is on a private register `[P]`. Both can go to credit
reference agencies and specified public authorities such as the police
`[P]`. Officers' details stay public for the life of the company, including
those who have resigned, and for 20 years after dissolution; that period is
under review `[P]`. The page read does not mention occupation or country of
residence. Companies Act section 163 could not be read in its current form
`[U]`.

**Costs and filing.** Incorporation: £100 online, £124 on paper `[P]`. The
confirmation statement fee: £50 online, £110 on paper, paid with the first
statement in each 12-month period `[P]`. A confirmation statement is due at
least every 12 months, and "You can be fined up to £5,000 and your company
may be struck off if you do not file your confirmation statement" `[P]`.
Some fees are set by regulations and some by Companies House's own fees
determination `[P]`.

### 9.2 What a company's website must show

Every company must show these on "its websites", whatever the site does and
whether or not it sells anything `[P]`:

- its registered name (Company, Limited Liability Partnership and Business
  (Names and Trading Disclosures) Regulations 2015, regulation 24(2));
- "the part of the United Kingdom in which the company is registered", "the
  company's registered number" and "the address of the company's registered
  office" (regulation 25(1)(c) and (2)).

It must also give the registered office address, in writing within five
working days, to anyone it deals with in the course of business who asks in
writing (regulation 27) `[P]`.

Failing "without reasonable excuse" is an offence by the company and "every
officer of the company who is in default", a fine up to level 3 on the
standard scale plus a daily default fine (regulation 28) `[P]`.

Readings:

- A site the company operates, and names itself on as operator, is one of
  "its websites" `[U]`. A link to the Companies House entry instead of
  showing the address on the site is not what regulation 25 describes `[U]`.
- The registered office is already public on the Companies House register,
  and is often a registered agent or accountant rather than a home. Showing
  it adds nothing that is not public.
- An open-source project or a pseudonym that is not a company is outside
  these regulations. Section 8's business-name rules for individuals are
  separate.

## 10. Thresholds at a glance

| Threshold | What it switches | Section |
|---|---|---|
| A significant number of UK users, or the UK as a target market | Online Safety Act duties | 2.1 |
| An average of 855 UK visitors a month | The lowest figure Ofcom has treated as significant in a published decision. Not a floor | 2.1 |
| Closed group working for a business or project | Test all internal business exemption conditions | 2.10 |
| Purely personal or household use | Outside the UK GDPR and the fee | 3.9 |
| Three months beginning with entry into Part 3 scope, where guidance is available | Initial illegal content risk and children's access assessments. Separate trigger for children's risk | 2.4 |
| Draft only, over one million monthly active UK users on average | Proposed initial assessment and conditional notification under draft regulation 9 | 2.5 |
| More than 10,000 people served | Interception and equipment interference capability can be required; changes may have to be notified | 5.3 |
| More than 3 million UK monthly users, with direct messages | Category 2B | 2.7 |
| £250 million worldwide and £10 million UK revenue | Ofcom fees | 2.7 |
| Economic activity | Check trading rules even if users pay nothing. Assess donations separately | 8, 8.1 |
| Turnover over £632,000 and more than 10 staff | ICO fee tier 2 | 3.4 |
| A company runs the service | Directors verify identity; £100 to incorporate online, £50 a year for the confirmation statement online | 9.1 |

## 11. Worked examples

Public projects that have written their position down. They show the shape
of the documents; they are drafts and carry no authority.

- **Deployment history and historical operated-infrastructure drafts.**
  KithMoot: a [closure record](https://github.com/forgesworn/kithmoot/blob/main/docs/legal/closure-record.md)
  and [archived assessments, terms, privacy notice and report runbook](https://github.com/forgesworn/kithmoot/tree/main/docs/legal/archive).
  Check the current deployment separately; an archived draft is not evidence
  that the service still runs or that its position has been adopted.
- **Static app, no defaults, position that it is software.** Wildbloom:
  [Online Safety Act position](https://github.com/forgesworn/wildbloom/tree/main/docs/legal).

## 12. Watch list

Check by dates are research reminders. Verify relevant items sooner when making a decision.

| Item | What to look for | Section | Check by |
|---|---|---|---|
| Under-16 regulations | Parliamentary approval, changes to the scope and exemptions, final instrument and commencement. Check separate proposals on livestreaming and stranger contact | 2.5 | 2026-12-18 |
| Section 121 | Accreditation of scanning technology; any first notice | 2.8 | 2027-01-04 |
| Ofcom guidance on software and decentralised services | Anything on who the provider is where nobody controls admission | 2.2 | 2027-01-04 |
| Inboxes open to strangers | Any Ofcom statement or decision on a service whose only stranger content is messages to the operator, or on when an individual provider reads "in the course of" a concern | 2.12 | 2027-01-04 |
| Transport infrastructure and bundled endpoints | A primary classification of packet relays, mesh transit, gateways and identity-addressed discovery under the access-facility distinction, and treatment of personal communicating endpoints | 2.11 | 2027-01-04 |
| Discovery of transport servers | Any Ofcom statement or decision on directories, listings or indexes of servers, on whether an index built from many sources is "just one ... database" under section 229(1)(b), or on whether a directory is an access facility | 2.13 | 2027-01-04 |
| CSEA reporting for search services | Commencement | 2.6 | 2027-01-04 |
| ICO fee | Amounts change by regulation | 3.4 | 2027-01-04 |
| Ofcom Codes of Practice | New or strengthened measures | 2.3 | 2027-01-04 |
| Ofcom guidance on joint liability | The factors for giving a decision or penalty jointly to individuals who control a provider (Online Safety Act Schedule 15, paragraph 6) | 9.1 | 2027-01-04 |
| Companies House identity verification | The note against unverified names, and verification for people who file | 9.1 | 2027-01-04 |
| Companies House fees | Amounts change by regulation or fees determination | 9.1 | 2027-01-04 |
| UK transfers | UK adequacy decisions, limits on coverage and changes to ICO transfer guidance | 3.8 | 2027-01-04 |

## 13. Not covered

- A full assessment of Part 5 of the Online Safety Act or of search-specific duties.
- Consumer law, including the Consumer Rights Act 2015 and the Digital
  Markets, Competition and Consumers Act 2024.
- Payments, cryptoassets and financial promotion.
- Tax, including whether donations are gifts or trading income.
- Defamation, harassment and other liability for content.
- Copyright and licence compliance for what you ship.
- Recording and transcribing calls.
- Accessibility under the Equality Act 2010.
- Differences in Scotland and Northern Ireland.
- Directors' personal liability on insolvency, director disqualification,
  and directors' and officers' insurance.
- Any other jurisdiction. A service used by people in the EU brings the EU
  GDPR and the Digital Services Act into view.

## 14. Change log

| Date | Change |
|---|---|
| 11 December 2026 | Partial review of 1, 2.1, 2.3–2.6, 2.10, 3.1–3.2, 3.8, 4, 8–10 and 12–13. Separate search and website checks, scope triggers, draft under-16 measures, statutory reporting, actual data roles, transparency and UK transfers. Added watch reminders. Full review dates unchanged. |
| 25 October 2026 | Partial update: new 2.13, discovering transport servers: operators' own adverts, default read servers, built-in lists, and directories or indexes, with approving and ranking. Sections 3, 4, 55, 57, 146(10)–(12), 226, 228, 229 and 236, Schedule 1 paragraphs 1 to 7, explanatory notes paragraphs 52–53, 318, 320, 927–933 and 939–941, and the definitions in Ofcom's Illegal content Codes of Practice for search services read verbatim. Applications by design are unchecked. Pointers to 2.13 added in 2.2 and 2.11. Scoping row and watch list row added. Overall verified/review dates unchanged. |
| 23 October 2026 | Partial update: new 9.2, what a company website must show. Regulations 24, 25, 27 and 28 of SI 2015/17 read verbatim. Scoping row added. Overall verified/review dates unchanged. |
| 23 October 2026 | Partial update: new 2.12, an inbox strangers can write to. Sections 3, 227 and 233, the 236 definitions of "content" and "encounter", Schedule 1 paragraphs 1 and 7, and the explanatory notes on section 227 read verbatim. Applications by context are unchecked. Scoping row added. Overall verified/review dates unchanged. |
| 23 October 2026 | Application-only update: 2.11 distinguishes embedded clients, identity-addressed discovery, unrelated transit and gateways; 3.1 records routing/advert metadata; 7 carries the separate operator tests to public mesh transport. Independent AI addendum reviewed. New interpretations remain unchecked, with no fresh statutory classification or overall verified/review date change. |
| 23 October 2026 | Partial update after an independent AI review: 2.2 preserves the conditional provider test; 2.11 distinguishes dependence on transport from application-service admission, without creating a TURN exemption. New 4.1 covers conditional public-provider PECR security, breach and traffic-data rules, including the amended 72-hour wording. Primary regulations 5, 5A and 7 read; dates/commencement annotations checked. Overall verified/review dates unchanged. |
| 23 October 2026 | Partial update: 2.11 distinguishes automatically supplied transport from underlying service admission without creating an exemption; 7 separates public packet forwarding from number-independent messaging and adds Ofcom's condition-specific scope guidance. Sections 32, 100, 146 and 226 read; no definitive TURN classification found. Scoping row includes 7; overall verified/review dates unchanged. |
| 23 October 2026 | Partial update: new 2.11, access facilities under 226(12) and 146, information powers under 100, and the distinction between authentication and users under 227. Explanatory notes 927, 932–933 and 936 read. Scoping row and 2.2 qualified; no primary TURN classification found. Overall verified/review dates unchanged. |
| 23 October 2026 | Partial update: 5.1–5.2, Home Office website-owner scope and notice-based communications-data duties; 7, primary Communications Act definition. Sources read for these points only; overall verified/review dates unchanged. |
| 28 September 2026 | First version |
| 28 September 2026 | 2.3: the risk assessment is kept, not filed |
| 28 September 2026 | 2.1: what "significant" has meant. 2.2: defaults that are other people's servers. New 2.10, closed and personal services, and 3.9, personal and household use |
| 28 September 2026 | Ofcom's own words on "significant", decentralised services, groups on another platform and small services (2.1, 2.2, 2.9). 3.4: the not-for-profit exemption in full. New 6.1, what other people do with published software |
| 28 September 2026 | 3.4: the fee is owed unless all processing is exempt, and what a publisher is usually left with |
| 22 October 2026 | New 8.1, donations: whether they bring a free service within the trading rules, and the ICO fee. Pointers in 1, 3.4, 10 and 13. Only those sections were re-read |
| 22 October 2026 | New 9.1, directors of the operating company. Section 9: identity verification now `[P]`. Rows in sections 1, 10, 12 and 13 |
| 22 October 2026 | Section 9: the pseudonym paragraph is about regulated services and trading; what applies to a website that is neither. No new research; new statements marked `[U]` or tied to 3.2 |

## 15. Sources

Primary material checked 11 December 2026 for the changes listed in section 14:

- Online Safety Act 2023, [section 3](https://www.legislation.gov.uk/ukpga/2023/50/section/3), [section 4](https://www.legislation.gov.uk/ukpga/2023/50/section/4), [section 229](https://www.legislation.gov.uk/ukpga/2023/50/section/229), [Schedule 3](https://www.legislation.gov.uk/ukpga/2023/50/schedule/3) and [section 37](https://www.legislation.gov.uk/ukpga/2023/50/section/37).
- Under-16 proposal, [Parliamentary procedure](https://api.parliament.uk/procedure-browser/work-packages/k4HP9bwQ) and [draft instrument, regulations 1–5 and 9](https://www.legislation.gov.uk/ukdsi/2027/9780348289893/data.xml).
- Reporting, [section 66 and commencement](https://www.legislation.gov.uk/ukpga/2023/50/section/66), [section 69](https://www.legislation.gov.uk/ukpga/2023/50/section/69), [section 70](https://www.legislation.gov.uk/ukpga/2023/50/section/70), [SI 2026/268, regulations 3–8](https://www.legislation.gov.uk/uksi/2026/268/made/data.xml) and [Ofcom guidance](https://www.ofcom.org.uk/online-safety/illegal-and-harmful-content/duty-to-report-child-sexual-exploitation-and-abuse-csea-content-know-the-rules-and-how-to-comply).
- UK GDPR [Article 4](https://www.legislation.gov.uk/eur/2016/679/article/4/data.xml), [Article 13](https://www.legislation.gov.uk/eur/2016/679/article/13/data.xml) and [Article 14](https://www.legislation.gov.uk/eur/2016/679/article/14/data.xml).
- ICO guidance on [processing roles](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/controllers-and-processors/controllers-and-processors/how-do-you-determine-whether-you-are-a-controller-or-processor/), [international transfers](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/international-transfers/a-brief-guide-to-international-transfers/) and [UK adequacy](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/international-transfers/adequacy-regulations/is-the-restricted-transfer-covered-by-adequacy-regulations/).
- Websites, [PECR regulation 6](https://www.legislation.gov.uk/uksi/2003/2426/regulation/6/data.xml), [ICO guidance](https://ico.org.uk/for-organisations/direct-marketing-and-privacy-and-electronic-communications/guidance-on-the-use-of-storage-and-access-technologies/what-are-the-pecr-rules/) and [company website disclosures](https://www.gov.uk/running-a-limited-company/signs-stationery-and-promotional-material).

Primary, read 25 October 2026 for section 2.13 only:

- Online Safety Act 2023: [section 3](https://www.legislation.gov.uk/ukpga/2023/50/section/3/data.xml), [section 4](https://www.legislation.gov.uk/ukpga/2023/50/section/4/data.xml), [section 55](https://www.legislation.gov.uk/ukpga/2023/50/section/55/data.xml), [section 57](https://www.legislation.gov.uk/ukpga/2023/50/section/57/data.xml), [section 146](https://www.legislation.gov.uk/ukpga/2023/50/section/146/data.xml), [section 226](https://www.legislation.gov.uk/ukpga/2023/50/section/226/data.xml), [section 228](https://www.legislation.gov.uk/ukpga/2023/50/section/228/data.xml), [section 229](https://www.legislation.gov.uk/ukpga/2023/50/section/229/data.xml), [section 236](https://www.legislation.gov.uk/ukpga/2023/50/section/236/data.xml), [Schedule 1, paragraphs 1 to 7](https://www.legislation.gov.uk/ukpga/2023/50/schedule/1/data.xml).
- [The Act's explanatory notes, paragraphs 52–53, 318, 320, 927–933 and 939–941](https://www.legislation.gov.uk/ukpga/2023/50/notes/division/6/index.htm).
- Ofcom: [Illegal content Codes of Practice for search services, issued 24 February 2025](https://www.ofcom.org.uk/siteassets/resources/documents/online-safety/information-for-industry/illegal-harms/illegal-content-codes-of-practice-for-search-services-24-feb.pdf?v=391888), definitions in section 5.

Primary, read 23 October 2026 for section 4.1:

- Privacy and Electronic Communications Regulations 2003: [regulation 5](https://www.legislation.gov.uk/uksi/2003/2426/regulation/5/data.xml), [regulation 5A, including amendment annotations](https://www.legislation.gov.uk/uksi/2003/2426/regulation/5A/data.xml), [regulation 7](https://www.legislation.gov.uk/uksi/2003/2426/regulation/7/data.xml).

Primary, read 23 October 2026 for the packet-transport check in section 7:

- [Communications Act 2003, section 32](https://www.legislation.gov.uk/ukpga/2003/21/section/32/data.xml).
- Ofcom: [General Conditions of Entitlement, overview updated 8 April 2026](https://www.ofcom.org.uk/phones-and-broadband/accessibility/general-conditions-of-entitlement).

Primary, read 23 October 2026 for section 9.2 only:

- Company, Limited Liability Partnership and Business (Names and Trading Disclosures) Regulations 2015, SI 2015/17: [regulation 24](https://www.legislation.gov.uk/uksi/2015/17/regulation/24), [regulation 25](https://www.legislation.gov.uk/uksi/2015/17/regulation/25), [regulation 27](https://www.legislation.gov.uk/uksi/2015/17/regulation/27), [regulation 28](https://www.legislation.gov.uk/uksi/2015/17/regulation/28).

Primary, read 23 October 2026 for section 2.12 only:

- Online Safety Act 2023: [section 3](https://www.legislation.gov.uk/ukpga/2023/50/section/3/data.xml), [section 227](https://www.legislation.gov.uk/ukpga/2023/50/section/227/data.xml), [section 233](https://www.legislation.gov.uk/ukpga/2023/50/section/233/data.xml), [section 236](https://www.legislation.gov.uk/ukpga/2023/50/section/236/data.xml), [Schedule 1 paragraph 1](https://www.legislation.gov.uk/ukpga/2023/50/schedule/1/paragraph/1/data.xml), [Schedule 1 paragraph 7](https://www.legislation.gov.uk/ukpga/2023/50/schedule/1/paragraph/7/data.xml).
- [The Act's explanatory notes on section 227](https://www.legislation.gov.uk/ukpga/2023/50/notes/division/6/index.htm).

Primary, read 23 October 2026 for section 2.11 only:

- Online Safety Act 2023: [section 226, including subsection 12](https://www.legislation.gov.uk/ukpga/2023/50/section/226/data.html), [section 146, including subsections 10–12](https://www.legislation.gov.uk/ukpga/2023/50/section/146/data.html), [section 100](https://www.legislation.gov.uk/ukpga/2023/50/section/100/data.html), [section 227](https://www.legislation.gov.uk/ukpga/2023/50/section/227/data.html).
- [The Act's explanatory notes, paragraphs 927, 932–933 and 936](https://www.legislation.gov.uk/ukpga/2023/50/notes/division/6/index.htm).

Primary, read 28 September 2026:

- Online Safety Act 2023: [section 3](https://www.legislation.gov.uk/ukpga/2023/50/section/3), [section 4](https://www.legislation.gov.uk/ukpga/2023/50/section/4), [section 226](https://www.legislation.gov.uk/ukpga/2023/50/section/226), [section 227](https://www.legislation.gov.uk/ukpga/2023/50/section/227), [Schedule 1](https://www.legislation.gov.uk/ukpga/2023/50/schedule/1)
- [Online Safety (CSEA Content Reporting by Regulated User-to-User Service Providers) Regulations 2026, SI 2026/268](https://www.legislation.gov.uk/uksi/2026/268/made)
- Ofcom: [Online Safety Act explained, questions and answers, updated 28 May 2025](https://www.ofcom.org.uk/siteassets/resources/documents/online-safety/information-for-industry/other/online-safety-act-explained-qa-web.pdf?v=409647), [helping small services navigate the Act](https://www.ofcom.org.uk/online-safety/illegal-and-harmful-content/helping-small-services-navigate-the-online-safety-act)
- Serious Crime Act 2007: [section 44](https://www.legislation.gov.uk/ukpga/2007/27/section/44), [section 45](https://www.legislation.gov.uk/ukpga/2007/27/section/45), [section 50](https://www.legislation.gov.uk/ukpga/2007/27/section/50)
- Ofcom: [illegal content duties](https://www.ofcom.org.uk/online-safety/illegal-and-harmful-content/illegal-content-duties-under-the-online-safety-act), [duty to report CSEA content](https://www.ofcom.org.uk/online-safety/illegal-and-harmful-content/duty-to-report-child-sexual-exploitation-and-abuse-csea-content-know-the-rules-and-how-to-comply)
- GOV.UK: [under-16 announcement, 15 June 2026](https://www.gov.uk/government/news/social-media-to-be-banned-for-under-16s-in-landmark-government-move-to-givekids-their-childhood-back)
- UK GDPR: [Article 2](https://www.legislation.gov.uk/eur/2016/679/article/2), [Article 13](https://www.legislation.gov.uk/eur/2016/679/article/13), [Article 33](https://www.legislation.gov.uk/eur/2016/679/article/33)
- Data Protection (Charges and Information) Regulations 2018, SI 2018/480: [regulation 2](https://www.legislation.gov.uk/uksi/2018/480/regulation/2), [regulation 3](https://www.legislation.gov.uk/uksi/2018/480/regulation/3), [Schedule](https://www.legislation.gov.uk/uksi/2018/480/schedule)
- ICO: [fee exemptions](https://ico.org.uk/for-organisations/data-protection-fee/data-protection-fee/exemptions/), [information collected and published](https://ico.org.uk/for-organisations/data-protection-fee/data-protection-fee/information-we-will-collect-and-publish/), [registration questions](https://ico.org.uk/for-organisations/data-protection-fee/faqs-data-protection-fee-payment-and-online-registration/), [services covered by the Children's code](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/childrens-information/childrens-code-guidance-and-resources/age-appropriate-design-a-code-of-practice-for-online-services/services-covered-by-this-code/)
- Privacy and Electronic Communications Regulations 2003: [regulation 6](https://www.legislation.gov.uk/uksi/2003/2426/regulation/6), [Schedule A1](https://www.legislation.gov.uk/uksi/2003/2426/schedule/A1)
- [Investigatory Powers Act 2016, section 261](https://www.legislation.gov.uk/ukpga/2016/25/section/261)
- [Home Office Communications Data Code of Practice, paragraphs 2.3–2.8](https://www.gov.uk/government/publications/communications-data-code-of-practice/communications-data-code-of-practice-accessible--2)
- [Investigatory Powers Act 2016, section 66](https://www.legislation.gov.uk/ukpga/2016/25/section/66/data.html)
- [Investigatory Powers Act 2016, section 87](https://www.legislation.gov.uk/ukpga/2016/25/section/87/data.html)
- [Communications Act 2003, section 32](https://www.legislation.gov.uk/ukpga/2003/21/section/32/data.html)
- [Investigatory Powers (Technical Capability) Regulations 2018, SI 2018/353](https://www.legislation.gov.uk/uksi/2018/353/made)
- [Investigatory Powers (Codes of Practice, Review of Notices and Technical Advisory Board) Regulations 2025, SI 2025/656](https://www.legislation.gov.uk/uksi/2025/656/made)
- [Regulation of Investigatory Powers Act 2000, section 49](https://www.legislation.gov.uk/ukpga/2000/23/section/49)
- Export Control Order 2008: [article 2](https://www.legislation.gov.uk/uksi/2008/3231/article/2), [article 18](https://www.legislation.gov.uk/uksi/2008/3231/article/18)
- GOV.UK: [export controls on dual-use items](https://www.gov.uk/guidance/export-controls-dual-use-items-software-and-technology-goods-for-torture-and-radioactive-sources)
- [Electronic Commerce (EC Directive) Regulations 2002, regulation 6](https://www.legislation.gov.uk/uksi/2002/2013/regulation/6)
- [Companies Act 2006, Part 41 Chapter 2](https://www.legislation.gov.uk/ukpga/2006/46/part/41/chapter/2)

Primary, read 22 October 2026:

- Electronic Commerce (EC Directive) Regulations 2002: [regulation 2](https://www.legislation.gov.uk/uksi/2002/2013/regulation/2)
- [Directive 2000/31/EC as adopted, recital 18](https://www.legislation.gov.uk/eudr/2000/31/pdfs/eudr_20000031_adopted_en.pdf)
- [Directive (EU) 2015/1535, article 1](https://www.legislation.gov.uk/eudr/2015/1535/article/1)
- DCMS: [Electronic Commerce Directive and Regulations, guidance and FAQs](https://assets.publishing.service.gov.uk/government/uploads/system/uploads/attachment_data/file/607478/livelink-livelink-livelink.exe-43464131-eCommerce-guidance.rtf-funcdoc.....pdf), undated
- Companies Act 2006: [section 1200](https://www.legislation.gov.uk/ukpga/2006/46/section/1200), [section 1208](https://www.legislation.gov.uk/ukpga/2006/46/section/1208)
- Data Protection (Charges and Information) Regulations 2018, SI 2018/480: [regulation 1](https://www.legislation.gov.uk/uksi/2018/480/regulation/1), [regulation 3](https://www.legislation.gov.uk/uksi/2018/480/regulation/3), [Schedule](https://www.legislation.gov.uk/uksi/2018/480/schedule)
- ICO: [fee self-assessment, not-for-profit question](https://ico.org.uk/for-organisations/data-protection-fee/data-protection-fee-self-assessment/shared/questions/nfp/), [registration questions](https://ico.org.uk/for-organisations/data-protection-fee/faqs-data-protection-fee-payment-and-online-registration/)

Primary, read 22 October 2026, for 9.1:

- Online Safety Act 2023: [section 100](https://www.legislation.gov.uk/ukpga/2023/50/section/100), [section 102](https://www.legislation.gov.uk/ukpga/2023/50/section/102), [section 103](https://www.legislation.gov.uk/ukpga/2023/50/section/103), [section 109](https://www.legislation.gov.uk/ukpga/2023/50/section/109), [section 110](https://www.legislation.gov.uk/ukpga/2023/50/section/110), [section 111](https://www.legislation.gov.uk/ukpga/2023/50/section/111), [section 112](https://www.legislation.gov.uk/ukpga/2023/50/section/112), [section 113](https://www.legislation.gov.uk/ukpga/2023/50/section/113), [section 130](https://www.legislation.gov.uk/ukpga/2023/50/section/130), [section 137](https://www.legislation.gov.uk/ukpga/2023/50/section/137), [section 138](https://www.legislation.gov.uk/ukpga/2023/50/section/138), [section 199](https://www.legislation.gov.uk/ukpga/2023/50/section/199), [section 202](https://www.legislation.gov.uk/ukpga/2023/50/section/202), [Schedule 13](https://www.legislation.gov.uk/ukpga/2023/50/schedule/13), [Schedule 15](https://www.legislation.gov.uk/ukpga/2023/50/schedule/15)
- Data Protection Act 2018: [section 144](https://www.legislation.gov.uk/ukpga/2018/12/section/144), [section 148](https://www.legislation.gov.uk/ukpga/2018/12/section/148), [section 149](https://www.legislation.gov.uk/ukpga/2018/12/section/149), [section 155](https://www.legislation.gov.uk/ukpga/2018/12/section/155), [section 173](https://www.legislation.gov.uk/ukpga/2018/12/section/173), [section 198](https://www.legislation.gov.uk/ukpga/2018/12/section/198)
- [Companies Act 2006, Part 10 Chapter 2](https://www.legislation.gov.uk/ukpga/2006/46/part/10/chapter/2), sections 170 to 177
- GOV.UK and Companies House: [verifying your identity](https://www.gov.uk/guidance/verifying-your-identity-for-companies-house), [when you need to verify](https://www.gov.uk/guidance/when-you-need-to-verify-your-identity-for-companies-house), [your personal information on the register](https://www.gov.uk/guidance/your-personal-information-on-the-companies-house-register), [being a company director](https://www.gov.uk/guidance/being-a-company-director), [set up a private limited company](https://www.gov.uk/limited-company-formation), [running a limited company](https://www.gov.uk/running-a-limited-company), [Companies House fees, updated 25 September 2026](https://www.gov.uk/government/publications/companies-house-fees/companies-house-fees)

Secondary:

- decoded.legal, 24 March 2026: [what number of UK users is a significant number](https://decoded.legal/blog/2026/03/what-number-of-uk-users-constitutes-a-significant-number-for-the-purposes-of-the-online-safety-act-2023/)
- Ben Tasker, 9 February 2025: [an assessment for a single-user server](https://www.bentasker.co.uk/posts/blog/law/doing-an-osa-assessment-for-my-single-user-fedi-server.html), for Ofcom's reading of "user"
- The Register, 17 September 2026: [Online Safety Act fines](https://www.theregister.com/security/2026/09/17/ofcom-discovers-issuing-online-safety-act-fines-is-easier-than-collecting-them/5297110)
- CMS: [under-16 ban, scope and questions](https://cms.law/en/gbr/legal-updates/the-uk-social-media-ban-for-children-scope-implementation-and-outstanding-questions)
- House of Commons Library: [proposals to ban social media for children](https://commonslibrary.parliament.uk/research-briefings/cbp-10468/)
- CMS: [data protection complaints from 19 June 2026](https://cms.law/en/gbr/legal-updates/data-use-and-access-act-2025-new-statutory-rules-on-handling-data-protection-complaints-from-19th-june-2026)
- Ofcom: [online safety fees](https://www.ofcom.org.uk/online-safety/illegal-and-harmful-content/online-safety-fees-and-penalties), as summarised by [techUK](https://www.techuk.org/resource/ofcom-sets-out-final-plans-for-online-safety-fees-and-penalties.html)
- [Category threshold regulations 2025](https://statutoryinstruments.parliament.uk/instrument/TxW3BnVV)
- Dechert: [export controls on encryption products](https://www.dechert.com/knowledge/onpoint/2016/9/uk-eu-export-controls-on-encryption-products.html)
- Wiggin: [UK treatment of messaging services](https://www.wiggin.co.uk/insight/european-electronic-communications-code-uk-deprioritised-regulation-of-otts-ofcoms-focus-on-consumer-protection/)
- Pinsent Masons: [the UK's E-Commerce Regulations](https://www.pinsentmasons.com/out-law/guides/the-uks-e-commerce-regulations)
- Court of Justice, McFadden, C-484/14, 15 September 2016: [copy of the judgment](https://globalfreedomofexpression.columbia.edu/wp-content/uploads/2018/02/ECJ-McFadden-v-Sony-Music.html) hosted by Columbia Global Freedom of Expression, read 22 October 2026. The court's own sites would not load
- Commission Services note to the Council, 10865/04, 25 June 2004: [the concept of a service](https://data.consilium.europa.eu/doc/document/ST-10865-2004-INIT/en/pdf), for Humbel, read 22 October 2026
